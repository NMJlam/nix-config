# Claude Code status line: model, context bar.
# Built with writeShellApplication (./default.nix), which adds the shebang and strict mode.

IFS= read -r -d '' input || true

IFS=$'\x1f' read -r model context < <(
  jq -r '[.model.display_name, (.context_window.used_percentage // "")] | join("\u001f")' <<<"$input"
)

line=$model
if [[ -n $context ]]; then
  # 10-cell bar, green until half full, yellow until 80%, then red.
  used=$(printf '%.0f' "$context")
  if ((used >= 80)); then
    colour="1;31"
  elif ((used >= 50)); then
    colour="1;33"
  else
    colour="1;32"
  fi
  bar=""
  for ((i = 0; i < 10; i++)); do
    if ((i < (used + 5) / 10)); then bar+="█"; else bar+="░"; fi
  done
  line+=" · "$'\e['"$colour"'m'"$bar"$'\e[0m'
fi
printf '%s\n' "$line"
