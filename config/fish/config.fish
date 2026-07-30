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

    # Drain terminal escape garbage from stdin before each prompt
    function __drain_stdin --on-event fish_prompt
        set -l old (stty -g 2>/dev/null)
        if test -n "$old"
            stty -icanon min 0 time 0 2>/dev/null
            dd count=1 bs=4096 of=/dev/null 2>/dev/null
            stty $old 2>/dev/null
        end
    end

    # Also flush post-exec for extra protection
    function __drain_post --on-event fish_postexec
        set -l old (stty -g 2>/dev/null)
        if test -n "$old"
            stty -icanon min 0 time 0 2>/dev/null
            dd count=1 bs=4096 of=/dev/null 2>/dev/null
            stty $old 2>/dev/null
        end
    end
end


if status is-login
    set -x (gnome-keyring-daemon --start --components=secrets | string split "=")
end

alias mi 'command micro'
