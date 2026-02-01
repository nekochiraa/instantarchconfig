#!/bin/bash
# Script Arch Linux pour config bspwm + sxhkd + kitty + polybar + thème sombre
# Avec yay et Zen Browser
# À lancer en tant que root ou via sudo

set -e

echo "==== Mise à jour du système ===="
sudo pacman -Syu --noconfirm

echo "==== Installation des paquets de base ===="
sudo pacman -S --noconfirm \
  base-devel git wget curl xorg xorg-xinit \
  bspwm sxhkd kitty polybar rofi picom \
  feh ttf-dejavu ttf-font-awesome noto-fonts \
  networkmanager xss-lock maim xclip brightnessctl \
  pulseaudio pulseaudio-alsa pavucontrol \
  fish neofetch

echo "==== Activation de NetworkManager ===="
sudo systemctl enable --now NetworkManager

# Installer yay si pas présent
if ! command -v yay &>/dev/null; then
  echo "==== Installation de yay ===="
  cd /tmp
  git clone https://aur.archlinux.org/yay.git
  cd yay
  makepkg -si --noconfirm
  cd ~
fi

echo "==== Installation de Zen Browser via yay ===="
yay -S --noconfirm zen-browser

echo "==== Création des dossiers de config ===="
mkdir -p ~/.config/bspwm ~/.config/sxhkd ~/.config/kitty ~/.config/polybar

echo "==== Copie des configs dans ~/.config ===="
cp -r ./bspwm/* ~/.config/bspwm/
cp -r ./sxhkd/* ~/.config/sxhkd/
cp -r ./kitty/* ~/.config/kitty/
cp -r ./polybar/* ~/.config/polybar/

echo "==== Permissions des scripts ===="
chmod +x ~/.config/bspwm/bspwmrc
chmod +x ~/.config/polybar/launch.sh
chmod +x ~/.xinitrc || true

echo "==== Création du fichier .xinitrc ===="
cat >~/.xinitrc <<'EOF'
#!/bin/bash
exec bspwm
EOF
chmod +x ~/.xinitrc

echo "==== Installation terminée ! ===="
echo "Tu peux maintenant lancer bspwm avec startx"
