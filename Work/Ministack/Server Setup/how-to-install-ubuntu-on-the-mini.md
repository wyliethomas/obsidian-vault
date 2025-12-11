# Installing Ubuntu on a Mac Mini

You need to add a new Mac Mini to the server stack. The following steps are how you install Ubuntu on the server and connect it to the wifi.

## ISO

You will need a USB stick that has been flashed with the Ubuntu iso. You 
can use Balena etcher on your mac to create the drive.

Once you have that you are ready to install.



### Setting up

Its easier if your mac mini is connected to the internet. When your 
install is running it wont have access to the wifi so if you can it 
works best to have an ethernet cable plugged in so you can ensure 
a connection durring the install.

You may not have Bluetooth available durring the install. It works 
better if you can use a plain old USB keyboard and mouse.

### Installing

Insert the USB stick in any of the USB ports in the mini and reboot 
the mini while holding down the ```alt``` key.

You will be taken to a boot screen. Select the USB icon and continue.

Follow the steps using the default settings. But when you get to the 
SSL option, select to install open SSL and continue.

After the installation is done, you will need to take some extra steps to 
connect the mini to your wifi.


### Connect to wifi

```sudo apt update```

```sudo apt install network-manager```

```lshw -C network ```

``` lspci -nnk | grep iA3 net```

You should see that network manager now sees the network interface. You 
should see a broadcom interface in there.

Install the Broadcom driver

```sudo apt install bcmwl-kernel-source```

```sudo reboot```

```sudo modprobe wl```

Check to see if you can see any of the SSIDs.

```nmcli device wifi list```

You should see a list of wifi networks. If so you can set up authentication.

```
IN-USE  BSSID              SSID               MODE   CHAN  RATE        SIGNAL  BARS  SECURITY  
        18:A5:FF:74:C3:A8  MaeaFam2           Infra  5     540 Mbit/s  80      ▂▄▆_  WPA2 WPA3 
        62:38:E0:B1:45:E4  yavin4-2.4         Infra  8     540 Mbit/s  74      ▂▄▆_  WPA2      
        74:DA:88:BC:49:80  TP-Link_4980       Infra  2     195 Mbit/s  72      ▂▄▆_  WPA2      
*       62:38:E0:B1:45:E1  yavin4             Infra  36    540 Mbit/s  60      ▂▄▆_  WPA2      
        14:59:C0:95:2E:11  Commercial_55_24   Infra  9     195 Mbit/s  59      ▂▄▆_  WPA2      
        46:AE:30:DE:0B:7E  --                 Infra  5     270 Mbit/s  55      ▂▄__  WPA2      
        18:A5:FF:74:C3:A9  MaeaFam2           Infra  36    540 Mbit/s  52      ▂▄__  WPA2 WPA3 
        02:83:CC:DE:CF:37  CenturyLink0076    Infra  11    540 Mbit/s  45      ▂▄__  WPA2      
        0C:80:63:CF:56:2B  TP-Link_562C       Infra  7     195 Mbit/s  44      ▂▄__  WPA1 WPA2 
        40:AE:30:DE:0B:7F  Gunth the Grafted  Infra  48    270 Mbit/s  44      ▂▄__  WPA2      
        14:59:C0:95:2E:10  Commercial_55_5    Infra  153   405 Mbit/s  39      ▂▄__  WPA2      
        74:DA:88:BC:49:7F  TP-Link_4980_5G    Infra  149   405 Mbit/s  35      ▂▄__  WPA2      
        86:DA:88:BC:49:7F  --                 Infra  149   405 Mbit/s  35      ▂▄__  WPA2      
        7C:10:C9:CC:37:5C  GOJO               Infra  161   540 Mbit/s  35      ▂▄__  WPA2      
        0C:80:63:CF:56:2A  TP-Link_562C_5G    Infra  157   405 Mbit/s  34      ▂▄__  WPA1 WPA2 
        8E:49:62:A7:AA:A0  --                 Infra  11    65 Mbit/s   30      ▂___  WPA2      
        D8:8F:76:7B:DB:61  freeway            Infra  149   405 Mbit/s  30      ▂___  WPA2      
        14:22:DB:91:7D:07  --                 Infra  40    270 Mbit/s  24      ▂___  --        
        A0:36:BC:1B:B9:8C  JHCC_5G            Infra  161   270 Mbit/s  24      ▂___  WPA2      
        02:83:CC:DE:CF:38  CenturyLink0076    Infra  48    540 Mbit/s  22      ▂___  WPA2      
        46:AE:30:DE:0B:83  --                 Infra  48    270 Mbit/s  22      ▂___  WPA2  
```

<br>

### Set up authenication

```sudo vim /etc/netplan/50-cloud-init.yaml```

Add this to the bottom of the file

```
wifis:
  wlp2s0:
    dhcp4: true
    access-points:
      "[SSID NAME]": 
        password: "[password]"
```

Apply the change

```sudo netplan apply```

Unplug the ethernet cable and see if you get an IP address 
from the wifi router.

```ip a```


<br>

### Tailscale

Look up the tailscale docs to get the latest on installing tailscale and adding the device to 
your network.


