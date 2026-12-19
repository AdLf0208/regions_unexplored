#!/usr/bin/env bash
# In-game check for the Regions Unexplored content port (844 blocks, 733 items,
# 71 biomes + 307 configured + 343 placed features carried as JSON).
# Minecraft 26.3 on the SDK pin 0b14f8a (launcher Nightly 2026-11-18).
#
# Content-only port (no native module): the unmodded game at the pin, launched
# with `--dev-mod content/carry`.
#
# Default run (offscreen, creative, The End):
#   0. tools/upgrade_shapes.py --check and tools/upgrade_features.py --check
#      prove every carried biome, advancement and feature is in the 26.3 shape
#      (and that the features live under worldgen/feature/, the folder 26.3
#      reads), then tools/verify_content.py compares
#      the carried folder mod with the 1.21.1 jar (block declarations,
#      templates, items, models/textures, recipes and their tags, loot, lang,
#      tags, worldgen counts and shapes, advancements);
#   1. the mod loads (no "content mods not loaded"), the level opens (no
#      "invalid world generation field"/"biome attributes" warnings), and the
#      content root's bundles hold 343 placed features, the 733-item creative
#      tab and all **71** regions_unexplored biomes, whose 26.3 `attributes`
#      carry the colours, sounds, particles and spawns;
#   2. all 844 carried ids `setblock` and read their default state back;
#   3. the patched state sets bind: 88 sign forms, 27 leaves, 33 saplings,
#      4 multiface flowers, 9 petal covers, 3 pointed blocks, 10 snowy
#      grass/podzol blocks, 2 farmland and 14 single-state blocks;
#   4. 10 representative items give (plain items, boat/chest boat, signs);
#   5. four recipes work in a real table (willow planks via the carried tag,
#      `#minecraft:planks`+`#c:yellow_dyes`, `#c:glass`+crystals, and the
#      restored magnolia-flower recipe), each with a wrong-ingredient control;
#   6. the 307 carried configured features register (26.3 reads
#      `worldgen/feature/`), and one feature per converted family **places its
#      block**: tree, random_patch, flower, simple_block, disk, huge mushroom,
#      ore, bamboo, waterlogged_vegetation_patch, block_blob (the retired
#      `forest_rock`) and random_selector, each counted with `fill … replace`
#      after `/place feature`; the second huge-mushroom feature
#      (`giant_red_mushroom`, converted to `minecraft:huge_red_mushroom`, which
#      had not been asserted before) places `minecraft:red_mushroom_block`;
#      the second disk feature (disk_sand) places minecraft:sand; the third
#      disk feature (disk_gravel) places minecraft:gravel; the second
#      waterlogged_vegetation_patch feature (moss_patch_with_water) places
#      minecraft:moss_block; the second simple_block feature (barrel_cactus)
#      places regions_unexplored:barrel_cactus; the third simple_block feature
#      (white_snowbelle) places regions_unexplored:white_snowbelle and the same
#      fill against minecraft:diamond_block counts 0; the fourth simple_block
#      feature (day_lily) places regions_unexplored:day_lily; the fifth
#      simple_block feature (meadow_sage) places regions_unexplored:meadow_sage;
#      the sixth simple_block feature (daisy, through its configured
#      `patch_daisy`) places regions_unexplored:daisy; the seventh
#      simple_block feature (dorcel) places regions_unexplored:dorcel; the
#      eighth simple_block feature (patch_white_trillium) places
#      regions_unexplored:white_trillium; the ninth simple_block feature
#      (brimwood_shrub) places regions_unexplored:brimwood_shrub; the tenth
#      simple_block feature (patch_barley) places regions_unexplored:barley;
#      the eleventh simple_block feature (patch_hyssop) places
#      regions_unexplored:hyssop; the twelfth simple_block feature
#      (patch_tsubaki) places regions_unexplored:tsubaki; the thirteenth
#      simple_block feature (patch_brimsprout) places
#      regions_unexplored:brimsprout; the fourteenth simple_block feature
#      (patch_hibiscus) places regions_unexplored:hibiscus; the fifteenth
#      simple_block feature (patch_mallow) places regions_unexplored:mallow;
#      the sixteenth simple_block feature (patch_waratah) places
#      regions_unexplored:waratah; the seventeenth simple_block feature
#      (patch_ashen_grass) places regions_unexplored:ashen_grass; the
#      eighteenth simple_block feature (patch_alpha_rose) places
#      regions_unexplored:alpha_rose; the nineteenth simple_block feature
#      (bladed_grass_single) places regions_unexplored:bladed_grass; the
#      twentieth simple_block feature (patch_mycotoxic_daisy) places
#      regions_unexplored:mycotoxic_daisy; the twenty-first simple_block
#      feature (patch_cobalt_earlight) places
#      regions_unexplored:cobalt_earlight; the twenty-second simple_block
#      feature (patch_cave_hyssop) places regions_unexplored:cave_hyssop; the
#      twenty-third simple_block feature (patch_wilting_trillium) places
#      regions_unexplored:wilting_trillium; the twenty-fourth simple_block
#      feature (patch_cobalt_roots) places regions_unexplored:cobalt_roots;
#      the twenty-fifth simple_block feature (patch_glistering_sprout) places
#      regions_unexplored:glistering_sprout; the twenty-sixth
#      (patch_glistering_fern) places regions_unexplored:glistering_fern; the
#      twenty-seventh (patch_glister_spire) places regions_unexplored:glister_spire;
#      the twenty-eighth (patch_glistering_bloom) places regions_unexplored:glistering_bloom;
#      the twenty-ninth (patch_medium_grass) places regions_unexplored:medium_grass;
#      the thirtieth (patch_mycotoxic_grass) places regions_unexplored:mycotoxic_grass;
#      the thirty-first (patch_blackstone_cluster) places
#      regions_unexplored:blackstone_cluster; the thirty-second
#      (patch_windswept_grass) places regions_unexplored:windswept_grass; the
#      thirty-third (patch_prismoss_sprout) places
#      regions_unexplored:prismoss_sprout; the thirty-fourth (patch_snow_grass)
#      places regions_unexplored:frozen_grass; the thirty-fifth
#      (patch_salmonberry_bush) places regions_unexplored:salmonberry_bush;
#      the vanilla oak control places, and a kept Java-type feature (`ocean_rock`)
#      does not — the differential;
#   7. `/locate biome` transcript: a RU biome id **resolves** in the registry
#      ("Could not find a biome of type … within a reasonable distance": it is
#      registered, TerraBlender's placement is unported), while an unknown id is
#      refused by the registry ("Can't find element … of type
#      'minecraft:worldgen/biome'") — the differential for the fix;
#   8. controls: `give`/`setblock` of a made-up id fail.
#
# Modes:
#   default        the whole scenario; PASS + EXIT:0.
#   NEGATIVE=1     keeps the scenario and expects `ashen_dirt[smouldering=true]`
#                  to read `false`: the run MUST fail with `FAIL:` + EXIT:1,
#                  proving the state read-back is not vacuous.
#   CONTENT=<dir>  run against another content tree (tools/control_pre_fix.sh
#                  builds the 1.21.1-shape copy: the level must NOT open).
#   SELFTEST=1     inverts the newest patch_salmonberry_bush, patch_snow_grass, patch_prismoss_sprout, patch_windswept_grass, patch_blackstone_cluster, patch_mycotoxic_grass, patch_medium_grass, patch_glistering_bloom, patch_glister_spire, patch_glistering_fern, patch_glistering_sprout, patch_cobalt_roots, patch_wilting_trillium, patch_cave_hyssop, patch_cobalt_earlight, patch_mycotoxic_daisy,
#                  bladed_grass_single, patch_alpha_rose, patch_ashen_grass, patch_waratah,
#                  patch_mallow, patch_hibiscus, patch_brimsprout, patch_tsubaki, patch_hyssop,
#                  patch_barley, brimwood_shrub, patch_white_trillium, dorcel, daisy,
#                  meadow_sage, day_lily, white_snowbelle, barrel_cactus,
#                  disk_gravel, moss_patch_with_water, disk_sand and
#                  giant_red_mushroom assertions (expects a block that is never
#                  placed): the run MUST fail EXIT:1 (it stops at the first one,
#                  patch_salmonberry_bush).
#   CONTROL=1      launches the unmodded game with no --dev-mod, so the mod's
#                  feature ids are unknown: the run MUST fail EXIT:1.
#   SKIP_VERIFY=1  skips the jar comparison (debugging only).
set -euo pipefail

CLONE=${CLONE:-$PWD}
PORT=${PORT:-$CLONE}
CONTENT=${CONTENT:-$PORT/content/carry}
RES=${RES:-${HORIZON_RES:-/home/adlf/Desktop/horizon/.local/horizon-client/26.3}}
SOCK=${SOCK:-/tmp/opencode/regions-unexplored-e2e.sock}
NEGATIVE=${NEGATIVE:-0}
SELFTEST=${SELFTEST:-0}
CONTROL=${CONTROL:-0}
SKIP_VERIFY=${SKIP_VERIFY:-0}
E2E_TMP=${E2E_TMP:-/tmp/opencode}

if [ -z "${CTL:-}" ] || [ -z "${GAME:-}" ]; then
    eval "$("$CLONE/ports/tools/shared-bin.sh" env)"
fi
[ -x "$CTL" ] || { echo "missing horizon-ctl: $CTL" >&2; exit 1; }
[ -x "$GAME" ] || { echo "missing horizon-client: $GAME" >&2; exit 1; }
[ -d "$RES/assets" ] || { echo "missing prepared resources: $RES" >&2; exit 1; }
[ -f "$CONTENT/horizon-mod.toml" ] || { echo "missing content mod: $CONTENT" >&2; exit 1; }

# The lists come from the patched declarations, the same files the game loads.
lists=$(
    python3 - "$CONTENT/data/regions_unexplored/horizon/block" <<'PY'
import json, sys, pathlib
root = pathlib.Path(sys.argv[1])
decl = {p.stem: json.loads(p.read_text()) for p in root.glob("*.json")}
def names(pred):
    return sorted(n for n, d in decl.items() if pred(n, d))
groups = {
    "ALL": sorted(decl),
    "SIGN": names(lambda n, d: n.endswith("_sign") and not n.endswith("_wall_sign")
                  and not n.endswith("_hanging_sign") and not n.endswith("_wall_hanging_sign")),
    "WALL_SIGN": names(lambda n, d: n.endswith("_wall_sign") and not n.endswith("_wall_hanging_sign")),
    "HANGING_SIGN": names(lambda n, d: n.endswith("_hanging_sign") and not n.endswith("_wall_hanging_sign")),
    "WALL_HANGING_SIGN": names(lambda n, d: n.endswith("_wall_hanging_sign")),
    "LEAVES": names(lambda n, d: d["template"] == "minecraft:oak_leaves" and n.endswith("_leaves")),
    "SAPLING": names(lambda n, d: n.endswith("_sapling") and not n.startswith("potted_")),
    "MULTIFACE": names(lambda n, d: d["template"] == "minecraft:glow_lichen"),
    "PETALS": names(lambda n, d: d["template"] == "minecraft:pink_petals"),
    "POINTED": names(lambda n, d: d["template"] == "minecraft:pointed_dripstone"),
    "SNOWY": names(lambda n, d: d["template"] in ("minecraft:grass_block", "minecraft:podzol")),
    "FARMLAND": names(lambda n, d: d["template"] == "minecraft:farmland"),
}
for k, v in groups.items():
    print(f"{k}=({' '.join(v)})")
PY
)
eval "$lists"

[ "${#ALL[@]}" -eq 844 ] || { echo "expected 844 blocks, found ${#ALL[@]}" >&2; exit 1; }
[ "${#SIGN[@]}" -eq 22 ] && [ "${#WALL_SIGN[@]}" -eq 22 ] \
    && [ "${#HANGING_SIGN[@]}" -eq 22 ] && [ "${#WALL_HANGING_SIGN[@]}" -eq 22 ] \
    || { echo "sign family lists are wrong" >&2; exit 1; }
[ "${#LEAVES[@]}" -eq 27 ] && [ "${#SAPLING[@]}" -eq 33 ] && [ "${#MULTIFACE[@]}" -eq 4 ] \
    && [ "${#PETALS[@]}" -eq 9 ] && [ "${#POINTED[@]}" -eq 3 ] \
    && [ "${#SNOWY[@]}" -eq 10 ] && [ "${#FARMLAND[@]}" -eq 2 ] \
    || { echo "state-family lists are wrong" >&2; exit 1; }

say() { echo "== $* =="; }
fail() { echo "FAIL: $*" >&2; exit 1; }

if [ "$SKIP_VERIFY" = 1 ]; then
    echo "== jar comparison skipped (SKIP_VERIFY=1) =="
else
    say "26.3 shapes: every carried biome, advancement and feature"
    python3 "$PORT/tools/upgrade_shapes.py" --check --content "$CONTENT" \
        || fail "the carried world data is not in 26.3's shape"
    python3 "$PORT/tools/upgrade_features.py" --check --content "$CONTENT" \
        || fail "the carried features are not in 26.3's shape"
    say "data fidelity: carried content vs the 1.21.1 jar"
    RU_CONTENT="$CONTENT" python3 "$PORT/tools/verify_content.py" || fail "verify_content.py failed"
fi

SCRATCH=$(mktemp -d "$E2E_TMP/regions-unexplored-home.XXXXXX")
export HORIZON_HOME=$SCRATCH/game
export HORIZON_LAUNCHER_HOME=$SCRATCH/launcher
export XDG_DATA_HOME=$SCRATCH/data
export XDG_CONFIG_HOME=$SCRATCH/config
export HORIZON_NO_AUDIO=1
mkdir -p "$(dirname "$SOCK")"
rm -f "$SOCK"
cd "$SCRATCH"

ctl() { "$CTL" --socket "$SOCK" "$@"; }
end() { ctl command "execute in minecraft:the_end run $1"; }
block_state() { ctl block "$1" "$2" "$3" | jq -r '.state // .block // "unknown"'; }
prop() { echo "$1" | grep -o "$2=[a-z0-9_]*" | head -1 | cut -d= -f2 || true; }
assert_prop() {
    local state=$1 key=$2 want=$3 got
    got=$(prop "$state" "$key")
    [ "$got" = "$want" ] || fail "$state: $key is '$got', expected '$want'"
}
# Read a position back. The client's copy of a chunk can be overwritten by
# chunk data that arrives after a setblock, so on a mismatch the same block is
# set again (a server update the client then receives). A wrong block can never
# converge, so this only absorbs streaming lag.
readback() { # x y z id [state]
    local x=$1 y=$2 z=$3 id=$4 state=${5:-$4} st i
    # Under a loaded box the client can show stale chunk data for several
    # seconds; widen the window so a set block converges. A genuinely wrong
    # id can never converge, so this does not weaken any assertion.
    for i in $(seq 1 12); do
        st=$(block_state "$x" "$y" "$z")
        case "$st" in "$id"*) echo "$st"; return 0 ;; esac
        ctl setblock "$x" "$y" "$z" "$state" >/dev/null 2>&1 || true
        ctl wait 10 >/dev/null
    done
    echo "$st"
}
place() { # x y z "id[props]"
    ctl setblock "$1" "$2" "$3" "$4" >/dev/null || fail "setblock $4 failed"
}

cleanup() {
    rc=$?
    ctl quit >/dev/null 2>&1 || true
    sleep 1
    rm -rf "$SCRATCH" || true
    echo "EXIT:$rc"
}
trap cleanup EXIT

DEV_MOD_ARGS=(--dev-mod "$CONTENT")
[ "$CONTROL" = 1 ] && DEV_MOD_ARGS=()
if [ "$CONTROL" = 1 ]; then
    say "launch UNMODDED CONTROL (no --dev-mod): the mod's feature ids must be unknown"
else
    say "launch (shared ${CTL%/horizon-ctl}, offscreen, creative, The End, --dev-mod content/carry)"
fi
if ! "$CTL" --socket "$SOCK" launch \
    --game "$GAME" --world RegionsUnexploredE2E --seed 20261107 --creative --offscreen --wait \
    --game-dir "$SCRATCH/game" --resources "$RES" "${DEV_MOD_ARGS[@]}" \
    > "$SCRATCH/launch.json" 2> "$SCRATCH/launch.err"; then
    # Keep the game's own reason in the log, then fail loudly: a server that
    # refuses a carried worldgen/advancement file never reaches the assertions.
    echo "launch reply: $(cat "$SCRATCH/launch.json" 2>/dev/null)" >&2
    grep -iE "invalid world generation|biome attributes|No key type in predicate|Couldn't parse data file|live features" \
        "$SCRATCH/game/logs/latest.log" >&2 || tail -25 "$SCRATCH/game/logs/latest.log" >&2 || true
    fail "the game did not launch: $(cat "$SCRATCH/launch.json" 2>/dev/null)"
fi
jq -c '{dimension, creative, ok: .launch.ok, game: .launch.game}' "$SCRATCH/launch.json"
ctl wait-ready 180 || fail "the game did not become ready"
if ctl logs --lines 6000 2>/dev/null | grep -q "content mods not loaded"; then
    ctl logs --lines 6000 | grep "content mods not loaded" >&2
    fail "the content mod did not load"
fi
echo "content mod loaded (no 'content mods not loaded')"

# The defect this leg exists for: at 0b14f8a the integrated server refuses the
# world on a 1.21.1 biome `carvers` map or advancement predicate, and silently
# drops a biome's 1.21.1 `effects`/`spawners`. Neither may appear in the log.
LOG=$(ctl logs --lines 8000 2>/dev/null)
grep -q "live features ready" <<<"$LOG" || fail "the log has no 'live features ready' line"
for bad in "invalid world generation field" "biome attributes" "No key type in predicate" \
           "Couldn't parse data file"; do
    if grep -qi "$bad" <<<"$LOG"; then
        grep -i "$bad" <<<"$LOG" >&2
        fail "the level opened with '$bad' in the log"
    fi
done
echo "the level opened: 'live features ready', no worldgen/advancement/attribute warning"

# Unmodded control (red leg): the game has no regions_unexplored content, so
# /place feature must refuse the very id the default leg proves places. This
# runs before the content-root checks, which would of course find no mod data.
if [ "$CONTROL" = 1 ]; then
    red=$(ctl command "place feature regions_unexplored:disk_gravel 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:disk_gravel -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:disk_gravel"
    red=$(ctl command "place feature regions_unexplored:disk_sand 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:disk_sand -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:disk_sand"
    red=$(ctl command "place feature regions_unexplored:giant_red_mushroom 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:giant_red_mushroom -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:giant_red_mushroom"
    red=$(ctl command "place feature regions_unexplored:moss_patch_with_water 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:moss_patch_with_water -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:moss_patch_with_water"
    red=$(ctl command "place feature regions_unexplored:barrel_cactus 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:barrel_cactus -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:barrel_cactus"
    red=$(ctl command "place feature regions_unexplored:white_snowbelle 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:white_snowbelle -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:white_snowbelle"
    red=$(ctl command "place feature regions_unexplored:day_lily 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:day_lily -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:day_lily"
    red=$(ctl command "place feature regions_unexplored:meadow_sage 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:meadow_sage -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:meadow_sage"
    red=$(ctl command "place feature regions_unexplored:patch_daisy 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_daisy -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_daisy"
    red=$(ctl command "place feature regions_unexplored:dorcel 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:dorcel -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:dorcel"
    red=$(ctl command "place feature regions_unexplored:brimwood_shrub 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:brimwood_shrub -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:brimwood_shrub"
    red=$(ctl command "place feature regions_unexplored:patch_barley 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_barley -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_barley"
    red=$(ctl command "place feature regions_unexplored:patch_hyssop 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_hyssop -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_hyssop"
    red=$(ctl command "place feature regions_unexplored:patch_tsubaki 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_tsubaki -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_tsubaki"
    red=$(ctl command "place feature regions_unexplored:patch_brimsprout 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_brimsprout -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_brimsprout"
    red=$(ctl command "place feature regions_unexplored:patch_hibiscus 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_hibiscus -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_hibiscus"
    red=$(ctl command "place feature regions_unexplored:patch_mallow 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_mallow -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_mallow"
    red=$(ctl command "place feature regions_unexplored:patch_waratah 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_waratah -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_waratah"
    red=$(ctl command "place feature regions_unexplored:patch_ashen_grass 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_ashen_grass -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_ashen_grass"
    red=$(ctl command "place feature regions_unexplored:patch_alpha_rose 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_alpha_rose -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_alpha_rose"
    red=$(ctl command "place feature regions_unexplored:bladed_grass_single 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:bladed_grass_single -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:bladed_grass_single"
    red=$(ctl command "place feature regions_unexplored:patch_mycotoxic_daisy 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_mycotoxic_daisy -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_mycotoxic_daisy"
    red=$(ctl command "place feature regions_unexplored:patch_cobalt_earlight 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_cobalt_earlight -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_cobalt_earlight"
    red=$(ctl command "place feature regions_unexplored:patch_cave_hyssop 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_cave_hyssop -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_cave_hyssop"
    red=$(ctl command "place feature regions_unexplored:patch_wilting_trillium 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_wilting_trillium -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_wilting_trillium"
    red=$(ctl command "place feature regions_unexplored:patch_cobalt_roots 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_cobalt_roots -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_cobalt_roots"
    red=$(ctl command "place feature regions_unexplored:patch_glistering_sprout 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_glistering_sprout -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_glistering_sprout"
    red=$(ctl command "place feature regions_unexplored:patch_glister_spire 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_glister_spire -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_glister_spire"
    red=$(ctl command "place feature regions_unexplored:patch_glistering_bloom 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_glistering_bloom -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_glistering_bloom"
    red=$(ctl command "place feature regions_unexplored:patch_mycotoxic_grass 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_mycotoxic_grass -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_mycotoxic_grass"
    red=$(ctl command "place feature regions_unexplored:patch_blackstone_cluster 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_blackstone_cluster -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_blackstone_cluster"
    red=$(ctl command "place feature regions_unexplored:patch_windswept_grass 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_windswept_grass -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_windswept_grass"
    red=$(ctl command "place feature regions_unexplored:patch_prismoss_sprout 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_prismoss_sprout -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_prismoss_sprout"
    red=$(ctl command "place feature regions_unexplored:patch_snow_grass 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_snow_grass -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_snow_grass"
    red=$(ctl command "place feature regions_unexplored:patch_salmonberry_bush 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_salmonberry_bush -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_salmonberry_bush"
    fail "CONTROL: the unmodded game knows none of regions_unexplored:disk_gravel, regions_unexplored:disk_sand, regions_unexplored:giant_red_mushroom, regions_unexplored:moss_patch_with_water, regions_unexplored:barrel_cactus, regions_unexplored:white_snowbelle, regions_unexplored:day_lily, regions_unexplored:meadow_sage, regions_unexplored:patch_daisy, regions_unexplored:dorcel, regions_unexplored:brimwood_shrub, regions_unexplored:patch_barley, regions_unexplored:patch_hyssop, regions_unexplored:patch_tsubaki, regions_unexplored:patch_brimsprout, regions_unexplored:patch_hibiscus, regions_unexplored:patch_mallow, regions_unexplored:patch_waratah, regions_unexplored:patch_ashen_grass, regions_unexplored:patch_alpha_rose, regions_unexplored:bladed_grass_single, regions_unexplored:patch_mycotoxic_daisy, regions_unexplored:patch_cobalt_earlight, regions_unexplored:patch_cave_hyssop, regions_unexplored:patch_wilting_trillium, regions_unexplored:patch_cobalt_roots, regions_unexplored:patch_glistering_sprout, regions_unexplored:patch_glister_spire, regions_unexplored:patch_glistering_bloom or regions_unexplored:patch_medium_grass or regions_unexplored:patch_mycotoxic_grass or regions_unexplored:patch_blackstone_cluster or regions_unexplored:patch_windswept_grass or regions_unexplored:patch_prismoss_sprout or regions_unexplored:patch_snow_grass or regions_unexplored:patch_salmonberry_bush"
fi

say "The End arena"
end "forceload add -16 -16 96 80"
end "tp @s 8.5 80 8.5"
ctl wait 40
end "fill -16 79 -16 96 79 80 minecraft:stone"
# Each fill layer is under the command's 32,768-block limit.
for y in $(seq 80 90); do end "fill -16 $y -16 96 $y 80 minecraft:air" >/dev/null; done
end "kill @e[type=minecraft:item]"
end "kill @e[type=minecraft:ender_dragon]"
end "kill @e[type=minecraft:end_crystal]"
end "difficulty peaceful"
end "gamerule spawn_mobs false"
for _ in $(seq 1 30); do
    [ "$(ctl state | jq -r '.dimension')" = minecraft:the_end ] && break
    ctl wait 10
done
[ "$(ctl state | jq -r '.dimension')" = minecraft:the_end ] \
    || fail "the player is in $(ctl state | jq -r '.dimension'), not The End"
ctl wait-ready 180 >/dev/null
ctl wait 40 >/dev/null
echo "player in the_end, chunks settled"

# ------------------------------------------------------------- content root
say "the content root: 71 mod biomes with their 26.3 attributes, features and tab"
MODROOT=$(ls -dt "$SCRATCH/game/.horizon-cache/mod-content"/*/ 2>/dev/null | head -1)
[ -n "$MODROOT" ] && [ -d "$MODROOT" ] || fail "no content root under .horizon-cache/mod-content/"
python3 - "$MODROOT" <<'PY'
import json, os, re, sys
root = sys.argv[1]
feats = json.load(open(os.path.join(root, "worldgen/features.json")))
placed = json.load(open(os.path.join(root, "worldgen/placed_features.json")))
biomes = json.load(open(os.path.join(root, "worldgen/biomes.json")))
ru_feats = [k for k in feats if k.startswith("regions_unexplored:")]
ru_placed = [k for k in placed if k.startswith("regions_unexplored:")]
ru_biomes = [k for k in biomes if k.startswith("regions_unexplored:")]
print(f"features bundle: {len(ru_feats)} regions_unexplored entries")
print(f"placed features bundle: {len(ru_placed)} regions_unexplored entries")
print(f"biomes bundle: {len(ru_biomes)} regions_unexplored entries")
# 26.3 reads `worldgen/feature/` (1.21.1's folder was `configured_feature`,
# which the content loader never looks at) and registers every carried id; the
# ones whose types 26.3 decodes then place (the per-family checks below).
if len(ru_feats) != 307:
    raise SystemExit(f"expected the 307 carried configured features in the "
                     f"registry, found {len(ru_feats)}")
if len(ru_placed) != 343:
    raise SystemExit(f"expected 343 carried placed features, found {len(ru_placed)}")
inert = []
for key in ru_placed:
    entry = json.loads(placed[key]) if isinstance(placed[key], str) else placed[key]
    if entry.get("feature") not in feats:
        inert.append(key)
print(f"placed features naming a registered configured feature: {len(ru_placed) - len(inert)}/{len(ru_placed)}")
if inert:
    raise SystemExit(f"{len(inert)} placed features name a feature outside the registry: {inert[:3]}")
if len(ru_biomes) != 71:
    raise SystemExit(f"expected the 71 carried biomes in the level's registry, found {len(ru_biomes)}")
# The bundle holds each biome's file text; parse it and check the 26.3 shape the
# engine read (a 1.21.1 `effects`/`spawners` would have been dropped silently).
with_sky = with_spawns = with_music = 0
for key in ru_biomes:
    biome = json.loads(biomes[key]) if isinstance(biomes[key], str) else biomes[key]
    name = key.split(":", 1)[1]
    if not isinstance(biome.get("carvers"), list):
        raise SystemExit(f"{name}: carvers is not a list")
    attributes = biome.get("attributes")
    if not isinstance(attributes, dict):
        raise SystemExit(f"{name}: no attributes map")
    spawns = attributes.get("minecraft:gameplay/natural_mob_spawns")
    if not isinstance(spawns, dict) or spawns.get("modifier") != "overlay":
        raise SystemExit(f"{name}: no natural_mob_spawns overlay")
    categories = spawns.get("argument", {}).get("spawns_by_category")
    if not isinstance(categories, dict) or not categories:
        raise SystemExit(f"{name}: natural_mob_spawns has no spawns_by_category")
    for entry in categories.get("monster", []):
        if "count" not in entry or "minCount" in entry:
            raise SystemExit(f"{name}: a monster spawner is not in the 26.3 count shape")
    if "minecraft:visual/sky_color" in attributes:
        if not re.fullmatch(r"#[0-9a-f]{6}", attributes["minecraft:visual/sky_color"]):
            raise SystemExit(f"{name}: sky_color is not #rrggbb")
        with_sky += 1
    if "minecraft:audio/background_music" in attributes:
        with_music += 1
    with_spawns += 1
    effects = biome.get("effects") or {}
    if not re.fullmatch(r"#[0-9a-f]{6}", effects.get("water_color", "")):
        raise SystemExit(f"{name}: effects.water_color is not #rrggbb")
    for legacy in ("sky_color", "fog_color", "water_fog_color", "music",
                   "mood_sound", "particle", "spawners", "spawn_costs",
                   "creature_spawn_probability"):
        if legacy in effects or legacy in biome:
            raise SystemExit(f"{name}: legacy {legacy} survived")
print(f"biome attributes: {with_spawns} with natural_mob_spawns, {with_sky} with a sky colour, "
      f"{with_music} with background music")
if with_spawns != 71 or with_sky != 71 or with_music != 71:
    raise SystemExit("some carried biomes lost their colours, music or spawns")
creative = json.load(open(os.path.join(root, "creative-inventory.json")))
pattern = re.compile(r'id:"(regions_unexplored:[^"]+)"')
seen = set()
for tab in creative.get("tabs", []):
    for stack in tab.get("items") or []:
        seen.update(pattern.findall(stack))
print(f"creative tab: {len(seen)} regions_unexplored items")
if len(seen) != 733:
    raise SystemExit(f"expected 733 items in the creative tab, found {len(seen)}")
states = json.load(open(os.path.join(root, "model-states.json")))
for block in ("regions_unexplored:willow_planks", "regions_unexplored:icicle",
              "regions_unexplored:blue_magnolia_flowers", "regions_unexplored:ashen_dirt"):
    if block not in states:
        raise SystemExit(f"{block} has no model-state row")
PY
echo "71/71 biomes registered with their 26.3 attributes; 307/307 configured features registered under worldgen/feature/ and 343 placed features name one; 733-item tab"

# --------------------------------------------------------------- all blocks
say "all ${#ALL[@]} carried ids bind their default state"
PER=25
for i in "${!ALL[@]}"; do
    x=$((2 + i % PER)); z=$((2 + i / PER))
    ctl setblock "$x" 80 "$z" "regions_unexplored:${ALL[$i]}" >/dev/null \
        || fail "setblock regions_unexplored:${ALL[$i]} failed"
done
ctl wait 20
for i in "${!ALL[@]}"; do
    x=$((2 + i % PER)); z=$((2 + i / PER))
    got=$(readback "$x" 80 "$z" "regions_unexplored:${ALL[$i]}")
    got=${got%%[*}
    [ "$got" = "regions_unexplored:${ALL[$i]}" ] \
        || fail "x=$x z=$z reads '$got', expected regions_unexplored:${ALL[$i]}"
done
echo "${#ALL[@]}/${#ALL[@]} block ids registered and their default state bound"

# Support layer for the state-family rows below. A template setblocked in
# mid-air survives until a neighbour update, then pops; a waterlogged block
# leaves its water behind, and it flowed into the next row: the petal read once
# answered `minecraft:water[level=1]: facing is '', expected 'east'` (recorded
# in the disk_sand section, reproduced hosted). A dirt floor under the rows
# keeps every template's canSurvive() true, so the reads are deterministic.
end "fill 0 80 40 30 80 60 minecraft:dirt"
ctl wait 3

# ------------------------------------------------------------- state families
say "88 sign forms: rotation on standing signs, facing on wall signs"
i=0
for b in "${SIGN[@]}"; do
    place $((2 + i)) 81 44 "regions_unexplored:$b[rotation=$((i % 16)),waterlogged=false]"; i=$((i + 1))
done
for b in "${HANGING_SIGN[@]}"; do
    place $((2 + i)) 81 45 "regions_unexplored:$b[rotation=$((i % 16)),waterlogged=false]"; i=$((i + 1))
done
i=0
for b in "${WALL_SIGN[@]}"; do
    facing=$(echo "north east south west" | cut -d' ' -f$((i % 4 + 1)))
    place $((2 + i)) 81 46 "regions_unexplored:$b[facing=$facing,waterlogged=true]"; i=$((i + 1))
done
for b in "${WALL_HANGING_SIGN[@]}"; do
    facing=$(echo "north east south west" | cut -d' ' -f$((i % 4 + 1)))
    place $((2 + i)) 81 47 "regions_unexplored:$b[facing=$facing,waterlogged=true]"; i=$((i + 1))
done
ctl wait 10
i=0
for b in "${SIGN[@]}"; do
    assert_prop "$(readback $((2 + i)) 81 44 "regions_unexplored:$b" "regions_unexplored:$b[rotation=$((i % 16)),waterlogged=false]")" rotation "$((i % 16))"; i=$((i + 1))
done
for b in "${HANGING_SIGN[@]}"; do
    assert_prop "$(readback $((2 + i)) 81 45 "regions_unexplored:$b" "regions_unexplored:$b[rotation=$((i % 16)),waterlogged=false]")" rotation "$((i % 16))"; i=$((i + 1))
done
i=0
for b in "${WALL_SIGN[@]}"; do
    facing=$(echo "north east south west" | cut -d' ' -f$((i % 4 + 1)))
    s=$(readback $((2 + i)) 81 46 "regions_unexplored:$b" "regions_unexplored:$b[facing=$facing,waterlogged=true]")
    assert_prop "$s" facing "$facing"; assert_prop "$s" waterlogged true; i=$((i + 1))
done
for b in "${WALL_HANGING_SIGN[@]}"; do
    facing=$(echo "north east south west" | cut -d' ' -f$((i % 4 + 1)))
    s=$(readback $((2 + i)) 81 47 "regions_unexplored:$b" "regions_unexplored:$b[facing=$facing,waterlogged=true]")
    assert_prop "$s" facing "$facing"; assert_prop "$s" waterlogged true; i=$((i + 1))
done
echo "88/88 sign states bind (the carry's stone template had no rotation/facing at all)"

say "${#LEAVES[@]} leaves bind their distance/persistent state"
i=0
for b in "${LEAVES[@]}"; do
    place $((2 + i)) 81 50 "regions_unexplored:$b[distance=3,persistent=true,waterlogged=false]"; i=$((i + 1))
done
ctl wait 10
i=0
for b in "${LEAVES[@]}"; do
    s=$(readback $((2 + i)) 81 50 "regions_unexplored:$b")
    assert_prop "$s" persistent true
    # Vanilla LeavesBlock recomputes `distance` from the nearest log; with no
    # log beside these it becomes 7. That is the template's real leaf behaviour
    # (the raw carry's stone template had no such state at all).
    echo "$s" | grep -qE 'distance=[0-9]+' || fail "$s has no distance state"
    i=$((i + 1))
done
echo "${#LEAVES[@]}/${#LEAVES[@]} leaf states bind (distance recomputed to 7 with no log near, as vanilla leaves do)"

say "${#SAPLING[@]} saplings bind stage=1 (their own declared state)"
i=0
for b in "${SAPLING[@]}"; do
    place $((2 + i)) 81 51 "regions_unexplored:$b[stage=1]"; i=$((i + 1))
done
ctl wait 10
i=0
for b in "${SAPLING[@]}"; do
    assert_prop "$(readback $((2 + i)) 81 51 "regions_unexplored:$b" "regions_unexplored:$b[stage=1]")" stage 1; i=$((i + 1))
done
echo "${#SAPLING[@]}/${#SAPLING[@]} sapling stages bind"

say "${#MULTIFACE[@]} multiface flowers and ${#PETALS[@]} petal covers"
i=0
for b in "${MULTIFACE[@]}"; do
    place $((2 + i)) 81 52 "regions_unexplored:$b[north=true,east=true,waterlogged=true]"; i=$((i + 1))
done
i=0
for b in "${PETALS[@]}"; do
    place $((2 + i)) 81 53 "regions_unexplored:$b[facing=east,flower_amount=4]"; i=$((i + 1))
done
ctl wait 10
i=0
for b in "${MULTIFACE[@]}"; do
    s=$(readback $((2 + i)) 81 52 "regions_unexplored:$b" "regions_unexplored:$b[north=true,east=true,waterlogged=true]")
    assert_prop "$s" north true; assert_prop "$s" waterlogged true; i=$((i + 1))
done
i=0
for b in "${PETALS[@]}"; do
    s=$(readback $((2 + i)) 81 53 "regions_unexplored:$b" "regions_unexplored:$b[facing=east,flower_amount=4]")
    assert_prop "$s" facing east; assert_prop "$s" flower_amount 4; i=$((i + 1))
done
echo "${#MULTIFACE[@]} multiface + ${#PETALS[@]} petal covers bind (properties the raw carry left out)"

say "${#POINTED[@]} pointed blocks, ${#SNOWY[@]} snowy grass/podzol, ${#FARMLAND[@]} farmland"
i=0
for b in "${POINTED[@]}"; do
    place $((2 + i)) 81 54 "regions_unexplored:$b[thickness=tip,vertical_direction=up]"; i=$((i + 1))
done
i=0
for b in "${SNOWY[@]}"; do
    place $((2 + i)) 81 55 "regions_unexplored:$b[snowy=true]"; i=$((i + 1))
done
for b in "${FARMLAND[@]}"; do
    place $((2 + i)) 81 55 "regions_unexplored:$b[moisture=7]"; i=$((i + 1))
done
ctl wait 10
i=0
for b in "${POINTED[@]}"; do
    s=$(readback $((2 + i)) 81 54 "regions_unexplored:$b" "regions_unexplored:$b[thickness=tip,vertical_direction=up]")
    assert_prop "$s" thickness tip; assert_prop "$s" vertical_direction up; i=$((i + 1))
done
i=0
for b in "${SNOWY[@]}"; do
    assert_prop "$(readback $((2 + i)) 81 55 "regions_unexplored:$b" "regions_unexplored:$b[snowy=true]")" snowy true; i=$((i + 1))
done
for b in "${FARMLAND[@]}"; do
    fs=$(readback $((2 + i)) 81 55 "regions_unexplored:$b" "regions_unexplored:$b[moisture=7]")
    # Vanilla FarmBlock dries toward 0 without water beside it (7 -> 6 here),
    # as it does for a vanilla farmland; the moisture state itself binds.
    echo "$fs" | grep -qE 'moisture=[0-7]' || fail "$fs has no moisture state"
    i=$((i + 1))
done
echo "pointed/snowy/farmland states bind (farmland moisture dries as vanilla farmland does)"

say "the single-state blocks the raw carry left out"
i=0
check_state() { # "id[props]" key want
    local spec=$1 key=$2 want=$3 id=${1%%[*}
    place $((2 + i)) 81 57 "regions_unexplored:$spec"
    i=$((i + 1))
    local s
    s=$(readback $((1 + i)) 81 57 "regions_unexplored:$id" "regions_unexplored:$spec")
    assert_prop "$s" "$key" "$want"
}
SMOULDERING=true
[ "$NEGATIVE" = 1 ] && SMOULDERING=false
check_state "ashen_dirt[smouldering=true]" smouldering "$SMOULDERING"
check_state "bamboo_log[leaves=false]" leaves false
check_state "brimwood_log_magma[transition_block=true]" transition_block true
check_state "pine_log[is_stripped=true,transition_block=true]" is_stripped true
check_state "silver_birch_log[is_base=true]" is_base true
check_state "joshua_leaves[half=upper,natural=true]" half upper
check_state "dusktrap[half=upper,closed=true]" closed true
check_state "sandy_grass[is_red=true]" is_red true
check_state "sandy_tall_grass[half=upper,is_red=true]" is_red true
check_state "saguaro_cactus[cactus_shape=north_up]" cactus_shape north_up
check_state "hanging_prismarite[hanging_prismarite_shape=tip]" hanging_prismarite_shape tip
check_state "tall_hyacinth_stock[tall_hyacinth_stock_shape=base_tip]" tall_hyacinth_stock_shape base_tip
check_state "mycotoxic_mushrooms[facing=east,flower_amount=3]" flower_amount 3
check_state "blue_magnolia_flowers[north=true]" north true
echo "14/14 single-state blocks bind their patched states"

# ------------------------------------------------------------------- items
say "10 representative items give"
ctl command "gamemode creative @s" >/dev/null
ctl command "clear @s" >/dev/null
ITEMS=(
    regions_unexplored:ruby regions_unexplored:raw_meat regions_unexplored:cooked_meat
    regions_unexplored:salmonberry regions_unexplored:seeded_grass
    regions_unexplored:baobab_boat regions_unexplored:baobab_chest_boat
    regions_unexplored:willow_sign regions_unexplored:saguaro_cactus
    regions_unexplored:white_snowbelle
)
for item in "${ITEMS[@]}"; do
    ctl give "$item" 1 >/dev/null || fail "give $item failed"
done
ctl wait 3
for item in "${ITEMS[@]}"; do
    n=$(ctl inventory | jq -r --arg i "$item" '.counts[$i] // 0')
    [ "$n" -ge 1 ] || fail "$item did not reach the inventory (count $n)"
done
echo "all 10 give to the inventory"

# ----------------------------------------------------------------- recipes
say "craft in a real table: planks/tag, c:dyes, c:glass, the restored recipe"
end "setblock 40 80 60 minecraft:crafting_table"
end "tp @s 39.5 80 60.5"
ctl wait 10
python3 "$PORT/tools/craft_check.py" "$SOCK" "$CTL" 40 80 60 || fail "the crafting-table checks failed"

# ---------------------------------------------------------------- features
say "the converted features place: one per family, with a kept feature as the control"
end "fill 60 79 54 76 79 74 minecraft:grass_block"
end "fill 60 80 54 76 90 74 minecraft:air"
ctl wait 3
# The command itself works: a vanilla configured feature places.
ctl command "place feature minecraft:oak 62 80 62" >/dev/null \
    || fail "the vanilla oak control feature did not place"
ctl wait 10
control=$(ctl blocks 58 80 58 70 90 68)
control_logs=$(echo "$control" | jq -r '.counts["minecraft:oak_log"] // 0')
[ "$control_logs" -ge 1 ] || fail "the vanilla oak control placed no oak_log"
echo "control: /place feature minecraft:oak placed $control_logs oak_log"

# One feature per family the port converts. Each is placed at its own site on a
# floor it accepts, then the expected block is counted with `fill … replace`,
# which reports the number of blocks changed server-side. A feature that does
# not place leaves the count at 0, so every line is an assertion that can fail.
# The kept families (the mod's own Java feature types, `nether_forest_vegetation`,
# a non-vanilla multiface block) are the differential at the end.
end "forceload add 80 80 400 150" >/dev/null
ctl wait 20
feature_site() { # x z floor-block
    end "fill $(( $1 - 10 )) 79 $(( $2 - 10 )) $(( $1 + 10 )) 79 $(( $2 + 10 )) minecraft:stone"
    end "fill $(( $1 - 10 )) 80 $(( $2 - 10 )) $(( $1 + 10 )) 96 $(( $2 + 10 )) minecraft:air"
    end "fill $(( $1 - 10 )) 80 $(( $2 - 10 )) $(( $1 + 10 )) 82 $(( $2 + 10 )) $3"
    ctl wait 3
}
feature_check() { # x z configured-feature expected-block family [origin-y]
    local x=$1 z=$2 id=$3 want=$4 family=$5 y=${6:-83} reply got
    reply=$(ctl command "place feature regions_unexplored:$id $x $y $z" 2>&1 || true)
    echo "regions_unexplored:$id -> $(echo "$reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
    grep -q 'Placed' <<<"$reply" \
        || fail "$family: /place feature regions_unexplored:$id did not place: $reply"
    got=$(ctl command "fill $(( x - 10 )) 79 $(( z - 10 )) $(( x + 10 )) 96 $(( z + 10 )) minecraft:air replace $want" \
          | jq -r '.chat[0] // ""')
    echo "  $family: $want -> $got"
    grep -q 'Successfully filled' <<<"$got" \
        || fail "$family: $id placed no $want ($got)"
}
feature_site 100 100 minecraft:grass_block
feature_check 100 100 alpha_oak_tree regions_unexplored:alpha_log tree
feature_site 120 100 minecraft:grass_block
feature_check 120 100 patch_alpha_dandelion regions_unexplored:alpha_dandelion random_patch
feature_site 140 100 minecraft:grass_block
feature_check 140 100 corpse_flower regions_unexplored:corpse_flower flower
feature_site 160 100 minecraft:grass_block
feature_check 160 100 aster regions_unexplored:aster simple_block
feature_site 180 100 minecraft:dirt
feature_check 180 100 disk_clay minecraft:clay disk
feature_site 200 100 minecraft:grass_block
feature_check 200 100 giant_brown_mushroom minecraft:brown_mushroom_block huge_mushroom
feature_site 220 100 minecraft:stone
feature_check 220 100 ore_redstone_large minecraft:redstone_ore ore 81
feature_site 240 100 minecraft:dirt
feature_check 240 100 bamboo minecraft:bamboo bamboo
feature_site 260 100 minecraft:stone
feature_check 260 100 mineral_pool minecraft:calcite waterlogged_vegetation_patch
feature_site 280 100 minecraft:grass_block
feature_check 280 100 redwoods_rock minecraft:mossy_cobblestone block_blob
feature_site 300 100 minecraft:grass_block
feature_check 300 100 prairie_tree_mix minecraft:oak_log random_selector

# One more already-carried feature, not asserted by any earlier leg: a
# thirty-fifth `minecraft:simple_block` member. `patch_salmonberry_bush` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:salmonberry_bush[age=3]`; the block's declaration is the
# `minecraft:poppy` template (block behaviour is not carried), so grass is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
SALMONBERRY_WANT=regions_unexplored:salmonberry_bush
[ "$SELFTEST" = 1 ] && SALMONBERRY_WANT=minecraft:diamond_block
feature_site 120 120 minecraft:grass_block
feature_check 120 120 patch_salmonberry_bush "$SALMONBERRY_WANT" simple_block_salmonberry

# One more already-carried feature, not asserted by any earlier leg: a
# thirty-fourth `minecraft:simple_block` member. `patch_snow_grass` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:frozen_grass`; the block's declaration is the
# `minecraft:poppy` template (block behaviour is not carried), so grass is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
FROZENGRASS_WANT=regions_unexplored:frozen_grass
[ "$SELFTEST" = 1 ] && FROZENGRASS_WANT=minecraft:diamond_block
feature_site 350 140 minecraft:grass_block
feature_check 350 140 patch_snow_grass "$FROZENGRASS_WANT" simple_block_snow_grass

# One more already-carried feature, not asserted by any earlier leg: a
# thirty-third `minecraft:simple_block` member. `patch_prismoss_sprout` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:prismoss_sprout`; the block's declaration is the
# `minecraft:short_grass` template (block behaviour is not carried), so grass
# is its survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
PRISMOSSSPROUT_WANT=regions_unexplored:prismoss_sprout
[ "$SELFTEST" = 1 ] && PRISMOSSSPROUT_WANT=minecraft:diamond_block
feature_site 330 120 minecraft:grass_block
feature_check 330 120 patch_prismoss_sprout "$PRISMOSSSPROUT_WANT" simple_block_prismoss_sprout

# One more already-carried feature, not asserted by any earlier leg: a
# thirty-second `minecraft:simple_block` member. `patch_windswept_grass` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:windswept_grass[half=lower]`; the block's declaration is
# the `minecraft:short_grass` template (block behaviour is not carried), so
# grass is its survival support. It is the first inverted assertion this run,
# so the SELFTEST=1 leg fails on it by name: it asks the feature for a block it
# never places (`minecraft:diamond_block`), so the fill count stays 0.
WINDSWEPTGRASS_WANT=regions_unexplored:windswept_grass
[ "$SELFTEST" = 1 ] && WINDSWEPTGRASS_WANT=minecraft:diamond_block
feature_site 330 100 minecraft:grass_block
feature_check 330 100 patch_windswept_grass "$WINDSWEPTGRASS_WANT" simple_block_windswept_grass

# One more already-carried feature, not asserted by any earlier leg: a
# thirty-first `minecraft:simple_block` member. `patch_blackstone_cluster` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:blackstone_cluster`; the block's declaration is the
# `minecraft:stone` template (block behaviour is not carried), so stone is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
BLACKSTONECLUSTER_WANT=regions_unexplored:blackstone_cluster
[ "$SELFTEST" = 1 ] && BLACKSTONECLUSTER_WANT=minecraft:diamond_block
feature_site 100 140 minecraft:stone
feature_check 100 140 patch_blackstone_cluster "$BLACKSTONECLUSTER_WANT" simple_block_blackstone_cluster

# One more already-carried feature, not asserted by any earlier leg: a
# thirtieth `minecraft:simple_block` member. `patch_mycotoxic_grass` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:mycotoxic_grass`; the block's declaration is the
# `minecraft:short_grass` template (block behaviour is not carried), so grass
# is its survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
MYCOTOXICGRASS_WANT=regions_unexplored:mycotoxic_grass
[ "$SELFTEST" = 1 ] && MYCOTOXICGRASS_WANT=minecraft:diamond_block
feature_site 280 140 minecraft:grass_block
feature_check 280 140 patch_mycotoxic_grass "$MYCOTOXICGRASS_WANT" simple_block_mycotoxic_grass

# One more already-carried feature, not asserted by any earlier leg: a
# twenty-ninth `minecraft:simple_block` member. `patch_medium_grass` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:medium_grass`; the block's declaration is the
# `minecraft:short_grass` template (block behaviour is not carried), so grass
# is its survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
MEDIUMGRASS_WANT=regions_unexplored:medium_grass
[ "$SELFTEST" = 1 ] && MEDIUMGRASS_WANT=minecraft:diamond_block
feature_site 140 120 minecraft:grass_block
feature_check 140 120 patch_medium_grass "$MEDIUMGRASS_WANT" simple_block_medium_grass

# One more already-carried feature, not asserted by any earlier leg: a
# twenty-eighth `minecraft:simple_block` member. `patch_glistering_bloom` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:glistering_bloom`; the block's declaration is the
# `minecraft:poppy` template (block behaviour is not carried), so grass is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
GLISTERINGBLOOM_WANT=regions_unexplored:glistering_bloom
[ "$SELFTEST" = 1 ] && GLISTERINGBLOOM_WANT=minecraft:diamond_block
feature_site 100 120 minecraft:grass_block
feature_check 100 120 patch_glistering_bloom "$GLISTERINGBLOOM_WANT" simple_block_glistering_bloom

# One more already-carried feature, not asserted by any earlier leg: a
# twenty-seventh `minecraft:simple_block` member. `patch_glister_spire` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:glister_spire`; the block's declaration is the
# `minecraft:poppy` template (block behaviour is not carried), so grass is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
GLISTERSPIRE_WANT=regions_unexplored:glister_spire
[ "$SELFTEST" = 1 ] && GLISTERSPIRE_WANT=minecraft:diamond_block
feature_site 300 140 minecraft:grass_block
feature_check 300 140 patch_glister_spire "$GLISTERSPIRE_WANT" simple_block_glister_spire

# One more already-carried feature, not asserted by any earlier leg: a
# twenty-sixth `minecraft:simple_block` member. `patch_glistering_fern` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:glistering_fern`; the block's declaration is the
# `minecraft:fern` template (block behaviour is not carried), so grass is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
GLISTERINGFERN_WANT=regions_unexplored:glistering_fern
[ "$SELFTEST" = 1 ] && GLISTERINGFERN_WANT=minecraft:diamond_block
feature_site 160 140 minecraft:grass_block
feature_check 160 140 patch_glistering_fern "$GLISTERINGFERN_WANT" simple_block_glistering_fern

# One more already-carried feature, not asserted by any earlier leg: a
# twenty-fifth `minecraft:simple_block` member. `patch_glistering_sprout` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:glistering_sprout`; the block's declaration is the
# `minecraft:poppy` template (block behaviour is not carried), so grass is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
GLISTERINGSPROUT_WANT=regions_unexplored:glistering_sprout
[ "$SELFTEST" = 1 ] && GLISTERINGSPROUT_WANT=minecraft:diamond_block
feature_site 220 140 minecraft:grass_block
feature_check 220 140 patch_glistering_sprout "$GLISTERINGSPROUT_WANT" simple_block_glistering_sprout

# One more already-carried feature, not asserted by any earlier leg: a
# twenty-fourth `minecraft:simple_block` member. `patch_cobalt_roots` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:cobalt_roots`; the block's declaration is the
# `minecraft:poppy` template (block behaviour is not carried), so grass is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
COBALTROOTS_WANT=regions_unexplored:cobalt_roots
[ "$SELFTEST" = 1 ] && COBALTROOTS_WANT=minecraft:diamond_block
feature_site 280 120 minecraft:grass_block
feature_check 280 120 patch_cobalt_roots "$COBALTROOTS_WANT" simple_block_cobalt_roots

# One more already-carried feature, not asserted by any earlier leg: a
# twenty-third `minecraft:simple_block` member. `patch_wilting_trillium` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:wilting_trillium`; the block's declaration is the
# `minecraft:poppy` template (block behaviour is not carried), so grass is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
WILTINGTRILLIUM_WANT=regions_unexplored:wilting_trillium
[ "$SELFTEST" = 1 ] && WILTINGTRILLIUM_WANT=minecraft:diamond_block
feature_site 160 120 minecraft:grass_block
feature_check 160 120 patch_wilting_trillium "$WILTINGTRILLIUM_WANT" simple_block_wilting_trillium

# One more already-carried feature, not asserted by any earlier leg: a
# twenty-second `minecraft:simple_block` member. `patch_cave_hyssop` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:cave_hyssop`; the block's declaration is the
# `minecraft:poppy` template (block behaviour is not carried), so grass is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
CAVEHYSSOP_WANT=regions_unexplored:cave_hyssop
[ "$SELFTEST" = 1 ] && CAVEHYSSOP_WANT=minecraft:diamond_block
feature_site 300 120 minecraft:grass_block
feature_check 300 120 patch_cave_hyssop "$CAVEHYSSOP_WANT" simple_block_cave_hyssop

# One more already-carried feature, not asserted by any earlier leg: a
# twenty-first `minecraft:simple_block` member. `patch_cobalt_earlight` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:cobalt_earlight`; the block's declaration is the
# `minecraft:poppy` template (block behaviour is not carried), so grass is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
COBALTEARLIGHT_WANT=regions_unexplored:cobalt_earlight
[ "$SELFTEST" = 1 ] && COBALTEARLIGHT_WANT=minecraft:diamond_block
feature_site 260 120 minecraft:grass_block
feature_check 260 120 patch_cobalt_earlight "$COBALTEARLIGHT_WANT" simple_block_cobalt_earlight

# One more already-carried feature, not asserted by any earlier leg: a
# twentieth `minecraft:simple_block` member. `patch_mycotoxic_daisy` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:mycotoxic_daisy`; the block's declaration is the
# `minecraft:poppy` template (block behaviour is not carried), so grass is its
# survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
MYCOTOXIC_WANT=regions_unexplored:mycotoxic_daisy
[ "$SELFTEST" = 1 ] && MYCOTOXIC_WANT=minecraft:diamond_block
feature_site 240 120 minecraft:grass_block
feature_check 240 120 patch_mycotoxic_daisy "$MYCOTOXIC_WANT" simple_block_mycotoxic

# One more already-carried feature, not asserted by any earlier leg: a
# nineteenth `minecraft:simple_block` member. `bladed_grass_single` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:bladed_grass`; the block's declaration is the
# `minecraft:short_grass` template (block behaviour is not carried), so grass
# is its survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
BLADEDGRASS_WANT=regions_unexplored:bladed_grass
[ "$SELFTEST" = 1 ] && BLADEDGRASS_WANT=minecraft:diamond_block
feature_site 200 120 minecraft:grass_block
feature_check 200 120 bladed_grass_single "$BLADEDGRASS_WANT" simple_block_bladed_grass

# One more already-carried feature, not asserted by any earlier leg: an
# eighteenth `minecraft:simple_block` member. `patch_alpha_rose` is a
# simple_block whose `to_place` is the port's own `regions_unexplored:alpha_rose`;
# the block's declaration is the `minecraft:poppy` template (block behaviour is
# not carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
ALPHAROSE_WANT=regions_unexplored:alpha_rose
[ "$SELFTEST" = 1 ] && ALPHAROSE_WANT=minecraft:diamond_block
feature_site 200 140 minecraft:grass_block
feature_check 200 140 patch_alpha_rose "$ALPHAROSE_WANT" simple_block_alpha_rose

# One more already-carried feature, not asserted by any earlier leg: a
# seventeenth `minecraft:simple_block` member. `patch_ashen_grass` is a
# simple_block whose `to_place` is a weighted list of the port's own
# `regions_unexplored:ashen_grass` (smouldering false weight 4, true weight 1);
# the block's declaration is the `minecraft:grass_block` template with a
# declared `smouldering` boolean (block behaviour is not carried), so grass is
# its survival support and both weighted entries are the same block id the fill
# counts. It is an inverted assertion too, so a SELFTEST=1 leg would fail on it
# by name after patch_alpha_rose: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
ASHEN_WANT=regions_unexplored:ashen_grass
[ "$SELFTEST" = 1 ] && ASHEN_WANT=minecraft:diamond_block
feature_site 240 140 minecraft:grass_block
feature_check 240 140 patch_ashen_grass "$ASHEN_WANT" simple_block_ashen_grass

# One more already-carried feature, not asserted by any earlier leg: a
# sixteenth `minecraft:simple_block` member. `patch_waratah` is a simple_block
# whose `to_place` is the port's own `regions_unexplored:waratah`; the block's
# declaration is the `minecraft:poppy` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
WARATAH_WANT=regions_unexplored:waratah
[ "$SELFTEST" = 1 ] && WARATAH_WANT=minecraft:diamond_block
feature_site 180 140 minecraft:grass_block
feature_check 180 140 patch_waratah "$WARATAH_WANT" simple_block_waratah

# One more already-carried feature, not asserted by any earlier leg: a fifteenth
# `minecraft:simple_block` member. `patch_mallow` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:mallow`; the block's
# declaration is the `minecraft:poppy` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
MALLOW_WANT=regions_unexplored:mallow
[ "$SELFTEST" = 1 ] && MALLOW_WANT=minecraft:diamond_block
feature_site 120 140 minecraft:grass_block
feature_check 120 140 patch_mallow "$MALLOW_WANT" simple_block_mallow

# One more already-carried feature, not asserted by any earlier leg: a fourteenth
# `minecraft:simple_block` member. `patch_hibiscus` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:hibiscus`; the block's
# declaration is the `minecraft:poppy` template (block behaviour is not
# carried), so grass is its survival support. It is an inverted assertion too,
# so a SELFTEST=1 leg would fail on it by name after patch_mallow: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
HIBISCUS_WANT=regions_unexplored:hibiscus
[ "$SELFTEST" = 1 ] && HIBISCUS_WANT=minecraft:diamond_block
feature_site 140 140 minecraft:grass_block
feature_check 140 140 patch_hibiscus "$HIBISCUS_WANT" simple_block_hibiscus

# One more already-carried feature, not asserted by any earlier leg: a thirteenth
# `minecraft:simple_block` member. `patch_brimsprout` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:brimsprout`; the block's
# declaration is the `minecraft:poppy` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
BRIMSPROUT_WANT=regions_unexplored:brimsprout
[ "$SELFTEST" = 1 ] && BRIMSPROUT_WANT=minecraft:diamond_block
feature_site 260 140 minecraft:grass_block
feature_check 260 140 patch_brimsprout "$BRIMSPROUT_WANT" simple_block_brimsprout

# One more already-carried feature, not asserted by any earlier leg: a twelfth
# `minecraft:simple_block` member. `patch_tsubaki` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:tsubaki`; the block's
# declaration is the `minecraft:poppy` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
TSUBAKI_WANT=regions_unexplored:tsubaki
[ "$SELFTEST" = 1 ] && TSUBAKI_WANT=minecraft:diamond_block
feature_site 220 120 minecraft:grass_block
feature_check 220 120 patch_tsubaki "$TSUBAKI_WANT" simple_block_tsubaki

# One more already-carried feature, not asserted by any earlier leg: an
# eleventh `minecraft:simple_block` member. `patch_hyssop` is a simple_block
# whose `to_place` is the port's own `regions_unexplored:hyssop`; the block's
# declaration is the `minecraft:poppy` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
HYSSOP_WANT=regions_unexplored:hyssop
[ "$SELFTEST" = 1 ] && HYSSOP_WANT=minecraft:diamond_block
feature_site 320 100 minecraft:grass_block
feature_check 320 100 patch_hyssop "$HYSSOP_WANT" simple_block_hyssop

# One more already-carried feature, not asserted by any earlier leg: a tenth
# `minecraft:simple_block` member. `patch_barley` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:barley[half=lower]`; the
# block's declaration is the `minecraft:poppy` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
BARLEY_WANT=regions_unexplored:barley
[ "$SELFTEST" = 1 ] && BARLEY_WANT=minecraft:diamond_block
feature_site 360 100 minecraft:grass_block
feature_check 360 100 patch_barley "$BARLEY_WANT" simple_block_barley

# One more already-carried feature, not asserted by any earlier leg: a ninth
# `minecraft:simple_block` member. `brimwood_shrub` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:brimwood_shrub[half=lower]`;
# the block's declaration is the `minecraft:poppy` template (block behaviour is
# not carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the
# fill count stays 0.
BRIMWOOD_WANT=regions_unexplored:brimwood_shrub
[ "$SELFTEST" = 1 ] && BRIMWOOD_WANT=minecraft:diamond_block
feature_site 340 140 minecraft:grass_block
feature_check 340 140 brimwood_shrub "$BRIMWOOD_WANT" simple_block_brimwood

# One more already-carried feature, not asserted by any earlier leg: an eighth
# `minecraft:simple_block` member. `patch_white_trillium` is a simple_block
# whose `to_place` is the port's own `regions_unexplored:white_trillium`; the
# block's declaration is the `minecraft:poppy` template (block behaviour is
# not carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the
# fill count stays 0.
TRILLIUM_WANT=regions_unexplored:white_trillium
[ "$SELFTEST" = 1 ] && TRILLIUM_WANT=minecraft:diamond_block
feature_site 320 140 minecraft:grass_block
feature_check 320 140 patch_white_trillium "$TRILLIUM_WANT" simple_block_trillium

# One more already-carried feature, not asserted by any earlier leg: a seventh
# `minecraft:simple_block` member. `dorcel` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:dorcel`; the block's
# declaration is the `minecraft:poppy` template (block behaviour is not
# carried), so grass is its survival support. It is an inverted assertion
# too, so the SELFTEST=1 leg would fail on it by name after the first one: it
# asks the feature for a block it never places (`minecraft:diamond_block`), so
# the fill count stays 0.
DORCEL_WANT=regions_unexplored:dorcel
[ "$SELFTEST" = 1 ] && DORCEL_WANT=minecraft:diamond_block
feature_site 380 140 minecraft:grass_block
feature_check 380 140 dorcel "$DORCEL_WANT" simple_block_dorcel

# One more already-carried feature, not asserted by any earlier leg: a sixth
# `minecraft:simple_block` member. `patch_daisy` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:daisy`; the block's
# declaration is the `minecraft:poppy` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
DAISY_WANT=regions_unexplored:daisy
[ "$SELFTEST" = 1 ] && DAISY_WANT=minecraft:diamond_block
feature_site 380 120 minecraft:grass_block
feature_check 380 120 patch_daisy "$DAISY_WANT" simple_block_daisy

# One more already-carried feature, not asserted by any earlier leg: a fifth
# `minecraft:simple_block` member. `meadow_sage` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:meadow_sage[half=lower]`; the
# block's declaration is the `minecraft:poppy` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
MEADOWSAGE_WANT=regions_unexplored:meadow_sage
[ "$SELFTEST" = 1 ] && MEADOWSAGE_WANT=minecraft:diamond_block
feature_site 380 100 minecraft:grass_block
feature_check 380 100 meadow_sage "$MEADOWSAGE_WANT" simple_block_meadowsage

# One more already-carried feature, not asserted by any earlier leg: a fourth
# `minecraft:simple_block` member. `day_lily` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:day_lily[half=lower]`; the
# block's declaration is the `minecraft:poppy` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
DAYLILY_WANT=regions_unexplored:day_lily
[ "$SELFTEST" = 1 ] && DAYLILY_WANT=minecraft:diamond_block
feature_site 360 140 minecraft:grass_block
feature_check 360 140 day_lily "$DAYLILY_WANT" simple_block_daylily

# One more already-carried feature, not asserted by any earlier leg: a third
# `minecraft:simple_block` member. `white_snowbelle` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:white_snowbelle` (the
# `minecraft:poppy` template, so grass is its survival support); `aster` and
# `barrel_cactus` were the family's only asserted members. It is an inverted
# assertion too: SELFTEST=1 asks the feature for a block it never places
# (`minecraft:diamond_block`), so the fill count stays 0. The default leg pairs
# that inversion in-run: after the positive count, the same box is filled
# against `minecraft:diamond_block` and must answer `No blocks were filled`.
SNOWBELLE_WANT=regions_unexplored:white_snowbelle
[ "$SELFTEST" = 1 ] && SNOWBELLE_WANT=minecraft:diamond_block
feature_site 340 100 minecraft:grass_block
feature_check 340 100 white_snowbelle "$SNOWBELLE_WANT" simple_block_snowbelle
counter=$(ctl command "fill 330 79 90 350 96 110 minecraft:air replace minecraft:diamond_block" \
      | jq -r '.chat[0] // ""')
echo "  simple_block_snowbelle counterfactual: minecraft:diamond_block -> $counter"
grep -q 'No blocks were filled' <<<"$counter" \
    || fail "simple_block_snowbelle: the diamond_block counterfactual filled blocks ($counter)"

# One more already-carried feature, not asserted by any earlier leg: a second
# `minecraft:simple_block` member. `barrel_cactus` is a simple_block whose
# `to_place` is the port's own `regions_unexplored:barrel_cactus`; `aster` was
# the family's only asserted member. The block's declaration is the
# `minecraft:poppy` template (block behaviour is not carried), so its survival
# support is grass/dirt, not the sand a real cactus would want. It is the second
# inverted assertion, so the SELFTEST=1 leg would fail on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
CACTUS_WANT=regions_unexplored:barrel_cactus
[ "$SELFTEST" = 1 ] && CACTUS_WANT=minecraft:diamond_block
feature_site 180 120 minecraft:grass_block
feature_check 180 120 barrel_cactus "$CACTUS_WANT" simple_block_cactus

# One more already-carried feature, not asserted by any earlier leg: the third
# disk feature. `disk_gravel` is a `minecraft:disk` whose fallback state is
# `minecraft:gravel` and whose target list names `minecraft:dirt`, grass and the
# port's own peat/silt ground blocks; `disk_clay` and `disk_sand` were already
# proven, the gravel sibling was not. SELFTEST=1 also inverts it: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
GRAVEL_WANT=minecraft:gravel
[ "$SELFTEST" = 1 ] && GRAVEL_WANT=minecraft:diamond_block
feature_site 300 120 minecraft:dirt
feature_check 300 120 disk_gravel "$GRAVEL_WANT" disk_gravel

# One more already-carried feature, not asserted by any earlier leg: the second
# `waterlogged_vegetation_patch` feature. `moss_patch_with_water` is the
# `mineral_pool` sibling: a floor-surface patch whose ground state is
# `minecraft:moss_block` over `#minecraft:lush_ground_replaceable` (grass is in
# that tag through `#minecraft:moss_replaceable`), at a uniform 4-7 radius and
# depth 3. It is one of the 136 placed features (no `kept` line in
# upgrade-features-report.log), and the pin decodes the type
# (horizon-world `feature_graph.rs:582`, `vegetation.rs:63`), so the family's
# decoder is already proven by `mineral_pool`; this leg proves the second
# member places. SELFTEST=1 asks it for a block it never places
# (`minecraft:diamond_block`), so the fill count stays 0 and the leg fails.
MOSS_WANT=minecraft:moss_block
[ "$SELFTEST" = 1 ] && MOSS_WANT=minecraft:diamond_block
feature_site 320 120 minecraft:grass_block
feature_check 320 120 moss_patch_with_water "$MOSS_WANT" waterlogged_vegetation_patch_moss

# One more already-carried feature, not asserted by any earlier leg: the second
# disk feature. `disk_sand` is a `minecraft:disk` whose fallback state is
# `minecraft:sand` and whose target list includes `minecraft:dirt`; `disk_clay`
# was already proven, the sand sibling was not. SELFTEST=1 asks it for a block
# it never places (`minecraft:diamond_block`), so the fill count stays 0.
SAND_WANT=minecraft:sand
[ "$SELFTEST" = 1 ] && SAND_WANT=minecraft:diamond_block
feature_site 340 120 minecraft:dirt
feature_check 340 120 disk_sand "$SAND_WANT" disk_sand

# One more already-carried feature, not asserted by any earlier leg: the second
# huge mushroom. `giant_red_mushroom` was converted to vanilla's
# `minecraft:huge_red_mushroom` (mycelium is in its can_place_on tag); the
# brown sibling was already proven, the red one was not. SELFTEST=1 asks for a
# block the feature never places, so the fill count stays 0 and the leg fails.
MUSHROOM_WANT=minecraft:red_mushroom_block
[ "$SELFTEST" = 1 ] && MUSHROOM_WANT=minecraft:diamond_block
feature_site 360 120 minecraft:mycelium
feature_check 360 120 giant_red_mushroom "$MUSHROOM_WANT" huge_mushroom_red

# The differential: a feature whose type is the mod's own Java class never
# reaches the registry, so the same command fails. This is what the conversion
# bought — the converted ids above place, the kept ones do not.
kept_reply=$(ctl command "place feature regions_unexplored:ocean_rock 320 83 100" 2>&1 || true)
echo "regions_unexplored:ocean_rock (kept, Java feature type) -> $(echo "$kept_reply" | jq -r '.chat[0]' 2>/dev/null)"
grep -q 'Placed' <<<"$kept_reply" \
    && fail "a kept Java-type feature placed; the recorded gap is wrong"

# ------------------------------------------------------------------ biomes
say "biome command transcript: a RU biome id resolves, an unknown id is refused"
end_biome=$(ctl command "locate biome minecraft:the_end" 2>&1 || true)
ru_biome=$(ctl command "locate biome regions_unexplored:willow_forest" 2>&1 || true)
missing_biome=$(ctl command "locate biome regions_unexplored:not_a_biome" 2>&1 || true)
echo "minecraft:the_end -> $end_biome"
echo "regions_unexplored:willow_forest -> $ru_biome"
echo "regions_unexplored:not_a_biome -> $missing_biome"
grep -qi "the_end" <<<"$end_biome" || fail "the control biome lookup did not name minecraft:the_end"
# Registered but not generated here: TerraBlender's placement is Java and
# unported, so the id resolves in the registry and the search finds no cell.
grep -q 'Could not find a biome of type' <<<"$ru_biome" \
    && grep -q 'regions_unexplored:willow_forest' <<<"$ru_biome" \
    || fail "the carried RU biome id did not resolve in the registry: $ru_biome"
# The differential: an id that is not in the registry is refused by the lookup.
grep -q "Can't find element 'regions_unexplored:not_a_biome' of type 'minecraft:worldgen/biome'" <<<"$missing_biome" \
    || fail "an unknown biome id was not refused by the registry: $missing_biome"

# ---------------------------------------------------------------- controls
say "wrong-name controls fail"
if ctl give regions_unexplored:not_a_block 1 >/dev/null 2>&1; then
    fail "give regions_unexplored:not_a_block succeeded"
fi
ctl setblock 90 80 70 regions_unexplored:bogus_block >/dev/null 2>&1 || true
[ "$(block_state 90 80 70)" = "minecraft:air" ] || fail "regions_unexplored:bogus_block became a block"
echo "unknown block/item ids are refused"

echo "PASS: the level opens with 71/71 carried biomes registered and their 26.3 attributes (sky colour, background music, natural_mob_spawns) read, and a RU biome id resolves while an unknown id is refused; 844/844 block ids bind; 88 sign states, 27 leaves, 33 saplings, 4 multiface, 9 petal covers, 3 pointed, 10 snowy, 2 farmland and 14 single-state blocks bind their patched states; 10 items give; 4 recipes craft (incl. #c:yellow_dyes, #c:glass and a restored recipe) while their controls stay empty; the 307 carried configured features register and one per converted family places its block (tree, random_patch, flower, simple_block, disk, huge mushroom, ore, bamboo, waterlogged_vegetation_patch, block_blob, random_selector), the second simple_block feature barrel_cactus places regions_unexplored:barrel_cactus, the third simple_block feature white_snowbelle places regions_unexplored:white_snowbelle while its diamond_block counterfactual counts 0, the fourth simple_block feature day_lily places regions_unexplored:day_lily, the fifth simple_block feature meadow_sage places regions_unexplored:meadow_sage, the sixth simple_block feature daisy (via patch_daisy) places regions_unexplored:daisy, the seventh simple_block feature dorcel places regions_unexplored:dorcel, the eighth simple_block feature patch_white_trillium places regions_unexplored:white_trillium, the ninth simple_block feature brimwood_shrub places regions_unexplored:brimwood_shrub, the tenth simple_block feature patch_barley places regions_unexplored:barley, the eleventh simple_block feature patch_hyssop places regions_unexplored:hyssop, the twelfth simple_block feature patch_tsubaki places regions_unexplored:tsubaki, the thirteenth simple_block feature patch_brimsprout places regions_unexplored:brimsprout, the fourteenth simple_block feature patch_hibiscus places regions_unexplored:hibiscus, the fifteenth simple_block feature patch_mallow places regions_unexplored:mallow, the sixteenth simple_block feature patch_waratah places regions_unexplored:waratah, the seventeenth simple_block feature patch_ashen_grass places regions_unexplored:ashen_grass, the second disk feature disk_sand places minecraft:sand, the third disk feature disk_gravel places minecraft:gravel, the second huge mushroom giant_red_mushroom places minecraft:red_mushroom_block, the second waterlogged_vegetation_patch moss_patch_with_water places minecraft:moss_block, the twenty-first simple_block feature patch_cobalt_earlight places regions_unexplored:cobalt_earlight, the twenty-second simple_block feature patch_cave_hyssop places regions_unexplored:cave_hyssop, the twenty-third simple_block feature patch_wilting_trillium places regions_unexplored:wilting_trillium, the thirty-fourth simple_block feature patch_snow_grass places regions_unexplored:frozen_grass, the thirty-fifth simple_block feature patch_salmonberry_bush places regions_unexplored:salmonberry_bush, the vanilla oak control places, and a kept Java-type feature does not; unknown ids are refused"

[ "$NEGATIVE" = 1 ] || exit 0
echo "NEGATIVE: the deliberately false smouldering assertion should have failed the run"
exit 1
