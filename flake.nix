{
  outputs =
    { self, nixpkgs }:
    {
      packages.x86_64-linux = {
        default = nixpkgs.legacyPackages.x86_64-linux.callPackage ./package.nix { };
        tapaal = nixpkgs.legacyPackages.x86_64-linux.callPackage ./package.nix { };
      };
    };
}
