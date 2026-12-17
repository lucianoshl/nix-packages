{
  description = "Nix packages for software that is not in nixpkgs";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      # Every folder of ./pkgs is a package (pkgs/<name>/default.nix), called with callPackage
      packageNames = builtins.attrNames (
        nixpkgs.lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./pkgs)
      );
      mkPackages =
        pkgs: nixpkgs.lib.genAttrs packageNames (name: pkgs.callPackage (./pkgs + "/${name}") { });
    in
    {
      packages = forAllSystems (
        pkgs:
        nixpkgs.lib.filterAttrs (
          _: p: builtins.elem pkgs.stdenv.hostPlatform.system (p.meta.platforms or systems)
        ) (mkPackages pkgs)
      );

      # `nixpkgs.overlays = [ nix-packages.overlays.default ];` puts them in pkgs
      overlays.default = final: _prev: mkPackages final;

      formatter = forAllSystems (pkgs: pkgs.nixfmt);
    };
}
