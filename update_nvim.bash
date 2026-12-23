LOCAL_BIN=$HOME/.local/bin
mydotfiles="$HOME/mydotfiles"
programsdir="$HOME/programs/"

NVIM_VER="v0.12.7"
wget -O "${programsdir}/nvim-${NVIM_VER}.tar.gz" "https://github.com/neovim/neovim/releases/download/${NVIM_VER}/nvim-linux-x86_64.tar.gz"
mkdir -p "${programsdir}/nvim-${NVIM_VER}"
tar -xf "${programsdir}/nvim-${NVIM_VER}.tar.gz" -C "${programsdir}/nvim-${NVIM_VER}"
ln -sf "${programsdir}/nvim-${NVIM_VER}/nvim-linux-x86_64/bin/nvim" "$LOCAL_BIN/nvim"
