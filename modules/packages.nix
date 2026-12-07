{ pkgs, ... }:
{
  time.timeZone = "Europe/Paris";
  i18n.defaultLocale = "en_US.UTF-8";
  nixpkgs.config.allowUnfree = true; # discord

  environment.systemPackages = with pkgs; [
    anki
    curl
    discord
    ffmpeg
    firefox
    htop
    keepassxc
    libreoffice
    psmisc
    tree
    unzip
    yt-dlp
    zip
    zoxide
  ];
}
