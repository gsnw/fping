#!/bin/sh
set -eu
trap 'rm -f lcov-all.info lcov-filtered.info' EXIT

rm -f src/*_test.gcda src/*_test.gcno test/*_test.gcda test/*_test.gcno build/src/*_test.gcda build/src/*_test.gcno 2>/dev/null || true

SRC_ROOT="$(pwd -P)"
BUILD_DIR="."
if [ ! -f "$SRC_ROOT/src/main.c" ] && [ -f "$SRC_ROOT/../src/main.c" ]; then
  SRC_ROOT="$(cd "$SRC_ROOT/.." && pwd -P)"
fi

for candidate in "$SRC_ROOT/build" "$SRC_ROOT/fping" "$SRC_ROOT"; do
  if find "$candidate" -name '*.gcda' -print -quit 2>/dev/null | grep -q .; then
    BUILD_DIR="$candidate"
    break
  fi
done

lcov --capture \
     --directory "$BUILD_DIR" \
     --base-directory "$SRC_ROOT" \
     --ignore-errors unsupported \
     -o lcov-all.info

lcov --remove lcov-all.info -o lcov-filtered.info \
    --ignore-errors unsupported \
    '/Library/*' \
    '/Applications/*' \
    '/opt/*' \
    '/usr/*' \
    '*/optparse.c' \
    '*/test/*_test.c' \
    '*/src/*_test.c'

# Normalize runner workspace paths so Coveralls-Finish resolves SF: entries across OSes
+# Normalize runner workspace paths so Coveralls-Finish resolves SF: entries across OSes
+awk -v src_root="$SRC_ROOT/" -v runner_prefix="/Users/runner/work/fping/fping/" '
  /^SF:/ {
    path = substr($0, 4)
    if (index(path, src_root) == 1) {
      path = substr(path, length(src_root) + 1)
    } else if (index(path, runner_prefix) == 1) {
      path = substr(path, length(runner_prefix) + 1)
    }
    sub(/^\.\//, "", path)
    print "SF:" path
    next
  }
  { print }
' lcov-filtered.info > lcov.info
