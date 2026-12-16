#!/bin/bash
# Claude Code status line, styled after ~/.config/starship.toml:
# user, folder, git branch, git status, model, context used, time
input=$(cat)
dir=$(jq -r '.workspace.current_dir // .cwd // ""' <<<"$input")
model=$(jq -r '.model.display_name // ""' <<<"$input")
used=$(jq -r '.context_window.used_percentage // empty | floor' <<<"$input")

# Icons, as bytes, copied from starship.toml
L=$'\xee\x82\xb6'
R=$'\xee\x82\xb4'
I_USER=$'\xf3\xb0\xa7\xb1'
I_GIT=$'\xef\x90\x98'
I_TIME=$'\xf3\xb0\xb4\x88'

# Catppuccin Mocha accents on neutral grey
fg() { printf '\033[38;2;%sm' "$1"; }
iris=$(fg '203;166;247'); pine=$(fg '137;180;250'); foam=$(fg '148;226;213'); rose=$(fg '245;194;231')
love=$(fg '243;139;168'); gold=$(fg '249;226;175'); green=$(fg '166;227;161'); peach=$(fg '250;179;135')
cap=$(fg '51;51;51'); bg=$'\033[48;2;51;51;51m'; reset=$'\033[0m'

out=""
pill() { out+="${out:+ }${cap}${L}${bg}$1 $2 ${reset}${cap}${R}${reset}"; }

pill "$iris" "${I_USER:+$I_USER }$(id -un)"

if [ "$dir" = "$HOME" ]; then name="~"; else name=$(basename "$dir"); fi
pill "$pine" "$name"

if st=$(git --no-optional-locks -C "$dir" status --porcelain=v2 --branch 2>/dev/null); then
  eval "$(awk '
    /^# branch.oid/  {oid=substr($3,1,7)}
    /^# branch.ab/   {a=substr($3,2); b=substr($4,2)}
    /^\?/ {u++}
    /^u/  {c++}
    /^[12]/ {x=substr($2,1,1); y=substr($2,2,1)
             if (x!=".") s++
             if (y=="M"||y=="T") m++
             if (x=="D"||y=="D") d++}
    END {printf "oid=%s ahead=%d behind=%d untracked=%d conflicts=%d staged=%d modified=%d deleted=%d\n", (oid ~ /^[0-9a-f]+$/ ? oid : "new"),a,b,u,c,s,m,d}' <<<"$st")"
  branch=$(git -C "$dir" branch --show-current 2>/dev/null)
  pill "$foam" "${I_GIT:+$I_GIT }${branch:-$oid}"

  s=""
  add() { [ "$2" -gt 0 ] && s+="${s:+ }$1$3$2"; }
  add "$love" "$conflicts" "="
  add "$love" "$deleted" "✘"
  add "$gold" "$modified" "!"
  add "$gold" "$staged" "+"
  add "$gold" "$untracked" "?"
  add "$foam" "$ahead" "⇡"
  add "$love" "$behind" "⇣"
  pill "" "${s:-${iris}✓}"
fi

[ -n "$model" ] && pill "$peach" "$model"

if [ -n "$used" ]; then
  c=$green; [ "$used" -ge 50 ] && c=$gold; [ "$used" -ge 80 ] && c=$love
  pill "$c" "${used}% context"
fi

pill "$rose" "$(date +'%I:%M%p' | tr 'APM' 'apm') $I_TIME"
printf '%s\n' "$out"
