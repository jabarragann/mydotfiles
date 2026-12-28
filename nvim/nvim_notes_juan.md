# NVIM setup notes

<!--toc:start-->
- [NVIM setup notes](#nvim-setup-notes)
  - [Shortcuts and usage.](#shortcuts-and-usage)
  - [NVIM install](#nvim-install)
  - [LSP servers and configurations](#lsp-servers-and-configurations)
    - [Marksman - Markdown](#marksman-markdown)
  - [NodeJS TOOLS](#nodejs-tools)
    - [Copilot](#copilot)
    - [Pyright - Python](#pyright-python)
      - [Installation](#installation)
      - [Configuration inside python project:](#configuration-inside-python-project)
<!--toc:end-->


## Shortcuts and usage.
* F4: Activate code actions (Generates table of content in markdown file with Marksman LSP)

## NVIM install

My nvim configuration repository: [neovim_config](https://github.com/jabarragann/neovim_config)

Download config
```
git clone https://github.com/jabarragann/nvim_config.git ~/.config/nvim
# or 
git clone git@github.com:jabarragann/neovim_config.git ~/.config/nvim
mkdir $HOME/.config/kitty/
```

Install nvim binary
```
sudo apt install xclip
cd ~/programs
```
Current:
```bash
# Use v0.11.5 for Ubuntu 24.04. Use v0.10.4 for Ubuntu 20.04
NVIM_VER="v0.11.5" 
wget -O nvim-${NVIM_VER}.tar.gz "https://github.com/neovim/neovim/releases/download/${NVIM_VER}/nvim-linux-x86_64.tar.gz"
mkdir -p "nvim-${NVIM_VER}"
tar -xf nvim-${NVIM_VER}.tar.gz -C "nvim-${NVIM_VER}"
ln -sf "$HOME/programs/nvim-${NVIM_VER}/nvim-linux-x86_64/bin/nvim" "$HOME/.local/bin/nvim"
```

Notes: 0.10.4 is the latest official version to work with ubuntu 20.04.

## LSP servers and configurations

### LUA-language-server

NOTE: lua_ls needs a `.luarc.json` (or .git) in the project root, otherwise diagnostics don't show until you edit the file

```bash
LUA_LS_VERSION=3.19.4
LUA_LS_PLATFORM=linux-x64      # mac: darwin-arm64
cd $HOME/programs
wget https://github.com/LuaLS/lua-language-server/releases/download/${LUA_LS_VERSION}/lua-language-server-${LUA_LS_VERSION}-${LUA_LS_PLATFORM}.tar.gz
mkdir -p lua-language-server-${LUA_LS_VERSION}
tar -xzf lua-language-server-${LUA_LS_VERSION}-${LUA_LS_PLATFORM}.tar.gz -C lua-language-server-${LUA_LS_VERSION}

# Add to PATH (don't symlink the binary, it needs the other files in its folder)
echo "export PATH=\"\$HOME/programs/lua-language-server-${LUA_LS_VERSION}/bin:\$PATH\"" >> ~/.zshrc
source ~/.zshrc

```

### Marksman - Markdown
```bash
MARKSMAN_VERSION=2026-02-08
wget https://github.com/artempyanykh/marksman/releases/download/${MARKSMAN_VERSION}/marksman-linux-x64
mv marksman-linux-x64 marksman_${MARKSMAN_VERSION}
chmod +x marksman_${MARKSMAN_VERSION}
ln -sf $HOME/programs/marksman_${MARKSMAN_VERSION} ~/.local/bin/marksman
```

**Old tested versions**
```
wget https://github.com/artempyanykh/marksman/releases/download/2024-12-18/marksman-linux-x64
```

## LSP through NodeJS TOOLS
Install nvm (analog to conda) and latest node.js
```
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.4/install.sh | bash
nvm list-remote
nvm install --lts
```

### Copilot
Enable copilot in nvim with:
```
:Copilot setup
```

### Pyright - Python

#### Installation
With sudo access
```
sudo npm install -g pyright
```

Without sudo access
```
npm install -g pyright
```

if npm is not available
```
pip install pyright
```

#### Configuration inside python project:

With pyrightconfig.json file:
```json
{
  "venvPath": "/home/juan95/pyvenv/",
  "venv": "pose_est"
}
```

Verify with
```
pyright --verbose
```

