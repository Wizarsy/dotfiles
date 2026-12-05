#!/usr/bin/env bash

unset SKIP_SYS_ALTS
yadm alt
sudo grub-mkconfig -o /boot/grub/grub.cfg