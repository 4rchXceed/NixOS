{
  pkgs,
  linux-wallpaperengine
}:

let
  source = pkgs.fetchgit {
    url = "https://github.com/Almamu/linux-wallpaperengine.git";
    rev = "a0ddce586e9ff12e9d31ca6b103f6036cc1b68fe";
    hash = "sha256-4m+YUvVCN3VzL4/338qW/o4k0la0IJeAUCefHRkHHJk=";
    fetchSubmodules = true;
  };
in
  linux-wallpaperengine.overrideAttrs (old: {
    src = source;
  })
