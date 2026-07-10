function sessions --description "List opencode sessions with titles and IDs"
    opencode session list --format json 2>/dev/null | python3 -c "
import sys, json, datetime
sessions = json.load(sys.stdin)
if not sessions:
    print('No sessions found')
    sys.exit(0)

# Sort by updated time descending
sessions.sort(key=lambda s: s.get('updated', 0), reverse=True)

print(f'{\"Session ID\":<30} {\"Title\":<50} {\"Updated\":<20}')
print('─' * 100)
for s in sessions:
    sid = s.get('id', '')
    title = s.get('title', '')[:48]
    ts = s.get('updated', 0) / 1000
    dt = datetime.datetime.fromtimestamp(ts)
    updated = dt.strftime('%Y-%m-%d %H:%M')
    print(f'{sid:<30} {title:<50} {updated:<20}')
print()
print('Usage: opencode -s <session-id>')
" 2>/dev/null
end
