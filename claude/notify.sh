#!/bin/bash
# Claude Code hook: Mac notification when Claude finishes or needs you.
# Quiet while Ghostty is the app in front, and outside terminal sessions.
input=$(cat)
[ -n "$TMUX" ] || [ "$TERM_PROGRAM" = "ghostty" ] || exit 0
front=$(lsappinfo info -only bundleid "$(lsappinfo front)" 2>/dev/null)
[[ "$front" == *com.mitchellh.ghostty* ]] && exit 0

project=$(basename "$(jq -r '.cwd // ""' <<<"$input")")
if [ "$(jq -r '.hook_event_name // ""' <<<"$input")" = "Stop" ]; then
  msg="Finished"
else
  msg=$(jq -r '.message // "Needs your input"' <<<"$input")
fi

# In the background so Claude never waits. Falls back to the built-in notifier
# if terminal-notifier is missing or not allowed to send notifications.
(
  terminal-notifier -title "Claude Code: $project" -message "$msg" -sound Glass \
    -group "claude-$project" -activate com.mitchellh.ghostty ||
  osascript -e 'on run a' \
    -e 'display notification (item 2 of a) with title (item 1 of a) sound name "Glass"' \
    -e 'end run' "Claude Code: $project" "$msg"
) >/dev/null 2>&1 &
exit 0
