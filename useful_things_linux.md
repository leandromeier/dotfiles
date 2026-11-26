# How to (efficiently) do some things 

## Getting around python modules that were installed in the wrong version
(probably really should figure out how to fix but I could not)
If a module is in /usr/lib/python3.xyz, yet the current version is python3.abc, then by creating a symlink between where the module is, and where it should be, resolves the ModuleNotFoundError


## Compressing with optional encryption (using 7zip)
To compress to a zip file:
    '7z a -tzip zipname.zip <files to compress>' 

To compress and password protect 
    '7z a -tzip -p{password} zipname.zip <files to compress>'

To set a password on a compressed file
    '7za a -p{password} compressed-file.tar.7z'

To decompress
    '7z x zipname.zip'

The following decompresses as well but does not remember folder structure of the compressed content
    '7z e zipname.zip'


## Bluetooth / Connect a device using bluez
run 'bluetoothctl' to start bluez
'power on'
'pairable on'
'scan on'
'pair ...' to pair with desired device
'trust ...' to trust desired device (should eliminate the need to re-pair)
'connect ...' to conect to desired device (will not always work)
### other commands in bluez
- 'devices' to get a list of connected devices
- 'remove <MAC-address<'

### in case connecting via blueman does not work (keeps disconnecting when pairing)
in the file /etc/bluetooth/input.conf change the line `UserspaceHID=true` to `UserspaceHID=false`


## Spellcheck in (neo)vim
start: set spell
start and specify language: setlocal spell spelllang=de_20 (or another language)
end: set nospell
add good word: zg
add bad word: zw
get word suggestions: z=

## Restore USB as empty
"To restore the USB drive as an empty, usable storage device after using the Arch ISO image, the ISO 9660 filesystem signature needs to be removed by running wipefs --all /dev/disk/by-id/usb-My_flash_drive as root, before repartitioning and reformatting the USB drive." (from https://wiki.archlinux.org/title/USB_flash_installation_medium)

### To wipe, repartition and format in exfat 
(exFAT offers better interoperability and automatic access rights handling compared to ext4)
1. 'wipefs --all /dev/sd[x]'
2. 'sudo parted /dev/sd[x]'
3. (parted) 'print'
4. (parted) 'mklabel', then answer label type 'msdos'
5. (parted) 'mkpart', then answer partition type (primary) and file system type (eg exfat), as well as Start (0%) and End (100%) (the '%' are part of the commands!)
6. (parted) 'print' again to see what we created
7. (parted) 'align-check' to check partition alignment
8. Reformat: 'mkfs.exfat -L "name" /dev/sd[x]1' (or 'mkfs.ext4 /dev/sd[x]1' if you want ext4)
Note: 
    - this needs the package 'exfatprogs' 
    - the name length is rather short
    - you might need to use the -F flag to force overwrite 

If in ext4 no permission to write etc. exists afterwards, try to fix access rights by running
    'sudo chown -R USER:USER /path/to/mountpoint/'
However, most likely someone on some other device will run into access problems sooner or later.

## Install additional fonts (e.g. for LibreOffice Writer)
1. Find the font you want and download it to your computer. Make sure you extract/save it where you can easily find it. The file should be with the extension ttf or otf.
2. Open your file manager and navigate to the font file. Right-click the font and choose “Copy.” Now, go to the system font directory, typically located at “/usr/share/fonts/” or “~/.fonts/” at your home directory.
3. In the font directory, right-click and select “Paste” to copy the font file into the directory.
4. In some cases, you may need to update the font cache for the system to recognize the newly installed font. Open a terminal and enter the following command: “fc-cache -f -v“.
5. Close and reopen LibreOffice or OpenOffice to access the installed font in your office suite.

## Change file permissions
'chmod 755 -R /path/to/folder' (recursively) or just
'chmod 755 /path/to/file'
this grants read, write and execute permissions to the user, and only read and write to 'the group' and 'others', respectively.
Of course, replacing the 7 and 5's by other digits yields other results, cf. https://www.howtogeek.com/437958/how-to-use-the-chmod-command-on-linux/

## Scripts
Write a script: create a file 'filename.sh'. Its first line must consist only of '#!/bin/bash'.
To make it executable, go into bash and run 'chmod +x filename.sh'.
To execute, run '/.filename.sh'.
To execute from anywhere: put it into path, or just make up a fish alias

## curl
to copy text content under a url to a file
'curl -fLo path/to/file <url>'

## Connect to FSU (FMI) net via openconnect
'sudo openconnect -b --useragent 'AnyConnect' --user=to75teh@uni-jena.de --pid-file=/var/run/vpn.pid --timestamp --syslog vpn.sci.uni-jena.de'

## Ghostscript to reduce pdf file size
'ghostscript -sDEVICE=pdfwrite -dCompatibilityLevel=1.4 -dPDFSETTINGS=/default -dQUIET -dDetectDuplicateImage -dCompressFonts=true -r150 -o output.pdf input.pdf'

## tlp
to start: 'sudo tlp start'
to get status: tlp-stat -s'
to charge BAT0 fully once: 'sudo tlp fullcharge BAT0'
to get battery info: 'sudo tlp-stat -b'
Settings may be stored permanently (beyond current OS)
Edit the file under /etc/tlp.conf to set start and stop charge thresholds
Default: start 75, stop 80
Alternatively, in bash, run 'START_CHARGE_THRESH_BAT0=65' to start charging BAT1 at 65 percent
and analogous commands for BAT1 and stop thresholds. 
However, these might only be temporary thresholds.
See also https://linrunner.de/tlp/index.html
Even if some permanent charge thresholds are set, tlp as a package might not be installed. 

## Adjust brightness using ddcutil
Uses the command line based ddcutil application.
To start it, you might need to load the kernel module i2c-dev, do this by typing 'modprobe i2c-dev'.

### Some ddcutil commands
To get what feature 10 is:
'ddcutil capabilities | grep "Feature: 10"'

to get more info on feature 10
'ddcutil getvcp 10'

to set a value for feature 10: (here value = 70)
'ddcutil setvcp 10 70'

## manually installing packages 
### from github
1. clone the git repo
2. make sure there is a setup.py file. If not, need to find out what to do
3. run "sudo python setup.py install"
    to update: 
    run the same command (after pulling the changes)

## markdown to pdf
pandoc input.md -o output.pdf

## yay exit codes (AI summary, unofficial)
Common yay/pacman exit codes:

    0: Success
    1: Unknown error
    2: Operation not permitted
    3: Invalid argument
    4: Argument not found
    5: Invalid operation
    6: Database not found
    7: Package not found
    8: Target not found
    9: Local database mismatch
    10: Configuration error
    11: Transaction error
    12: GPG error
    13: Lock error
    14: Download error
    15: Package integrity error
    16: Free space error
    17: Package upgrade on hold or Package is on hold (need to verify)
    18: Refresh database error
    19: Unknown error (sometimes
