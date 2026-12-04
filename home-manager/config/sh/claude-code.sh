if [ -n "$CLAUDECODE" ]; then
    alias rm=gomi

    # Safe wrapper for fd command
    fd() {
        has_dangerous=0

        for arg in "$@"; do
            case "$arg" in
                -x|--exec|-X|--exec-batch)
                    has_dangerous=1
                    break
                    ;;
            esac
        done

        if [ $has_dangerous = 1 ]; then
            echo "Error: dangerous actions, -x/--exec/-X/--exec-batch, are not allowed in Claude Code environment" >&2
            return 1
        fi

        command fd "$@"
    }

    # gh reads its credentials from a location the sandbox protects, so it
    # never works inside the sandbox.
    gh() {
        if [ -n "$SANDBOX_RUNTIME" ]; then
            echo "Error: gh cannot work inside the sandbox (its credentials are protected by the sandbox). Retry the same command with dangerouslyDisableSandbox: true." >&2
            return 1
        fi

        command gh "$@"
    }
fi
