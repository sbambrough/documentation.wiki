# 96Boards Helium

## Getting Started

This document describes how to get started with the Helium 96Board community development board.

**The following information is provided in these release notes:**

1. [Using Debian](#section-1)<br/>Information on using the Debian 8.0 ("jessie") OS software on the Helium board.
2. [Updating Debian on the Helium](#section-2)<br/>Information on updating Debian 8.0 on the Helium board.
3. [Board Recovery](#section-3)<br/>Information on board recovery and/or loading bootloader software onto the Helium board
4. [Hardware notes](#section-4)
5. [Known Issues](#section-5)
6. [Building Software from Source Code](#section-6)<br/>Information on building software for the Helium board from source code
7. [Appendices](#appendix-1)<br/>Information on the partition table used on Helium and the contents of the boot partition.

## 1. Debian Linux <a name="section-1"></a>
To get started you will need a power supply, a USB ethernet adapter and a USB keyboard and mouse. 

**IMPORTANT NOTES**

- At present the HDMI display is not supported.  A future software update will introduce support for the HDMI display.
- At present the WIFI interface not supported.  A future software update will introduce support for WIFI.

### Power Supply
The Helium board requires an external power supply providing 12V at 2A. (The board will also work with 9V or 15V power supplies). It is not possible to power the board from a USB power supply because the board can use more power than is available from a standard USB power supply.  The Helium board uses a standard DC barrel jack with a 1.7mm barrel, center pin positive. An adapter cable is required to use power supplies with 2.1mm barrel jacks. 

Suggested power solutions and adapters can be found <a href="https://www.96boards.org/products/accessories/power/" target="_blank">here</a>.

<!---
### Monitor, Keyboard and Mouse
A standard monitor or TV supporting 720p resolution is required. The keyboard and mouse can be combined or separate. 
-->

### Powering up the Board
Link 1-2 causes Helium to auto-power up when power is applied. The other two links should be not fitted (open). If Link 1-2 is not installed then the back edge push button switch near the power jack is used to power on the Helium board. 

<!---
Please refer to the Hardware User Guide (Chapter 1. Settings Jumper) for more information on board link options.
-->

A few seconds after applying power the right hand green User LED0 will start flashing once per second. The next User LED1 is used as a disk indicator showing access to the on-board eMMC flash memory. <!--- The startup console messages will then appear on the connected HDMI screen. -->

<!---
### Wireless Network

** Please note wireless lan is NOT supported in current builds. **

The Helium board includes built in 2.4GHz IEEE802.11g/n WiFi networking. The board does not support the 5GHz band. To use the wireless LAN interface you will need to edit the following file. The command to do this is:
```
$ sudo vi /etc/network/interfaces.d/wlan0
```
Remove the # characters from the start of each line. Add your wireless network name into the ssid line, and network password into the psk line and save the file. 

Next reboot the Helium board:
```
$ sudo reboot
```
After the Helium board has rebooted the wireless network should be active. The yellow LED between the microUSB and the Type A USB connector on the front board edge indicates wireless network activity. 
-->

### Wired Network
You can connect to a wired network by using a USB Ethernet adapter. To use a USB ethernet adapter you will need to edit the following file. The command to do this is:
```
$ sudo vi /etc/network/interfaces.d/eth0
```
Remove the # characters from the start of each line.  Next reboot the Helium board:
```
$ sudo reboot
```
After the Helium board has rebooted the wired network should be active. 

<!---
### Bluetooth
The Helium board includes built-in Bluetooth 4.0 LE support.

To setup a Bluetooth device open the Bluetooth Manager from the Preferences menu. If a “Bluetooth Turned Off” popup appears then select “Enable Bluetooth”

Click on Search to search for devices

### Audio Device
- Select the audio device you want to use
- If you have not used this device before then Click Setup
  - Click Next (use Random PassKey unless device requires a specific PassKey)
  - Click Next (connect to audio sink)
  - After a few seconds you should see that the device has been successfully added. Click on the Close button

Now open the LXMusic player from the Sound & Video menu. Create a playlist from your music files. Supported audio formats are .mp3 and .ogg. You should now be able to play from the LXMusic player. 

### Keyboard/Mouse
- Select the keyboard device you want to use
- If you have not used this device before then Click Setup
  - Click Next (use Random PassKey unless device requires a specific PassKey)
  - Click Next (connect to Human Interface Device HID)
  - After a few seconds you should see that the device has been successfully added. Click on the Close or Cancel button

After the device has been successfully connected you should be able to use the Bluetooth keyboard/mouse. If you make the device trusted then this should operate over a reboot of the board. 
-->

### Other Useful Information

**1. Updating and Adding Software**

Before adding any software to your system you must do an update as follows:
```
$ sudo apt-get update
```
You can now add Debian packages to your system:
```
$ sudo apt-get install [package-name]
```
You can search for available packages here: 
[https://www.debian.org/distrib/packages](https://www.debian.org/distrib/packages)

Search the stable distribution for packages for the Helium.

**2. File Systems**

The following is the default file system layout for Helium running Linux:
```
/dev/mmcblk0p4    64M    15M    49M     /boot     copy of boot file system
/dev/mmcblk0p9    3.0G   1.2G   1.8G    /         main user space file system
```

**3. Logging in**

The default user name is "linaro" and the default password for user linaro is "linaro".

**4. Clock**

The Helium board does not support a battery powered RTC. System time will be obtained from the network if available. If you are not connecting to a network you will need to manually set the date and time on each power up.

**5. System and User LEDS**

Each board led has a directory in /sys/class/leds. By default the LEDs use the following triggers:

LED | Trigger
--- | -------
wifi_active | phy0tx
bt_active | hci0tx
User1 | heartbeat
User2 | mmc0 disk access
User3 | mmc1 disk access (not used)
User4 | CPU core 0 active (not used)

To change a user LED you can do the following as a root user:
```
$ su bash
# echo heartbeat > /sys/class/led/<led_dir>/trigger      make a LED flash
# cat /sys/class/led/<led_dir>/trigger                   show triggers
# echo none > /sys/class/led/<led_dir>/trigger           remove triggers    
# echo 1 > /sys/class/led/<led_dir>/brightness           turn LED on
# echo 0 > /sys/class/led/<led_dir>/brightness           turn LED off
# exit
$
```

## 2. Updating Debian on the Helium <a name="section-2"></a>

Updates to 96Boards supported operating systems will be made available from time to time at:<br/> 
[http://builds.96boards.org/snapshots/helium/linaro/debian](http://builds.96boards.org/snapshots/helium/linaro/debian)

**IMPORTANT NOTE:**<br/>The installation process will overwrite all contents of the eMMC memory. This will remove all installed software and all user files. Before updating the OS make sure that you have saved any user files or data that you want to keep onto an SD Card or USB memory stick etc.

To install updates you will need a Linux PC with fastboot support. For information on installing and setting up fastboot on your Linux PC see [Section 3: Board Recovery - Installing Fastboot on your Linux PC](#section-31) below.

Once fastboot is installed on the Linux PC proceed as follows:

Download the following files from:<br/>
[http://builds.96boards.org/snapshots/helium/linaro/debian/latest](http://builds.96boards.org/snapshots/helium/linaro/debian/latest)
  - pxa-1928-helium.dtb
  - boot.emmc.img.gz
  - helium-jessie_developer_<date>-n.emmc.img.gz

Uncompress the *.img.gz files using your operating system file manager, or with the following command for each file:
```
$ gunzip [filename].img.gz
```
Install Link 5-6 on the Helium board. This tells the bootloader to start up in fastboot mode. 

Power on the Helium board and verify communications from the Linux PC:
```
$ sudo fastboot devices
???????????????? fastboot
```
Then install the update using the downloaded files:

Note: The small files will download very quickly, the larger system file will take much longer due to its size.
```
$ sudo fastboot flash boot boot.emmc.img
$ sudo fastboot flash dtb pxa1928-helium.dtb
$ sudo fastboot flash userdata helium-jessie_developer_*.emmc.img
```
When flashing is completed power down the Helium, remove Link 5-6 and power up the Helium. You may now use the Debian operating system.

Please read the Hardware notes and the Known Issues later in this document before using the OS.

## 3. Board Recovery <a name="section-3"></a>

### Installing FastBoot on a Linux PC <a name="section-31"></a>

You will need the fastboot application installed on your Linux PC – if this is not installed use the following commands
```
$ sudo apt-get install android-tools-fastboot      On Debian/Ubuntu
$ sudo yum install android-tools                   On Fedora
```

Either create the file: /etc/udev/rules.d/51-android.rules with the following content, or append the content to the file if it already exists. You will need to have superuser privileges so use
```
$ sudo vi /etc/udev/rules.d/51-android.rules       or 
$ sudo gedit /etc/udev/rules.d/51-android.rules
```
 to create and edit the file.  Add the following to the file.  
NEEDS VERIFICATION
```
# fastboot protocol on Helium
SUBSYSTEM=="usb", ATTR{idVendor}=="18d1", ATTR{idProduct}=="d00d", MODE="0660", GROUP="dialout"
# adb protocol on Helium
SUBSYSTEM=="usb", ATTR{idVendor}=="12d1", ATTR{idProduct}=="1057", MODE="0660", GROUP="dialout"
# rndis for Helium
SUBSYSTEM=="usb", ATTR{idVendor}=="12d1", ATTR{idProduct}=="1050", MODE="0660", GROUP="dialout" 
```

### Installing a Bootloader <a name="section-32"></a>

For most users a board can be “recovered” from a software failure by reloading the operating system using the instructions provided above. However, if the primary bootloader in the eMMC flash memory has been corrupted then the bootloader will need to be re-installed. This section describes how to reinstall the primary bootloader. 

**Set Board Link options**

For flashing the bootloader (fastboot), a jumper must be installed on link 3-4 of J15 and the link 5-6 of J15 must be open (no jumper).

Name | Link | State
---- | ---- | -----
Auto Power up | Link 1-2 | open or closed
Boot Select | Link 3-4 | closed
GPIO3-1 | Link 5-6 | open

Link 1-2 causes Helium to auto-power up when power the power connector is inserted into the barrel jack.  If link 1-2 is not closed, it will be necessary to power press the power button on the long side of the board near the barrel jack to get the board to boot.  

Link 3-4 causes the Helium SoC internal ROM to start up in at a special "install bootloader" mode which will install a supplied bootloader from the microUSB OTG port into eMMC.

Connect a standard microUSB to USB connector between the Helium microUSB port and your Linux PC.

**Preparing the Flash Tool**

Clone the [flashing tool](https://projectara-git.linaro.org/marvell-flashtool.git) and change into the directory:
```
git clone ssh://git@projectara-git.linaro.org/marvell-flashtool.git
cd marvell-flashtool
```
Download the following files onto the directory:
[https://builds.96boards.org/releases/hikey/linaro/binaries/latest](https://builds.96boards.org/releases/hikey/linaro/binaries/latest)
  - uboot.bin

Move any existing u-boot-ap-module.bin, and rename uboot.bin u-boot-ap-module.bin.
```
mv u-boot-ap-module.bin u-boot-ap-module.bin.orig
mv uboot.bin u-boot-ap-module.bin
```
Now you need to build and load the wtptp kernel module:
```
cd driver
make ARCH-x86
sudo insmod wtptp.ko
cd ..
```
To flash u-boot to the Helium run:
```
sudo ./swdl_linux -D u-boot-ap-module.blf
```
When prompted to connect, power on the board by connecting the power supply to the barrel jack.  If there is no jumper on link 1-2 of J15, then you may also have to press the power button near the barrel jack to get the Helium board to start up.

The script will automatically install the bootloader.  Once this has been completed the bootloader has been installed into eMMC.<br/>Power off the Helium board by disconnecting the power supply from the barrel jack.

Next change the link configuration as follows:

1. Remove the jumper from link 3-4 so the Helium board will boot from the newly installed bootloader in eMMC.
2. Leave the USB cable connected between your Linux PC and the micro-USB port.  The Helium will automatically boot up into fastboot mode.

Now power up the Helium board again.

Check that the Helium board is detected by your Linux PC:<br/>You should see the ID of the Helium board returned
```
$ sudo fastboot devices
???????????????? fastboot
```

Your bootloader has been successfully installed and you are now ready to install the operating system into the eMMC flash memory (see [Section 2: Updating Debian on the Helium](#section-2), above). 

## 4. Hardware Notes <a name="section-4"></a>

### Schematics and Helium Board Hardware User Guide
- [Schematics](https://www.96boards.org/hikey-schematics)
- [Hardware User Guide](https://www.96boards.org/hikey-userguide)

### CPU Load <a name="section-41"></a>
The supplied Linux 3.18-based kernel supports the thermal protection framework and DVFS. This will cause the Helium CPU core frequencies to be reduced from the maximum 1.2GHz if the thermal setpoint of the SoC is reached. In an extreme case thermal shutoff will occur if DVFS has not been effective at reducing the SoC temperature to an acceptable level.

Higher performance may be obtained by using forced air (fan) cooling on the Helium board.

### HDMI Port <a name="section-42"></a>
At present the HDMI port is fixed to use 1280x720 non-interlaced at 60Hz. We expect a future software update to support EDID and setting of alternate video modes for the display. Note that the fixed settings may not work on all monitors/TVs but have been demonstrated to work on most.

### USB Ports <a name="section-43"></a>
There are multiple USB ports on the Helium board:

- One microUSB OTG port on the front edge of the board
- Two Type A USB 2.0 host ports on the front edge of the board
- One USB 2.0 host port on the high-speed expansion bus

Please read the Helium Board Hardware User Guide for more information on the following hardware restrictions:

1. The microUSB OTG port may be used (in host or slave mode) OR the Type A host ports may be used. They may not both be used simultaneously. If a cable is inserted into the OTG port then the Type A ports and the expansion bus port will be automatically disabled. 
2. For the microUSB OTG port a single Low Speed (1.5Mbit/sec), Full Speed (12Mbit/sec) or High Speed (480Mbit/sec) device is supported.
3. For the USB host ports all attached USB devices MUST be one of the following two options:
  - Low Speed (1.5Mbit/sec) and Full Speed (12Mbit/sec) devices, or
  - High Speed devices (480Mbit/sec)

If a mixture of High Speed and Low/Full speed devices are attached the devices will not operate correctly. This also applies if any hubs are attached to the ports.

The reason for this limitation is that USB 2.0 split transfers are not supported by the mobile-targeted SoC hardware USB implementation.

In order to address this limitation the USB ports are by default configured into Low/Full speed operation.

In Debian the `usb_speed utility` (use `-h` option for help) is provided in `/home/linaro/bin` to switch the USB ports between modes (see [Other Useful Information in Section 1](#section-15) above for details on this utility).
 
In the AOSP build a small application is provided (usb-speed-switch) to change between High Speed and Full Speed operation.

### UART Ports <a name="section-44"></a>
In Debian the two 96Boards expansion IO UART serial ports will appear as `/dev/ttyAMA2` and `/dev/ttyAMA3` and are configured at 9600 baud by default. Note that /dev/ttyAMA3 requires an updated build from the daily snapshots. 

Note that the LS expansion port I/O pins on the 96Boards 2mm header, including the UART signals, are at 1.8V levels. 

## 5. Known Issues <a name="section-5"></a>

The following are known software issues on the current release.

1. **Not Yet Supported**
  - SD card slot support.  Support for the SD card slot available in u-boot, but not in Linux 4.1.
  - HDMI video displays.  Console access only available via serial terminal or SSH.
  - HDMI and Expansion bus audio. At present only Bluetooth audio is supported.
2. **Unique Serial ID**<br/>Support for a unique serial id is missing in u=boot.  This causes the fastboot devices to return "????????????".
3. **Apple Bluetooth Keyboards/Mice/Trackpads do not work**<br/>This is under current investigation. 
4. **1.8V Expansion bus power rail**<br/>This is not enabled in the 15.05 release. This has been fixed in the daily Snapshot builds and will be implemented in the next release. 
5. **Need better UMS support**<br/>Need to allow for setting fs-types for better ums support.  Can't mount with usb mass storage gadget. 
6. **TFTP is broken**<br/>Ethernet gadget is detected but timeout with ERROR: The remote end did not respond in time.

**Reporting New Issues**

To report new issues with the Helium please use the <a href="https://bugs.96boards.org/" target="_blank">96Boards Bug Tracker</a>.

To view the open bugs, click <a href="https://bugs.96boards.org/buglist.cgi?bug_status=__open__&list_id=144&order=Importance&product=Helium&query_format=specific" target="_blank">here</a>.  Alternatively go to the <a href="https://bugs.96boards.org/" target="_blank">site</a>, click on the Search menu item, select Helium in the product dropdown list and click the search button.

To add a new bug, click <a href="https://bugs.96boards.org/enter_bug.cgi?product=Helium" target="_blank">here</a> and fill in the form.  Alternatively go to the site <a href="https://bugs.96boards.org/" target="_blank">site</a>, click on the New menu item, then click on Consumer Edition Boards, then click on Helium, and finally fill in the form.

## 6. Building Software from Source Code <a name="section-6"></a>

To build a kernel using a linux computer use the following instructions. These assume that you have a good level of knowledge in using Linaro tools and building Linux kernels.

The Helium kernel sources are located at: [https://github.com/96boards/linux](https://github.com/96boards/linux)

To build a kernel, make sure you have an AArch64 cross-toolchain installed on your linux computer, and configured to cross compile to ARMv8 code. For example, Linaro GCC 4.9:
```
$ wget http://releases.linaro.org/14.09/components/toolchain/binaries/gcc-linaro-aarch64-linux-gnu-4.9-2014.09_linux.tar.xz
$ mkdir ~/arm64-tc/bin
$ tar --strip-components=1 -C ~/arm64-tc/bin -xf gcc-linaro-aarch64-linux-gnu-4.9-2014.09_linux.tar.xz
$ export PATH=~/arm64-tc/bin:$PATH
```

Note: the toolchain binaries are for a 32 bit host system. On Debian/Ubuntu, you should install multiarch-support and enabled i386 architecture. On Fedora, you should install glibc.i686 package.

The following instructions can then be used to build the kernel:

Git clone the source code tree:
```
$ git clone https://github.com/96boards/linux.git
$ git checkout -b working-hikey 96boards-hikey-15.05
```

To build the kernel:
```
$ export LOCALVERSION="-linaro-hikey"

$ make distclean 
$ make ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- defconfig 
$ make ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- -j8 Image modules hi6220-hikey.dtb
```

You will need to decide whether you want your kernel to built for internal eMMC usage, or usage on an installed microSD card.


The rootfs included in each Helium release uses a different wifi driver than the one defined in the kernel.config file present in the release page.
https://builds.96boards.org/snapshots/hikey/linaro/debian/latest

By default, Helium includes the TI R8.5 wl18 driver (some information below)
http://processors.wiki.ti.com/index.php/WL18xx_System_Build_Scripts

In order to compile and install this driver you will have to do the following:

```
$ git clone https://github.com/96boards/linux linux.git
$ cd linux.git
$ git clone https://github.com/96boards/wilink8-wlan_build-utilites.git build_utilities.git
$ git clone -b hikey https://github.com/96boards/wilink8-wlan_wl18xx.git build_utilities.git/src/driver
$ git clone -b R8.5  https://github.com/96boards/wilink8-wlan_wl18xx_fw.git build_utilities.git/src/fw_download
$ git clone -b hikey https://github.com/96boards/wilink8-wlan_backports.git build_utilities.git/src/backports
$ patch -p1 < build_utilities.git/patches/hikey_patches/0001-defconfig-hikey-discard-CFG80211-and-MAC80211.patch
```

Then compile the kernel as usual. 
Before building the kernel drivers, create a file build_utilities.git/setup-env using the build_utilities.git/setup-env.sample as reference.

Please ignore any warnings/errors reported during the following steps

```
$ cd linux.git
$ make ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- -j8 modules INSTALL_MOD_PATH=./build_utilities.git/fs modules_install
$ cd build_utilities.git
$ ./build_wl18xx.sh modules
$ ./build_wl18xx.sh firmware
```

Now, all the kernel drivers and kernel firmwares have been installed in build_utilities.git/fs/lib.

Make sure to remove the following file: lib/firmware/ti-connectivity/wl18xx-conf.bin to avoid the possibility of a format mismatch (the new firmware wl18xx-fw-4.bin uses its internal conf data)

You could now chown root:root the directory, compress it and decompress it in your final target (or an intermediate rootfs if you are generating an image)

```
$ cd build_utilities.git/fs/lib
$ rm firmware/ti-connectivity/wl18xx-conf.bin
$ sudo chown -R root:root *
$ sudo tar jcvf fw-modules.tar.bz2 * 
```

To include the drivers compiled above in a jessie image you would:

a) install simg2img and make_ext4fs both from Linaro's modified package 'android-tools-fsutils' 

```
$ wget http://repo.linaro.org/ubuntu/linaro-overlay/pool/main/a/android-tools/android-tools-fsutils_4.2.2+git20130218-3ubuntu41+linaro1_amd64.deb
$ sudo dpkg -i --force-all android-tools-fsutils_*.deb
```

b) then do the following 

```
$ gzip -d -c hikey_jessie_developer.img.gz > /tmp/jessie.img
$ simg2img /tmp/jessie.img /tmp/raw.img
$ mkdir /tmp/mnt
$ sudo mount /tmp/raw.img /tmp/mnt
$ cd /tmp/mnt/lib/
$ sudo tar xvf fw-modules.tar.bz2
$ cd /tmp/
$ sudo make_ext4fs -o -L rootfs -l 1500M -s jessie.updated.img mnt/ 
$ sudo umount mnt/
```

Notice that by rebuilding the image file you could also transfer your public ssh keys or private files - like wifi credentials - to the target before booting it.

At this point you would have an image with the required drivers.

### Install onto eMMC

To build the boot image for eMMC:

**Method 1 - Build from scratch**

Create a dummy ramdisk for the ramdisk image:
```
$ touch initrd ; echo initrd | cpio -ov > initrd.img
```

Create the boot image:
```
$ echo "console=tty0 console=ttyAMA0,115200n8 root=/dev/disk/by-partlabel/system rootwait rw" > cmdline
$ mkdir boot-fat
$ dd if=/dev/zero of=boot-fat.emmc.img bs=512 count=131072
$ sudo mkfs.fat -n "BOOT IMG" boot-fat.emmc.img
$ sudo mount -o loop,rw,sync boot-fat.emmc.img boot-fat
$ sudo cp -a arch/arm64/boot/Image boot-fat/Image
$ sudo cp arch/arm64/boot/dts/hi6220-hikey.dtb boot-fat/lcb.dtb
$ sudo cp initrd.img boot-fat/ramdisk.img
$ sudo cp cmdline boot-fat/cmdline
$ sudo umount boot-fat
$ rm -rf boot-fat
```

After the above, you can flash the boot-fat.emmc.img to eMMC with the command:
```
$ sudo fastboot flash boot boot-fat.emmc.img
$ sudo fastboot reboot
```

**Method 2 - Use an existing boot-fat.emmc.img**
```
$ mkdir tmp
$ sudo mount boot-fat.emmc.img tmp
$ sudo cp YOUR-KERNEL-BUILD/arch/arm64/boot/Image tmp/Image
$ sudo cp YOUR-KERNEL-BUILD/arch/arm64/boot/dts/hi6220-hikey.dtb tmp/lcb.dtb
$ sudo umount tmp
$ rm -rf tmp
```

After the above, you can flash the boot-fat.emmc.img to eMMC with the command:
```
$ sudo fastboot flash boot boot-fat.emmc.img
$ sudo fastboot reboot
```

Note: if you make ANY of your own changes to the tagged tree your built kernel will be named 3.18.0-linaro-hikey+ (use `uname -a` to see the kernel name). This means that the installed kernel modules in /lib/modules will not work correctly unless you install a new set of kernel modules in /lib/modules from your kernel build.

### Install onto the SD card

1. Use the kernel Image and hi6220-hikey.dtb as explained above.
2. Prepare your SD card. See [Section 3: Using an SD Card]() for more information. There will be two partitions on it: `boot` and `rootfs`
3. Insert your SD card into your Linux PC and copy your newly built kernel and device tree blob onto the SD card boot partition - use your own SD card /dev device in place of /dev/sda1:
```
$ sudo cp arch/arm64/boot/Image /dev/sda1/boot/Image
$ sudo cp arch/arm64/boot/dts/hi6220-hikey.dtb /dev/sda1/boot/lcb.dtb
```

Note: File names must not be changed - Refer to [Appendix 1](appendix-1) to see the 4 files that are expected to be in the boot partition. If any of these are missing from the SD card boot partition, Helium will fall back to the eMMC boot partition and boot from eMMC.

Plug your SD card to Helium board.

**Source for jessie rootfs build**

We pull all the packages from Debian official repository. The only change is the uim package. Sources are available in github at [https://github.com/96boards](https://github.com/96boards)

### AOSP Build

AOSP sources are hosted in these repositories:

- [https://github.com/96boards/android_hardware_ti_wpan](https://github.com/96boards/android_hardware_ti_wpan)
- [https://github.com/96boards/android_external_wpa_supplicant_8](https://github.com/96boards/android_external_wpa_supplicant_8)
- [https://github.com/96boards/android_device_linaro_hikey](https://github.com/96boards/android_device_linaro_hikey)
- [https://github.com/96boards/android_manifest](https://github.com/96boards/android_manifest)

**Build setup**
Please setup the host machine by following the instructions here: [http://source.android.com/source/initializing.html](http://source.android.com/source/initializing.html)

NOTE: The build tries to mount a loop device as fat partition to create the boot-fat.img filesystem image. Please make sure your user is allowed to run those commands in sudo without password by running "visudo" and appending the following lines (replacing "`<USER>`" with your username):
```
<USER> ALL= NOPASSWD: /bin/mount
<USER> ALL= NOPASSWD: /bin/umount
<USER> ALL= NOPASSWD: /sbin/mkfs.fat
<USER> ALL= NOPASSWD: /bin/cp
```

Here are the instructions on how to download the code:
```
$ mkdir android/
$ cd android/
```

Download and extract the Mali vendor binaries in the above directory:
http://builds.96boards.org/snapshots/hikey/linaro/binaries/20150607/vendor.tar.bz2
```
$ repo init -u https://android.googlesource.com/platform/manifest -b android-5.1.1_r1 -g "default,-device,hikey"
$ cd .repo/
$ git clone https://github.com/96boards/android_manifest -b android-5.0 local_manifests
$ cd -
$ repo sync -j8
$ source build/envsetup.sh
$ lunch hikey-userdebug
$ make droidcore -j8
$ cd out/target/product/hikey
```

Install the built files following the instructions on loading the AOSP build in [Section 2](#section-2) above. 

### Appendix 1: Partition Information <a name="appendix-1"></a>

Table 1 describes the partition layout on the Helium eMMC.

Name | Partition | Offset | Size
---- | --------- | ------ | ----
fastboot1 | -- | 0x0000_0000 | 0x0004_0000 (256KB)
ptable | -- | 0x0000_0000 | 0x0010_0000 (1MB)
DTIM | 1 | 0x0020_0000 | 0x0020_0000 (1MB)
bootloader | 2 | 0x00F0_0000 | 0x0010_0000 (1MB)
boot | 3 | 0x0100_0000 | 0x0F00_0000 (1MB)
root | 4 | 0x1000_0000 | 0x1E00_0000 (8MB)

Table 1: Helium Partitions

Note that for the Debian build the system and userdata partitions are merged to create a single system (root file system) partition. 

Table 2 describes the binaries located in the boot partition.

File Name | Description | Supported Max. Size
--------- | ----------- | -------------------
Image | Kernel Image<sup>1</sup> | 16MB
ramdisk.img | Ramdisk Image | 8MB
lcb.dtb | Device Tree Binary<sup>2</sup> |512KB
cmdline | Command line text file | 512B

Table 2: boot partition files

Note<sup>1</sup>: Kernel build image: `arch/arm64/boot/image`<br/>Note<sup>2</sup>: DTB: `arch/arm64/boot/dts/hi6220-hikey.dtb`