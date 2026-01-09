# eipeek

Command-line utilities for working with Ethereum Improvement Proposals (EIPs).

## Installation

```bash
git clone git@github.com:lambdaclass/eipeek.git
cd eipeek
./install.sh
source ~/.zshrc  # or ~/.bashrc
```

## Commands

| Command | Description |
|---------|-------------|
| `eip <number>` | Open EIP page in browser |
| `eipraw <number>` | Print raw EIP markdown |
| `eipeek <number...>` | Show title for one or more EIPs |
| `eipread <number>` | Read EIP in vim with syntax highlighting |

## Examples

```bash
# Open EIP-20 in browser
eip 20

# Get raw markdown for EIP-721
eipraw 721

# Peek at multiple EIPs
eipeek 20 721 1155

# Read EIP-4337 in vim
eipread 4337
```

## Help

Run any command with `-h` for help:

```bash
eip -h
eipeek -h
```
