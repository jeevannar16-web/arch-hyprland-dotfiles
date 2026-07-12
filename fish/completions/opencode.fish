# fish completion for opencode

# Helper: list session IDs with titles as descriptions
function __opencode_sessions
    set -l json (opencode session list --format json 2>/dev/null)
    if test -z "$json"
        return
    end
    # Use python3 to safely parse JSON and output id<tab>title per line
    echo "$json" | python3 -c "
import sys, json
for s in json.load(sys.stdin):
    print(s['id'] + '\t' + s.get('title', ''))
" 2>/dev/null
end

# Helper: list all top-level subcommands
function __opencode_commands
    printf '%s\n' completion acp mcp attach run debug providers agent upgrade uninstall serve web models stats export import github pr session plugin db
end

# ---- top-level ----
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a complete -d "generate shell completion script"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a acp -d "start ACP (Agent Client Protocol) server"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a mcp -d "manage MCP servers"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a attach -d "attach to a running opencode server"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a run -d "run opencode with a message"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a debug -d "debugging and troubleshooting tools"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a providers -d "manage AI providers and credentials"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a agent -d "manage agents"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a upgrade -d "upgrade opencode"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a uninstall -d "uninstall opencode and remove all related files"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a serve -d "starts a headless opencode server"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a web -d "start opencode server and open web interface"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a models -d "list all available models"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a stats -d "show token usage and cost statistics"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a export -d "export session data as JSON"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a import -d "import session data from JSON file or URL"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a github -d "manage GitHub agent"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a pr -d "fetch and checkout a GitHub PR branch"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a session -d "manage sessions"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a plugin -d "install plugin and update config"
complete -c opencode -f -n "not __fish_seen_subcommand_from (__opencode_commands)" -a db -d "database tools"

# ---- global flags (available at top level and before subcommand) ----
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -s h -l help -d "show help"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -s v -l version -d "show version number"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l print-logs -d "print logs to stderr"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l log-level -x -a "DEBUG INFO WARN ERROR" -d "log level"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l pure -d "run without external plugins"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l port -x -d "port to listen on"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l hostname -x -d "hostname to listen on"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l mdns -d "enable mDNS service discovery"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l mdns-domain -x -d "custom domain name for mDNS service"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l cors -x -d "additional domains to allow for CORS"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -s m -l model -x -d "model to use (provider/model)"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -s c -l continue -d "continue the last session"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -s s -l session -x -a "(__opencode_sessions)"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l fork -d "fork the session when continuing"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l prompt -x -d "prompt to use"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l agent -x -d "agent to use"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l auto -d "auto-approve permissions (dangerous!)"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l mini -d "start the minimal interactive interface"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l no-replay -d "disable mini session history replay"
complete -c opencode -n "not __fish_seen_subcommand_from (__opencode_commands)" -l replay-limit -x -d "cap visible mini replay to N messages"

# also make global flags available AFTER a subcommand
complete -c opencode -n "__fish_seen_subcommand_from (__opencode_commands)" -s h -l help -d "show help"
complete -c opencode -n "__fish_seen_subcommand_from (__opencode_commands)" -s v -l version -d "show version number"
complete -c opencode -n "__fish_seen_subcommand_from (__opencode_commands)" -l print-logs -d "print logs to stderr"
complete -c opencode -n "__fish_seen_subcommand_from (__opencode_commands)" -l log-level -x -a "DEBUG INFO WARN ERROR" -d "log level"
complete -c opencode -n "__fish_seen_subcommand_from (__opencode_commands)" -l pure -d "run without external plugins"

# ---- opencode run ----
complete -c opencode -f -n "__fish_seen_subcommand_from run" -s c -l continue -d "continue the last session"
complete -c opencode -f -n "__fish_seen_subcommand_from run" -s s -l session -x -a "(__opencode_sessions)"
complete -c opencode -f -n "__fish_seen_subcommand_from run" -l fork -d "fork the session before continuing"
complete -c opencode -f -n "__fish_seen_subcommand_from run" -l share -d "share the session"
complete -c opencode -f -n "__fish_seen_subcommand_from run" -s m -l model -x -d "model to use (provider/model)"
complete -c opencode -f -n "__fish_seen_subcommand_from run" -l agent -x -d "agent to use"
complete -c opencode -f -n "__fish_seen_subcommand_from run" -l command -x -d "the command to run"

# ---- opencode attach ----
complete -c opencode -f -n "__fish_seen_subcommand_from attach" -l dir -x -d "directory to run in"
complete -c opencode -f -n "__fish_seen_subcommand_from attach" -s c -l continue -d "continue the last session"
complete -c opencode -f -n "__fish_seen_subcommand_from attach" -s s -l session -x -a "(__opencode_sessions)"
complete -c opencode -f -n "__fish_seen_subcommand_from attach" -l fork -d "fork the session when continuing"
complete -c opencode -f -n "__fish_seen_subcommand_from attach" -s p -l password -x -d "basic auth password"
complete -c opencode -f -n "__fish_seen_subcommand_from attach" -s u -l username -x -d "basic auth username"
complete -c opencode -f -n "__fish_seen_subcommand_from attach" -l mini -d "start the minimal interactive interface"
complete -c opencode -f -n "__fish_seen_subcommand_from attach" -l no-replay -d "disable mini session history replay"
complete -c opencode -f -n "__fish_seen_subcommand_from attach" -l replay-limit -x -d "cap visible mini replay to N messages"

# ---- opencode providers ----
complete -c opencode -f -n "__fish_seen_subcommand_from providers; and not __fish_seen_subcommand_from list login logout" -a list -d "list providers and credentials"
complete -c opencode -f -n "__fish_seen_subcommand_from providers; and not __fish_seen_subcommand_from list login logout" -a login -d "log in to a provider"
complete -c opencode -f -n "__fish_seen_subcommand_from providers; and not __fish_seen_subcommand_from list login logout" -a logout -d "log out from a configured provider"

# ---- opencode agent ----
complete -c opencode -f -n "__fish_seen_subcommand_from agent; and not __fish_seen_subcommand_from create list" -a create -d "create a new agent"
complete -c opencode -f -n "__fish_seen_subcommand_from agent; and not __fish_seen_subcommand_from create list" -a list -d "list all available agents"

# ---- opencode upgrade ----
complete -c opencode -f -n "__fish_seen_subcommand_from upgrade" -s m -l method -x -a "curl npm pnpm bun brew choco scoop" -d "installation method to use"

# ---- opencode uninstall ----
complete -c opencode -f -n "__fish_seen_subcommand_from uninstall" -s c -l keep-config -d "keep configuration files"
complete -c opencode -f -n "__fish_seen_subcommand_from uninstall" -s d -l keep-data -d "keep session data and snapshots"
complete -c opencode -f -n "__fish_seen_subcommand_from uninstall" -l dry-run -d "show what would be removed"
complete -c opencode -f -n "__fish_seen_subcommand_from uninstall" -s f -l force -d "skip confirmation prompts"

# ---- opencode serve ----
complete -c opencode -f -n "__fish_seen_subcommand_from serve" -l port -x -d "port to listen on"
complete -c opencode -f -n "__fish_seen_subcommand_from serve" -l hostname -x -d "hostname to listen on"
complete -c opencode -f -n "__fish_seen_subcommand_from serve" -l mdns -d "enable mDNS service discovery"
complete -c opencode -f -n "__fish_seen_subcommand_from serve" -l mdns-domain -x -d "custom domain name for mDNS service"
complete -c opencode -f -n "__fish_seen_subcommand_from serve" -l cors -x -d "additional domains to allow for CORS"

# ---- opencode web ----
complete -c opencode -f -n "__fish_seen_subcommand_from web" -l port -x -d "port to listen on"
complete -c opencode -f -n "__fish_seen_subcommand_from web" -l hostname -x -d "hostname to listen on"
complete -c opencode -f -n "__fish_seen_subcommand_from web" -l mdns -d "enable mDNS service discovery"
complete -c opencode -f -n "__fish_seen_subcommand_from web" -l mdns-domain -x -d "custom domain name for mDNS service"
complete -c opencode -f -n "__fish_seen_subcommand_from web" -l cors -x -d "additional domains to allow for CORS"

# ---- opencode models ----
complete -c opencode -f -n "__fish_seen_subcommand_from models" -l verbose -d "use more verbose model output"
complete -c opencode -f -n "__fish_seen_subcommand_from models" -l refresh -d "refresh the models cache"

# ---- opencode stats ----
complete -c opencode -f -n "__fish_seen_subcommand_from stats" -l days -x -d "show stats for the last N days"
complete -c opencode -f -n "__fish_seen_subcommand_from stats" -l tools -x -d "number of tools to show"
complete -c opencode -f -n "__fish_seen_subcommand_from stats" -l models -x -d "show model statistics"
complete -c opencode -f -n "__fish_seen_subcommand_from stats" -l project -x -d "filter by project"

# ---- opencode export ----
complete -c opencode -f -n "__fish_seen_subcommand_from export" -l sanitize -d "redact sensitive transcript and file data"

# ---- opencode import ----
# positional is a file/URL, handled by default file completion

# ---- opencode github ----
complete -c opencode -f -n "__fish_seen_subcommand_from github; and not __fish_seen_subcommand_from install run" -a install -d "install the GitHub agent"
complete -c opencode -f -n "__fish_seen_subcommand_from github; and not __fish_seen_subcommand_from install run" -a run -d "run the GitHub agent"

# ---- opencode session ----
complete -c opencode -f -n "__fish_seen_subcommand_from session; and not __fish_seen_subcommand_from list delete" -a list -d "list sessions"
complete -c opencode -f -n "__fish_seen_subcommand_from session; and not __fish_seen_subcommand_from list delete" -a delete -d "delete a session"
complete -c opencode -f -n "__fish_seen_subcommand_from session list" -s n -l max-count -x -d "limit to N most recent sessions"
complete -c opencode -f -n "__fish_seen_subcommand_from session list" -l format -x -a "table json" -d "output format"
complete -c opencode -f -n "__fish_seen_subcommand_from session; and __fish_seen_subcommand_from delete" -a "(__opencode_sessions)"

# ---- opencode plugin ----
complete -c opencode -f -n "__fish_seen_subcommand_from plugin" -s g -l global -d "install in global config"
complete -c opencode -f -n "__fish_seen_subcommand_from plugin" -s f -l force -d "replace existing plugin version"

# ---- opencode db ----
complete -c opencode -f -n "__fish_seen_subcommand_from db; and not __fish_seen_subcommand_from path" -a path -d "print the database path"
complete -c opencode -f -n "__fish_seen_subcommand_from db" -l format -x -a "json tsv" -d "output format"

# ---- opencode mcp ----
complete -c opencode -f -n "__fish_seen_subcommand_from mcp; and not __fish_seen_subcommand_from add list auth logout debug" -a add -d "add an MCP server"
complete -c opencode -f -n "__fish_seen_subcommand_from mcp; and not __fish_seen_subcommand_from add list auth logout debug" -a list -d "list MCP servers and their status"
complete -c opencode -f -n "__fish_seen_subcommand_from mcp; and not __fish_seen_subcommand_from add list auth logout debug" -a auth -d "authenticate with an OAuth-enabled MCP server"
complete -c opencode -f -n "__fish_seen_subcommand_from mcp; and not __fish_seen_subcommand_from add list auth logout debug" -a logout -d "remove OAuth credentials for an MCP server"
complete -c opencode -f -n "__fish_seen_subcommand_from mcp; and not __fish_seen_subcommand_from add list auth logout debug" -a debug -d "debug OAuth connection for an MCP server"
complete -c opencode -f -n "__fish_seen_subcommand_from 'mcp add'" -l url -x -d "URL for a remote MCP server"
complete -c opencode -f -n "__fish_seen_subcommand_from 'mcp add'" -l env -x -d "environment variable (KEY=VALUE)"
complete -c opencode -f -n "__fish_seen_subcommand_from 'mcp add'" -l header -x -d "HTTP header (KEY=VALUE)"
complete -c opencode -f -n "__fish_seen_subcommand_from 'mcp auth'; and not __fish_seen_subcommand_from list" -a list -d "list OAuth-capable MCP servers"

# ---- opencode debug ----
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a config -d "show resolved configuration"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a lsp -d "LSP debugging utilities"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a rg -d "ripgrep debugging utilities"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a file -d "file system debugging utilities"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a scrap -d "list all known projects"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a skill -d "list all available skills"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a snapshot -d "snapshot debugging utilities"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a startup -d "print startup timing"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a agent -d "show agent configuration details"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a v2 -d "debug v2 catalog and built-in plugins"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a info -d "show debug information"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a paths -d "show global paths"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and not __fish_seen_subcommand_from config lsp rg file scrap skill snapshot startup agent v2 info paths wait" -a wait -d "wait indefinitely (for debugging)"

# ---- opencode debug lsp ----
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and __fish_seen_subcommand_from lsp; and not __fish_seen_subcommand_from diagnostics symbols document-symbols" -a diagnostics -d "get diagnostics for a file"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and __fish_seen_subcommand_from lsp; and not __fish_seen_subcommand_from diagnostics symbols document-symbols" -a symbols -d "search workspace symbols"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and __fish_seen_subcommand_from lsp; and not __fish_seen_subcommand_from diagnostics symbols document-symbols" -a document-symbols -d "get symbols from a document"

# ---- opencode debug rg ----
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and __fish_seen_subcommand_from rg; and not __fish_seen_subcommand_from files search" -a files -d "list files using ripgrep"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and __fish_seen_subcommand_from rg; and not __fish_seen_subcommand_from files search" -a search -d "search file contents using ripgrep"

# ---- opencode debug file ----
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and __fish_seen_subcommand_from file; and not __fish_seen_subcommand_from read list search" -a read -d "read file contents as JSON"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and __fish_seen_subcommand_from file; and not __fish_seen_subcommand_from read list search" -a list -d "list files in a directory"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and __fish_seen_subcommand_from file; and not __fish_seen_subcommand_from read list search" -a search -d "search files by query"

# ---- opencode debug snapshot ----
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and __fish_seen_subcommand_from snapshot; and not __fish_seen_subcommand_from track patch diff" -a track -d "track current snapshot state"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and __fish_seen_subcommand_from snapshot; and not __fish_seen_subcommand_from track patch diff" -a patch -d "show patch for a snapshot hash"
complete -c opencode -f -n "__fish_seen_subcommand_from debug; and __fish_seen_subcommand_from snapshot; and not __fish_seen_subcommand_from track patch diff" -a diff -d "show diff for a snapshot hash"
