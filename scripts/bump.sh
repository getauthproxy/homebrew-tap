#!/usr/bin/env bash
# Keep the formulas on the latest release of their source repository.
#
#   scripts/bump.sh [--verify] [Formula/<name>.rb ...]     (default: every formula)
#
# For each formula, the source repository is read from its release URLs
# (https://github.com/<owner>/<repo>/releases/download/v<version>/<asset>). If the repository is
# public and its latest published release (not a draft or a prerelease) is newer than the formula,
# the URLs and sha256 lines are rewritten from that release's SHA256SUMS. A repository that is
# private, invisible to the token or without a release is skipped, so a formula can wait in the
# tap until its source goes public. Running it again changes nothing.
#
# --verify only checks that every URL of the formulas downloads and matches its sha256.
#
# Prints one "<formula> <old> <new>" line per bumped formula on stdout (logs go to stderr).
# Needs gh (authenticated with GH_TOKEN in Actions), curl, and shasum or sha256sum.
set -euo pipefail

cd "$(dirname "$0")/.."

verify=false
if [ "${1:-}" = "--verify" ]; then verify=true; shift; fi
if [ "$#" -eq 0 ]; then set -- Formula/*.rb; fi

log() { printf '%s\n' "$*" >&2; }

sha256() {
  if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d' ' -f1
}

url_re='https://github\.com/([^/]+/[^/]+)/releases/download/v([^/]+)/([^/"]+)'

# Download every URL of a formula and compare it with the sha256 line that follows it.
verify_formula() {
  local file="$1" tmp url want got failed=0
  tmp="$(mktemp -d)"
  while read -r url want; do
    curl -fsSL --retry 3 -o "$tmp/asset" "$url"
    got="$(sha256 "$tmp/asset")"
    if [ "$got" = "$want" ]; then
      log "ok        $url"
    else
      log "MISMATCH  $url: formula $want, download $got"
      failed=1
    fi
  done < <(awk '
    /^ *url "https:\/\/github\.com\// { gsub(/"/, "", $2); url = $2; next }
    /^ *sha256 "/ && url != "" { gsub(/"/, "", $2); print url, $2; url = "" }
  ' "$file")
  rm -rf "$tmp"
  return "$failed"
}

for file in "$@"; do
  name="$(basename "$file" .rb)"
  if $verify; then
    verify_formula "$file"
    continue
  fi

  first_url="$(grep -m1 -oE "$url_re" "$file" || true)"
  if [[ ! "$first_url" =~ $url_re ]]; then
    log "$name: no GitHub release URL, skipping"
    continue
  fi
  repo="${BASH_REMATCH[1]}"
  current="${BASH_REMATCH[2]}"

  if ! private="$(gh api "repos/$repo" --jq .private 2>/dev/null)" || [ "$private" != "false" ]; then
    log "$name: $repo is private or not visible, skipping"
    continue
  fi
  if ! tag="$(gh api "repos/$repo/releases/latest" --jq .tag_name 2>/dev/null)" || [ -z "$tag" ]; then
    log "$name: $repo has no published release, skipping"
    continue
  fi
  latest="${tag#v}"

  if [ "$latest" = "$current" ]; then
    log "$name: up to date ($current)"
    continue
  fi
  if [ "$(printf '%s\n%s\n' "$current" "$latest" | sort -V | tail -n1)" != "$latest" ]; then
    log "$name: formula $current is ahead of the latest release $latest, leaving it"
    continue
  fi

  sums="$(curl -fsSL --retry 3 "https://github.com/$repo/releases/download/$tag/SHA256SUMS")"
  tmp="$(mktemp)"
  # Rewrite each release URL to the new tag and the sha256 line after it from SHA256SUMS.
  SUMS="$sums" awk -v repo="$repo" -v tag="$tag" '
    BEGIN {
      n = split(ENVIRON["SUMS"], lines, "\n")
      for (i = 1; i <= n; i++) { split(lines[i], f, /[ \t*]+/); if (f[2] != "") sum[f[2]] = f[1] }
      prefix = "https://github.com/" repo "/releases/download/"
    }
    index($0, "url \"" prefix) {
      start = index($0, prefix) + length(prefix)
      rest = substr($0, start)
      asset = substr(rest, index(rest, "/") + 1)
      sub(/".*/, "", asset)
      if (!(asset in sum)) { print "SHA256SUMS of " tag " has no " asset > "/dev/stderr"; exit 1 }
      print substr($0, 1, start - 1) tag "/" asset "\""
      pending = asset
      next
    }
    /^ *sha256 "/ && pending != "" {
      sub(/"[0-9a-f]*"/, "\"" sum[pending] "\"")
      pending = ""
    }
    { print }
  ' "$file" >"$tmp"
  mv "$tmp" "$file"

  verify_formula "$file"
  log "$name: bumped $current -> $latest"
  printf '%s %s %s\n' "$name" "$current" "$latest"
done
