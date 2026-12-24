#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

fail=0

echo "== 1/5 skill whitelist =="
expected="$(cat <<'EOF'
skills/engineering/ask-matt
skills/engineering/domain-modeling
skills/engineering/setup-matt-pocock-skills
skills/engineering/to-spec
skills/engineering/to-tickets
skills/productivity/grill-me
skills/productivity/grilling
skills/productivity/handoff
EOF
)"
actual="$(find skills -type f -name SKILL.md | sed 's|/SKILL.md$||' | sort)"
if [ "$actual" = "$expected" ]; then
  echo "PASS: exactly 8 whitelisted skill directories"
else
  echo "FAIL: skills do not match the whitelist"
  echo "--- expected ---"
  printf '%s\n' "$expected"
  echo "--- actual ---"
  printf '%s\n' "$actual"
  fail=1
fi

echo "== 2/5 SKILL.md frontmatter =="
if command -v ruby >/dev/null 2>&1; then
  if ruby -ryaml - "$ROOT" <<'RB'
root = ARGV[0]
files = Dir.glob(File.join(root, "skills", "**", "SKILL.md")).sort
errors = []

files.each do |path|
  rel = path.sub("#{root}/", "")
  dir_name = File.basename(File.dirname(path))
  text = File.read(path, encoding: "UTF-8")
  match = text.match(/\A---\r?\n(.*?)\r?\n---(?:\r?\n|\z)/m)
  unless match
    errors << "#{rel}: missing or malformed frontmatter"
    next
  end

  begin
    data = YAML.safe_load(match[1], permitted_classes: [], aliases: false)
    unless data.is_a?(Hash)
      errors << "#{rel}: frontmatter is not a mapping"
      next
    end

    %w[name description].each do |key|
      value = data[key]
      if !value.is_a?(String) || value.strip.empty?
        errors << "#{rel}: missing or empty #{key}"
      end
    end

    if data["name"].is_a?(String)
      unless data["name"].match?(/\A[a-z0-9-]+\z/)
        errors << "#{rel}: name must use lowercase letters, numbers, and hyphens"
      end
      if data["name"] != dir_name
        errors << "#{rel}: name #{data["name"].inspect} does not match directory #{dir_name.inspect}"
      end
    end
  rescue => e
    errors << "#{rel}: invalid YAML: #{e.message}"
  end
end

if errors.empty?
  puts "OK: #{files.length} SKILL.md frontmatter blocks parsed with name and description"
else
  puts errors
  exit 1
end
RB
  then
    echo "PASS: frontmatter is valid YAML with name and description"
  else
    echo "FAIL: frontmatter validation failed"
    fail=1
  fi
else
  if python3 - "$ROOT" <<'PY'
import os
import re
import sys

root = sys.argv[1]
files = []
for dirpath, _dirnames, filenames in os.walk(os.path.join(root, "skills")):
    if "SKILL.md" in filenames:
        files.append(os.path.join(dirpath, "SKILL.md"))
files.sort()
errors = []

for path in files:
    rel = os.path.relpath(path, root)
    dir_name = os.path.basename(os.path.dirname(path))
    with open(path, encoding="utf-8") as handle:
        text = handle.read()
    lines = text.splitlines()
    if not lines or lines[0].strip() != "---":
        errors.append(f"{rel}: missing opening frontmatter delimiter")
        continue
    end = None
    for index in range(1, len(lines)):
        if lines[index].strip() == "---":
            end = index
            break
    if end is None:
        errors.append(f"{rel}: missing closing frontmatter delimiter")
        continue

    data = {}
    for number, line in enumerate(lines[1:end], start=2):
        if not line.strip() or line.lstrip().startswith("#"):
            continue
        if line[:1].isspace():
            errors.append(f"{rel}:{number}: indented frontmatter is not supported")
            continue
        match = re.match(r"^([A-Za-z0-9_-]+):\s*(.*)$", line)
        if not match:
            errors.append(f"{rel}:{number}: invalid YAML line")
            continue
        key, value = match.group(1), match.group(2).strip()
        if not value:
            errors.append(f"{rel}:{number}: empty value for {key}")
            continue
        if len(value) >= 2 and value[0] == value[-1] and value[0] in "\"'":
            value = value[1:-1]
        data[key] = value

    for key in ("name", "description"):
        if not data.get(key):
            errors.append(f"{rel}: missing {key}")
    name = data.get("name", "")
    if name and not re.fullmatch(r"[a-z0-9-]+", name):
        errors.append(f"{rel}: name must use lowercase letters, numbers, and hyphens")
    if name and name != dir_name:
        errors.append(f"{rel}: name {name!r} does not match directory {dir_name!r}")

if errors:
    print("\n".join(errors))
    sys.exit(1)
print(f"OK: {len(files)} SKILL.md frontmatter blocks have name and description")
PY
  then
    echo "PASS: frontmatter has name and description"
  else
    echo "FAIL: frontmatter validation failed"
    fail=1
  fi
fi

echo "== 3/5 plugin manifests =="
json_files=()
while IFS= read -r file; do
  [ -n "$file" ] && json_files+=("$file")
done < <(find .claude-plugin .factory-plugin -type f -name '*.json' 2>/dev/null | sort)

if [ "${#json_files[@]}" -eq 0 ]; then
  echo "FAIL: no manifest JSON files found"
  fail=1
else
  manifest_ok=1
  for file in "${json_files[@]}"; do
    if ! python3 -m json.tool "$file" >/dev/null; then
      echo "FAIL: invalid JSON: $file"
      manifest_ok=0
    fi
  done

  if ! python3 - "$ROOT" "${json_files[@]}" <<'PY'
import json
import os
import sys

root = sys.argv[1]
files = sys.argv[2:]
errors = []

for rel in files:
    path = os.path.join(root, rel)
    try:
        with open(path, encoding="utf-8") as handle:
            data = json.load(handle)
    except Exception as exc:
        errors.append(f"{rel}: cannot load JSON: {exc}")
        continue

    def check_path(value, label):
        if not isinstance(value, str) or not value:
            errors.append(f"{rel}: {label} must be a non-empty path string")
            return
        if value.startswith(("http://", "https://")):
            return
        target = os.path.normpath(os.path.join(root, value))
        if not os.path.exists(target):
            errors.append(f"{rel}: declared path does not exist: {value}")

    if isinstance(data, dict):
        skills = data.get("skills")
        if skills is not None:
            if not isinstance(skills, list):
                errors.append(f"{rel}: skills must be an array")
            else:
                for item in skills:
                    check_path(item, "skills entry")

        plugins = data.get("plugins")
        if plugins is not None:
            if not isinstance(plugins, list):
                errors.append(f"{rel}: plugins must be an array")
            else:
                for index, plugin in enumerate(plugins):
                    if not isinstance(plugin, dict):
                        errors.append(f"{rel}: plugins[{index}] must be an object")
                        continue
                    if "source" in plugin:
                        source = plugin["source"]
                        if isinstance(source, str):
                            check_path(source, f"plugins[{index}].source")
                        elif isinstance(source, dict):
                            pass
                        else:
                            errors.append(f"{rel}: plugins[{index}].source must be a string or object")

        icon = data.get("icon")
        if icon is not None:
            check_path(icon, "icon")

if errors:
    print("\n".join(errors))
    sys.exit(1)
print(f"OK: checked declared paths in {len(files)} manifest files")
PY
  then
    manifest_ok=0
  fi

  if [ "$manifest_ok" -eq 1 ]; then
    echo "PASS: ${#json_files[@]} manifest files parse and declared paths exist"
  else
    echo "FAIL: manifest validation failed"
    fail=1
  fi
fi

echo "== 4/5 deleted skill keywords =="
pattern='grill-with-docs|wayfinder|implement-spec|improve-codebase-architecture|diagnosing-bugs|to-questionnaire'
tmp="$(mktemp)"
trap 'rm -f "$tmp" "$tmp.rg" "$tmp.ask"' EXIT
awk '
  /<!-- verify-fork:boundary:start -->/ { skip=1; next }
  /<!-- verify-fork:boundary:end -->/ { skip=0; next }
  !skip { print }
' skills/engineering/ask-matt/SKILL.md > "$tmp"

keyword_ok=1
if rg -n --hidden \
  --glob '!.git/**' \
  --glob '!scripts/verify-fork.sh' \
  --glob '!README.md' \
  --glob '!skills/engineering/ask-matt/SKILL.md' \
  "$pattern" . > "$tmp.rg"; then
  echo "FAIL: deleted skill keyword found:"
  cat "$tmp.rg"
  keyword_ok=0
else
  status=$?
  if [ "$status" -ne 1 ]; then
    echo "FAIL: rg failed with status $status"
    keyword_ok=0
  fi
fi

if rg -n "$pattern" "$tmp" > "$tmp.ask"; then
  echo "FAIL: deleted skill keyword found in ask-matt outside the boundary section:"
  cat "$tmp.ask"
  keyword_ok=0
else
  status=$?
  if [ "$status" -ne 1 ]; then
    echo "FAIL: rg failed on ask-matt with status $status"
    keyword_ok=0
  fi
fi

if [ "$keyword_ok" -eq 1 ]; then
  echo "PASS: zero hits for deleted skill keywords"
else
  fail=1
fi

echo "== 5/5 size limits =="
readme_lines="$(wc -l < README.md | tr -d ' ')"
ask_lines="$(wc -l < skills/engineering/ask-matt/SKILL.md | tr -d ' ')"
if [ "$readme_lines" -le 80 ] && [ "$ask_lines" -le 60 ]; then
  echo "PASS: README.md ${readme_lines} lines, ask-matt ${ask_lines} lines"
else
  echo "FAIL: README.md must be <= 80 lines (got ${readme_lines}) and ask-matt must be <= 60 lines (got ${ask_lines})"
  fail=1
fi

if [ "$fail" -ne 0 ]; then
  echo "Verification failed."
  exit 1
fi
echo "All checks passed."
