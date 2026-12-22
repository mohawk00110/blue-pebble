#!/usr/bin/env bash
# Build gitleaks from ci/gotools (a pinned Go tools module), then check that
# nothing in this repo turns on archive scanning.
#
# Why: gitleaks 8.30.1 (the newest release) pins dependencies with known,
# fixable flaws: a CISA KEV flaw in brotli (GO-2026-6888) plus others in
# golang.org/x/crypto, x/text, x/sys, klauspost/compress, ulikunitz/xz and
# nwaples/rardecode. ci/gotools/go.mod builds the same gitleaks source with each
# of those moved to a fixed release, and ci/gotools/go.sum pins every module's
# checksum (also verified against the Go checksum database). Dependabot (gomod,
# /ci/gotools) proposes new fixes and new gitleaks releases as reviewed PRs.
#
# Usage: bash ci/install-gitleaks.sh [BIN_DIR]   (default: $(go env GOPATH)/bin)
# Back-out: revert the PR that added ci/gotools.
set -euo pipefail

GITLEAKS_MODULE="github.com/zricethezav/gitleaks/v8"
BROTLI_MODULE="github.com/andybalholm/brotli"
BROTLI_FLOOR="1.2.7"   # first brotli release with the GO-2026-6888 fix

ci_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tools="$ci_dir/gotools"
BIN="${1:-$(go env GOPATH)/bin}"
mkdir -p "$BIN"
BIN="$(cd "$BIN" && pwd)"

# 1. Build at exactly the versions go.mod and go.sum pin. -mod=readonly means
#    the build fails rather than quietly changing either file.
version="$(go list -C "$tools" -mod=readonly -m -f '{{.Version}}' "$GITLEAKS_MODULE")"
go build -C "$tools" -mod=readonly -trimpath \
  -ldflags "-X ${GITLEAKS_MODULE}/version.Version=${version#v}+patched-deps" \
  -o "$BIN/gitleaks" "$GITLEAKS_MODULE"

# 2. Prove the binary carries a fixed brotli, not the one gitleaks pins.
built="$(go version -m "$BIN/gitleaks" | awk -v m="$BROTLI_MODULE" '$1 == "dep" && $2 == m {print $3}')"
lowest="$(printf '%s\n%s\n' "$BROTLI_FLOOR" "${built#v}" | sort -V | head -n1)"
if [[ -z "$built" || "$lowest" != "$BROTLI_FLOOR" ]]; then
  echo "gitleaks was built with brotli '${built:-missing}', need v${BROTLI_FLOOR} or later" >&2
  exit 1
fi
echo "installed gitleaks ${version} (patched dependencies, ${BROTLI_MODULE} ${built}) at $BIN/gitleaks"

# 3. Guard: archive scanning stays off in this repo's CI, hooks and scripts.
if top="$(git rev-parse --show-toplevel 2>/dev/null)"; then
  rc=0
  git -C "$top" grep -n -e 'max-archive-depth' -- \
    .github .pre-commit-config.yaml .gitleaks.toml ci scripts Makefile \
    ':(exclude)ci/install-gitleaks.sh' || rc=$?
  case "$rc" in
    1) echo "guard: archive scanning is not enabled anywhere in this repo's CI, hooks or scripts" ;;
    0) echo "Archive scanning (--max-archive-depth) is set above. Keep it off." >&2
       exit 1 ;;
    *) echo "guard: git grep failed (exit $rc)" >&2
       exit 1 ;;
  esac
fi
