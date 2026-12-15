# Personal Ansible Settings

An Ansible playbook for automating my personal Linux development environment and shell configuration.

## Features

- Fish shell
- Fisher plugin manager
- Pure prompt
- Autopair
- Eza with file and directory icons
- Bat and Fastfetch
- Atuin shell history
- Neovim with Lazy.nvim
- Automatic configuration file deployment

## Prerequisites

Install Ansible and Git.

**Arch Linux / CachyOS:**

```bash
sudo pacman -S ansible git
```

**Debian / Ubuntu:**

```bash
sudo apt update
sudo apt install ansible git
```

## Usage

Clone the repository and navigate into it.

```bash
git clone https://github.com/sefu-alv/personal-ansible-settings
cd personal-ansible-settings
```

### Install everything

```bash
ansible-playbook -i inventory.ini playbook.yml -K
```

Enter your sudo password when prompted.

### Install individual components

**Fish:**

```bash
ansible-playbook -i inventory.ini playbook.yml --tags fish -K
```

**Neovim:**

```bash
ansible-playbook -i inventory.ini playbook.yml --tags nvim -K
```

**Atuin:**

```bash
ansible-playbook -i inventory.ini playbook.yml --tags atuin -K
```

Multiple components can also be installed together:

```bash
ansible-playbook -i inventory.ini playbook.yml --tags "fish,nvim" -K
```

## Post Installation

Set Fish as the default shell:

```bash
chsh -s /usr/bin/fish
```

Log out and log back in to apply the change.

Select a Nerd Font in your terminal settings to enable file and directory icons.

## Configuration

Configuration files are stored in the `files/` directory.

```text
files/
├── fish/
│   ├── config.fish
│   └── conf.d/
├── atuin/
│   └── config.toml
└── nvim/
    ├── init.lua
    └── lazy-lock.json
```

Modify the configuration files and rerun the playbook to apply your changes.

## Notes

- `-K` prompts for the sudo password.
- `--tags` runs specific components.
- Existing managed configuration files may be overwritten.
- Package availability may vary between Linux distributions.
