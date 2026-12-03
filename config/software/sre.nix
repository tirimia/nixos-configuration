{ inputs, ... }:
{
  flake.modules.homeManager.sre =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs._1password-cli
        pkgs.uv # TODO: move to an analysis module
        pkgs.protobuf
        pkgs.cue
        pkgs.jsonnet
        pkgs.gh
        pkgs.fd
        pkgs.coreutils
        pkgs.jq
        pkgs.yq
        pkgs.kubernetes-helm
        pkgs.kubectl
        pkgs.kubectx
        pkgs.kubie
        pkgs.skaffold
        pkgs.k9s
        (pkgs.google-cloud-sdk.withExtraComponents (
          with pkgs.google-cloud-sdk.components;
          [
            kpt
            gke-gcloud-auth-plugin
          ]
        ))
      ];
    };
}
