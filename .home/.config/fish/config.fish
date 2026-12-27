set -g fish_greeting

fish_add_path --path --append $HOME/.bin $HOME/bin $HOME/.local/bin /usr/local/go/bin
set -l krew_root $HOME/.krew
if set -q KREW_ROOT
    set krew_root $KREW_ROOT
end
fish_add_path --path --append $krew_root/bin

set -gx SSH_AUTH_SOCK $HOME/.1password/agent.sock
set -gx EDITOR /usr/bin/nvim
set -gx KUBECONFIG ./.kube/config
set -gx TALOSCONFIG ./talos/config

if status is-interactive
    alias thcr 'cd ~/Documents/thcr'
    alias konolico 'cd ~/Documents/konolico'
    alias av 'cd ~/Documents/av'
    alias ufst 'cd ~/Documents/ufst'
    alias c clear
    alias g git
    alias vi git
    alias htop btop
    alias k kubectl
    alias kn kubens
    alias kubectl kubecolor
    alias kx kubectx
    alias less bat
    alias ls 'exa -la'
    alias tf terraform
    alias find fd

    # Fish provides searchable history on Ctrl+R and syntax highlighting.
    bind \cb fish_git_branch_picker

    if test -f ~/.extrarc.fish
        source ~/.extrarc.fish
    end
    if command -q direnv
        direnv hook fish | source
    end
    if command -q starship
        starship init fish | source
    end
end
