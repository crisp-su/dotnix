function unsetenv --description 'Erase exported global variables'
    if not set -q argv[1]
        echo 'Usage: unsetenv NAME [NAME ...]' >&2
        return 1
    end

    for name in $argv
        if not string match -qr '^\w+$' -- "$name"
            echo "unsetenv: Invalid variable name '$name'" >&2
            return 1
        end
    end

    for name in $argv
        if set -qgx -- $name
            set -eg -- $name; or return 1
        end
    end
    return 0
end
