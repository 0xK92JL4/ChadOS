{ pkgs, ... }:
{
  documentation.dev.enable = true;

  environment.systemPackages = with pkgs; [
    gcc
    gnumake
    lldb
    man-pages
    man-pages-posix
    python3
    ruby
    valgrind
  ];
}
