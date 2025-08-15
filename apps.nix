{ config, lib, pkgs, modulesPath, ... }:
{
  nixpkgs.config.allowUnfree = true;  
  environment.systemPackages = with pkgs; [
  ];
}
