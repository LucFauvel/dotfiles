sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

cd ~

ln -s ~/git/dotfiles/tmux ~/.config/tmux
echo "source ~/git/dotfiles/.zshrc" >> ~/.zshrc
ln -s ~/git/dotfiles/nvim ~/.config/nvim
ln -s ~/git/dotfiles/ghostty/config ~/.config/ghostty/config

# Linux-only (Arch + Hyprland desktop). Skipped on macOS.
if [ "$(uname -s)" = "Linux" ]; then
  git clone --depth=1 https://github.com/adi1090x/rofi.git ~/git/rofi
  cd ~/git/rofi
  chmod +x setup.sh
  ./setup.sh
  cd ~

  ln -s ~/git/dotfiles/hypr/hyprland.lua ~/.config/hypr/hyprland.lua

  # Screen + Razer lighting off when idle (needs the hypridle package)
  ln -s ~/git/dotfiles/hypr/hypridle.conf ~/.config/hypr/hypridle.conf
  mkdir -p ~/.local/bin
  ln -s ~/git/dotfiles/bin/razer-leds ~/.local/bin/razer-leds
  sudo install -m644 ~/git/dotfiles/hypr/70-razer-leds.rules /etc/udev/rules.d/
  sudo udevadm control --reload
  sudo udevadm trigger --action=add --subsystem-match=hidraw

  mkdir -p ~/.config/dunst
  ln -s ~/git/dotfiles/dunst/dunstrc ~/.config/dunst/dunstrc

  mkdir -p ~/.config/waybar
  ln -s ~/git/dotfiles/waybar/config ~/.config/waybar/config
  ln -s ~/git/dotfiles/waybar/style.css ~/.config/waybar/style.css
  ln -s ~/git/dotfiles/waybar/scripts ~/.config/waybar/scripts
fi
