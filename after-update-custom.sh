#!/bin/sh
# Description: Custom configuration applied after updating feeds

# Modify default LAN IP to 192.168.6.1 (keeps standard DHCP pool .100 ~ .249)
sed -i 's/192.168.1.1/192.168.6.1/g' package/base-files/files/bin/config_generate
