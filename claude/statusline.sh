#!/usr/bin/env bash
# Claude Code status line (2 lines)
#  ➜ …/a/b/c git(branch ×)
#  Model | ctx N% | left 5h:N% ↻HH:MM  7d:N% ↻day HH:MM
in=$(cat)
j() { jq -r "$1 // empty" <<<"$in" 2>/dev/null; }

G='\033[32m'; C='\033[36m'; Y='\033[33m'; M='\033[35m'; R='\033[31m'
W='\033[97m'; D='\033[90m'; N='\033[0m'

# --- line 1: path + git ---
dir=$(j '.workspace.current_dir // .cwd'); dir=${dir:-$PWD}
short=${dir/#$HOME/\~}
IFS=/ read -ra parts <<<"$short"
if (( ${#parts[@]} > 3 )); then
  short="…/${parts[-3]}/${parts[-2]}/${parts[-1]}"
fi
line1="${G}➜${N} ${C}${short}${N}"
if branch=$(git -C "$dir" --no-optional-locks symbolic-ref --short -q HEAD 2>/dev/null || git -C "$dir" --no-optional-locks rev-parse --short HEAD 2>/dev/null); then
  dirty=""
  [ -n "$(git -C "$dir" --no-optional-locks status --porcelain -uno 2>/dev/null | head -1)" ] && dirty=" ×"
  line1+=" ${Y}git(${M}${branch}${Y}${dirty})${N}"
fi

# --- line 2: model | ctx | limits ---
pct() { # $1 = percent left
  local p=${1%.*} col='\033[38;2;130;231;150m'          # mint green
  ((p<50)) && col='\033[38;2;240;200;110m'               # amber
  ((p<20)) && col='\033[38;2;240;110;110m'               # soft red
  printf "${col}%s%%${N}" "$p"
}
model=$(j '.model.display_name'); model=${model:-Claude}
effort=$(j '.effort.level')
ctx=$(j '.context_window.remaining_percentage')
[ -z "$ctx" ] && u=$(j '.context_window.used_percentage') && [ -n "$u" ] && ctx=$((100 - ${u%.*}))
ctx_s="-"; [ -n "$ctx" ] && ctx_s=$(pct "$ctx")

line2="${W}${model}${N}${effort:+ ${D}${effort}${N}} ${D}|${N} ctx ${ctx_s}"
limits=""
for k in five_hour:5h:%H:%M seven_day:7d:; do
  key=${k%%:*}; rest=${k#*:}; label=${rest%%:*}; fmt=${rest#*:}
  u=$(j ".rate_limits.$key.used_percentage")
  [ -z "$u" ] && continue
  seg="${label}:$(pct $((100 - ${u%.*})))"
  r=$(j ".rate_limits.$key.resets_at")
  [ -n "$r" ] && [ -n "$fmt" ] && seg+=" ${D}↻$(date -d "@$r" +"$fmt")${N}"
  limits+="${limits:+  }$seg"
done
[ -n "$limits" ] && line2+=" ${D}|${N} left $limits"

printf '%b\n%b' "$line1" "$line2"
