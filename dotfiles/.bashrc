set -o vi

function wt() {
  output=$(worktree "$@")
  if [[ $? == 0 ]] && [[ "$output" == /* ]]; then
    cd "$output"
  fi
  printf "$output\n"
}

function cd() { builtin cd "$*" && ls; }

eval "$(devenv hook bash)"
