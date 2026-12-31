#!/bin/sh
# Builds this example site and the test site of Apprehension, and validates the HTML.
# Usage: APPREHENSION=/path/to/apprehension VNU_JAR=/path/to/vnu.jar tests/test.sh
# Needs Hugo and, for HTML validation, Java.
set -eu
theme=$(cd "$(dirname "$0")/.." && pwd)
base=$(cd "${APPREHENSION:-$theme/../apprehension}" && pwd)
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
mkdir "$out/themes"
cp -R "$theme" "$out/themes/hugo-steam-green"
cp -R "$base" "$out/themes/apprehension"

build() {
  hugo build --source "$1" --themesDir "$out/themes" \
    --theme hugo-steam-green,apprehension --destination "$2" \
    --noBuildLock --panicOnWarning --printI18nWarnings
}
build "$out/themes/hugo-steam-green/exampleSite" "$out/public/example"
build "$out/themes/apprehension/tests/site" "$out/public/elements"

for page in example/index.html example/posts/steam-green-design/index.html \
  example/posts/how-markdown-works/index.html elements/posts/elements/index.html; do
  grep -q 'rel="\{0,1\}stylesheet' "$out/public/$page" || { echo "$page: no stylesheet"; exit 1; }
done
grep -q 'class="chroma"' "$out/public/example/posts/steam-green-design/index.html" || { echo "no colors for code"; exit 1; }

if [ -n "${VNU_JAR:-}" ]; then
  java -jar "$VNU_JAR" --skip-non-html "$out/public"
  echo "HTML validation passed"
else
  echo "HTML validation skipped: VNU_JAR is not set"
fi
if [ -n "${KEEP:-}" ]; then cp -R "$out/public" "$KEEP"; fi
