#!/bin/sh

sshfs -o allow_other sharedstorage@homeserver.local:/var/sharedstorage/ ~/Homeserver
