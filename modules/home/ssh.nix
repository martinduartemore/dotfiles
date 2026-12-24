{ pkgs, ... }:
# ~/.ssh/config is left user-managed (OrbStack/SkyPilot add order-sensitive
# includes). The Bitwarden desktop SSH agent is wired via SSH_AUTH_SOCK.
# On Linux, Bitwarden is installed via snap, which sandboxes its socket path.
{
  # Hive puts the socket for keys lent by another machine in HIVE_SSH_AUTH_SOCK;
  # it already passes through to Bitwarden, so it goes first.
  home.sessionVariables.SSH_AUTH_SOCK =
    "\${HIVE_SSH_AUTH_SOCK:-"
    + (
      if pkgs.stdenv.hostPlatform.isDarwin then
        "/Users/martin/.bitwarden-ssh-agent.sock"
      else
        "$HOME/snap/bitwarden/current/.bitwarden-ssh-agent.sock"
    )
    + "}";
}
