# Initialize compinit
autoload -Uz compinit && compinit
# This line initializes the zsh completion system, allowing for features
# like auto suggestions and corrections.

# Load nvm (Node Version Manager), if available
export NVM_DIR="$HOME/.nvm" # Sets the location of the nvm directory.
# These lines check if nvm and its bash completion files exist and source
# them if they do.
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Add Amplify CLI binary installer to the PATH
export PATH="$HOME/.amplify/bin:$PATH" # Adds the directory containing the
# Amplify CLI binary to the system PATH.

# Rainbow prompt - each part gets a different color
# Static rainbow colors that don't change
PROMPT="%F{red}%n%F{yellow}@%F{green}%m%f:%F{cyan}%~%F{magenta}$%f "
