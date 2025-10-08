# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="agnosterzak"
plugins=( 
    git
    urltools
    sudo
    copypath
    copyfile
    copybuffer
    dirhistory
    jsontools
    history
    fzf
    zoxide
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-autocomplete
)

source $ZSH/oh-my-zsh.sh
setopt CORRECT
setopt HIST_IGNORE_ALL_DUPS
#Display Pokemon-colorscripts
#Project page: https://gitlab.com/phoneybadger/pokemon-colorscripts...
#pokemon-colorscripts --no-title -s -r #without fastfetch
pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.jsonc --logo-type file-raw --logo-height 10 --logo-width 5 --logo -
autoload -Uz compinit
compinit
# fastfetch. Will be disabled if above colorscript was chosen to install
#fastfetch -c $HOME/.config/fastfetch/config-compact.jsonc
# ============================================================================
# ZSH CONFIGURATION 
# ============================================================================
# ============================================================================
# CORE ALIASES - File & Directory Display
# ============================================================================
alias ls='lsd'
alias l='ls -l'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'
alias as='zi'
alias a='z'
alias ye='yay -S'

# ============================================================================
# NAVIGATION & QUICK ACCESS
# ============================================================================
alias docs='cd ~/Documents'
alias vault='Downloads/'
alias apply='source ~/.zshrc'

# Smart folder navigation with better error handling
unalias se 2>/dev/null
se() {
    target=(**/"$1"(N))
    if (( ${#target[@]} )); then
        cd "${target[1]}" || echo "Could not enter folder"
    else
        echo "No folder matching '$1' found"
    fi
}

bindkey '^I' autosuggest-accept

# ============================================================================
# FILE OPERATIONS - Consistent naming
# ============================================================================
# Create operations
alias toph='touch'
alias zuko='mkdir'    
# Safe remove with better protection
safe_rm() {
    for arg in "$@"; do
        if [[ "$arg" == "/"* && "$arg" != "$HOME"* ]]; then
            echo "Error: Cannot remove system directories!"
            return 1
        fi
        if [[ "$arg" == "." || "$arg" == ".." ]]; then
            echo "Error: Cannot remove current or parent directory!"
            return 1
        fi
    done
    echo "Removing: $@"
    read "REPLY?Continue? (y/N): "
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        command rm -rf "$@"
    else
        echo "Operation cancelled"
    fi
}
# Remove operations  
alias azula='safe_rm'
# Copy operations  
alias copy='copyfile'   # copy file contents
alias path='copypath'   # copy current path
alias all='cp -r'         # copy directory
# ============================================================================
# DEVELOPMENT TOOLS
# ============================================================================
# Git
alias clone='git clone'
alias gst='git status'
alias gad='git add'
alias gcm='git commit -m'
# Permissions & Execution
alias execute='sudo chmod +x'
alias auth='sudo chown -R $USER:$USER'
# Editors & IDEs
alias v='nvim'
alias vs='code .'
alias edit-zsh='code ~/.zshrc'
alias edit-vim='nvim ~/.config/nvim/init.lua'
# ============================================================================
# SYSTEM & PACKAGE MANAGEMENT
# ============================================================================
alias xavier='sudo pacman -S'
alias latest='sudo pacman -Syu'
alias search='pacman -Ss'

# File managers
alias files='thunar .'
# ============================================================================
# DOCKER DEVELOPMENT
# ============================================================================
alias dstart='sudo systemctl start docker'   # start docker service
alias dstop='sudo systemctl stop docker'     # stop docker service
alias dstatus='sudo systemctl status docker' # check docker status
alias drestart='sudo systemctl restart docker' # restart docker service

alias dcup='sudo docker-compose up -d'   # start docker-compose in background
alias dcdown='sudo docker-compose down'  # stop docker-compose


# ============================================================================
# ZLE FUNCTIONS & KEY BINDINGS
# ============================================================================
# Exit Terminal
function exit_term() {
     LBUFFER+="exit"
 zle accept-line
}
zle -N exit_term # Exit 
# Command building functions
function add_and() {
    LBUFFER+=" && "
}
zle -N add_and # Add and Sign
function clear_and_apply() {
    LBUFFER="clear && apply"
    zle accept-line
}

function quick_find() {
    local results choice selection result_dir
    
    # Get up to 10 results from plocate
    results=($(plocate -l 10 "$LBUFFER" 2>/dev/null))
    
    if [[ ${#results[@]} -eq 0 ]]; then
        echo "Not found: $LBUFFER"
        LBUFFER=""
        zle reset-prompt
        return
    fi
    
    # If only one result, go directly
    if [[ ${#results[@]} -eq 1 ]]; then
        result_dir="$(dirname "${results[1]}")"
        cd "$result_dir" || return
        echo "Opened: ${results[1]}"
        LBUFFER=""
        zle reset-prompt
        return
    fi
    
    # Display numbered results
    echo "\nFound ${#results[@]} matches:"
    for i in {1..${#results[@]}}; do
        echo "  $i) ${results[$i]}"
    done
    
    # Get user choice
    echo -n "\nEnter number (1-${#results[@]}) or press Enter to cancel: "
    read choice
    
    # Validate and process choice
    if [[ -z "$choice" ]]; then
        echo "Cancelled"
        LBUFFER=""
        zle reset-prompt
        return
    fi
    
    if [[ "$choice" =~ ^[0-9]+$ ]] && [[ "$choice" -ge 1 ]] && [[ "$choice" -le ${#results[@]} ]]; then
        selection="${results[$choice]}"
        result_dir="$(dirname "$selection")"
        
        if cd "$result_dir" 2>/dev/null; then
            echo "Opened: $selection"
        else
            echo "Error: Cannot access directory $(dirname "$selection")"
        fi
    else
        echo "Invalid choice: $choice"
    fi
    
    LBUFFER=""
    zle reset-prompt
}

function quick_find() {
    local results choice selection result_dir
    
    # Get up to 10 results from plocate
    results=($(plocate -l 10 "$LBUFFER" 2>/dev/null))
    
    if [[ ${#results[@]} -eq 0 ]]; then
        echo "Not found: $LBUFFER"
        LBUFFER=""
        zle reset-prompt
        return
    fi
    
    # If only one result, go directly
    if [[ ${#results[@]} -eq 1 ]]; then
        result_dir="$(dirname "${results[1]}")"
        cd "$result_dir" || return
        echo "Opened: ${results[1]}"
        LBUFFER=""
        zle reset-prompt
        return
    fi
    
    # Display numbered results
    print "\nFound ${#results[@]} matches:"
    for i in {1..${#results[@]}}; do
        print "  $i) ${results[$i]}"
    done
    
    # Get user choice using vared (works in zle context)
    print -n "\nEnter number (1-${#results[@]}) or press Enter to cancel: "
    choice=""
    vared choice
    
    # Clear the current buffer
    LBUFFER=""
    RBUFFER=""
    
    # Validate and process choice
    if [[ -z "$choice" ]]; then
        print "Cancelled"
        zle reset-prompt
        return
    fi
    
    if [[ "$choice" =~ ^[0-9]+$ ]] && [[ "$choice" -ge 1 ]] && [[ "$choice" -le ${#results[@]} ]]; then
        selection="${results[$choice]}"
        result_dir="$(dirname "$selection")"
        
        if cd "$result_dir" 2>/dev/null; then
            print "Opened: $selection"
            print "Current directory: $(pwd)"
        else
            print "Error: Cannot access directory $result_dir"
        fi
    else
        print "Invalid choice: $choice"
    fi
    
    zle reset-prompt
}

# Bind the widget if not already bound
zle -N quick_find

# Alternative version that doesn't use vared (simpler approach)
function quick_find_simple() {
    local results
    
    # Get up to 10 results from plocate
    results=($(plocate -l 10 "$LBUFFER" 2>/dev/null))
    
    if [[ ${#results[@]} -eq 0 ]]; then
        echo "Not found: $LBUFFER"
        LBUFFER=""
        zle reset-prompt
        return
    fi
    
    # If only one result, go directly
    if [[ ${#results[@]} -eq 1 ]]; then
        result_dir="$(dirname "${results[1]}")"
        cd "$result_dir" || return
        echo "Opened: ${results[1]}"
        LBUFFER=""
        zle reset-prompt
        return
    fi
    
    # Display results and set up for selection
    echo "\nFound ${#results[@]} matches:"
    for i in {1..${#results[@]}}; do
        echo "  $i) ${results[$i]}"
    done
    
    # Store results globally and set up the command line
    typeset -g -a _qf_results
    _qf_results=("${results[@]}")
    
    # Set up command line for input
    LBUFFER="_qf_go "
    echo -n "\nType: _qf_go [number] and press Enter: "
}

# Helper function for selection
function _qf_go() {
    local choice="$1" selection result_dir
    
    if [[ -z "$choice" ]]; then
        echo "Usage: _qf_go <number>"
        return
    fi
    
    if [[ "$choice" =~ ^[0-9]+$ ]] && [[ "$choice" -ge 1 ]] && [[ "$choice" -le ${#_qf_results[@]} ]]; then
        selection="${_qf_results[$choice]}"
        result_dir="$(dirname "$selection")"
        
        if cd "$result_dir" 2>/dev/null; then
            echo "Opened: $selection"
            echo "Current directory: $(pwd)"
            ls -la
        else
            echo "Error: Cannot access directory $result_dir"
        fi
    else
        echo "Invalid choice: $choice (valid range: 1-${#_qf_results[@]})"
    fi
    
    # Clean up
    unset _qf_results
}

zle -N quick_find_simple
bindkey '^p' quick_find_simple  # Bind to Ctrl+p



zle -N clear_and_apply  # Clear and Apply
function quick_clear() {
    LBUFFER="clear"
    zle accept-line
}
zle -N quick_clear  # Clear
function quick_file() {
    LBUFFER="toph $LBUFFER"  
    zle accept-line           
}
zle -N quick_file # Create file
function quick_folder() {
    LBUFFER="zuko $LBUFFER && cd $LBUFFER"  
    zle accept-line           
}
zle -N quick_folder # Create Directories
function force_remove() {
    local line="$LBUFFER"
    line="${line:2}"  
    LBUFFER="azula$line "
    zle reset-prompt
    zle accept-line   
}
zle -N force_remove # Remove item
function quick_copy() {
    local line="$LBUFFER"
    line="${line:2}"  
    LBUFFER="cp -r -v$line$(wl-paste)"
    zle reset-prompt
    zle accept-line   
}
zle -N quick_copy # Copy files
function quick_vim() {
    local line="$LBUFFER"
    line="${line:2}"  
    LBUFFER="code$line"
    zle reset-prompt
    zle accept-line   
}
zle -N quick_vim # Open Vim 


function dir_vim() {
    LBUFFER="$LBUFFER && v"
    zle accept-line
}
zle -N dir_vim

function edit-zsh() {
    LBUFFER="edit-zsh"
    zle accept-line
}
zle -N edit-zsh 

function paste() {
    LBUFFER="$(wl-paste)"
}
zle -N paste 

function quick_install() {
    # Remove first 2 characters from LBUFFER
    local script_name="${LBUFFER:3}"
    script_name="${script_name%% }" 
    
    # Set the command with chmod +x and execute
    LBUFFER="chmod +x '$script_name' && ./'$script_name'"
    
    zle accept-line
}
zle -N quick_install


#PLUGINS
alias chat='tgpt'

alias chat='_chat_wrapper'

_chat_wrapper() {
  trap 'echo -e "\nOkay, stopped!"; return 1' INT
  
  local input="$@"
  local q="${input//\\/\\\\}"
  q="${q//\"/\\\"}"
 
  tgpt "I am 7 years old in grade 2 and I want to learn coding.
    Please always explain things to me because I am just a kid.
    Use very simple words.
    Show me how, not just tell.
    Keep answers short.
    Always include a tiny summary at the end.

    PC: Ryzen 5 5600GT, 16GB RAM. 
    OS: Arch Linux, Hyprland. 
    Terminal: kitty. 
    Shell: zsh.  
    When I ask to install something, give me step-by-step commands I can run in my terminal.
    Also, if you may comment instructions, put it as # so it becomes a comment and I can copy-paste commands easily without the terminal reading the instructions.  
    else just answer my question.

    Do NOT use hard words.
    Do NOT write long walls of text.
    Do NOT add extra details or filler.
    Forget past questions, answer only this one fresh.

    here's my question: $q"
  
  # Clear the trap after successful execution
  trap - INT
}

# ZLE function
function chatgpt() {
  local original_input="$LBUFFER"
  LBUFFER=""
  zle redisplay
  zle reset-prompt
  _chat_wrapper "$original_input"
}
zle -N chatgpt


function universal_dl() {
    # Get URL from clipboard if buffer is empty, otherwise use buffer content
    local url
    if [[ -z "$LBUFFER" ]]; then
        url="$(wl-paste)"
    else
        # Remove single quotes at start and end
        LBUFFER=${LBUFFER#\'}
        LBUFFER=${LBUFFER%\'}
        url="$LBUFFER"
    fi
    
    # Check if URL is from video platforms or contains video file extensions
    if [[ "$url" =~ (youtube\.com|youtu\.be|vimeo\.com|twitch\.tv|twitter\.com|x\.com|tiktok\.com|instagram\.com|facebook\.com|dailymotion\.com|streamable\.com|\.mp4|\.mkv|\.avi|\.mov|\.webm|\.flv) ]]; then
        # Use yt-dlp for video platforms
        LBUFFER="yt-dlp -f 'bv*+ba/best' --merge-output-format mp4 -o \"$HOME/Videos/%(title)s.%(ext)s\" \"$url\""
    else
        # Use gallery-dl for image galleries and other sites (best quality)
        LBUFFER="gallery-dl -d ~/Pictures --write-metadata --write-info-json \"$url\""
    fi
    
    zle accept-line
}
zle -N universal_dl


# ============================================================================
# KEY BINDINGS - Organized with consistent prefix
# ============================================================================
# Command building (Alt + key)
bindkey '^[a' add_and              # Alt+A: add &&
bindkey '^[r' clear_and_apply      # Alt+R: reload config
bindkey '^[c' quick_clear          # Alt+C: clear
bindkey '^[q' exit_term          # Alt+q: exit
bindkey '^I' autosuggest-accept
bindkey '^[^M' chatgpt


# File operations (Ctrl + key)
bindkey '^z' edit-zsh     # Ctrl+T: touch
bindkey '^t' quick_file     # Ctrl+T: touch
bindkey '^f' quick_folder  # Ctrl+F: mkdir
bindkey '^v' paste # Ctrl+F: mkdir

#needed [as]
bindkey '^y' quick_copy   # Ctrl+y: Copy
bindkey '^d' force_remove   # Ctrl+D: Delete
bindkey '^e' quick_vim   # Ctrl+V: Open


# Special  Command (Ctrl + Alt + key)
bindkey '^[^i' quick_install   # Ctrl+i: Open
bindkey '^[^g' universal_dl

# ============================================================================
# USER ENVIRONMENT VARIABLES
# ============================================================================
if [[ -o interactive ]]; then
    export USER_VAR="$json26f"  
fi
# ============================================================================
# INITIALIZATION
# ============================================================================
# Load additional tools
eval "$(zoxide init zsh)"  # Smart cd replacement
# Help function
help-zsh() {
    echo "Custom Commands:"
    echo "Navigation: nova, vault, as <folder>"
    echo "Files: mkfile, mkdir, rmf, copyfile, copypath"
    echo "Dev: clone, execute, code, v"
    echo "System: install, update, lamp-start/stop/status"
    echo "Shortcuts: Alt+A (&&), Alt+R (reload), Alt+C (clear)"
    echo "         : Ctrl+D (cp -rf), Ctrl+T (touch), Ctrl+F (mkdir)"
}

export PATH="$HOME/.local/bin:$PATH"
export PATH="/home/jason/.config/herd-lite/bin:$PATH"
export PHP_INI_SCAN_DIR="/home/jason/.config/herd-lite/bin:$PHP_INI_SCAN_DIR"
