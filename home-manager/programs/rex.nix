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

    "Workspace.appearance" = "dark";
    "Workspace.darkThemeID" = "merino-dark";
    "Workspace.lightThemeID" = "merino-light";
    "Workspace.animationStyle" = "natural";
    "Workspace.paneDensity" = "comfortable";
    "Workspace.activityGrouping" = "priority";
    "Workspace.prefersGeneratedTitles" = true;
    "Workspace.sidebarCollapsed" = false;
    "Workspace.sidebarPosition" = "left";
    "Workspace.sidebarTextPointSize" = 13.0;
    "Workspace.tabBarEdge" = "bottom";
    "Workspace.tabStyle" = "vertical";
    "Workspace.tabIconCount" = 3;
    "Workspace.tabIconTintMode" = "off";
    "Workspace.terminalFontPointSize" = 16.0;
    "Workspace.terminalOptionKeyBehavior" = "automatic";
  };

  xdg.configFile."rex/init.lua".text = ''
    rex.bind("shift+cmd+r", "client.tab.rename")
  '';
}
