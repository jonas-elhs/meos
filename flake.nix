{
  description = "Jonas NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    preservation.url = "github:nix-community/preservation";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    wrappers = {
      url = "github:BirdeeHub/nix-wrapper-modules";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    meshell = {
      url = "github:jonas-elhs/meshell";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.wrappers.follows = "wrappers";
    };
    mevim = {
      url = "github:jonas-elhs/mevim";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.wrappers.follows = "wrappers";
    };
    metemplate = {
      url = "github:jonas-elhs/metemplate";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland = {
      url = "github:hyprwm/Hyprland";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hyprglass = {
      url = "path:/home/jonas/dev/hyprglass";
      # url = "github:hyprnux/hyprglass";
      flake = false;
    };
    hyprimate = {
      url = "github:JustinBacher/hyprimate";
      inputs.hyprland.follows = "hyprland";
    };
    hyprcapture = {
      url = "github:gfhdhytghd/HyprCapture/hyprland-master";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.hyprland.follows = "hyprland";
    };
    hypr-dynamic-cursors = {
      url = "path:/home/jonas/dev/hypr-dynamic-cursors";
      # url = "github:VirtCode/hypr-dynamic-cursors";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.hyprland.follows = "hyprland";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    apple-fonts = {
      url = "github:Lyndeno/apple-fonts.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    maple-font = {
      url = "github:subframe7536/maple-font/variable";
      flake = false;
    };
  };

  outputs = inputs: let
    inherit (inputs.nixpkgs) lib;

    importTree = path:
      lib.fileset.toList (lib.fileset.fileFilter (file: !lib.hasPrefix "_" file.name) path);

    host = "mixos";
    user = "jonas";
  in {
    nixosConfigurations.${host} = lib.nixosSystem {
      specialArgs = {
        inherit inputs;
        inherit (inputs.wrappers) wrappers;
      };
      modules = lib.flatten [
        (importTree ./hosts/${host})

        inputs.disko.nixosModules.default
        inputs.preservation.nixosModules.default
        inputs.nix-index-database.nixosModules.default
        (builtins.attrValues inputs.wrappers.nixosModules)

        {
          options = {
            preferences = {
              hostname = lib.mkOption {
                type = lib.types.str;
                default = host;
              };
              username = lib.mkOption {
                type = lib.types.str;
                default = user;
              };
            };
          };
        }
      ];
    };
  };
}
