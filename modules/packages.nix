{ pkgs, ... }:
{
  time.timeZone = "Europe/Paris";
  i18n.defaultLocale = "en_US.UTF-8";
  nixpkgs.config.allowUnfree = true; # discord

  environment.systemPackages = with pkgs; [

    # Tools
    curl
    ffmpeg
    htop
    moreutils
    psmisc
    tree
    unzip
    yt-dlp
    zip
    zoxide

    # Applications
    anki
    discord
    firefox
    inkscape
    keepassxc
    libreoffice
  ];
}
