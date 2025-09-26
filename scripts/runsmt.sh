#!/bin/bash

# === Configurable options ===
EXTENSIONS=("smt2")  # expected extensions
TIMEOUT=15                                     # Timeout in seconds
Z3_ARGS=""                                      # Extra Z3 options if needed

# === Header ===
header="basename"
for ext in "${EXTENSIONS[@]}"; do
    header+=",${ext}_cvc5_outcome,${ext}_cvc5_time,${ext}_size"
done
echo "$header"

# === Loop through matching files ===
for f in "$@"; do
    [[ -f "$f" ]] || continue
    base="$(echo "$f" | sed 's/\.smt2$//')"
    line="$base"

    for ext in "${EXTENSIONS[@]}"; do
        file="${base}.${ext}"

        if [[ -f "$file" ]]; then
            size=$(stat -c "%s" "$file")

            { 
		tl=$(echo "$TIMEOUT * 1000" | bc)
                start=$(date +%s.%N)
		outcome=$(cvc5 --tlimit $tl "$file" 2>/dev/null)
                status=$?
                end=$(date +%s.%N)
                runtime=$(echo "$end - $start" | bc)

	   	outcome=$(echo "$outcome" | head -n 1)  # Simplify: use only first line

                line+=",$outcome,$runtime,$size"
            }

        else
            # File missing: mark as N/A
            line+=",missing,0,0"
        fi
    done

    echo "$line"
done
