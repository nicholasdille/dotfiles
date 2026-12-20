# dotfiles

This repository contains my dotfiles. Please mind that my dotfiles are strongly opinionated.

## Installation

The following commands create a checkout in your home directory. For this, a detached head is used with the `.git` directory stored in `~/.cfg`.

```bash
git clone --bare https://github.com/nicholasdille/dotfiles $HOME/.cfg
alias config='/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME'
config config --local status.showUntrackedFiles no
rm ~/.bash_logout ~/.bashrc ~/.profile
config checkout
```

## Windows Subsystem for Linux (WSL)

To create a new distribution, download a root filesystem, e.g. [Ubuntu Hirsute](https://cloud-images.ubuntu.com/hirsute/current/), then import it using `wsl.exe --import my_name c:\wsl\ubuntu ~\Downloads\hirsute-server-cloudimg-amd64-wsl.rootfs.tar.gz`. Afterwards set a username as documented [here](https://docs.microsoft.com/en-us/windows/wsl/wsl-config#user).

For pretty prompts (based on powerline) you need to install a proper terminal emulator and fonts. I recommend the [Windows Terminal](https://github.com/microsoft/terminal/releases) with [Cascadia Code](https://github.com/microsoft/cascadia-code).

## Linux native

### git

```shell
sudo add-apt-repository ppa:git-core/ppa
sudo apt update
sudo apt install git
```

### Visual Studio Code

Follow the [official documentation](https://code.visualstudio.com/docs/setup/linux#_debian-and-ubuntu-based-distributions)

```shell
curl https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > microsoft.gpg
sudo install -o root -g root -m 644 microsoft.gpg /usr/share/keyrings/
sudo sh -c 'echo "deb [arch=amd64 signed-by=/usr/share/keyrings/microsoft.gpg] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list'
sudo apt install apt-transport-https
sudo apt update
sudo apt install code
```

### KeePassXC

```shell
sudo add-apt-repository ppa:phoerious/keepassxc
sudo apt update
sudo apt install keepassxc
```

### Brave

Follow the [official documentation](https://brave.com/linux/#debian-ubuntu-mint)

```shell
sudo curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg
sudo curl -fsSLo /etc/apt/sources.list.d/brave-browser-release.sources https://brave-browser-apt-release.s3.brave.com/brave-browser.sources
sudo apt update
sudo apt install brave-browser
```

### Cryptomator

```shell
sudo add-apt-repository ppa:sebastian-stenzel/cryptomator
sudo apt update
sudo apt install cryptomator
```

### Hibernate

1. Disable Secure Boot
1. Swap partition with minimum size of RAM
1. Encrypted swap is highly recommended
1. If you are using LUKS and LVM but your swap partition is too small:

    ```shell
    lvresize -L -50GB --resizefs /dev/mapper/vgzorin-root
    lvresize -L +50GB /dev/mapper/vgzorin-swap_1
    mkswap /dev/mapper/vgzorin-swap_1
    ```

1. Modify `/etc/default/grub` so that `GRUB_CMDLINE_LINUX_DEFAULT="quiet splash resume=/dev/mapper/vgzorin-swap_1"`
1. Create `/etc/initramfs-tools/conf.d/resume` with content: `RESUME=/dev/mapper/vgzorin-swap_1`
1. Test hibernation as superuser: `sudo systemctl hibernate`
1. Create a policy in `/etc/polkit-1/rules.d/hibernate.rules` to allow hibernate by users:

    ```plaintext
    polkit.addRule(function(action, subject) {
        if (action.id == "org.freedesktop.login1.hibernate" ||
            action.id == "org.freedesktop.login1.hibernate-multiple-sessions" ||
            action.id == "org.freedesktop.upower.hibernate" ||
            action.id == "org.freedesktop.login1.handle-hibernate-key" ||
            action.id == "org.freedesktop.login1.hibernate-ignore-inhibit") {
            return polkit.Result.YES;
        }
    });
    ```

1. Test hibernation as user: `systemctl hibernate`
1. Install [Hibernate Status Button](https://extensions.gnome.org/extension/755/hibernate-status-button/)
