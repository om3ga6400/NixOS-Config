sudo curl -o /etc/nixos/configuration.nix https://raw.githubusercontent.com/om3ga6400/NixOS-Config/main/Desktop/configuration.nix
sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos
sudo nixos-rebuild boot --upgrade --install-bootloader
reboot
