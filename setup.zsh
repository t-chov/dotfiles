#!/usr/bin/env zsh

script_dir=$(cd $(dirname $0); pwd)
echo "script dir: ${script_dir}"

if [ ! -d "${HOME}/.vim/plugins" ]
then
  mkdir -p ${HOME}/.vim/plugins
  ln -s ${script_dir}/rc     ${HOME}/.vim
  ln -s ${script_dir}/syntax ${HOME}/.vim
  ln -s ${script_dir}/dict   ${HOME}/.vim
  ln -s ${script_dir}/vimrc  ${HOME}/.vimrc
fi

# sheldon config
mkdir -p "${HOME}/.config/sheldon"
[ ! -f "${HOME}/.config/sheldon/plugins.toml" ] && \
  ln -s "${script_dir}/sheldon/plugins.toml" "${HOME}/.config/sheldon/plugins.toml"

# zsh config
[ ! -f "${HOME}/.zshenv" ]   && ln -s "${script_dir}/zshenv"   "${HOME}/.zshenv"
[ ! -f "${HOME}/.zprofile" ] && ln -s "${script_dir}/zprofile" "${HOME}/.zprofile"
[ ! -f "${HOME}/.zshrc" ]    && ln -s "${script_dir}/zshrc"    "${HOME}/.zshrc"

[ ! -f "${HOME}/.tmux.conf" ] && ln -s "${script_dir}/tmux.conf" "${HOME}/.tmux.conf"

# Claude Code project config
if [ -d "${script_dir}/.claude" ]; then
  for dir in commands agents skills; do
    if [ -d "${script_dir}/.claude/${dir}" ]; then
      mkdir -p "${HOME}/.claude/${dir}"
      for file in "${script_dir}/.claude/${dir}"/*; do
        [ -f "${file}" ] || continue
        local basename=$(basename "${file}")
        [ ! -e "${HOME}/.claude/${dir}/${basename}" ] && \
          ln -s "${file}" "${HOME}/.claude/${dir}/${basename}"
      done
    fi
  done
fi

# Create local secret files if they don't exist
[[ -f ~/.zprofile.local ]] || touch ~/.zprofile.local
[[ -f ~/.zshrc.local ]] || touch ~/.zshrc.local