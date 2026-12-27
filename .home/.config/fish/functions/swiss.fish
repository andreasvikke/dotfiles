function swiss --description 'Start a temporary netshoot pod, optionally on a node'
    set -l options
    if set -q argv[1]
        set -l overrides (printf '{"spec":{"nodeSelector":{"kubernetes.io/hostname":"%s"}}}' "$argv[1]")
        set options --overrides="$overrides"
    end
    kubectl run tmp-shell --rm -it $options --image nicolaka/netshoot -- /bin/zsh
end
