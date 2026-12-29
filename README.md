# dotfiles

Plain checkout, symlinked into `$HOME`. Files under `home/` mirror their destination paths.

    git clone <repo> ~/Projects/dotfiles && cd ~/Projects/dotfiles
    ./install            # link, then bootstrap tools
    ./install link       # just the symlinks

Safe to re-run. Existing files are moved to `<name>.bak.<timestamp>`.

## Profiles

Detected automatically; override with `PROFILE=mac|omarchy|server`.

| Profile | Machine | Links |
|---|---|---|
| mac | macOS | everything |
| omarchy | Omarchy | no colorscheme or nvim bootstrap (Omarchy owns them), no Mac-only apps |
| server | other Linux (Sprites) | no Rex, blood, Ruby, or Mac-only apps |

Rules live in `skip()` in `install`.

## Tools

[mise](https://mise.jdx.dev) is installed on first run and manages neovim, language runtimes, and CLI tools
(`home/.config/mise/config.toml`). Ruby is in `conf.d/ruby.toml` so servers can skip it.

## Not tracked

Secrets and per-machine settings: `~/.localrc` (sourced by `.zshrc`) and `~/.config/git/local`
(included by the git config; put the signing key or a work email there).

## After installing

- Delete the old `~/.gitconfig`; git reads it alongside `~/.config/git/config`.
- Open a new shell so mise activates.
