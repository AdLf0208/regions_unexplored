#!/usr/bin/env bash
# Focused, fail-capable parity leg for ONE already-carried configured feature:
# regions_unexplored:disk_sand (minecraft:disk, fallback state minecraft:sand).
# The full tools/e2e.sh asserts one feature per converted family; this leg adds
# the second disk feature with a parsed block count and two independent reds.
#
#   default      PASS + EXIT:0  (disk_sand places minecraft:sand, count > 0)
#   CONTROL=1    FAIL + EXIT:1  (unmodded game does not know the feature id)
#   SELFTEST=1   FAIL + EXIT:1  (ask the feature for a block it never places)
set -euo pipefail

CLONE=${CLONE:-$PWD}
PORT=${PORT:-$CLONE}
CONTENT=${CONTENT:-$PORT/content/carry}
RES=${RES:-${HORIZON_RES}}
SOCK=${SOCK:-/tmp/opencode/ru-disk-sand.sock}
CONTROL=${CONTROL:-0}
SELFTEST=${SELFTEST:-0}
E2E_TMP=${E2E_TMP:-/tmp/opencode}

[ -x "${CTL:-}" ] || { echo "missing horizon-ctl: ${CTL:-}" >&2; exit 1; }
[ -x "${GAME:-}" ] || { echo "missing horizon-client: ${GAME:-}" >&2; exit 1; }
[ -d "$RES/assets" ] || { echo "missing prepared resources: $RES" >&2; exit 1; }
[ -f "$CONTENT/horizon-mod.toml" ] || { echo "missing content mod: $CONTENT" >&2; exit 1; }

SCRATCH=$(mktemp -d "$E2E_TMP/ru-disk-sand-home.XXXXXX")
export HORIZON_HOME=$SCRATCH/game HORIZON_LAUNCHER_HOME=$SCRATCH/launcher
export XDG_DATA_HOME=$SCRATCH/data XDG_CONFIG_HOME=$SCRATCH/config HORIZON_NO_AUDIO=1
mkdir -p "$(dirname "$SOCK")"; rm -f "$SOCK"
cd "$SCRATCH"

ctl() { "$CTL" --socket "$SOCK" "$@"; }
end() { ctl command "execute in minecraft:the_end run $1"; }
fail() { echo "FAIL: $*" >&2; exit 1; }
cleanup() { rc=$?; ctl quit >/dev/null 2>&1 || true; sleep 1; rm -rf "$SCRATCH" || true; echo "EXIT:$rc"; }
trap cleanup EXIT

DEV_MOD_ARGS=(--dev-mod "$CONTENT")
[ "$CONTROL" = 1 ] && DEV_MOD_ARGS=()
echo "== launch $([ "$CONTROL" = 1 ] && echo 'UNMODDED CONTROL' || echo 'modded') disk_sand leg =="

"$CTL" --socket "$SOCK" launch --game "$GAME" --world RuDiskSand --seed 20261107 \
    --creative --offscreen --wait --game-dir "$SCRATCH/game" --resources "$RES" \
    "${DEV_MOD_ARGS[@]}" > "$SCRATCH/launch.json" 2> "$SCRATCH/launch.err" \
    || fail "the game did not launch: $(cat "$SCRATCH/launch.json")"
jq -c '{dimension, creative, ok: .launch.ok}' "$SCRATCH/launch.json"
ctl wait-ready 180 >/dev/null || fail "the game did not become ready"

# The unmodded control: with no content mod the id is absent from the feature
# registry, so /place feature answers "Can't find element ... in registry".
if [ "$CONTROL" = 1 ]; then
    red=$(ctl command "place feature regions_unexplored:disk_sand 100 83 100" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:disk_sand -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:disk_sand"
    fail "CONTROL: the unmodded game does not know regions_unexplored:disk_sand"
fi

# Prepared site in The End: stone at y=79, air y=80-96, a dirt disk y=80-82 for
# the disk feature to replace (minecraft:disk's target list names minecraft:dirt).
end "forceload add 80 80 120 120" >/dev/null
end "tp @s 100.5 84 100.5" >/dev/null
ctl wait 40 >/dev/null
for _ in $(seq 1 20); do
    [ "$(ctl state | jq -r '.dimension')" = minecraft:the_end ] && break
    ctl wait 10 >/dev/null
done
[ "$(ctl state | jq -r '.dimension')" = minecraft:the_end ] \
    || fail "the player is in $(ctl state | jq -r '.dimension'), not minecraft:the_end"
echo "player in the_end at the disk_sand site"
end "fill 90 79 90 110 79 110 minecraft:stone" >/dev/null
end "fill 90 80 90 110 96 110 minecraft:air" >/dev/null
end "fill 90 80 90 110 82 110 minecraft:dirt" >/dev/null
ctl wait 10 >/dev/null

WANT=minecraft:sand
[ "$SELFTEST" = 1 ] && WANT=minecraft:diamond_block
reply=$(ctl command "place feature regions_unexplored:disk_sand 100 83 100" 2>&1 || true)
echo "regions_unexplored:disk_sand -> $(echo "$reply" | jq -r '.chat[0]' 2>/dev/null | head -c 90)"
grep -q 'Placed' <<<"$reply" || fail "disk_sand: /place feature did not place: $reply"

got=$(ctl command "fill 90 79 90 110 96 110 minecraft:air replace $WANT" \
      | jq -r '.chat[0] // ""')
echo "  disk: $WANT -> $got"
grep -q 'Successfully filled' <<<"$got" || fail "disk_sand placed no $WANT ($got)"

echo "PASS: regions_unexplored:disk_sand places $WANT, counted with fillreplace as $got"
exit 0
