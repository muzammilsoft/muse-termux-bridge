#!/data/data/com.termux/files/usr/bin/bash
set -e
echo "Muse Termux Bridge installer"
echo "Step 1: connect Muse to your Tailscale network first (ask Muse to join, approve it),"
echo "        and keep Tailscale connected on this phone."
pkg install -y openssh tmux
mkdir -p "$HOME/.ssh" "$HOME/.muse-bridge"
chmod 700 "$HOME/.ssh"
touch "$HOME/.ssh/authorized_keys"; chmod 600 "$HOME/.ssh/authorized_keys"
echo
echo "Step 2: add your agent public key (one line). Paste it now, or press Enter to skip:"
read -r KEY || true
if [ -n "$KEY" ]; then echo "$KEY" >> "$HOME/.ssh/authorized_keys"; echo "Key added."; fi
install -m 755 bin/muse-bridge "$PREFIX/bin/muse-bridge"
install -m 755 bin/muse-say "$PREFIX/bin/muse-say"
touch "$HOME/.muse-bridge/inbox.log"
echo
echo "Done. Every session run one command:  muse-bridge"
echo "Talk to your agent:                  muse-say \"hello\""
echo "Stop instantly:                      muse-bridge stop"
