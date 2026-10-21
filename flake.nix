{
  description = "Nix Collection of Programs";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      perSystem =
        { pkgs, ... }:
        let
          blender = pkgs.callPackage ./modules/blender { };
        in
        {
          packages = {
            default = blender;
            blender = blender;
          };

          apps = {
            default = {
              type = "app";
              program = "${blender}/bin/blender";
              meta.description = "3D creation suite";
            };
            blender = {
              type = "app";
              program = "${blender}/bin/blender";
              meta.description = "3D creation suite";
            };
          };
        };
    };
}
