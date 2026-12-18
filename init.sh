sudo curl -o /etc/nixos/configuration.nix https://raw.githubusercontent.com/om3ga6400/nixos-config/main/Desktop/configuration.nix
sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos
sudo nixos-rebuild switch --upgrade --install-bootloader
reboot
