{
  description = "A collection of flake templates as starting points for your awesome projects";

  outputs = { self, nixpkgs, ... }@inputs: {
    templates = {
      cpp-starter-kit = {
        path = ./templates/cpp-starter-kit;
        description = "A nix based c++ development project skeleton with CMake";
      };

      rust-starter-kit = {
        path = ./templates/rust-starter-kit;
        description = "A nix based c++ development project skeleton with CMake";
      };

      nixos-config = {
        path = ./templates/nixos-config;
        description = "Template for creating a repo that hosts your NixOS configurations";
      };

      pybind11-starter-kit = {
        path = ./templates/pybind11-starter-kit;
        description = ''
          Template for creating initial skeleton for a pybind11 project
        '';
      };

      python-project = {
        path = ./templates/python-project;
        description = ''
          Minimal starting project for nix-based python project development
        '';
      };
    };
  };
}
