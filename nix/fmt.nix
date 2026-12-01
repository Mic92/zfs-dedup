{ pkgs }:
pkgs.treefmt.withConfig {
  runtimeInputs = [
    pkgs.nixfmt-rs
    pkgs.rustfmt
  ];
  settings.formatter = {
    nixfmt = {
      command = "nixfmt";
      includes = [ "*.nix" ];
    };
    rustfmt = {
      command = "rustfmt";
      options = [
        "--config"
        "skip_children=true"
        "--edition"
        "2024"
      ];
      includes = [ "*.rs" ];
    };
  };
}
