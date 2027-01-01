# Blood 0.0.23. Gabungkan submodul milik satu hash menjadi satu paket.
# Acuan sisi G00a juga mewajibkan bukti untuk setiap paket transitif.
BEGIN {
    edge["workspace", "ui"] = edge["workspace", "ui.app"] = 1
    edge["ui.app", "ui"] = edge["ui.app", "ui.tokens"] = 1
    split("abi ui.authority ui.doc ui.handoff ui.render_plan ui.tokens", leaf)
    for (i in leaf) edge["ui", leaf[i]] = 1
}

function reject(reason) {
    print "AC-10 graf: " reason > "/dev/stderr"
    failed = 1
    exit 1
}

function package_name(path, parts) {
    if (path == ".") return "workspace"
    split(path, parts, "/")
    if (path !~ /^\.blood\/pkgs\/[0-9a-f]+(\/[a-zA-Z0-9_]+)*$/ || !(parts[3] in package))
        reject("paket di luar daftar izin")
    return package[parts[3]]
}

NR == FNR {
    if ($1 == "name:") name = $2
    if ($1 == "hash:") {
        gsub(/"/, "", name)
        hash = substr($2, 9, 64)
        if (length(hash) != 64 || hash in package || name in locked) reject("lock ambigu")
        package[hash] = name
        locked[name] = 1
        count++
    }
    next
}

$1 == "cycle:" { next }
$0 == "skipped=0" { complete++; next }
{
    if (NF != 4 || $2 != "->" || $4 !~ /^\([1-9][0-9]*\)$/) reject("peta tidak lengkap")
    from = package_name($1)
    to = package_name($3)
    if (from == to) next
    if (!((from, to) in edge)) reject("sisi di luar daftar izin")
    seen[from, to] = 1
}

END {
    if (failed) exit 1
    if (count != 8 || complete != 1) reject("bukti pin atau peta hilang")
    for (pair in edge)
        if (!(pair in seen)) reject("sisi wajib hilang")
}
