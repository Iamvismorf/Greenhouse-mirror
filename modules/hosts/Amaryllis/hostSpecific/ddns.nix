{
  modules.hosts.Amaryllis = {
    pkgs,
    config,
    lib,
    ...
  }: {
    services.ddclient = {
      enable = true;
      verbose = true;
      protocol = "dyndns2";
      ssl = true;
      usev6 = "ifv6, ifv6=eno1";
      server = "www.dnshome.de";
      username = "amaryllis.dnshome.eu";
      passwordFile = config.sops.secrets."ddns/password".path;
      domains = [
        "amaryllis.dnshome.eu"
      ];
    };

    systemd.services.ddclient = {
      preStart = ''
        ${pkgs.coreutils}/bin/sleep 10
      '';
    };

    systemd.timers.ddclient = {
      description = "Run ddclient";
      wantedBy = ["timers.target"];
      timerConfig = lib.mkForce {
        OnCalendar = "*-*-* 00:00:00";
        Persistent = true;
      };
    };
  };
}
