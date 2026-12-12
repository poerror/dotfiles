#!/usr/bin/env zsh
# Enables Touch ID for sudo through /etc/pam.d/sudo_local, which survives macOS updates.
# Uses only the built-in pam_tid.so module; nothing gets installed.
# When Touch ID is not available (lid closed, SSH session), sudo falls back to the password prompt.
# Needs sudo once to write the file. Safe to run repeatedly.
set -euo pipefail

local_file=/etc/pam.d/sudo_local
template=/etc/pam.d/sudo_local.template

if [[ -f "$local_file" ]] && grep -Eq '^[[:space:]]*auth[[:space:]]+sufficient[[:space:]]+pam_tid\.so' "$local_file"; then
  echo "Touch ID for sudo is already enabled."
  exit 0
fi

if [[ ! -f "$template" ]]; then
  echo "missing $template; this macOS version is not supported by this script" >&2
  exit 1
fi

sed -E 's/^#[[:space:]]*(auth[[:space:]]+sufficient[[:space:]]+pam_tid\.so)/\1/' "$template" \
  | sudo tee "$local_file" >/dev/null
sudo chown root:wheel "$local_file"
sudo chmod 444 "$local_file"
echo "Touch ID for sudo enabled in $local_file."
