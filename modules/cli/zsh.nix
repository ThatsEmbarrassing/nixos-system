{ pkgs, ... }: {
  environment.shells = with pkgs; [ zsh ];

  users.users.user = {
    shell = pkgs.zsh;
  };

  programs.zsh.enable = true;
}
