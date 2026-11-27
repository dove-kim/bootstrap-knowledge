#!/usr/bin/env bash
# Build the submission ZIP for the OpenAI plugin directory (skills-only upload).
# Read-only with respect to the repository: it only writes under dist/.
set -euo pipefail

cd "$(dirname "$0")"

VERSION=$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' .claude-plugin/plugin.json | head -1)
NAME=$(sed -n 's/.*"name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' .claude-plugin/plugin.json | head -1)
OUT="dist/${NAME}-${VERSION}.zip"

# The two manifests carry the version independently; a release that updates only
# one of them ships a ZIP whose name does not match its own contents.
CODEX_VERSION=$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' .codex-plugin/plugin.json | head -1)
if [ "$VERSION" != "$CODEX_VERSION" ]; then
  echo "version mismatch: .claude-plugin/plugin.json is $VERSION, .codex-plugin/plugin.json is $CODEX_VERSION" >&2
  exit 1
fi

rm -rf dist/stage "$OUT"
mkdir -p dist/stage

cp -r skills dist/stage/
cp -r assets dist/stage/
mkdir -p dist/stage/.claude-plugin dist/stage/.codex-plugin
cp .claude-plugin/plugin.json dist/stage/.claude-plugin/
cp .codex-plugin/plugin.json dist/stage/.codex-plugin/
cp README.md LICENSE dist/stage/

if command -v zip >/dev/null 2>&1; then
  ( cd dist/stage && zip -q -r "../${NAME}-${VERSION}.zip" . -x '*.DS_Store' )
elif command -v python3 >/dev/null 2>&1 || command -v python >/dev/null 2>&1; then
  PY=$(command -v python3 || command -v python)
  "$PY" -I -c "import shutil,sys; shutil.make_archive(sys.argv[1], 'zip', sys.argv[2])" "dist/${NAME}-${VERSION}" dist/stage
else
  echo "need zip or python to build the archive" >&2; exit 1
fi
rm -rf dist/stage

echo "built $OUT"
if command -v unzip >/dev/null 2>&1; then
  unzip -l "$OUT"
else
  PY=$(command -v python3 || command -v python)
  "$PY" -I -c "import zipfile,sys; [print(n) for n in zipfile.ZipFile(sys.argv[1]).namelist()]" "$OUT"
fi
