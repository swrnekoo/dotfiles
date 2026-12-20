#!/bin/bash
set -e

echo "==> Обновление системы и установка базовых утилит..."
sudo pacman -Syu --noconfirm git stow base-devel

echo "==> Установка официальных пакетов..."
sudo pacman -S --needed --noconfirm - < ~/dotfiles/pkglist.txt

if ! command -v yay &> /dev/null; then
    echo "==> Установка AUR-помощника yay..."
    rm -rf /tmp/yay-bin
    git clone https://archlinux.org /tmp/yay-bin
    cd /tmp/yay-bin && makepkg -si --noconfirm
    cd ~/dotfiles
fi

echo "==> Установка AUR-пакетов..."
yay -S --needed --noconfirm - < ~/dotfiles/aur_pkglist.txt

echo "==> Очистка дефолтных конфигов и привязка dotfiles..."
rm -rf ~/.config/hypr ~/.config/kitty ~/.config/fastfetch ~/.config/waybar ~/.config/noctalia ~/.zshrc ~/Pictures/wallpapers/gory_les_tuman_140138_1920x1080.jpg
mkdir -p ~/.config ~/Pictures/wallpapers
cd ~/dotfiles && stow hypr kitty fastfetch waybar noctalia zsh wallpapers

echo "==> Смена оболочки на zsh..."
sudo chsh -s /bin/zsh "$USER"

echo "==> Готово! Перезагрузите ПК или запустите Hyprland командой: Hyprland"
