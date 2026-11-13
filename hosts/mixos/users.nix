{config, ...}: {
  users.users.${config.preferences.username} = {
    isNormalUser = true;
    extraGroups = ["wheel" "input" "nordvpn"];
    initialPassword = config.preferences.username;
  };
}
