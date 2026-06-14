{
  description = "use-mini flakes collection";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";

    dcd = {
      url = "github:use-mini/dcd";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-utils.follows = "flake-utils";
    };
    todo = {
      url = "github:use-mini/todo";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-utils.follows = "flake-utils";
    };
    goto = {
      url = "github:use-mini/goto";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-utils.follows = "flake-utils";
    };
    zoom = {
      url = "github:use-mini/zoom";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-utils.follows = "flake-utils";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      dcd,
      todo,
      goto,
      zoom,
    }:
    flake-utils.lib.eachDefaultSystem (system: {
      packages = {
        dcd = dcd.packages.${system}.dcd;
        dc = dcd.packages.${system}.dc;
        todo = todo.packages.${system}.todo;
        goto = goto.packages.${system}.goto;
        zoom = zoom.packages.${system}.zoom;
        um-zoom = zoom.packages.${system}.um-zoom;
      };
    });
}
