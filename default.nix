{ pkgs ? import <nixpkgs> args, ... }@args:

(pkgs.extend (final: prev: {
  vulp = final.callPackage ./pkgs { };
})).vulp
