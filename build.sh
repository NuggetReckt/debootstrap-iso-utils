#!/usr/bin/env bash

WORKDIR="$HOME/debian-live"
VERSION="0.1.0"
NAME="deblive"

echo "Setting up..."
echo "Cleaning existing files"
rm -rf $WORKDIR/iso/live/
rm -f initrd vmlinuz
mkdir -p $WORKDIR/iso/live

echo "Creating squashfs"
sudo mksquashfs \
  $WORKDIR/chroot \
  $WORKDIR/iso/live/filesystem.squashfs \
  -e boot

echo "Copying latest kernel files"
cp $WORKDIR/chroot/boot/vmlinuz-* $WORKDIR/iso/vmlinuz
cp $WORKDIR/chroot/boot/initrd.img-* $WORKDIR/iso/initrd

echo "Creating ISO..."
grub-mkrescue \
  -o "$NAME-$VERSION-amd64.iso" \
  $WORKDIR/iso \
  --compress=xz

echo "Done."
