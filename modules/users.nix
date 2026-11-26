{ ... }: {
  users.users.user = {
    isNormalUser = true;
    description = "User";
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
  };
}
