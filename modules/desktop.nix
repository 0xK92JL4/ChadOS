{ pkgs, ... }:
{
  services.xserver = {
    enable = true;
    windowManager.dwm.enable = true;
    displayManager.startx.enable = true;
  };

  fonts.packages = with pkgs; [
    nerd-fonts.hack
    noto-fonts-color-emoji
  ];

  environment.systemPackages = with pkgs; [
    dmenu
    dunst
    libnotify
    numlockx
    setxkbmap
    st
    svkbd
    unclutter
    xbindkeys
    xclip
    xrandr
    xrdb
    xset
    xsetroot
    xwallpaper
  ];
}
