if status is-interactive
    # Commands to run in interactive sessions can go here
    abbr -a vim nvim
    abbr -a sshaqua "ssh -CXJ dkaluta@bava.cs.huji.ac.il dkaluta@river"
    abbr -a update "update-tools"
    set python_version (port select --show python)

end

# Added by Antigravity
fish_add_path /Users/dk/.antigravity/antigravity/bin

# iTerm2 integration emits terminal control codes; keep Nova's environment clean.
if status is-interactive; and test "$TERM_PROGRAM" = "iTerm.app"; and test -f "$HOME/.iterm2_shell_integration.fish"
    source "$HOME/.iterm2_shell_integration.fish"
end


# Automatic tmux for interactive terminals. TMUX_AUTO_START=0 opts out.
if status is-interactive; and not set -q TMUX; and test -t 0; and test "$TMUX_AUTO_START" != 0; and type -q tmux
    command tmux -f "$HOME/.tmux.conf" new-session -A -s main
end
