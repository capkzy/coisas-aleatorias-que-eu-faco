#!/usr/bin/env bash
PACOTE="mpv"
echo "instalanddo o mpv"
if command -v pacman &> /dev/null; then
    sudo pacman -S --noconfirm "$PACOTE"
elif command -v apt &> /dev/null; then
    sudo apt update && sudo apt install -y "$PACOTE"
elif command -v dnf &> /dev/null; then
    sudo dnf install -y 
elif command -v zypper &> /dev/null; then
    sudo zypper install -y "$PACOTE"
elif command -v apk &> /dev/null; then
    sudo apk add "$PACOTE"
else
    echo "Erro: Gerenciado não encontraddo não a suporte para a distro ainda"
    exit 1
fi
echo "instalação concluída!"