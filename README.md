<div align="center">

# 🌉 Muse Termux Bridge

### Your Muse agent, working inside your phone's Termux — live, while you watch every keystroke.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Platform: Termux](https://img.shields.io/badge/Platform-Termux%20(Android)-green.svg)](https://termux.dev)
[![Network: Tailscale](https://img.shields.io/badge/Network-Tailscale%20(private)-purple.svg)](https://tailscale.com)

**[English](README.md) · [العربية](README.ar.md)**

</div>

---

> 🎉 **Fun fact:** this tool was originally built *through a Termux session itself* — the agent typed the first files in `nano` on the phone, over the very bridge it was creating, while its owner watched live and sent instructions from WhatsApp.

## ✨ What it does

| | |
|---|---|
| 👀 **Watch live** | Your agent joins a shared `tmux` session — every command it types appears on your screen in real time, like those desktop agent videos, but on your phone. |
| 💬 **Talk from Termux** | Send your agent a message without opening the Muse app or WhatsApp. Ask it to listen, and it reads your messages while the session is active. |
| 🔑 **One command per session** | `muse-bridge` starts everything: SSH server + shared session. |
| ⏱️ **Idle timeout** | Closes itself after 30 minutes of inactivity by default — configurable. |
| 🛑 **Instant stop** | `muse-bridge stop` ends the session and the SSH server immediately. |
| 🔒 **Private by design** | Key-only SSH, reachable only inside your own Tailscale network. You watch everything and can stop it at any moment. |

## 📸 Proof it works

Real screenshots from the phone where this was born — the agent's banner, its commands appearing live in the shared session, and the owner chatting with it from WhatsApp at the same time:

<p align="center">
  <img src="assets/proof-1.jpg" width="45%" alt="Agent working live in the shared Termux session"/>
  <img src="assets/proof-2.jpg" width="45%" alt="Building this very tool through the bridge"/>
</p>

## 🚀 Quick start

### 1. Connect Muse to your Tailscale network first

Ask your Muse agent to join your Tailscale network and approve the device when it shows you the link. Install **Termux** and **Tailscale** on your phone and keep both connected.

### 2. Install the bridge

```bash
git clone https://github.com/muzammilsoft/muse-termux-bridge
cd muse-termux-bridge
bash install.sh
```

The installer sets up `openssh` and `tmux`, and asks for your agent's public key.

### 3. Every session: one command

```bash
muse-bridge
```

That starts the SSH server and a shared `tmux` session named `muse`. Tell your agent *"join my Termux"* — it connects over Tailscale, attaches to the same session, and everything it types shows on your screen live.

## 💬 Talk to your agent from inside Termux

```bash
muse-say "your message here"
```

Messages land in `~/.muse-bridge/inbox.log`. Ask your agent to **listen**: while the session is active it reads new messages and acts on them — no Muse app, no WhatsApp, just your terminal.

## ⏱️ Idle timeout

The bridge closes itself after **30 minutes** of inactivity by default, so a forgotten session never stays open:

```bash
muse-bridge --timeout 60    # minutes; 0 = never close
```

## 🛑 Stop instantly

```bash
muse-bridge stop
```

Ends the session and stops the SSH server. Your key stays yours — remove it anytime from `~/.ssh/authorized_keys`.

## 🔒 Security

- **Key-only SSH login** — no passwords, ever.
- **Private network only** — reachable solely inside your Tailscale tailnet, never the public internet.
- **You see everything** — the agent works in your session, on your screen.
- **You hold the kill switch** — `muse-bridge stop`, or just close Termux.

## 🤖 For agents

- [`SKILL.md`](SKILL.md) — a ready skill for Muse agents: how to connect, work visibly, and listen for `muse-say` messages.
- [`AGENTS.md`](AGENTS.md) — how to walk your owner through setup, one step at a time.

## 📄 License

MIT — see [LICENSE](LICENSE).
