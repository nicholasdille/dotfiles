if ! mount | grep -q " /home/${USER}/hidrive "; then
    echo "### Mounting HiDrive"
    sshfs -o IdentityFile=~/.ssh/id_rsa3072_hidrive,reconnect,ServerAliveInterval=15,ServerAliveCountMax=3 ndille@sftp.hidrive.strato.com:/ ~/hidrive
fi
