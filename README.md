# Muse Termux Bridge

Let your Muse agent work inside your Termux, live, while you watch every command in real time.

## Requirements
1. Connect Muse to your Tailscale network first (ask Muse to join, approve the device).
2. Install Termux and Tailscale on your phone, keep both connected.

## Install
git clone https://github.com/muzammilsoft/muse-termux-bridge
cd muse-termux-bridge
bash install.sh

## Every session: one command
muse-bridge

That starts the SSH server and a shared tmux session named muse.
Your agent joins the same session, so everything it types appears on your screen live.

## Talk to your agent from Termux
muse-say "your message here"
Messages land in ~/.muse-bridge/inbox.log. Ask your agent to listen: it reads new messages while the session is active, no need to open the Muse app or WhatsApp.

## Idle timeout
The bridge closes itself after 30 minutes of inactivity by default.
Change it: muse-bridge --timeout 60   (minutes, 0 = never)

## Stop instantly
muse-bridge stop
Revokes the session and stops the SSH server. Your key stays yours; remove it anytime from ~/.ssh/authorized_keys.

## Security
- Key-only SSH login, no passwords.
- Reachable only inside your private Tailscale network.
- You watch everything live and can stop it at any moment.
