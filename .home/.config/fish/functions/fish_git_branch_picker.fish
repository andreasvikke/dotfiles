function fish_git_branch_picker --description 'Search and switch local Git branches'
    if not command -q fzf; or not command git rev-parse --git-dir >/dev/null 2>&1
        commandline -f repaint
        return
    end
    set -l branch (command git for-each-ref --format='%(refname:short)' refs/heads | fzf --prompt='Branch: ')
    if test -n "$branch"
        command git switch -- "$branch"
    end
    commandline -f repaint
end
