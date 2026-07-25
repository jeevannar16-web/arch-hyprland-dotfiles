function opencode --wraps opencode
    set -l session_val
    set -l session_idx 0
    set -l n (count $argv)
    set -l i 1
    set -l args $argv

    while test $i -le $n
        switch $argv[$i]
            case -s --session
                set i (math $i + 1)
                if test $i -le $n
                    set session_val $argv[$i]
                    set session_idx $i
                end
        end
        set i (math $i + 1)
    end

    if test -n "$session_val"; and not string match -qr '^ses_' $session_val
        set -l db "$HOME/.local/share/opencode/opencode.db"
        set -l q (string lower -- $session_val | string replace -a "'" "''")
        set -l rows (sqlite3 -separator '|' "$db" "SELECT id, title FROM session WHERE LOWER(title) LIKE '%' || '$q' || '%'" 2>/dev/null)

        switch (count $rows)
            case 0
                echo "No session found matching '$session_val'" >&2
                return 1
            case 1
                set -l parts (string split '|' -- $rows[1])
                set args[$session_idx] $parts[1]
                command opencode $args
            case '*'
                echo "Multiple sessions match '$session_val':" >&2
                set -l idx 1
                for row in $rows
                    set -l parts (string split '|' -- $row)
                    echo "  $idx. $parts[1]  $parts[2]" >&2
                    set idx (math $idx + 1)
                end
                echo -n "Choose (1-"(count $rows)"): " >&2
                read choice
                if test -n "$choice"; and string match -qr '^[0-9]+$' $choice; and test $choice -ge 1; and test $choice -le (count $rows)
                    set -l parts (string split '|' -- $rows[$choice])
                    set args[$session_idx] $parts[1]
                    command opencode $args
                else
                    echo "Invalid choice" >&2
                    return 1
                end
        end
    else
        command opencode $argv
    end
end
