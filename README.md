# Denix

A multi-host and mult-user NixOS only configuration based on [den](https://den.denful.dev) libs. It manages core operating system settings, alongside with per user home management embedded into operating system environment, powered by [home-manager](https://nix-community.github.io/home-manager)

## Configuration

- Host: `hp-probook-430g2`
- Desktop: [Sway WM](https://swaywm.org)  and [Noctalia Shell](https://noctalia.dev)
- Theming: [Stylix Framework](https://nix-community.github.io/stylix)
- Storage: [Disko](https://github.com/nix-community/disko)
- Secrets: [SOPS](https://getsops.io/) and [age](https://github.com/filosottile/age) wired together by [sops-nix](https://github.com/Mic92/sops-nix).

Configurations are organized as reusable aspects and namespaces  under `modules/`.

### Repository Structure

```text
.
├── devenv.lock
├── devenv.nix
├── devenv.yaml
├── flake.lock
├── flake.nix
├── LICENSE
├── modules
│   ├── apps.nix
│   ├── defaults.nix
│   ├── definition.nix
│   ├── desktop
│   │   ├── _dotfiles
│   │   │   ├── fastfetch
│   │   │   │   └── config.jsonc
│   │   │   └── noctalia
│   │   │       └── config.toml
│   │   ├── environment.nix
│   │   ├── essentials.nix
│   │   ├── fish.nix
│   │   ├── foot.nix
│   │   ├── neovim.nix
│   │   ├── noctalia.nix
│   │   ├── obsidian.nix
│   │   ├── packages.nix
│   │   ├── services.nix
│   │   ├── stylix.nix
│   │   ├── sway.nix
│   │   ├── vcs.nix
│   │   ├── vscode.nix
│   │   └── xdg.nix
│   ├── desktop.nix
│   ├── disko
│   │   └── ext4-simple.nix
│   ├── entry.nix
│   ├── extras
│   │   └── virtualisation.nix
│   ├── hosts
│   │   ├── hp-probook-430g2.json
│   │   └── hp-probook-430g2.nix
│   ├── namespaces.nix
│   ├── nixos-core.nix
│   ├── schemas
│   │   ├── host-schema.nix
│   │   └── user-schema.nix
│   ├── secrets
│   │   ├── hosts
│   │   │   └── hp-probook-430g2.yaml
│   │   └── users
│   │       └── muhammadtalha.yaml
│   └── users
│       └── muhammadtalha.nix
└── README.md
```

## Some Commands

Check the flake for errors with:

```bash
nix flake check
```

To add flake inputs, edit and add inputs in `modules/entry.nix` and then regenerate `flake.nix` with:

```bash
nix run .#write-flake
```


## License

[GPL-3.0](LICENSE)
