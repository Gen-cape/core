{pkgs, ...}: let
  kanata = pkgs.kanata.overrideAttrs (oldAttrs: rec {
    pname = "kanata";
    version = "1.13.0-prerelease-2";
    src = pkgs.fetchFromGitHub {
      owner = "jtroo";
      repo = pname;
      rev = "5aa179dd4cc8b0a55f49c060bb1497b097b56863";
      hash = "sha256-vFxhAOeR1Cf35cpWGnT312VjLWZL1PJ+J1WK6g9xNn4=";
    };
    cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
      inherit src;
      hash = "sha256-/3f1hXNVq6PqzjP7BAu+488RjG5NsuPD7Cnh4BzXpAY=";
    };
    nativeBuildInputs = (oldAttrs.nativeBuildInputs or []) ++ [pkgs.pkg-config];
    buildInputs = (oldAttrs.buildInputs or []) ++ [pkgs.systemd];
    postInstall = "";
  });
in {
  # services.kanata = {
  #   enable = true;
  #   keyboards.default = {
  #     devices = [];
  #     config = "";
  #   };
  # };

  environment.systemPackages = [kanata];
  hardware.uinput.enable = true;

  # users.users.john.extraGroups = [ "input" "uinput" ];

  systemd.user.services.kanata = {
    description = "Kanata keyboard remapper";
    wantedBy = ["graphical-session.target"];
    partOf = ["graphical-session.target"];
    serviceConfig = {
      # checks ~/.config/kanata/kanata.kbd when --cfg is omitted,
      # or  %h/.config/kanata/kanata.kbd explicitly:
      ExecStart = "${kanata}/bin/kanata --cfg %h/.config/kanata/kanata.kbd --port 7070";
      Restart = "on-failure";
      RestartSec = 3;
    };
  };
}
