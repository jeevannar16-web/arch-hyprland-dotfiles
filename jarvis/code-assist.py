#!/usr/bin/env python3
import json
import os
import subprocess
import sys
import urllib.request
from pathlib import Path

IGNORE_DIRS = {
    '.git', 'node_modules', '__pycache__', '.venv', 'venv', '.env',
    '.cache', 'build', 'dist', 'target', '.next', '.svelte-kit',
    'yay', 'gopath', 'vendor', 'third_party', '.cargo', '.local',
    'pkg/mod', 'go/pkg', 'go/pkg/mod', '.config', '.mozilla',
    '.npm', '.yarn', '.bun', '.pnpm', '.nvm', '.rbenv', '.pyenv',
    '.gem', '.rustup', 'go', 'Library',
}
IGNORE_SEGMENTS = {'gopath', 'pkg/mod', 'node_modules', '.cache', 'composer', 'Library'}

MAX_FILES = 200

if len(sys.argv) > 1:
    folder = sys.argv[1]
else:
    home = os.path.expanduser("~")
    inp = input(f"Project folder [Enter to browse]: ").strip()
    if inp:
        folder = os.path.expanduser(inp)
    else:
        print("\nRecent project folders:")
        dirs = []
        seen = set()
        for base in [home + '/Desktop', home + '/Documents', home + '/Projects', home]:
            if os.path.isdir(base):
                for d in sorted(os.listdir(base)):
                    p = os.path.join(base, d)
                    if os.path.isdir(p) and not d.startswith('.') and p not in seen:
                        dirs.append(p)
                        seen.add(p)
        for i, d in enumerate(dirs, 1):
            print(f"  {i:2d}. {d.replace(home, '~')}")
        print()
        inp = input("Pick number or type full path: ").strip()
        if inp.isdigit():
            idx = int(inp) - 1
            folder = dirs[idx] if 0 <= idx < len(dirs) else home
        elif inp:
            folder = os.path.expanduser(inp)
        else:
            folder = home
model = sys.argv[2] if len(sys.argv) > 2 else "qwen2.5-coder:1.5b"

def find_files(base):
    files = []
    for root, dirs, names in os.walk(base):
        rel = os.path.relpath(root, base)
        parts = rel.split(os.sep)
        skip = False
        for d in list(dirs):
            if d.startswith('.'):
                dirs.remove(d)
                continue
            if d in IGNORE_DIRS:
                dirs.remove(d)
                continue
            if d == 'mod' and parts and parts[-1] in ('pkg', 'go'):
                dirs.remove(d)
                continue
        for p in parts:
            if p in IGNORE_SEGMENTS:
                skip = True
                break
        if skip:
            dirs.clear()
            continue
        for name in names:
            ext = Path(name).suffix
            if ext in {'.py', '.js', '.ts', '.jsx', '.tsx', '.rs', '.go',
                       '.java', '.c', '.cpp', '.h', '.hpp', '.lua', '.sh',
                       '.bash', '.zsh', '.toml', '.json', '.yaml', '.yml',
                       '.md', '.txt', '.cfg', '.conf', '.ini', '.css',
                       '.scss', '.html', '.svelte', '.vue', '.sql', '.rb',
                       '.php', '.swift', '.kt', '.dart', '.zig', '.tex',
                       '.r', '.m', '.mm'}:
                files.append(os.path.relpath(os.path.join(root, name), base))
            if len(files) >= MAX_FILES:
                return sorted(files)
    return sorted(files)

def read_file(path):
    try:
        with open(path, 'r', encoding='utf-8', errors='replace') as f:
            return f.read()
    except:
        return None

def call_ollama(prompt):
    data = json.dumps({"model": model, "prompt": prompt, "stream": False}).encode()
    req = urllib.request.Request(
        "http://localhost:11434/api/generate",
        data=data, headers={"Content-Type": "application/json"},
    )
    resp = json.loads(urllib.request.urlopen(req).read())
    return resp.get("response", "")

print(f"=== Code Assistant: {folder} ===")
print(f"Model: {model}")
print()

files = find_files(folder)
if not files:
    print("No source files found in this folder.")
    sys.exit(1)

if len(files) >= MAX_FILES:
    print(f"[{len(files)}+ files - showing first {MAX_FILES}]")
else:
    print(f"[{len(files)} files]")

for i, f in enumerate(files, 1):
    print(f"  {i:3d}. {f}")
print()

inp = input("Files to include (numbers/comma-separated, 'all', or 'top N'): ").strip()
selected = []
if inp.lower() == 'all':
    selected = files
elif inp.lower().startswith('top '):
    n = int(inp.split()[1])
    selected = files[:n]
else:
    for part in inp.split(','):
        part = part.strip()
        if '-' in part:
            a, b = part.split('-', 1)
            for i in range(int(a), int(b)+1):
                if 1 <= i <= len(files):
                    selected.append(files[i-1])
        elif part.isdigit():
            idx = int(part) - 1
            if 0 <= idx < len(files):
                selected.append(files[idx])

if not selected:
    print("No files selected.")
    sys.exit(0)

context_parts = []
for f in selected:
    content = read_file(os.path.join(folder, f))
    if content:
        context_parts.append(f"--- {f} ---\n{content}\n---")

print(f"\n[{len(selected)} files selected]")
print()

task = input("Describe what you want to do:\n> ").strip()
if not task:
    sys.exit(0)

prompt = f"""You are a coding assistant. Below are the relevant files from the project.

{chr(10).join(context_parts)}

Task: {task}

Write the complete code changes needed. If creating new files, specify the filename clearly. Output only the code and file paths."""

print("\n--- Generating ---\n")
response = call_ollama(prompt)
print(response)
print("\n--- Done ---")

lines = response.split('\n')
i = 0
while i < len(lines):
    line = lines[i]
    if line.startswith('--- ') and line.endswith(' ---'):
        fname = line[4:-4].strip()
        fpath = os.path.join(folder, fname)
        i += 1
        code_lines = []
        if i < len(lines) and lines[i].startswith('```'):
            i += 1
            while i < len(lines) and not lines[i].startswith('```'):
                code_lines.append(lines[i])
                i += 1
        if code_lines:
            ans = input(f"\nWrite to {fname}? (y/N): ").strip().lower()
            if ans == 'y':
                os.makedirs(os.path.dirname(fpath), exist_ok=True)
                with open(fpath, 'w') as f:
                    f.write('\n'.join(code_lines) + '\n')
                print(f"  -> Written to {fname}")
    i += 1
