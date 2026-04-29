[ -x "$(command -v git)" ] && g() {
  ([ $# -gt 0 ] && git "$@") || git status
}
