{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Version control
    gh

    # General utilities
    # Nix curl trusts the nixpkgs CA bundle, which drops CAs Mozilla distrusts; /usr/bin/curl does not
    curl
    tree
    unzip
    watch
    wget
    wrk

    # Secrets management
    sops

    # macOS utilities
    nightlight

    # Go runtime
    go

    # Python tooling
    uv

    # Kubernetes
    minikube
    kubectl

    # Public https tunnel to a local port (cloudflared tunnel --url http://localhost:8080)
    cloudflared

    # Task runner
    just
    just-lsp

  ];
}
