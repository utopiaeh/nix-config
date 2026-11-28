{
  description = "React Native project (iOS + Android)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        jdk = pkgs.zulu17;
      in
      {
        devShells.default = pkgs.mkShellNoCC {
          packages = with pkgs; [
            nodejs_22
            yarn
            watchman
            cocoapods
            jdk
          ];

          JAVA_HOME = jdk.home;
          LANG = "en_US.UTF-8";

          shellHook = ''
            export ANDROID_HOME="$HOME/Library/Android/sdk"
            export PATH="$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$PATH"
            echo "❯❯❯❯ · React Native env: Node $(node --version), JDK 17, pod $(pod --version)"
          '';
        };
      }
    );
}
