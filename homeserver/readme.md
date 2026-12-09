# Система:  
Debian GNU/Linux 13 (trixie) x86_64  

# Before start:  

# Start:  
sudo apt-get update  
sudo apt-get upgrade  

### Настройка языка:  

### Настройка локали:  

### Настройка времени:  
ln -sf /usr/share/zoneinfo/YOUR/TIME/ZONE /etc/localtime  
sudo apt-get install systemd-timesyncd  
sudo systemctl enable --now systemd-timesyncd  
sudo timedatectl set-ntp true  
timedatectl status  
timedatectl timesync-status  

### Настройка имени хост машины:  
echo HOMESERVER > /etc/hostname  

### Настройка пароля root'a:  

### Настройка загрузчика grub:  

### Настройка networkmanager:  

### Reboot:  

### Настройка пользователя:  
adduser username_1  
usermod -aG sudo username_1  
adduser username_2  
usermod -aG sudo username_2  

### Установка и настройка основных пакетов:  
apt-get install sudo  
sudo apt-get install fail2ban 
sudo systemctl start fail2ban.service  
sudo systemctl enable fail2ban.service   
sudo apt-get install sshfs  
sudo apt-get install sshpass  
ssh-keygen  
  
sudo apt-get install git  
sudo apt-get install lazygit  
sudo apt-get install gitolite3  
sudo apt-get install vim  
sudo apt-get install zsh  
*Сменить bash на zsh в /etc/passwd*  
sudo apt-get install tmux  
sudo apt-get install xclip  
sudo apt-get install htop  
sudo apt-get install fzf  
sudo apt-get install curl  
sudo apt-get install wget  
sudo apt-get install make  

sudo apt-get install ufw  
sudo ufw enable  
*Настроить ufw*  
sudo apt-get install net-tools  
sudo apt-get install wireless-tools  
sudo apt-get install whois  
sudo apt-get install nmap  
sudo apt-get install tcpdump  
sudo apt-get install iperf  
sudo apt-get install wireguard-tools  
*Настройка wg*  

### Настройка хранилища:  
sudo mkdir -p /local/store/  
sudo chmod -R 777 /local/store/  
sudo chown -R username_1:username_1 /local/store/  

### Настройка YAY:  

### Настройка OH-MY-ZSH:  
cd  
curl -L http://install.ohmyz.sh | sh  
*Темы и плагины есть в install_my_settings.sh*  

### Настройка github:  
mkdir -p /local/store/git/  
cd /local/store/git/  
git clone https://github.com/romdegtyarev/Settings.git  

### Настройка SAMBA:  
#### Установка  
sudo apt-get install samba  
sudo apt-get install iptables  

#### Пользователи Samba  
sudo usermod -aG users username_1  
sudo smbpasswd -a username_1  

sudo usermod -aG users username_2  
sudo smbpasswd -a username_2  

sudo adduser --disabled-login --no-create-home username_3  
sudo usermod -aG users username_3  
sudo smbpasswd -a username_3  

#### Общая директория  
sudo mkdir -p /samba/private  
sudo chown root:users /samba/private  
sudo chmod 2770 /samba/private  

#### Конфигурация Samba  
sudo cp /local/store/git/Settings/common/smb.conf /etc/samba/smb.conf  

#### Запуск Samba  
sudo systemctl enable --now smbd  
sudo systemctl restart smbd  

##### SSH  
sudo ufw allow PORT/tcp  

##### Samba только из локальной сети  
sudo ufw allow in on enp2s0 from 192.168.1.0/24 to any port 445 proto tcp  
sudo ufw allow in on enp2s0 from 192.168.1.0/24 to any port 139 proto tcp  
sudo ufw allow in on enp2s0 from 192.168.1.0/24 to any port 137 proto udp  
sudo ufw allow in on enp2s0 from 192.168.1.0/24 to any port 138 proto udp  

##### Политики по умолчанию  
sudo ufw default deny incoming  
sudo ufw default allow outgoing  

##### Запуск  
sudo ufw enable  
sudo systemctl enable ufw  

##### Проверка  
testparm  
sudo ufw status verbose  
sudo ufw status numbered  

### Настройка GUI:  
sudo apt-get install fonts-font-awesome  
sudo apt-get install fonts-powerline  
sudo apt-get install powerline  

### Настройка soft'a:  
sudo apt-get install zip  
sudo apt-get install unzip  
sudo apt-get install unrar-free  
sudo apt-get install docker.io  
sudo apt-get install docker-compose  
sudo usermod -aG docker username_1  
sudo systemctl start docker.service  
sudo systemctl enable docker.service  
  
sudo apt-get install rsync  
sudo apt-get install acpi *Температура, Батарея*  
sudo apt-get install lshw  
sudo apt-get install usbutils  
sudo apt-get install nut  
sudo apt-get install upower  
sudo apt-get install minidlna  
sudo apt-get install readsb  

### Настройка пакетов для работы:  

