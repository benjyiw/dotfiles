typeset -gU path

if [[ -d $HOME/.local/bin ]]; then
  path=("$HOME/.local/bin" $path)
fi

if [[ -d $HOME/go/bin ]]; then
  path=("$HOME/go/bin" $path)
fi

if [[ -d $HOME/.pulumi/bin ]]; then
  path=("$HOME/.pulumi/bin" $path)
fi

if [[ -d /usr/local/go/bin ]]; then
  path=("/usr/local/go/bin" $path)
fi
