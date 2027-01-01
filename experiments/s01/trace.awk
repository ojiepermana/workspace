# One trace per process. Accept native stderr or the timestamped observer format.
function require(ok, why) {
    if (!ok) {
        print "RC1 line " NR ": " why > "/dev/stderr"
        bad=1
        exit 1
    }
}
function sample(    i, v, fields) {
    require(phase=="running" || phase=="choice" || phase=="retry", "sample out of sequence")
    require($1 ~ /^control=(none|select|settings|retry|skip)$/ && $2=="windows=1" && $3 ~ /^handle=[1-9][0-9]*$/, "invalid control, window count or handle")
    if (!handle) handle=$3
    require(handle==$3, "window changed")
    require(/actions: [0-9]+, settings: [0-9]+,/, "missing background counts")
    if (!review) require(/actions: 0, settings: 0,/, "background changed")
    prior=requests
    for (i=1; i<=NF; ++i) {
        if ($i ~ /^(control|windows|handle)=/) fields++
        if ($i=="requests:" || $i=="ticks:") {
            v=$(i+1)
            require(v ~ /^[0-9]+,$/, "malformed counter")
            if ($i=="requests:") { requests=v+0; seen_requests++ }
            else { ticks=v+0; seen_ticks++ }
        }
    }
    require(fields==3 && seen_requests==1 && seen_ticks==1, "missing or duplicate field")
    seen_requests=seen_ticks=0
    require(/focused: (true|false) / && /done: (true|false), retry: (true|false) /, "incomplete state")
    require(requests>=prior && (!shown || !ticks), "hold restarted")
    if (ticks) {
        require(!last_tick || ticks<=last_tick, "hold restarted")
        last_tick=ticks
    }
    if (!requests && /focused: false/) lost_focus=1
    if (requests==1 && ticks==12 && /focused: false/) start=1
    if (requests>=2 && ticks>0) repeated=1
    if (requests) {
        match($0, /actions: [0-9]+, settings: [0-9]+,/)
        current=substr($0,RSTART,RLENGTH)
        if (background=="") background=current
        require(current==background, "background moved during exit")
    }
    if (/control=(retry|skip) / || /failed: true/) require(shown, "choice before error")
    if (shown && /focused: true/) {
        if (!first) require($1=="control=retry", "wrong first focus")
        first=1
        if (requests>before_failure && requests>=3) pending=1
        if ($1=="control=skip") other=1
        if ($1=="control=retry" && other) back=1
        if ($1=="control=none") {
            require(!foreground, "lost focus while active")
            transitions++
        }
        if (phase=="retry" && $1=="control=retry" && /done: false/) ready=1
    }
    foreground=($0 ~ /focused: true/)
    if (/done: true/) {
        require(shown && first && (review || (pending && other && back)), "early choice")
        if (/retry: true/) {
            require(choice=="retry" && (phase=="choice" || ready), "unexpected retry")
            phase="writing"
        } else {
            require(choice=="skip" && phase=="choice", "unexpected skip")
            phase="complete"
        }
    }
}
BEGIN {
    phase="launch"
    require(choice=="normal" || choice=="retry" || choice=="skip", "unknown choice")
}
{
    require(phase!="end", "trailing event after exit")
    if ($1 ~ /^[0-9]+-[0-9]+-[0-9]+T[0-9:.]+$/) {
        sub(/^[^ ]+ /, "")
    }
}
NR==1 {
    require(/^pid=[1-9][0-9]* ((profile=empty|target_parent=present) )?decision=manual( (mode=|choice=)(normal|retry|skip))?( scope=(collect|rc1))?$/, "missing manual launch")
    field=NF
    if ($NF ~ /^scope=/) {
        require(review || $NF=="scope=rc1", "collection is not strict RC1")
        field--
        require($field ~ /^(mode|choice)=/, "scope without mode")
    }
    if ($field ~ /^(mode|choice)=/) {
        native=1
        split($field, selected, "=")
        require(selected[2]==choice, "header mode mismatch")
    }
    phase="header"
    next
}
/^sha256=/ {
    require(phase=="header" && !digest && length($0)==71 && /^sha256=[0-9a-f]+$/, "invalid digest")
    digest=1
    next
}
/^runner caps=[0-9]+$/ { require(phase=="header" && (!native || digest), "duplicate launch or missing hash"); phase="running"; next }
/^[0-9-]+ [0-9:.]+ S01\[[0-9]+:[0-9]+\] Warning: Window move completed without beginning$/ {
    require(phase=="running" || phase=="choice", "unexpected host warning")
    next
}
/^control=/ { sample(); next }
/^write=(true|false)$/ {
    require(phase=="running" && handle && !ticks && last_tick && requests>0, "unexpected initial save")
    if ($0=="write=true") {
        require(choice=="normal", "wrong normal decision")
        phase="complete"
    } else {
        require(choice!="normal" && (review || (lost_focus && start && repeated)), "failure sequence")
        before_failure=requests
        phase="show"
    }
    next
}
/^show=1$/ { require(phase=="show", "unexpected recovery"); shown=1; phase="choice"; next }
/^retry_write=false$/ { require(phase=="writing" && !failed, "retry failure order"); failed=1; phase="retry"; next }
/^retry_write=true$/ { require(phase=="writing" && failed && ready, "retry success order"); phase="complete"; next }
$0=="decision_complete" { require(phase=="complete", "early decision"); phase="close"; next }
$0=="runner_closed remaining=0 handle=0" { require(phase=="close", "release order"); phase="exit"; next }
$0=="exit=0" { require(phase=="exit", "exit order"); phase="end"; next }
{ require(0, "unexpected event") }
END {
    if (bad) exit 1
    require(phase=="end", "incomplete termination")
    if (review) printf "COLLECTED_NEEDS_NATIVE_REVIEW "
    print choice, "requests=" requests, handle, "reactivation_samples_without_control=" transitions+0, "exit=0"
}
