# mise manages per-project versions of node, go, ruby, rust, etc.
# Python is left to uv.
# https://mise.jdx.dev
if [[ "$DISABLE_MISE" != "1" ]] && has_command mise; then
  # also read the version files other tools use (.nvmrc, .node-version, .ruby-version, .go-version)
  export MISE_IDIOMATIC_VERSION_FILE_ENABLE_TOOLS="${MISE_IDIOMATIC_VERSION_FILE_ENABLE_TOOLS:-node,ruby,go}"

  if [[ -n "$ZSH_VERSION" ]]; then
    eval "$(mise activate zsh)"
  elif [[ -n "$BASH_VERSION" ]]; then
    eval "$(mise activate bash)"
  fi
fi
