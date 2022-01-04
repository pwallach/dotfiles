{ config, pkgs, ... }:

with pkgs;

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "pwallach";
  home.homeDirectory = "/home/pwallach";

  # Packages that should be installed to the user profile.
  home.packages = [
    pkgs.asdf-vm
    pkgs.bandwhich
    pkgs.delta
    pkgs.du-dust
    pkgs.exa
    pkgs.grex
    pkgs.procs
    pkgs.python39Packages.coverage
    pkgs.ripgrep
    pkgs.sd
    pkgs.tealdeer
    pkgs.thefuck
  ];

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "21.11";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
