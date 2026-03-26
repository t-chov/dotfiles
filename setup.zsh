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
  for dir in commands agents; do
    if [ -d "${script_dir}/.claude/${dir}" ]; then
      mkdir -p "${HOME}/.claude/${dir}"
      for file in "${script_dir}/.claude/${dir}"/*; do
        [ -f "${file}" ] || continue
        fname=$(basename "${file}")
        [ ! -e "${HOME}/.claude/${dir}/${fname}" ] && \
          ln -s "${file}" "${HOME}/.claude/${dir}/${fname}"
      done
    fi
  done
  # skills are subdirectories containing SKILL.md, so link each skill directory
  if [ -d "${script_dir}/.claude/skills" ]; then
    mkdir -p "${HOME}/.claude/skills"
    for skill_dir in "${script_dir}/.claude/skills"/*/; do
      [ -d "${skill_dir}" ] || continue
      skill_name=$(basename "${skill_dir}")
      [ ! -e "${HOME}/.claude/skills/${skill_name}" ] && \
        ln -s "${skill_dir%/}" "${HOME}/.claude/skills/${skill_name}"
    done
  fi
fi

# Create local secret files if they don't exist
[[ -f ~/.zprofile.local ]] || touch ~/.zprofile.local
[[ -f ~/.zshrc.local ]] || touch ~/.zshrc.local
