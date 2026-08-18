#!/bin/bash

set -euo pipefail

CSV_URL="https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"

curl -L --fail --silent --show-error "$CSV_URL" |
awk '
function parse_csv(line, fields,    i, c, field, in_quotes, n) {
    n = 0
    field = ""
    in_quotes = 0

    for (i = 1; i <= length(line); i++) {
        c = substr(line, i, 1)

        if (c == "\"") {
            if (in_quotes && substr(line, i + 1, 1) == "\"") {
                field = field "\""
                i++
            } else {
                in_quotes = !in_quotes
            }
        }
        else if (c == "," && !in_quotes) {
            fields[++n] = field
            field = ""
        }
        else {
            field = field c
        }
    }

    fields[++n] = field

    return n
}

NR == 1 {
    next
}

{
    delete fields

    parse_csv($0, fields)

    company = fields[2]
    location = fields[5]
    founded = fields[8]

    # Extract the first four-digit year from the Founded field.
    year = ""

    for (i = 1; i <= length(founded) - 3; i++) {
        candidate = substr(founded, i, 4)

        if (candidate ~ /^[0-9][0-9][0-9][0-9]$/) {
            year = candidate
            break
        }
    }

    if (year != "") {
        print year "\t" company "\t" location
    }
}
' |
sort -n -k1,1 |
awk -F '\t' '
BEGIN {
    printf "%-6s %-45s %s\n", "Year", "Company", "Location"
    printf "%-6s %-45s %s\n", "----", "-------", "--------"
}
{
    printf "%-6s %-45s %s\n", $1, $2, $3
}
'