#!/bin/bash

# -----------------------------
# CONFIG
# -----------------------------

# Start date for day 0 (your heatmap's first cell)
START_DATE="2025-08-20"

# Commit pattern (0–3 commits per day)
COMMITS=(
3 2 2 1 1 2 2 2 2
0 2 1 1 1 2 1 3 0
0 1 3 3 1 3 1 3 2
2 1 2 1 1 1 2 3 1
3 3 3 2 1 1 2 3 3
2 0 0 3 0 0 3 2 0
2 2 3 1 3 2 3 3 2
)

# File to modify for fake commits
TARGET_FILE="heatmap_log.txt"


# -----------------------------
# SCRIPT LOGIC
# -----------------------------

echo "Generating GitHub contribution heatmap commits..."

# Flatten array and loop
INDEX=0
TOTAL_DAYS=${#COMMITS[@]}

for COMM in "${COMMITS[@]}"; do
    
    # Calculate date for this index
    DAY_DATE=$(date -d "$START_DATE + $INDEX day" +%Y-%m-%d)

    echo "Day $INDEX — $DAY_DATE — commits: $COMM"

    # Create N commits for this day
    for (( i=1; i<=COMM; i++ )); do
        
        # Make small change
        echo "$DAY_DATE commit $i" >> "$TARGET_FILE"

        # Stage file
        git add "$TARGET_FILE"

        # Create commit with fake timestamp
        GIT_AUTHOR_DATE="$DAY_DATE 12:00:00" \
        GIT_COMMITTER_DATE="$DAY_DATE 12:00:00" \
        git commit -m "Fake commit $i on $DAY_DATE"

    done

    ((INDEX++))
done

echo "Done generating commits!"
echo "Run: git push origin main"
