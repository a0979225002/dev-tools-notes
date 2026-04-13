#!/bin/bash
input=$(cat)

# Parse JSON fields
MODEL=$(echo "$input" | jq -r '.model.display_name')
DIR=$(echo "$input" | jq -r '.workspace.current_dir')
PROJECT_DIR=$(echo "$input" | jq -r '.workspace.project_dir // empty')
COST=$(printf "%.2f" "$(echo "$input" | jq -r '.cost.total_cost_usd // 0')")
CTX_PCT=$(echo "$input" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
CTX_SIZE=$(echo "$input" | jq -r '.context_window.context_window_size // 0')
RATE_5H=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // 0' | cut -d. -f1)
RATE_7D=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // 0' | cut -d. -f1)

# Clamp percentages to 0-100
[ "$CTX_PCT" -gt 100 ] 2>/dev/null && CTX_PCT=100
[ "$CTX_PCT" -lt 0 ] 2>/dev/null && CTX_PCT=0
[ "$RATE_5H" -gt 100 ] 2>/dev/null && RATE_5H=100
[ "$RATE_5H" -lt 0 ] 2>/dev/null && RATE_5H=0
[ "$RATE_7D" -gt 100 ] 2>/dev/null && RATE_7D=100
[ "$RATE_7D" -lt 0 ] 2>/dev/null && RATE_7D=0
DURATION_MS=$(echo "$input" | jq -r '.cost.total_duration_ms // 0')
RESETS_AT=$(echo "$input" | jq -r '.rate_limits.five_hour.resets_at // 0')
AGENT_NAME=$(echo "$input" | jq -r '.agent.name // empty')
OUTPUT_STYLE=$(echo "$input" | jq -r '.output_style.name // empty')

# Translate output style to 繁體中文
case "$OUTPUT_STYLE" in
    "default")          OUTPUT_STYLE="預設" ;;
    "explanatory")      OUTPUT_STYLE="解說模式" ;;
    "learning")         OUTPUT_STYLE="學習模式" ;;
    "Explanatory")      OUTPUT_STYLE="解說模式" ;;
    "Learning")         OUTPUT_STYLE="學習模式" ;;
esac

# Colors
CYAN='\033[36m'
GREEN='\033[32m'
YELLOW='\033[33m'
RED='\033[31m'
MAGENTA='\033[35m'
WHITE='\033[97m'
DIM='\033[2m'
RESET='\033[0m'

# Format context size (e.g. 200000 -> 200k)
if [ "$CTX_SIZE" -ge 1000 ]; then
    CTX_DISPLAY="$((CTX_SIZE / 1000))k"
else
    CTX_DISPLAY="$CTX_SIZE"
fi

# Build gradient progress bar for context window
# Uses color segments: green for low, yellow for mid, red for high
build_gradient_bar() {
    local pct=$1
    local width=$2
    [ "$pct" -gt 100 ] && pct=100
    [ "$pct" -lt 0 ] && pct=0
    local filled=$(( pct * width / 100 ))
    [ "$pct" -ge 100 ] && filled=$width
    local empty=$((width - filled))
    local bar=""
    if [ "$filled" -gt 0 ]; then
        for i in $(seq 1 $filled); do
            local pos=$(( (i - 1) * 100 / (width - 1) ))
            if [ "$pos" -le 14 ]; then
                bar="${bar}\033[38;5;114m◼"  # soft green
            elif [ "$pos" -le 28 ]; then
                bar="${bar}\033[38;5;150m◼"  # light green
            elif [ "$pos" -le 42 ]; then
                bar="${bar}\033[38;5;186m◼"  # yellow-green
            elif [ "$pos" -le 57 ]; then
                bar="${bar}\033[38;5;222m◼"  # soft yellow
            elif [ "$pos" -le 71 ]; then
                bar="${bar}\033[38;5;216m◼"  # peach
            elif [ "$pos" -le 85 ]; then
                bar="${bar}\033[38;5;209m◼"  # salmon
            else
                bar="${bar}\033[38;5;203m◼"  # soft red
            fi
        done
    fi
    if [ "$empty" -gt 0 ]; then
        for i in $(seq 1 $empty); do bar="${bar}\033[38;5;239m◼"; done
    fi
    bar="${bar}${RESET}"
    printf "%b" "$bar"
}

# Build gradient colored bar for rate limits (same gradient logic)
build_rate_bar() {
    local pct=$1
    local width=$2
    [ "$pct" -gt 100 ] && pct=100
    [ "$pct" -lt 0 ] && pct=0
    local filled=$(( pct * width / 100 ))
    [ "$pct" -ge 100 ] && filled=$width
    local empty=$((width - filled))
    local bar=""
    if [ "$filled" -gt 0 ]; then
        for i in $(seq 1 $filled); do
            local pos=$(( (i - 1) * 100 / (width - 1) ))
            if [ "$pos" -le 14 ]; then
                bar="${bar}\033[38;5;114m◼"  # soft green
            elif [ "$pos" -le 28 ]; then
                bar="${bar}\033[38;5;150m◼"  # light green
            elif [ "$pos" -le 42 ]; then
                bar="${bar}\033[38;5;186m◼"  # yellow-green
            elif [ "$pos" -le 57 ]; then
                bar="${bar}\033[38;5;222m◼"  # soft yellow
            elif [ "$pos" -le 71 ]; then
                bar="${bar}\033[38;5;216m◼"  # peach
            elif [ "$pos" -le 85 ]; then
                bar="${bar}\033[38;5;209m◼"  # salmon
            else
                bar="${bar}\033[38;5;203m◼"  # soft red
            fi
        done
    fi
    if [ "$empty" -gt 0 ]; then
        for i in $(seq 1 $empty); do bar="${bar}\033[38;5;239m◼"; done
    fi
    bar="${bar}${RESET}"
    printf "%b" "$bar"
}

# Format 5h rate limit remaining time
NOW=$(date +%s)
REMAIN_SEC=$(( RESETS_AT - NOW ))
if [ "$RESETS_AT" -gt 0 ] && [ "$REMAIN_SEC" -gt 0 ]; then
    REMAIN_H=$((REMAIN_SEC / 3600))
    REMAIN_M=$(( (REMAIN_SEC % 3600) / 60 ))
    REMAIN_S=$((REMAIN_SEC % 60))
    if [ "$REMAIN_H" -gt 0 ]; then
        REMAIN="${REMAIN_H}h ${REMAIN_M}m ${REMAIN_S}s"
    elif [ "$REMAIN_M" -gt 0 ]; then
        REMAIN="${REMAIN_M}m ${REMAIN_S}s"
    else
        REMAIN="${REMAIN_S}s"
    fi
else
    REMAIN="5h 0m 0s"
fi

# Context bar color for percentage text
if [ "$CTX_PCT" -ge 90 ]; then
    CTX_COLOR="$RED"
elif [ "$CTX_PCT" -ge 70 ]; then
    CTX_COLOR="$YELLOW"
else
    CTX_COLOR="$GREEN"
fi

# Build bars
CTX_BAR=$(build_gradient_bar "$CTX_PCT" 10)
RATE_5H_BAR=$(build_rate_bar "$RATE_5H" 6)
RATE_7D_BAR=$(build_rate_bar "$RATE_7D" 8)

# Line 1: Model | context bar | cost | duration | rate limits
AGENT_DISPLAY=""
if [ -n "$AGENT_NAME" ]; then
    AGENT_DISPLAY=" ${DIM}|${RESET} 🤖 ${MAGENTA}${AGENT_NAME}${RESET}"
fi

LINE1="${CYAN}${MODEL}${RESET}${AGENT_DISPLAY} ${DIM}|${RESET} ${CTX_BAR} ${CTX_COLOR}${CTX_PCT}%${RESET} ${WHITE}${CTX_DISPLAY}${RESET} ${DIM}|${RESET} 💰 ${GREEN}\$${COST}${RESET} ${DIM}|${RESET} ⏱ ${CYAN}${REMAIN}${RESET} ${DIM}|${RESET} ${DIM}5h${RESET} ${RATE_5H_BAR} ${WHITE}${RATE_5H}%${RESET} ${DIM}7d${RESET} ${RATE_7D_BAR} ${WHITE}${RATE_7D}%${RESET}"

# Build dir display: show project/sub when current_dir != project_dir
if [ -n "$PROJECT_DIR" ] && [ "$PROJECT_DIR" != "$DIR" ]; then
    case "$DIR" in
        "$PROJECT_DIR"/*)
            SUB="${DIR#$PROJECT_DIR/}"
            DIR_DISPLAY="${PROJECT_DIR##*/}/${SUB}"
            ;;
        *)
            DIR_DISPLAY="${PROJECT_DIR##*/} → ${DIR##*/}"
            ;;
    esac
else
    DIR_DISPLAY="${DIR##*/}"
fi

# Line 2: dir | branch + git diff stats
LINE2=""
if git rev-parse --git-dir > /dev/null 2>&1; then
    BRANCH=$(git branch --show-current 2>/dev/null)
    # Line changes
    TOTAL_ADD=$(git diff --numstat HEAD 2>/dev/null | awk '{a+=$1} END {printf "%d", a}')
    TOTAL_DEL=$(git diff --numstat HEAD 2>/dev/null | awk '{d+=$2} END {printf "%d", d}')
    # File counts
    STAGED=$(git diff --cached --name-only 2>/dev/null | wc -l | tr -d ' ')
    MODIFIED=$(git diff --name-only 2>/dev/null | wc -l | tr -d ' ')
    UNTRACKED=$(git ls-files --others --exclude-standard 2>/dev/null | wc -l | tr -d ' ')
    # Latest commit
    LAST_COMMIT=$(git log -1 --pretty=format:'%s' 2>/dev/null | cut -c1-30)

    GIT_CHANGES=""
    if [ "$TOTAL_ADD" -gt 0 ] || [ "$TOTAL_DEL" -gt 0 ]; then
        GIT_CHANGES=" ${GREEN}+${TOTAL_ADD}${RESET}/${RED}-${TOTAL_DEL}${RESET}"
    fi
    LINE2="${DIM}📁${RESET} ${WHITE}${DIR_DISPLAY}${RESET} ${DIM}|${RESET} ${MAGENTA}${BRANCH}${RESET}${GIT_CHANGES} ${DIM}|${RESET} ${CYAN}${LAST_COMMIT}${RESET}"
else
    LINE2="${DIM}📁${RESET} ${WHITE}${DIR_DISPLAY}${RESET}"
fi

if [ -n "$OUTPUT_STYLE" ]; then
    LINE2="${LINE2} ${DIM}|${RESET} 🎨 ${MAGENTA}${OUTPUT_STYLE}${RESET}"
fi

printf "%b\n%b\n" "$LINE1" "$LINE2"
