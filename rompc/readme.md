# Система:  
Arch Linux x86_64  

# Before start:  
1. Загружаемся с загрузочной флешки  

2. Создаем разделы:  
parted /dev/nvme0n1  
*Для просмотра текущих разделов можно использовать команду:*  
print  

3. Задаем partition table для диска:  
*Для UEFI с GPT:*  
mklabel gpt  
*Разделы: /boot, /:*  
mkpart ESP fat32 1MiB 1025MiB  
set 1 esp on  
mkpart root ext4 1025MiB 100%  
quit  
*Разделы /home и /local/store остаются на HDD (/dev/sda). Swap на SSD не создаём, используем zram.*  

4. Форматируем разделы:  
mkfs.fat -F 32 /dev/nvme0n1p1  
mkfs.ext4 /dev/nvme0n1p2  
*Разделы /dev/sda5 и /dev/sda6 не форматируем.*  

5. Монтируем разделы:  
mount /dev/nvme0n1p2 /mnt  
mkdir -p /mnt/boot  
mount /dev/nvme0n1p1 /mnt/boot  
mkdir -p /mnt/home  
mount /dev/sda5 /mnt/home  
mkdir -p /mnt/local/store  
mount /dev/sda6 /mnt/local/store  
*Swap через zram настраиваем после установки системы.*  

6. Устанавливаем Linux  
pacman -Syy  
pacman -S archlinux-keyring  
pacman-key --init  
pacman-key --populate archlinux  
pacman-key --refresh-key  
pacman-key --keyserver hkp://pgp.mit.edu --refresh-key  
*[Информация о серверах](https://ru.wikipedia.org/wiki/%D0%A1%D0%B5%D1%80%D0%B2%D0%B5%D1%80_%D0%BA%D1%80%D0%B8%D0%BF%D1%82%D0%BE%D0%B3%D1%80%D0%B0%D1%84%D0%B8%D1%87%D0%B5%D1%81%D0%BA%D0%B8%D1%85_%D0%BA%D0%BB%D1%8E%D1%87%D0%B5%D0%B9)*  
pacstrap -i /mnt base  
pacstrap -i /mnt linux  
pacstrap -i /mnt linux-firmware  
pacstrap -i /mnt base-devel  
genfstab -U -p /mnt >> /mnt/etc/fstab  
arch-chroot /mnt  

# Start:  
pacman -Syy  
pacman -S archlinux-keyring  
pacman-key --init  
pacman-key --populate archlinux  
pacman-key --refresh-key  
pacman-key --keyserver hkp://pgp.mit.edu --refresh-key  

### Настройка языка:  
*Редактируем файл /etc/locale.gen (расскоментировав следующие строки):*  
>en_US.UTF-8 UTF-8  
ru_RU.UTF-8 UTF-8  
  
*Запускаем сборку:*  
locale-gen  

### Настройка локали:  
echo LANG=en_US.UTF-8 > /etc/locale.conf  
export LANG=en_US.UTF-8  
  
*Редактируем файл /etc/vconsole.conf (добавив следующие строки):*  
>KEYMAP=ru  
FONT=cyr-sun16  
  

### Настройка времени:  
ln -sf /usr/share/zoneinfo/YOUR/TIME/ZONE /etc/localtime  
hwclock --systohc --utc  
pacman -S ntp  
sudo systemctl start ntpd --now  
sudo systemctl enable ntpd --now  
sudo systemctl start systemd-timesyncd  
sudo systemctl enable systemd-timesyncd  

### Настройка имени хост машины:  
echo ROMPC > /etc/hostname  

### Настройка пароля root'a:  
passwd  
  
mkinitcpio -p linux  

### Настройка загрузчика grub:  
*Для UEFI с GPT:*  
pacman -S grub efibootmgr  
grub-install --target=x86_64-efi --efi-directory=/boot --bootloader-id=GRUB  
grub-mkconfig -o /boot/grub/grub.cfg  
*Для проверки установленного загрузчика:*  
efibootmgr -v  

### Настройка networkmanager:  
pacman -S networkmanager  
systemctl start NetworkManager.service  
systemctl enable NetworkManager.service  
pacman -S network-manager-applet  

### Reboot:  

### Настройка пользователя:  
useradd -m -g users -G wheel username_1  
passwd username_1  
  
*Разрешаем пользователям состоящим в группе wheel использовать sudo (расскоментировав следующие строки):*  
>%wheel ALL=(ALL) ALL):  
  
EDITOR=vim visudo  
  
*Разрешаем pacman скачивать 32 битные библиотеки, редактируем файл /etc/pacman.conf (расскоментировав следующие строки):*  
>[multilib]  
Include = /etc/pacman.d/mirrorlist  
  

### Установка и настройка основных пакетов:  
pacman -S sudo  
pacman -S fakeroot  
pacman -S debugedit  
pacman -S make  
pacman -S go  
  
pacman -S openssh  
pacman -S sshfs  
pacman -S sshpass  
pacman -S fail2ban  
systemctl start fail2ban.service  
systemctl enable fail2ban.service  
systemctl start sshd.service  
systemctl enable sshd.service  
ssh-keygen  
  
pacman -S curl  
pacman -S wget  
pacman -S nodejs  
pacman -S npm  
pacman -S git  
pacman -S vim  
pacman -S zsh  
*Сменить bash на zsh в /etc/passwd*  
pacman -S tmux  
pacman -S xclip  
pacman -S htop  
pacman -S tree  
pacman -S lazygit  
pacman -S lazydocker  
pacman -S btop  
pacman -S bat  
  
pacman -S ufw  
sudo ufw enable  
*Настроить ufw*  
pacman -S net-tools  
pacman -S wireless_tools  
pacman -S inetutils  
pacman -S whois  
pacman -S resolvconf  
pacman -S nmap  
pacman -S tcpdump  
pacman -S tcpreplay  
pacman -S iperf  
pacman -S socat  
pacman -S openbsd-netcat  
pacman -S net-snmp  
sudo systemctl start snmpd.service  
sudo systemctl start snmptrapd.service  
sudo systemctl enable snmpd.service  
sudo systemctl enable snmptrapd.service  
pacman -S wireguard-tools  
sudo pacman -S vnstat  
sudo systemctl start vnstat  
sudo systemctl enable vnstat  
*Настройка wg*  
pacman -S openvpn  
pacman -S openconnect  
*Hiddify Установщик из [github](https://github.com/hiddify/hiddify-app)*  

### Настройка хранилища:  
mkdir -p /local/store/  
chmod -R 777 /local/store/  
chown -R username_1:username_1 /local/store/  

### Настройка YAY:  
cd /local/store/git  
git clone https://aur.archlinux.org/yay.git  
cd ./yay/  
makepkg -si  

### Настройка OH-MY-ZSH:  
cd  
curl -L http://install.ohmyz.sh | sh  
*Темы и плагины есть в install_my_settings.sh*  

### Настройка github:  
mkdir -p /local/store/git/  
cd /local/store/git/  
git clone https://github.com/romdegtyarev/Settings.git  

### Настройка SAMBA:  

### Настройка GUI:  
pacman -S i3-gaps  
pacman -S i3blocks  
pacman -S i3status  
pacman -S aur/i3lock-color  
*Папка с настройками xorg /etc/X11/xorg.conf.d/ есть в install_my_settings.sh*  
pacman -S lxappearance  
*Установка темы vimix-icon-theme vimix-gtk-themes есть в install_my_settings.sh*  
pacman -S aur/gradience  *TODO: Not exist*  
pacman -S aur/gtk-theme-config  
pacman -S patch  
pacman -S automake  
pacman -S materia-gtk-theme  
pacman -S webkit2gtk-4.1  
  
pacman -S dunst  
  
pacman -S rofi  
pacman -S dmenu  
pacman -S j4-dmenu-desktop  
pacman -S picom  
pacman -S feh  
pacman -S fzf  
  
pacman -S alsa-utils  
pacman -S alsa-plugins  
pacman -S pavucontrol  
pacman -S pamixer  
pacman -S pipewire  
pacman -S pipewire-audio  
  
pacman -S xorg-xinit  
pacman -S xorg-server  
pacman -S xorg-xset  
pacman -S xorg-xrandr  
  
pacman -S otf-font-awesome  
pacman -S woff2-font-awesome  
pacman -S awesome-terminal-fonts  
pacman -S powerline-fonts  
pacman -S aur/noto-color-emoji-fontconfig  
  
pacman -S aur/neofetch  
pacman -S sl  
pacman -S scrot  
pacman -S xxkb  
pacman -S aur/xkblayout  
pacman -S aur/xkblayout-state-git  
pacman -S aur/xautolock  
pacman -S xdotool  
  
pacman -S gnome-system-monitor  
pacman -S gnome-logs  
pacman -S pcmanfm  
pacman -S xarchiver  
pacman -S aur/roxterm  
pacman -S firefox  
pacman -S chromium  
pacman -S keepassxc  

### Настройка soft'a:  
pacman -S unrar  
pacman -S unzip  
pacman -S zip  
pacman -S extra/libzip  
pacman -S docker  
pacman -S docker-compose  
usermod -aG docker username_1  
systemctl start docker.service  
systemctl enable docker.service  
  
pacman -S ntfs-3g  
pacman -S gvfs-mtp  
pacman -S mtpfs  
pacman -S libmtp *Монтирование устройств*  
pacman -S gvfs-nfs  
pacman -S gvfs-smb  
  
pacman -S rsync  
pacman -S acpi *Температура, Батарея*  
pacman -S lshw  
pacman -S usbutils  
pacman -S nut  
pacman -S upower  
  
pacman -S blueman  
pacman -S bluez  
pacman -S bluez-utils  
  
pacman -S cups  
pacman -S cups-pk-helper  
pacman -S system-config-printer  
pacman -S avahi  
pacman -S polkit-gnome  
systemctl start cups.service  
systemctl enable cups.service  
systemctl start avahi-daemon.service  
systemctl enable avahi-daemon.service  
pacman -S aur/xerox-phaser-3020  
  
pacman -S vlc  
pacman -S spotify-launcher  
pacman -S playerctl  
pacman -S yt-dlp  
  
pacman -S pinta  
pacman -S gimp  
pacman -S aur/simplescreenrecorder  
  
pacman -S qrencode  
pacman -S jq  
pacman -S gnome-calculator  
pacman -S evince *PDF*  
pacman -S nsxiv  
pacman -S gedit  
pacman -S gparted  
pacman -S libreoffice-fresh  
  
pacman -S telegram-desktop  
pacman -S discord  
pacman -S thunderbird  
pacman -S nextcloud-talk-desktop-bin  
pacman -S aur/elph-nova  
  
*Eclipse Установщик*  
pacman -S meld  
pacman -S obsidian  
pacman -S wireshark-qt  
usermod -a -G wireshark username_1  
npm install -g @opencode/cli  
*Opencode [Установщик](https://opencode.ai/update/api/latest/desktop/opencode/opencode-desktop-linux-x86_64.AppImage)*  
npm i -g @openai/codex  
*Kimi [Установщик](https://code.kimi.com/kimi-code/desktop/download/KimiCode-linux-x86_64.AppImage)*  
curl -fsSL https://code.kimi.com/kimi-code/install.sh | bash  
*Claude Code Установщик*  
  
pacman -S gdb  
pacman -S python-flake8  
pacman -S doxygen  
pacman -S python  
pacman -S python-pylint  
pacman -S graphviz  
pacman -S aur/python-pyan3  
pacman -S aur/python-pydeps  
pacman -S man-db  
pacman -S man-pages  
pacman -S aur/debtap  

### Настройка пакетов для работы:  
pacman -S aur/memstat  
pacman -S sysstat  
pacman -S tftp-hpa  
sudo systemctl start tftpd.service  
sudo systemctl enable tftpd.service  
sudo ufw allow 69  
pacman -S nfs-utils  
  
docker pull postgres  
docker pull freeradius/freeradius-server  
docker pull lfkeitel/tacacs_plus  
docker pull python  
*Сalendar Docker*  
*GDB Web Docker*  
pacman -S scapy  
pacman -S python-scapy  
  
pacman -S minicom  
pacman -S virt-viewer  
  
*Установка необходимых сертификатов*  

### Следить за diff:  
- install_my_settings.sh  
- gitconfig  
- gtk-3.0/bookmarks  
- i3/i3blocks.conf  
