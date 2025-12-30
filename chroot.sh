#!/usr/bin/env bash

WORKDIR="$HOME/debian-live"
CHROOT="$WORKDIR/chroot"

echo "Mounting chroot filesystems..."

sudo mountpoint -q "$CHROOT/dev" || sudo mount --bind /dev "$CHROOT/dev"
sudo mountpoint -q "$CHROOT/proc" || sudo mount -t proc proc "$CHROOT/proc"
sudo mountpoint -q "$CHROOT/sys" || sudo mount --bind /sys "$CHROOT/sys"
sudo mountpoint -q "$CHROOT/dev/pts" || sudo mount --bind /dev/pts "$CHROOT/dev/pts"

cleanup() {
    echo "Unmounting chroot filesystems..."
    sudo umount -l $WORKDIR/chroot/{dev/pts,dev,proc,sys}
    echo "Done."
}

trap cleanup EXIT

echo "Entering chroot..."
sudo chroot "$CHROOT" /bin/bash
