typeset -gU path

if [[ -d $HOME/.local/bin ]]; then
  export PATH="$HOME/.local/bin:$PATH"
fi

if [[ -d $HOME/go/bin ]]; then
  export PATH="$HOME/go/bin:$PATH"
fi

if [[ -d $HOME/.pulumi/bin ]]; then
  export PATH="$HOME/.pulumi/bin:$PATH"
fi

if [[ -d /usr/local/go/bin ]]; then
  export PATH="/usr/local/go/bin:$PATH"
fi
