source ~/zsh_color_prompt.zshrc 

alias ghub='cd /Users/$whoami/Documents/github'





# Visual Studio Code Sessions

# helper function to open a session N (01–06)

openCode() {

  local sess=$(printf '%02d' "${1:-1}")

  shift

  mkdir -p "$HOME/.vscode-sessions/$sess"

  code --new-window \

       --user-data-dir="$HOME/.vscode-sessions/$sess" \

       --extensions-dir="$HOME/.vscode-sessions/$sess-extensions" \

       "$@"

}



# aliases code, code02 … code06

alias code='openCode 1'

for n in {2..6}; do

  alias code$(printf '%02d' $n)="openCode $n"

done 
