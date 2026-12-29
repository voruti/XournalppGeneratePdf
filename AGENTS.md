# Agent Instructions for XournalppGeneratePdf

Small flake packaging a bash script that (re-)generates PDFs from xournalpp files, plus a generated standalone .sh and a hand-maintained Windows .cmd launcher. Blueprint (github:numtide/blueprint) derives the flake outputs from the folder structure - `flake.nix` itself is just `inputs.blueprint { inherit inputs; }`.

## Blueprint output mapping

- top-level `package.nix` -> `packages.<system>.default` (NOT `.package`); top-level `devshell.nix` -> `devShells.<system>.default`; `formatter.nix` -> `.formatter`; `packages/<name>.nix` -> `.<name>` (+ auto `checks.<system>.pkgs-<name>`)

## Generated XournalppGeneratePdf.sh

- root `XournalppGeneratePdf.sh` is generated from the default package's exe - after editing `package.nix`, run `nix run .#update-script` (writes to the CWD) and commit the result
- the update-script's sed is line-number based on writeShellApplication's wrapper prologue (line 1 shebang, line 6 `export PATH`) - if a nixpkgs update changes the wrapper, the `update-script-up-to-date` check fails; fix = regenerate + commit
- `XournalppGeneratePdf.cmd` is hand-maintained (Windows launcher calling the .sh via `%GIT_BASH%`)

## Workflow

- `nix fmt` after changes; the package build shellchecks the embedded script text (SC warnings fail the build)
- `nix flake check` is cheap; CI (`.github/workflows/check.yml`) runs exactly that on push
- `git add` new untracked files before `nix build .#...`/`nix flake check` - the local flake enumerates tracked paths but reads working-tree content
