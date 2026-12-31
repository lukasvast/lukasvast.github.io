# Bootstrap

Sets up a fresh Apple silicon Mac with Homebrew. It installs the tools I use, brings everything to the latest version and prints what it installed.

## Use

```bash
cd bootstrap
./bootstrap.sh
```

1. On a brand new Mac the first run installs the Xcode command line tools, then stops. Finish the dialog and run the script again.
2. It installs Homebrew if missing, adds it to `~/.zprofile`, runs `brew update`, then `brew bundle --upgrade` on the `Brewfile`.
3. It ends with the installed version of every package.

Running it again is safe. It only installs what is missing and upgrades what is outdated, including apps that update themselves (VS Code, Claude).

## What gets installed

| Group | Packages |
|---|---|
| Apps | Rex (`rex-app`), VS Code, Claude (`claude-code`), Freelens |
| Kubernetes and infrastructure | `kubectl` (`kubernetes-cli`), `kustomize`, `fluxcd`, `tfswitch`, `trivy` |
| Everyday tools | `git`, `gh`, `jq`, `yq`, `python` |
| Containers | `container` (Apple's runtime, macOS 26 or later) |

Terraform itself is not in Homebrew core. `tfswitch` installs the version a project needs.

Start Apple's container system with `container system start`.

## Optional installs

```bash
./optional.sh
```

Asks `[y/N]` for each file in `optional/`. It needs an interactive terminal.

| Name | Contents |
|---|---|
| `docker` | `docker`, `docker-compose` and `colima`: the docker CLI with a Colima VM as engine, no Docker Desktop. Run `colima start` afterwards. |

To add one, create `optional/<name>.Brewfile`. Its first line, a comment, is the description shown in the prompt.

## Files

| File | Purpose |
|---|---|
| `bootstrap.sh` | Installs the mandatory set |
| `Brewfile` | The mandatory packages |
| `optional.sh` | Asks about each optional install |
| `optional/*.Brewfile` | One file per optional install |
| `versions.sh` | Prints installed versions for the given Brewfiles |

## Using nix instead?

Colleagues who use nix can treat the `Brewfile` as the list of what is needed. Rex is only published as a Homebrew cask, and nix-darwin can install casks through its Homebrew module.
