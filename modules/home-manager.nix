{ settings, inputs, ... }:
{
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;

  home-manager.extraSpecialArgs = {
    inherit inputs;
  };

  home-manager.users.${settings.user} = {
    imports = [ ../home ];
  };
}
