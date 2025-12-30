# Debootstrap ISO Utils
Simple scripts that allows you to create a minimal liveboot debian-based distro easily.

# Requirements

## Hardware minimum requirements
- Storage: 20Go
- RAM: 6Go
- CPU: x86-64 dual core processor

## Software requirements
- A Debian based distro (e.g. Ubuntu), prefer a fresh debian install
- git and nano
- sudo permission

# Getting Started

1. Edit the grub.cfg as your liking.

2. Run the `setup.sh` script:
 ```bash
 ./setup.sh
 ```
 This may take some time.
 
3. It will ask you if you want to enter in chroot into the system. Type "Y" if you want to enter. If not, type "N".
Don't worry, you can chroot into the system later by executing the `chroot.sh` script.

4. Done! Now you're able to do what you want in the chroot!

# Build the ISO

Simply run the `build.sh` script:
```bash
./build.sh
```

