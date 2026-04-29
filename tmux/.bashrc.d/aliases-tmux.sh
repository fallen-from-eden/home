[ -x "$(command -v tmux)" ] && {
  alias t='TMUX= tmux'
  alias tn='TMUX= tmux new -s'
  alias ta='TMUX= tmux attach -t'
}
