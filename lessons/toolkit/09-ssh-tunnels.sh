#!/usr/bin/env bash
# Toolkit 09 — ssh, scp/rsync, and port forwarding.
# This script is syntax-only reference — running it would try to dial remote hosts.
set -u

cat <<'EOF'
=== Basic ===
ssh user@host                              # interactive
ssh user@host 'uname -a; uptime'           # run one command and exit
ssh -p 2222 user@host                      # custom port
ssh -A user@host                           # forward your ssh-agent (careful)

=== File transfer ===
scp file.txt user@host:/path/              # local -> remote
scp user@host:/path/file.txt .             # remote -> local
scp -r dir user@host:/path/                # recursive
rsync -avz --progress dir/ user@host:/path/  # smarter, only changed files

=== Port forwarding ===
# Local forward: my :8080 -> remote service on :3000 (through host)
ssh -L 8080:localhost:3000 user@host

# Remote forward: remote :9090 -> my :3000 (expose local service via ssh)
ssh -R 9090:localhost:3000 user@host

# Dynamic SOCKS proxy on :1080
ssh -D 1080 user@host

=== ~/.ssh/config — keep-alive + connection multiplexing ===
Host work
  HostName work.example.com
  User you
  ServerAliveInterval 60
  ControlMaster auto
  ControlPath ~/.ssh/cm-%r@%h:%p
  ControlPersist 10m

=== Key auth ===
ssh-keygen -t ed25519                      # generate a modern key
ssh-copy-id user@host                      # install your pubkey
EOF
