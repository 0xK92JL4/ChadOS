{ pkgs, ... }:
{
  time.timeZone = "Europe/Paris";
  i18n.defaultLocale = "en_US.UTF-8";
  nixpkgs.config.allowUnfree = true; # discord

  # Tools
  environment.systemPackages = with pkgs; [
    curl
    ffmpeg
    htop
    psmisc
    tree
    unzip
    yt-dlp
    zip
    zoxide
  ];

  # Applications
  environment.systemPackages = with pkgs; [
    anki
    discord
    firefox
    inkscape
    keepassxc
    libreoffice
  ];
}
