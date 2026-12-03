# Claude Code status line: directory, git branch and status, model, context bar.
# Git symbols and colours match starship (../../starship/starship.toml and its defaults).
# Built with writeShellApplication (./default.nix), which adds the shebang and strict mode.

IFS= read -r -d '' input || true

IFS=$'\x1f' read -r cwd model context < <(
  jq -r '[.cwd, .model.display_name, (.context_window.used_percentage // "")] | join("\u001f")' <<<"$input"
)

# Directory like starship's: relative to the repo root inside a repo, ~ for home, last 3 parts.
dir=${cwd/#"$HOME"/\~}
if top=$(git -C "$cwd" rev-parse --show-toplevel 2>/dev/null); then
  dir=${top##*/}${cwd#"$top"}
fi
IFS=/ read -ra parts <<<"$dir"
if ((${#parts[@]} > 3)); then
  dir=$(IFS=/ && echo "${parts[*]: -3}")
fi
line=$'\e[1;36m'"$dir"$'\e[0m'

if status=$(git -C "$cwd" --no-optional-locks status --porcelain=v2 --branch 2>/dev/null); then
  branch=$(sed -n 's/^# branch.head //p' <<<"$status")
  if [[ $branch == "(detached)" ]]; then
    branch="($(sed -n 's/^# branch.oid \(.\{7\}\).*/\1/p' <<<"$status"))"
  fi

  # starship's git_status order: conflicted stashed deleted renamed modified staged untracked ahead/behind.
  has() { grep -qE "$1" <<<"$status"; }
  flags=""
  if has '^u '; then flags+="="; fi
  if git -C "$cwd" rev-parse -q --verify refs/stash >/dev/null; then flags+="\$"; fi
  if has '^[12] (D.|.D) '; then flags+="✘"; fi
  if has '^2 '; then flags+="»"; fi
  if has '^[12] .M '; then flags+="!"; fi
  if has '^[12] [^.]. '; then flags+="+"; fi
  if has '^\? '; then flags+="?"; fi
  if [[ $status =~ branch\.ab\ \+([0-9]+)\ -([0-9]+) ]]; then
    ahead=${BASH_REMATCH[1]} behind=${BASH_REMATCH[2]}
    if ((ahead > 0 && behind > 0)); then
      flags+="⇕"
    elif ((ahead > 0)); then
      flags+="⇡"
    elif ((behind > 0)); then
      flags+="⇣"
    fi
  fi

  line+=" on "$'\e[1;35m'" $branch"$'\e[0m'
  if [[ -n $flags ]]; then
    line+=" "$'\e[1;31m'"[$flags]"$'\e[0m'
  fi
fi

line+=" · $model"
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
