{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    wget
  ];

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    liberation_ttf
  ];
}
