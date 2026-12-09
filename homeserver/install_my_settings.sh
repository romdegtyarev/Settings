#!/bin/bash

# zsh
ln -s /local/store/git/Settings/common/zsh/bashrc ~/.bashrc
ln -s /local/store/git/Settings/common/zsh/zshrc ~/.zshrc
# Copy themes and plugins
cp -r /local/store/git/Settings/common/zsh/themes/* ~/.oh-my-zsh/themes/
cp -r /local/store/git/Settings/common/zsh/plugins/* ~/.oh-my-zsh/custom/plugins/

# tmux
ln -s /local/store/git/Settings/common/tmux/tmux.conf ~/.tmux.conf

# Apps
#SSH
sudo cp /local/store/git/Settings/common/ssh/sshd_config /etc/ssh/sshd_config
sudo cp /local/store/git/Settings/common/ssh/ssh_config /etc/ssh/ssh_config
# See common/ssh/help.txt
ssh-keygen -G /tmp/moduli -b 4096
sudo ssh-keygen -T /etc/ssh/moduli -f /tmp/moduli

cd /etc/ssh
sudo rm ssh_host_ecdsa_key*
sudo rm ssh_host_key*
sudo ln -s ssh_host_ecdsa_key ssh_host_ecdsa_key
sudo ln -s ssh_host_key ssh_host_key

cd /etc/ssh
sudo rm ssh_host_dsa_key*
sudo ln -s ssh_host_dsa_key ssh_host_dsa_key

cd /etc/ssh
sudo rm ssh_host_rsa_key*
sudo ssh-keygen -t rsa -b 4096 -f ssh_host_rsa_key < /dev/null

ssh-keygen -t ed25519
ssh-keygen -t rsa -b 4096
sudo ufw allow PORT

ln -s /local/store/git/Settings/common/gitconfig ~/.gitconfig
cp /local/store/git/Settings/common/gitignoreglobal ~/.gitignoreglobal
git config --global core.excludesfile ~/.gitignoreglobal
ln -s /local/store/git/Settings/common/vim/vimrc ~/.vimrc
sudo cp /local/store/git/Settings/common/smb.conf /etc/samba/smb.conf

sudo ln -s /local/store/git/Settings/homeserver/minidlna.conf /etc/minidlna.conf
ln -s /local/store/git/Settings/homeserver/scripts/start_stop.sh ~/start_stop.sh

#NUT Config
# See common/nut/help.txt

# Gitolite
sudo useradd -r -m -d /home/git -s /bin/bash git
sudo passwd git
sudo -H -u git gitolite setup -pk /tmp/rompc.pub
sudo -u git ls /home/git/repositories
#На ПК:
ssh -i ~/.ssh/id_rsa -o IdentitiesOnly=yes -p PORT git@ip info
git clone ssh://git@IP:PORT/gitolite-admin.git

# For root
sudo ln -s /local/store/git/Settings/common/zsh/bashrc /root/.bashrc
sudo ln -s /local/store/git/Settings/common/vim/vimrc /root/.vimrc
sudo ln -s /local/store/git/Settings/common/zsh/zshrc_root /root/.zshrc
sudo cp -r ~/.oh-my-zsh /root/

# For other users
cd
sudo ln -s /local/store/git/Settings/common/zsh/bashrc ./.bashrc
sudo ln -s /local/store/git/Settings/common/vim/vimrc ./.vimrc
sudo ln -s /local/store/git/Settings/common/zsh/zshrc_root ./.zshrc
#Install oh-my-zsh

