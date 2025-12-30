#!/usr/bin/env bash

WORKDIR="$HOME/debian-live"
PACKAGES_LIST=(
    debootstrap
    squashfs-tools
    xorriso
    grub-pc-bin
    grub-efi-amd64-bin
    mtools
    dosfstools
    rsync
    curl
    wget
)

echo "Setting up minimal debian base system..."

echo "Installing necessary packages"
sudo apt update
sudo apt install -y ${PACKAGES_LIST[@]}

echo "Creating workspace tree"
mkdir -p $WORKDIR
mkdir $WORKDIR{chroot,iso}
mkdir -p $WORKDIR/iso/boot/grub

echo "Copying GRUB config"
cp grub.cfg $WORKDIR/iso/boot/grub/

echo "Creating debian bootstrap"
sudo debootstrap \
    --arch=amd64 \
    --variant=minbase \
    stable \
    $WORKDIR/chroot \
    http://deb.debian.org/debian

echo
read -r -p "Do you want to enter the chroot environment now? [Y/N]: " ANSWER

case "${ANSWER,,}" in
    y|yes)
        echo "Entering chroot setup..."
        ./chroot.sh
        ;;
    n|no)
        echo "Done."
        ;;
    *)
        echo "Invalid answer. Run the setup_chroot.sh script if you want to enter the chroot."
        echo "Done."
        ;;
esac

