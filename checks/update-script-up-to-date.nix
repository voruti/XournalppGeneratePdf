{
  flake,
  lib ? pkgs.lib,
  perSystem,
  pkgs,
  pname,
  ...
}:

pkgs.runCommand pname { } ''
  set -euo pipefail

  cp -r ${flake} source
  chmod -R +w source
  cd source

  cp XournalppGeneratePdf.sh XournalppGeneratePdf.sh.orig
  ${lib.meta.getExe perSystem.self.update-script}
  cmp XournalppGeneratePdf.sh.orig XournalppGeneratePdf.sh

  touch $out
''
