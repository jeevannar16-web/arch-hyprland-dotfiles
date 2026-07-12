function ocode --description "Show opencode commands in eye-catching table layout"
    set -l dim (set_color brblack)
    set -l nrm (set_color normal)
    set -l cols (tput cols 2>/dev/null; or echo 80)

    set -l colors (set_color brcyan --bold) (set_color bryellow --bold) (set_color brmagenta --bold)

    echo
    set -l n (math "max(0, $cols - 26)")
    printf '  %s╭─%s OPENCODE COMMANDS ' (set_color brcyan --bold) $dim
    if test $n -gt 0
        printf '%.0s─' (seq $n)
    end
    echo $nrm

    set -l sections \
        "Session" \
        "opencode\aStart TUI" \
        "-s, --session\aContinue session" \
        "-c, --continue\aContinue last" \
        "--fork\aFork session" \
        "run\aRun with message" \
        "session list\aList sessions" \
        "session delete\aDelete session" \
        "export\aExport session" \
        "import\aImport session" \
        "␟" \
        "Server" \
        "serve\aHeadless server" \
        "web\aServer + web UI" \
        "attach\aAttach to server" \
        "acp\aACP server" \
        "␟" \
        "Models & Providers" \
        "models\aList models" \
        "providers\aManage providers" \
        "stats\aUsage & cost stats" \
        "␟" \
        "Integrations" \
        "mcp\aManage MCP" \
        "github\aGitHub agent" \
        "pr\aCheckout PR" \
        "␟" \
        "Management" \
        "agent\aManage agents" \
        "plugin\aInstall plugin" \
        "completion\aShell completions" \
        "upgrade\aUpgrade opencode" \
        "uninstall\aUninstall" \
        "db\aDatabase tools" \
        "␟" \
        "Debug" \
        "debug config\aShow config" \
        "debug info\aDebug info" \
        "debug paths\aGlobal paths" \
        "debug lsp\aLSP debug" \
        "debug rg\aRipgrep debug" \
        "debug snapshot\aSnapshot" \
        "debug agent\aAgent config" \
        "debug startup\aStartup timing" \
        "␟" \
        "Common Options" \
        "-m, --model\aModel" \
        "--agent\aAgent" \
        "-h, --help\aHelp" \
        "--log-level\aDEBUG / INFO / WARN / ERROR"

    set -l name
    set -l entries
    set -l ci 1
    for item in $sections
        if test $item = "␟"
            if set -q entries[1]
                _ocode_section $colors[$ci] "$name" $entries
                set ci (math "$ci % 3 + 1")
            end
            set name
            set entries
        else if string match -qr -- '^[A-Z]' $item
            set name $item
            set entries
        else
            set -a entries $item
        end
    end
    if set -q entries[1]
        _ocode_section $colors[$ci] "$name" $entries
    end

    set -l n (math "max(0, $cols - 4)")
    printf '  %s╰' (set_color brcyan --bold)
    if test $n -gt 0
        printf '%.0s─' (seq $n)
    end
    echo $nrm
    echo
end

function _ocode_section
    set -l hclr $argv[1]
    set -l name $argv[2]
    set -l entries $argv[3..-1]

    set -l grn (set_color brgreen --bold)
    set -l dim (set_color brblack)
    set -l nrm (set_color normal)
    set -l cols (tput cols 2>/dev/null; or echo 80)

    # Compute max entry width for cell sizing
    set -l maxw 0
    for e in $entries
        set -l parts (string split '\a' -- $e)
        set -l raw "$parts[1] ($parts[2])"
        set -l w (string length -- $raw)
        if test $w -gt $maxw
            set maxw $w
        end
    end

    set -l cellw (math $maxw + 4)
    set -l ncols (math "floor($cols / $cellw)")
    if test $ncols -lt 1
        set ncols 1
    end
    set -l n (count $entries)
    set -l nrows (math "ceil($n / $ncols)")

    # Empty separator
    printf '  %s│\n' $dim

    # Section header with colored diamond
    printf '  %s│ %s◆ %s%s\n' $dim $hclr $hclr$name $nrm

    # Data rows
    for r in (seq $nrows)
        set -l line (printf '  %s│%s ' $dim $nrm)
        for c in (seq $ncols)
            set -l idx (math "$r + ($c - 1) * $nrows")
            if test $idx -le $n
                set -l parts (string split '\a' -- $entries[$idx])
                set -l cmd $parts[1]
                set -l desc $parts[2]
                set -l display "$cmd ($desc)"
                set -l rawlen (string length -- $display)
                if test $cellw -gt $rawlen
                    set -l pad (math "$cellw - $rawlen")
                    set line "$line$grn$cmd$nrm ($desc)"(string repeat -n $pad ' ')
                else
                    set line "$line$grn$cmd$nrm ($desc) "
                end
            end
        end
        echo $line
    end
end
