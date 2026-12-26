#!/usr/bin/env bash
# Builds and tests the projects that use jariko against the jariko in this working copy:
#   jariko (this repo) -> jardis (jardis-server) -> kokos-sdk-java-rpgle
# They are expected as sibling folders of this repo. Each client is built from a fresh clone of the
# origin/develop it has fetched (run "git fetch" in them first), so their working copies are never touched.
# Everything is installed in a separate Maven repository inside the work folder: ~/.m2 is never changed.
#
# Usage: scripts/check-clients.sh [work-folder]     (default: build/check-clients)
# Exit code 0 when every build and test passes.
set -uo pipefail

JARIKO=$(cd "$(dirname "$0")/.." && pwd)
PARENT=$(dirname "$JARIKO")
WORK=$(mkdir -p "${1:-$JARIKO/build/check-clients}" && cd "${1:-$JARIKO/build/check-clients}" && pwd)
M2="$WORK/m2"
MVN=(mvn -B -nsu -Dmaven.repo.local="$M2")
LOGS="$WORK/logs"
mkdir -p "$M2" "$LOGS"
status=0

step() { echo "== $1"; }
run() { # run <name> <dir> <command...>: logs to $LOGS/<name>.log, prints the outcome
  local name=$1 dir=$2; shift 2
  if (cd "$dir" && "$@") > "$LOGS/$name.log" 2>&1; then
    echo "   ok: $name"
  else
    echo "   FAILED: $name (see $LOGS/$name.log)"; status=1
  fi
}
fresh_clone() { # fresh_clone <sibling-repo>: clone of its origin/develop into $WORK/<sibling-repo>
  local repo=$1 src="$PARENT/$1"
  [[ -d "$src/.git" ]] || { echo "   FAILED: $src not found"; status=1; return 1; }
  rm -rf "${WORK:?}/$repo"
  git clone -q --no-checkout "$src" "$WORK/$repo" &&
    git -C "$WORK/$repo" fetch -q "$src" refs/remotes/origin/develop &&
    git -C "$WORK/$repo" checkout -q --detach FETCH_HEAD &&
    echo "   $repo at $(git -C "$WORK/$repo" log --oneline -1)"
}

# The snapshots of an earlier run would hide the current ones (reload) or stand in for a jariko that no longer builds
rm -rf "$M2/io/github/smeup"

step "jariko: publish to $M2"
run jariko "$JARIKO" ./gradlew -q publishToMavenLocal -Dmaven.repo.local="$M2"
[[ $status -eq 0 ]] || { echo "   clients not tested: there is no jariko to test them with"; exit $status; }

step "jardis: build and test"
fresh_clone jardis && run jardis "$WORK/jardis/jardis-server" "${MVN[@]}" install

step "kokos-sdk-java-rpgle: build and test"
fresh_clone kokos-sdk-java-rpgle && run kokos-sdk "$WORK/kokos-sdk-java-rpgle" "${MVN[@]}" install

for log in "$LOGS"/*.log; do
  grep -hE "Tests run:.*Fail" "$log" | tail -1 | sed "s|^|   $(basename "$log" .log): |"
done
exit $status
