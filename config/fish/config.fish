#: Commands to run in interactive sessions can go here
if status is-interactive
    # No greeting
    set fish_greeting

    # Use starship
    function starship_transient_prompt_func
        starship module character
    end
    if test "$TERM" != "linux"
        starship init fish | source
        enable_transience
    end
    
    # Colors
    # Apply terminal colors on shell start
    set -l seq "$HOME/.local/state/quickshell/user/generated/terminal/sequences.txt"
    if test -f "$seq"
        cat "$seq" 2>/dev/null
    end

    # Aliases
    # kitty doesn't clear properly so we need to do this weird printing
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    alias celar "printf '\033[2J\033[3J\033[1;1H'"
    alias claer "printf '\033[2J\033[3J\033[1;1H'"
    alias pamcan pacman
    alias q 'qs -c ii'
    if test "$TERM" != "linux"
        alias ls 'eza --icons'
    end
    if test "$TERM" = "xterm-kitty"
        alias ssh 'kitten ssh'
    end

    # Suppress terminal OSC escape garbage that leaks into fish as commands
    # (e.g. after apply_anyterm writes to PTY and kitty echoes back)
    function fish_command_not_found --on-event fish_command_not_found
        if string match -q -- ']*' "$argv[1]" 2>/dev/null
            return 0
        end
        if string match -q -- 'rgb:*' "$argv[1]" 2>/dev/null
            return 0
        end
        __fish_default_command_not_found_handler $argv
    end
end


if status is-login
    set -x (gnome-keyring-daemon --start --components=secrets | string split "=")
end

alias mi 'command micro'
