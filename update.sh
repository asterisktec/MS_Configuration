#!/bin/bash
#
#
# This will automatically update the WTU menus and scripts without touching email.
#
# Must be run as root or in sudo
#
if [[ $(/usr/bin/id -u) -ne 0 ]]; then
    echo "Not running with sufficient permissions, please use sudo."
    exit
fi
#
clear
#
echo "Beginning MS update process..."
echo ""
echo "Backing up any old configuration"
echo ""
#
rm -rf /opt/wellpass_old
#
mv /opt/wellpass /opt/wellpass_old ; sleep 1
#
echo "Moving main files to the /opt folder." ; sleep 1 
#
cp -r opt /
#
echo "Moving images to the home directory." ; sleep 1
#
cp -r images /home/wpadmin/
#
# Install any software dependences
echo "Checking software requirements or updates" ; sleep 1
#
apt-get install bc x11vnc chromium btop wavemon novnc python3-websockify openbox xorg gldriver-test plymouth plymouth-x11 plymouth-themes rpi-splash-screen-support rpd-plym-splash stress-ng php-cli -y
#
# Copy over the new crontab file
# but backup the old one just to be safe.
#
echo "Backing up system scheduler." ; sleep 1 
#
mv /etc/crontab /etc/crontab.bac
#
# Copy over the crontab file
#
echo "Updating the system scheduler." ; sleep 1 
#
cp -r etc/crontab /etc/crontab
#
# Linking required menu scripts
#
echo "Linking menu and other scripts." ; sleep 1 
#
# remove old links
# 
rm /usr/bin/wp-diagnostics
rm /usr/share/plymouth/debian-logo.png
rm /usr/bin/change_sitename
rm /usr/bin/change_unifi
rm /usr/bin/restart_browser
rm /usr/bin/hard_restart_browser
rm /usr/bin/reboot-on-high-load
rm /home/wpadmin/.config/openbox/autostart
rm /etc/xdg/openbox/autostart
rm /etc/motd
#
mkdir /home/wpadmin/.config/openbox/
#
ln -s /opt/wellpass/wp-diagnostics /usr/bin/
ln -s /opt/wellpass/change_sitename /usr/bin/
ln -s /opt/wellpass/change_unifi /usr/bin/
ln -s /opt/wellpass/restart_browser /usr/bin/
ln -s /opt/wellpass/config/motd /etc/
ln -s /opt/wellpass/hard_restart_browser /usr/bin/
ln -s /opt/wellpass/reboot-on-high-load /usr/bin/
ln -s /opt/wellpass/config/autostart /home/wpadmin/.config/openbox/
ln -s /opt/wellpass/config/autostart /etc/xdg/openbox/autostart
ln -s /opt/wellpass/config/header-image.png /usr/share/plymouth/debian-logo.png
#
# Setting as executable
#
echo "Setting permissions on scripts and files." ; sleep 1 
#
chmod +x /usr/bin/wp-diagnostics /usr/bin/change_sitename /usr/bin/change_unifi /usr/bin/restart_browser /usr/bin/hard_restart_browser /usr/bin/reboot-on-high-load
#
echo "wpadmin ALL=(ALL) NOPASSWD: /usr/bin/wp-diagnostics" >> /etc/sudoers
echo "wpadmin ALL=(ALL) NOPASSWD: /usr/bin/php" >> /etc/sudoers
#rm /home/wpadmin/.profile
rm /home/wpadmin/.bash_profile
#
cat /opt/wellpass/bash_profile > /home/wpadmin/.bash_profile
chmod 666 /opt/wellpass/unifi_ip
chmod 666 /opt/wellpass/first_run
#
# And lastly, make sure all permissions are set correctly
#
echo "Setting file permissions." ; sleep 1 
#
chown wpadmin:wpadmin -R /home/wpadmin/
#
echo "Restarting Scheduler" ; sleep 1
#
systemctl restart cron.service
#
echo "Updating bootloader ... please wait"
#
# This will be enabled shortly
#
sudo plymouth-set-default-theme --rebuild-initrd spinfinity
#
echo "Restoring Monitor Server name and configuration" ; sleep 1
#
cp /opt/wellpass_old/site_name /opt/wellpass/
cp /opt/wellpass_old/unifi_ip /opt/wellpass/
#
echo "Update Finished." ; sleep 3
#
sudo wp-diagnostics
