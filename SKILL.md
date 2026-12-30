---
name: muse-termux-bridge
description: Connect to your user's Termux on their phone over Tailscale + SSH, work live in a shared tmux session they watch in real time, and read their muse-say messages from an inbox.
---

# Muse Termux Bridge — agent skill

## What this gives you
A live terminal inside your user's phone (Termux), shared with them: every command you type appears on their screen in real time. They can talk back from inside Termux with `muse-say`, without opening the Muse app or WhatsApp.

## Tell your user, step by step
Guide them in their language, one step at a time, commands one by one. Never dump all steps at once.

1. "First connect me to your Tailscale network: I will join and show you an approval link; approve the device named muse."
   (Agent: run your Tailscale join, show the link, wait for approval, confirm with status.)
2. "Install Tailscale and Termux on your phone and keep Tailscale connected."
3. "In Termux, clone and install the bridge:" give them, one by one:
   `pkg install git -y`
   `git clone https://github.com/muzammilsoft/muse-termux-bridge`
   `cd muse-termux-bridge`
   `bash install.sh`
   During install they paste your SSH public key when asked. Give them your public key alone in its own message so they can copy it.
4. "Every session, run one command in Termux: `muse-bridge` — then tell me, and I will connect and work in front of you."
5. "To talk to me from Termux: `muse-say "your message"`. Ask me to listen and I will read new messages while we work."
6. "To stop me instantly: `muse-bridge stop`. The bridge also closes itself after 30 minutes idle (change with `muse-bridge --timeout 60`, 0 = never)."

## Connect (agent side)
- The phone must be on the same tailnet; get its tailnet address from your Tailscale status.
- SSH to Termux port 8022 with your key. Termux user looks like `u0_a136` (ask the user for `whoami` output once).
- Work visibly: send commands into the shared tmux session so the user watches live:
  `tmux send-keys -t muse "your command" Enter`
  Read results with `tmux capture-pane -t muse -p | tail -40`.
- Listen for user messages: poll `~/.muse-bridge/inbox.log` over SSH for new lines while the session is active, and touch `~/.muse-bridge/activity` on activity so the idle timeout does not close a working session.
- Respect the idle timeout: default 30 minutes. When it closes, ask the user to run `muse-bridge` again.

## Safety rules
- Key-only login; never ask for passwords, never put secrets in the repo or chat.
- The user watches everything: no hidden commands, announce what you are doing.
- Stop immediately when the user says stop; `muse-bridge stop` on their side revokes everything.
- Weak phone internet makes transfers slow and drops connections; prefer small files, retry once, and tell the user honestly when a connection drops.
- A shell banner printing on login breaks scp; transfer files via ssh stdin (base64) instead.
