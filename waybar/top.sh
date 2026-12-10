#!/bin/sh
# CPU or memory usage for waybar, with the top processes in the tooltip
# usage: top.sh cpu|mem   (prints waybar JSON)

# second top sample: the first one averages since boot
top -bn2 -d1 -w 200 -o "$([ "$1" = cpu ] && echo %CPU || echo %MEM)" | awk -v mode="$1" '
    /^top -/ { n++ }
    n < 2 { next }
    /^%Cpu/ { for (i = 1; i <= NF; i++) if ($i ~ /^id,?$/) cpu = 100 - $(i - 1) }
    /^MiB Mem/ { total = $4 }
    # procps puts "avail" on the Mem line or the Swap line depending on version
    /^MiB (Mem|Swap)/ { for (i = 2; i <= NF; i++) if ($i ~ /^avail/) avail = $(i - 1) }
    /^ *PID/ { list = 1; next }
    list && shown < 5 {
        cmd = $12; for (i = 13; i <= NF; i++) cmd = cmd " " $i
        gsub(/&/, "\\&amp;", cmd); gsub(/</, "\\&lt;", cmd); gsub(/>/, "\\&gt;", cmd)
        val = mode == "cpu" ? $9 "%" : sprintf("%.0f MiB", $6 / 1024)
        # top prints RES with a g/m suffix once it gets big
        if (mode != "cpu" && $6 ~ /g$/) val = sprintf("%.1f GiB", $6)
        if (mode != "cpu" && $6 ~ /m$/) val = sprintf("%.0f MiB", $6)
        tip = tip (shown ? "\\n" : "") sprintf("%-9s %s", val, cmd)
        shown++
    }
    END {
        text = mode == "cpu" ? sprintf("%.0f%% \xef\x8b\x9b", cpu) : sprintf("%.0f%% \xef\x94\xb8", (total - avail) * 100 / total)
        gsub(/"/, "\\\"", tip)
        printf "{\"text\": \"%s\", \"tooltip\": \"<tt>%s</tt>\"}\n", text, tip
    }'
