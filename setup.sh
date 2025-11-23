#!/bin/bash
# Utilities
alias pause='echo -n "Press any key to continue > " && read -n1 && echo'
# Package and app installation
# 1. Set up brew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# 2. Set up pikaur
sudo pacman -Sy --needed base-devel git
git clone https://aur.archlinux.org/pikaur.git
cd pikaur && makepkg -fsri && cd
# 3. Arch packages
sudo pacman -Sy --noconfirm fish firefox pyenv uv nvm pnpm helix krita xournalpp syncthing vlc podman podman-compose podman-desktop steam bitwarden gnupg obs-studio kdenlive qbittorrent
# 4. AUR packages
sudo pikaur -Sy oh-my-post-bin vscodium-bin helium-browser-bin anytype-bin osu-lazer-bin tabby-bin ente-desktop-bin logseq-desktop-bin localsend-bin 

# Setup working env for campusmvp
# 1. Create and set SSH key
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519 -N "" -C david@deivi.ch
cat ~/.ssh/id_ed25519.pub && echo -e "\nPlease add this key to Gitlab/Github:\nhttps://gitlab.com/-/user_settings/ssh_keys\nhttps://github.com/settings/ssh/new"
pause

# 2. Configure Git
git config --global user.name "David Charte"
git config --global user.email "david@deivi.ch"
git config --global commit.gpgsign true
git config --global tag.gpgSign true
git config --global gpg.format ssh
git config --global user.signingkey $HOME/.ssh/id_ed25519.pub
