{ pkgs, ... }:

{
  # Real copies instead of symlinks so Spotlight and the Dock handle Nix apps
  targets.darwin = {
    linkApps.enable = false;
    copyApps.enable = true;
  };

  home.packages = [ pkgs.rex-terminal ];

  # Nix pins the version
  targets.darwin.defaults."com.superlogical.rex" = {
    SUEnableAutomaticChecks = false;
    SUAutomaticallyUpdate = false;
  };

  xdg.configFile."rex/init.lua".text = ''
    rex.bind("ctrl+shift+[BracketLeft]", "client.tab.previous")
    rex.bind("ctrl+shift+[BracketRight]", "client.tab.next")
    rex.bind("ctrl+shift+[Comma]", "client.tab.move.backward")
    rex.bind("ctrl+shift+[Period]", "client.tab.move.forward")
  '';
}
