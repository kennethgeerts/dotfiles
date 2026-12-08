# Omarchy: OMARCHY_PATH and PATH for every zsh, including non-interactive `ssh host cmd`.
if [[ -r /usr/share/omarchy/default/bash/env-bootstrap ]]; then
  emulate sh -c '. /usr/share/omarchy/default/bash/env-bootstrap'
fi
# Never trigger 1Password desktop GUI/PolKit popups inside Herdr or SSH sessions.
if [[ -n "$HERDR_ENV" || -n "$SSH_CONNECTION" ]]; then
  export OP_BIOMETRIC_UNLOCK_ENABLED=false
fi
if [[ -r ~/.zshenv.local ]]; then
  source ~/.zshenv.local
fi
