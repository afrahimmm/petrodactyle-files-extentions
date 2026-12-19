# Pterodactyl Blueprint Extensions Installer

An interactive command-line installer for managing and installing Blueprint extensions on Pterodactyl Panel.

## Features

- Interactive terminal interface
- Install multiple extensions at once
- Select or deselect individual extensions
- Select all available extensions
- Deselect all selected extensions
- Refresh the available extension list
- Automatic extension downloads
- Automated installation through Blueprint CLI
- Progress indicators during installation

## Installation

Run the following command on your Pterodactyl Panel server:

```bash
bash <(curl -sSL https://raw.githubusercontent.com/afrahimmm/petrodactyle-files-extentions/refs/heads/main/installer.sh)
```

No manual downloading or directory creation is required.

## Usage

After executing the command, the interactive installer will open.

| Command | Description |
|---|---|
| `1, 2, 3...` | Select or deselect an extension |
| `a` | Select all extensions |
| `n` | Deselect all extensions |
| `r` | Refresh the extension list |
| `i` | Install selected extensions |
| `q` | Exit the installer |

## Requirements

- Linux-based server
- Pterodactyl Panel
- Blueprint Framework installed
- `curl`
- Root or sufficient filesystem permissions

## Installation Directory

The installer is designed for the default Pterodactyl Panel directory:

```bash
/var/www/pterodactyl
```

## Important Notes

- Ensure Blueprint Framework is properly installed before using the installer.
- Back up your panel before installing extensions.
- Check extension compatibility before installation.
- Installing incompatible extensions may affect panel functionality.
- Use extensions from trusted sources.

## Repository

GitHub: https://github.com/afrahimmm/petrodactyle-files-extentions

## Credits

Developed by **rdxhere.exe**.

