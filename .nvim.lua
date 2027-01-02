vim.lsp.config['nix_ls'] = {
    cmd = { 'nixd' },
    filetypes = { 'nix' },
    root_markers = {
        'flake.nix',
        'flake.lock',
        '.git'
    },
    settings = {
        formatting = {
            command = "nixfmt - --indent=4"
        },
        nixd = {
            nixpkgs = {
                expr =  "import (builtins.getFlake \"/home/muhammadtalha/denix\").inputs.nixpkgs {}"
            },
            options =  {
                devenv = {
                    expr =  "(import /home/muhammadtalha/denix/.devenv/bootstrap/default.nix {\n  version = \"2.4.0\";\n  is_development_version = false;\n  require_version_match = false;\n  system = \"x86_64-linux\";\n  devenv_root = \"/home/muhammadtalha/denix\";\n  devenv_lock = \"/home/muhammadtalha/denix/devenv.lock\";\n  skip_local_src = false;\n  devenv_dotfile = \"/home/muhammadtalha/denix/.devenv\";\n  devenv_dotfile_path = ./.devenv;\n  devenv_tmpdir = \"/tmp\";\n  devenv_runtime = \"/run/user/1000/devenv-c3340e9\";\n  devenv_istesting = false;\n  devenv_direnvrc_latest_version = 2;\n  active_profiles = [\n  ];\n  cli_options = {\n  };\n  hostname = \"hp-probook-430g2\";\n  username = \"muhammadtalha\";\n  git_root = \"/home/muhammadtalha/denix\";\n  secretspec = null;\n  devenv_inputs = {\n    nixpkgs = {\n      url = \"github:cachix/devenv-nixpkgs/rolling\";\n    };\n  };\n  devenv_imports = [\n  ];\n  impure = false;\n  nixpkgs_config = {  };\n  lock_fingerprint = \"a58a30a6d467b6f1c51f449994b8c4d8003e78f82445241ff538c4e506e8a09f\";\n  devenv_state = null;\n}).project.options"
                },
                nixos = {
                    expr = "(builtins.getFlake \"/home/muhammadtalha/denix\").nixosConfigurations.hp-probook-430g2.options",
                },
                ["home-manager"] =  {
                    expr = "(builtins.getFlake \"/home/muhammadtalha/denix\").nixosConfigurations.hp-probook-430g2.options.home-manager.users.type.getSubOptions []",
                }
            }
        }
    }
}

vim.lsp.enable("nix_ls")
