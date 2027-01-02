#!/bin/bash
IFS=$'\x1f' read -r dir mode model effort ctx usage reset_in week week_reset_in < <(
  jq -r '
    def pct: if . then round else "" end;
    # largest unit plus the next one, zeros dropped: 3d20h, 20h, 30m
    def left:
      if . == null then ""
      else (. - now | floor) as $s
        | [[$s / 86400, "d"], [$s % 86400 / 3600, "h"], [$s % 3600 / 60, "m"]]
        | map([(.[0] | floor), .[1]])
        | (map(.[0] > 0) | index(true) // 3) as $i
        | .[$i:$i + 2] | map(select(.[0] > 0) | "\(.[0])\(.[1])") | join("")
      end;
    [
      .workspace.current_dir,
      (.vim.mode // ""),
      (.model.display_name // ""),
      (.effort.level // ""),
      (.context_window.used_percentage | pct),
      (.rate_limits.five_hour.used_percentage | pct),
      (.rate_limits.five_hour.resets_at | left),
      (.rate_limits.seven_day.used_percentage | pct),
      (.rate_limits.seven_day.resets_at | left)
    ] | join("\u001f")'
)

# Each code resets first so bold never carries over into the next part.
fg=$'\e[0;37m'
dim=$'\e[0;90m'
reset=$'\e[0m'

level() {
  if (($1 >= 90)); then
    printf '\e[0;31m'
  elif (($1 >= 70)); then
    printf '\e[0;33m'
  else
    printf '%s' "$fg"
  fi
}

[[ $mode == "VISUAL LINE" ]] && mode=V-LINE

out=
[[ -n $mode ]] && out+=$'\e[1;37m'"$mode$reset$dim | "
out+="$fg${dir/#$HOME/"~"}"

git=$(starship module git_branch --path "$dir")$(starship module git_status --path "$dir")
[[ -n $git ]] && out+="$dim |$git"

[[ -n $model ]] && out+="$dim | $fg$model${effort:+ $effort}"
[[ -n $ctx ]] && out+="$dim | ctx $(level "$ctx")$ctx%"
[[ -n $usage ]] && out+="$dim | 5h $(level "$usage")$usage%$dim${reset_in:+ $reset_in}"
[[ -n $week ]] && out+="$dim | 7d $(level "$week")$week%$dim${week_reset_in:+ $week_reset_in}"

printf '%s%s\n' "$out" "$reset"
