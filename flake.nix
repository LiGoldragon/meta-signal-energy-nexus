{
  description = "meta signal for the Energy Nexus";

  inputs.base.url = "github:LiGoldragon/build-base";

  outputs =
    { self, base }:
    base.lib.workspaceOutputs {
      cargoNix = ./Cargo.nix;
      memberChecks = { check, ... }: {
        meta-signal-energy-nexus = check "meta-signal-energy-nexus" [ "default" "datom" ];
      };
      extraChecks = { pkgs, ... }: {
        test = self.checks.${pkgs.stdenv.hostPlatform.system}.meta-signal-energy-nexus;
      };
    };
}
