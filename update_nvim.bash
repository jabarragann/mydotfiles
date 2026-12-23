## Nvim
LOCAL_BIN=$HOME/.local/bin
mydotfiles="$HOME/mydotfiles"
programsdir="$HOME/programs/"

NVIM_VER="v0.12.7"
wget -O "${programsdir}/nvim-${NVIM_VER}.tar.gz" "https://github.com/neovim/neovim/releases/download/${NVIM_VER}/nvim-linux-x86_64.tar.gz"
mkdir -p "${programsdir}/nvim-${NVIM_VER}"
tar -xf "${programsdir}/nvim-${NVIM_VER}.tar.gz" -C "${programsdir}/nvim-${NVIM_VER}"
ln -sf "${programsdir}/nvim-${NVIM_VER}/nvim-linux-x86_64/bin/nvim" "$LOCAL_BIN/nvim"


## Treesitter CLI
TREESITTER_VERSION="0.27.3"
wget -O tree-sitter-cli-${TREESITTER_VERSION}.zip https://github.com/tree-sitter/tree-sitter/releases/download/v${TREESITTER_VERSION}/tree-sitter-cli-linux-x64.zip
unzip tree-sitter-cli-${TREESITTER_VERSION}.zip
ln -sf tree-sitter "$LOCAL_BIN/tree-sitter"
ln -sf $HOME/programs/tree-sitter "$HOME/.local/bin/tree-sitter"
