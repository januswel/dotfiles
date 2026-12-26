#!/bin/sh

jwtd() {
    cut -d. -f2 "$1" | tr '_-' '/+' | awk '{ n = length($0) % 4; if (n) $0 = $0 substr("====", 1, 4 - n); print }' | base64 -d | jq .
}

# Claude Code
cc() (
  project_name="$1"; shift
  project_dir="$HOME/.config/claude/${project_name}"

  settings="${project_dir}/settings.json"
  if [ -f "$settings" ]; then
    case "$1" in
      remote-control|rc)
        subcommand="$1"; shift
        set -- "$subcommand" --settings "$settings" "$@"
        ;;
      *)
        set -- --settings "$settings" "$@"
        ;;
    esac
  fi

  OP_BIOMETRIC_UNLOCK_ENABLED=true \
    op run \
    --account being-ish.1password.com \
    --env-file="${project_dir}/env" \
    --no-masking \
    -- claude "$@"
)
