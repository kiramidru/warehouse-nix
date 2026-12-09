# warehouse-nix

A collection of Nix packages and derivations.

## Available Packages

| Package | Description | System |
|---------|-------------|--------|
| `blender` | [Blender](https://www.blender.org/) 3D creation suite (official prebuilt release wrapped with Wayland, X11, OpenGL, and Vulkan support) | `x86_64-linux` |
| `ytm-rs` | [ytm-rs](https://github.com/grapedjuice/ytm-rs) native YouTube Music desktop client (official prebuilt release) | `x86_64-linux` |

## Usage

### Run a package directly

```bash
nix run github:kiramidru/warehouse-nix#blender
nix run github:kiramidru/warehouse-nix#ytm-rs
```

Or locally within this repository:

```bash
nix run .#blender
nix run .#ytm-rs
```

### Build a package

```bash
nix build .#blender
```

The resulting package will be linked at `./result` with the executable under `./result/bin/blender`.

### Use in NixOS / Home Manager

Add this repository to your `flake.nix` inputs:

```nix
inputs = {
  warehouse.url = "github:kiramidru/warehouse-nix";
};
```

Then reference packages from it in your system or user configuration:

```nix
environment.systemPackages = [
  inputs.warehouse.packages.${pkgs.system}.blender
];
```

## Adding New Packages

To add a new package:
1. Create a directory under `modules/<package-name>/default.nix`.
2. Add the derivation to `packages` in `flake.nix`:
   ```nix
   <package-name> = pkgs.callPackage ./modules/<package-name> { };
   ```
