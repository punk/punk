# punk 🦇

A monorepo that implements the *personal computing as code* pattern.

> [!WARNING]
> **Pre-alpha.** This project is under construction. Much of what is described here does not exist yet and anything may change. I still need to figure out how best to distribute this project with Radicle and how to establish a trust anchor (see `baseline/anchor.zon`).

My operating systems, configs, networks, tools and hardware are meant to be described here and rebuildable from this repository.

## About me

I go by `newt <newt@chaosdorf.de>` online. I'm trying to get back into systems programming, and the best way to do this is by owning my whole computing stack. That means minimizing dependency culture, being able to change every line of code in my stack, as well as being able to build everything from a trusted anchor after a catastrophic event. I also want to turn everything into a specification that serves as the source of truth: different formats can be generated from it, and it can be used to rebuild this system in any language, to simulate it, or to formally prove its soundness. The implementation should also be highly portable: you should be able to use the system from a Python script, on the command line, under UEFI, or in a browser tab.

## Ethos

See [ETHOS.md](ETHOS.md) for the philosophy behind this project, including why it doesn't accept AI contributions and why I use proprietary services like GitHub.

## Stack

I prefer to have a minimal set of tools that do the right job.

- **Bazzite, Wayland, Flatpak**: GPU/GUI-heavy desktop work and battlestations
- **OpenBSD, xenocara**: internet services, network security, air-gapped hosts, X11 & terminal-centric workflows, and virtualization hosts
- **Alpine**: container host VMs
- **OmniOS**: ZFS storage
- **OpenSSH, WireGuard**: secure tunnels
- **Zig**: systems programming
- **ZON, bencode**: data and wire formats
- **Git, Radicle**: version control
- **BitTorrent**: bulk file transfer

Furthermore, this project is:

- **Zig-maximalist**: minimal scripting. Everything should be expressed using a real systems programming language.
- **IPv6-extremist**: no legacy IP, except at the edge.
- **Peer-to-peer-evangelist**: Radicle and BitTorrent over centralized services.

If that sounds like you, you can freely fork this repository under the terms of `AGPL-3.0-or-later` and tweak it to your liking.

### Exceptions

Bazzite and Flatpak images are too large to be controlled line by line. I accept upstream-built images for GPU-heavy desktop work. It's not part of the final trust anchor and is a candidate for an untrusted host. It will be steered as much as possible using patches and configuration.

## Quickstart

```sh
git clone https://github.com/punk/punk # Radicle support planned. Note that GitHub is stuck in legacy IP.
cd punk
./bootstrap.sh build install -p ~/.local
```

`bootstrap.sh` fetches the pinned Zig version, checks it against the SHA-256 in `meta.zon` and then uses it to build the punk CLI app and install it for the user.

## Trust anchor

Not yet defined. Needs to be written to `baseline/`.

## How this project is structured

| Path                          | Contents                                                  |
|-------------------------------|-----------------------------------------------------------|
| `spec/`                       | source of truth in ZON: types, ops, effects, capabilities |
| `bindings/`, `tools/`         | Rust and Python bindings, code generators                 |
| `apps/`, `pkgs/`              | apps and libraries                                        |
| `assets/`, `media/`           | manifests for large files                                 |
| `os/`, `virt/`                | system images, virtualization                             |
| `home/`, `hosts/`             | user and per-machine configuration                        |
| `roles/`, `infra/`            | services, network and infrastructure                      |
| `identity/`                   | public and encrypted identity data                        |
| `brand/`, `design/`, `fonts/` | project branding, design system & tokens, fonts           |
| `docs/`, `site/`              | documentation, website                                    |
| `src/`                        | spec implementation, service, CLI, TUI, native client     |
| `vendor/`                     | third-party code, might be subject to different licenses  |
| `baseline/`                   | trust anchor definitions                                  |
| `LICENSE`                     | project license                                           |
| `README.md`                   | this file                                                 |
| `ETHOS.md`                    | project philosophy                                        |
| `meta.zon`                    | project metadata                                          |

## Other repositories

### Splits

None yet.

### Forks



### External

| Repository                                       | Description                                                          |
|--------------------------------------------------|----------------------------------------------------------------------|
| [punk-nerd](https://github.com/punk/punk-nerd)   | Formal verification and automated proof-checking of punk using Lean. |
| [punk-slop](https://github.com/punk/punk-slop)   | Rust-based slop rewrite of the punk project.                         |
| [punk-skid](https://github.com/punk/punk-skid)   | Pentesting harness and sandbox for security agents.                  |
| [punk-stan](https://github.com/punk/punk-stan)   | Consumer compatibility and integration testing for punk.             |
| [punk-anti](https://github.com/punk/punk-anti)   | Harness for abliterated adversarial testing of punk.                 |
| [punk-skool](https://github.com/punk/punk-skool) | Training a world model of punk using tinygrad.                       |

## License

AGPL-3.0-or-later

For more information, see [LICENSE](LICENSE).
