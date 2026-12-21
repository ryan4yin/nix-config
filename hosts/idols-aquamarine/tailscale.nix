# Joins the tailnet shared with friends: ./README.md#friends-tailnet.
{
  myvars,
  ...
}:
let
  inherit (myvars.networking) mainGateway mainGateway6;
  directTable = 100;
  # tailscaled marks its own outbound sockets with 0x80000/0xff0000 and installs
  # `lookup main` at priority 5210; rules at 5190-5200 intercept its UDP first.
  tailscaleMark = "0x80000/0xff0000";
in
{
  # `services.tailscale` already puts the CLI in `environment.systemPackages`.

  services.tailscale = {
    enable = true;
    port = 41641;
    interfaceName = "tailscale0";
    # No-op here: the shared firewall opens 41641 in `extraInputRules` and
    # forces `allowedUDPPorts` empty.
    openFirewall = true;

    extraSetFlags = [
      # Friends' devices share this tailnet: their routes must not shadow the
      # home LAN, and its DNS settings must not replace the proxy gateway.
      "--accept-routes=false"
      "--accept-dns=false"
    ];
  };

  # networkd drops routing policy rules not defined in .network files on link
  # reconfiguration (S3 resume, carrier flap), which would wipe Tailscale's
  # 5210-5270 rules. Keep foreign rules so tailnet routing survives.
  systemd.network.config.networkConfig.ManageForeignRoutingPolicyRules = false;

  # Default egress goes through suzi (transparent proxy), which sends STUN and
  # WireGuard UDP out the proxy IP and blocks direct NAT traversal. Route
  # tailscaled's marked UDP via the main router while leaving TCP (control plane
  # and DERP fallback) on main through suzi.
  systemd.network.networks."10-lan" = {
    routes = [
      {
        Destination = "0.0.0.0/0";
        Gateway = mainGateway;
        Table = directTable;
      }
      {
        Destination = "::/0";
        Gateway = mainGateway6;
        GatewayOnLink = true;
        Table = directTable;
      }
    ];
    routingPolicyRules = [
      {
        # Keep non-default routes (LAN, link-local, containers) on main.
        Priority = 5190;
        FirewallMark = tailscaleMark;
        IPProtocol = "udp";
        Family = "both";
        Table = "main";
        SuppressPrefixLength = 0;
      }
      {
        Priority = 5200;
        FirewallMark = tailscaleMark;
        IPProtocol = "udp";
        Family = "both";
        Table = directTable;
      }
    ];
  };
}
