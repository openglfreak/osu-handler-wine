{
  inputs = {
    utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:nixos/nixpkgs";
  };
  outputs = { self, utils, nixpkgs }:
  (utils.lib.eachSystem [ "x86_64-linux" ] (system:
  let
    pkgsLut = {
      x86_64-linux = nixpkgs.legacyPackages.${system}.extend self.overlay;
    };
    pkgs = pkgsLut.${system};
  in {
    packages = {
      inherit (pkgs) default osu-handler-wine osu-handler-wine-static;
    };
    devShell = pkgs.osu-handler-wine;
  })) // {
    overlay = self: super:
    let
      staticOverlay = self: super: {
        waylandSupport = false;
        libayatana-appindicator = null;
        libdecorSupport = false;
        libudevSupport = false;
        ibusSupport = false;
        pipewireSupport = false;
        pulseaudioSupport = false;
      };
    in {
      osu-handler-wine-static = (self.extend staticOverlay).pkgsStatic.osu-handler-wine;
      default = self.callPackage ./osu-handler-wine.nix {};
      osu-handler-wine = self.callPackage ./osu-handler-wine.nix {};
    };
  };
}