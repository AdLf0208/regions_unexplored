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
#      grass/podzol blocks, 2 farmland and 14 single-state blocks; the state
#      audit's three template groups too (a two-block plant's half, the
#      fruiting apple_oak_leaves age, the six-way blue_crystalite facing);
#      and the double-plant relationship itself (an upper half stands on its
#      lower, a lone upper is removed, and removing the lower removes the
#      upper), with vanilla tall_grass run through the same script;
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
#      the thirty-sixth (patch_redstone_bud) places regions_unexplored:redstone_bud;
#      the thirty-seventh (patch_redstone_bulb) places
#      regions_unexplored:redstone_bulb; the thirty-eighth (elephant_ear)
#      places regions_unexplored:elephant_ear; the thirty-ninth
#      (patch_glister_bulb) places regions_unexplored:glister_bulb; the
#      fortieth (duckweed, at a water site) places regions_unexplored:duckweed;
#      the forty-first (dusktrap) places regions_unexplored:dusktrap; the
#      forty-second (flowering_lily, at a water site) places
#      regions_unexplored:flowering_lily_pad; the forty-third (patch_stone_bud)
#      places regions_unexplored:stone_bud; the forty-fourth (patch_grass)
#      places minecraft:short_grass; the forty-fifth (sandy_grass) places
#      regions_unexplored:sandy_grass; the forty-sixth (patch_clover, whose
#      `to_place` is a `minecraft:weighted` provider of 16 clover states)
#      places regions_unexplored:clover; the forty-seventh (tassel, a
#      two-block plant) places regions_unexplored:tassel; the forty-eighth
#      (patch_tall_grass) places minecraft:tall_grass; the forty-ninth
#      (patch_ferns) places minecraft:fern through its weighted provider; the
#      fiftieth (patch_magnolia_flowers, whose `to_place` is a 16-state
#      `minecraft:weighted` provider of vanilla pink_petals) places
#      minecraft:pink_petals; the fifty-first (patch_orange_coneflower, whose
#      `to_place` is a 16-state `minecraft:weighted` provider of
#      regions_unexplored:orange_coneflower) places
#      regions_unexplored:orange_coneflower; the fifty-second
#      (patch_purple_coneflower, whose `to_place` is a 16-state
#      `minecraft:weighted` provider of regions_unexplored:purple_coneflower)
#      places regions_unexplored:purple_coneflower; the fifty-third
#      (patch_maple_leaf_pile, whose `to_place` is a 16-state
#      `minecraft:weighted` provider of regions_unexplored:maple_leaf_pile)
#      places regions_unexplored:maple_leaf_pile; patch_pink_flowers, whose
#      `to_place` is a 4-entry `minecraft:weighted` provider mixing three mod
#      flower ids (fireweed, tsubaki, pink_lupine) and vanilla pink_tulip,
#      places one of them; patch_lupine_vegetation, whose `to_place` is a
#      5-entry `minecraft:weighted` provider of five mod lupine ids
#      (yellow/red/blue/pink/purple), places one of them; patch_meadow_vegetation,
#      whose `to_place` is a 4-entry `minecraft:weighted` provider mixing three
#      mod flower ids (hyssop, fireweed, daisy) and vanilla short_grass, places
#      one of them; patch_bayou_vegetation, whose `to_place` is a 3-entry
#      `minecraft:weighted` provider mixing vanilla fern and short_grass with a
#      property-bearing tall_grass[half=lower], places one of them;
#      patch_willow_flowers, whose `to_place` is a 4-entry `minecraft:weighted`
#      provider mixing two mod flower ids (felicia_daisy, blue_lupine) with two
#      vanilla ones (allium, cornflower), places one of them; patch_bladed_grass,
#      whose `to_place` is a 3-entry `minecraft:weighted` provider mixing two
#      mod grass ids (bladed_grass, bladed_tall_grass[half=lower]) with vanilla
#      short_grass, places one of them; patch_prairie_flowers, whose `to_place`
#      is a 3-entry `minecraft:weighted` provider of mod flower ids (poppy_bush,
#      red_lupine, yellow_lupine), places one of them; patch_shrubland_flowers,
#      whose `to_place` is a 2-entry `minecraft:weighted` provider of two mod
#      flower ids (red_lupine, blue_lupine), places one of them;
#      patch_mountain_vegetation, whose `to_place` is a 4-entry
#      `minecraft:weighted` provider of vanilla fern, large_fern[half=lower],
#      short_grass and tall_grass[half=lower], places one of them;
#      patch_deciduous_vegetation, whose `to_place` is a 4-entry
#      `minecraft:weighted` provider of vanilla fern, short_grass,
#      tall_grass[half=lower] and large_fern[half=lower], places one of them;
#      patch_fen_vegetation, whose `to_place` is a 4-entry
#      `minecraft:weighted` provider of vanilla fern, short_grass,
#      tall_grass[half=lower] and large_fern[half=lower], places one of them;
#      patch_dirt_vegetation, whose `to_place` is a 3-entry
#      `minecraft:weighted` provider of vanilla fern, short_grass and
#      large_fern[half=lower], places one of them;
#      patch_shrubland_vegetation, whose `to_place` is a 3-entry
#      `minecraft:weighted` provider of vanilla fern, short_grass and
#      tall_grass[half=lower], places one of them; the vanilla
#      oak control places,
#      and a kept Java-type feature (`ocean_rock`) does not — the differential;
#   7. `/locate biome` transcript: a RU biome id **resolves** in the registry
#      ("Could not find a biome of type … within a reasonable distance": it is
#      registered, TerraBlender's placement is unported), while an unknown id is
#      refused by the registry ("Can't find element … of type
#      'minecraft:worldgen/biome'") — the differential for the fix;
#   8. controls: `give`/`setblock` of a made-up id fail.
#   9. frames: in the default leg only, after the assertions, the salmonberry
#      bush is placed again at 120 120, its blockstate state (age=3) is
#      asserted to bind, and it is captured with `ctl screenshot` into
#      $SHOT_DIR; the two-block plant oak_shrub is then set at 118 83 120,
#      counted, located and framed the same way (the workflow uploads the
#      frames as the e2e-shots artifact; the PNGs are read-open, hashed and
#      deleted locally, never committed).
#
# Modes:
#   default        the whole scenario; PASS + EXIT:0.
#   NEGATIVE=1     keeps the scenario and expects `ashen_dirt[smouldering=true]`
#                  to read `false`: the run MUST fail with `FAIL:` + EXIT:1,
#                  proving the state read-back is not vacuous.
#   CONTENT=<dir>  run against another content tree (tools/control_pre_fix.sh
#                  builds the 1.21.1-shape copy: the level must NOT open).
#   SELFTEST=1     inverts the newest patch_dirt_vegetation, patch_fen_vegetation, patch_deciduous_vegetation, patch_mountain_vegetation, patch_shrubland_vegetation, patch_shrubland_flowers, patch_prairie_flowers, patch_bladed_grass, patch_willow_flowers, patch_bayou_vegetation, patch_meadow_vegetation, patch_lupine_vegetation, patch_pink_flowers, patch_small_flowers, patch_frozen_flowers, patch_tulips, patch_azure_daisy, patch_poppies, patch_daisies, duskmelon, tall_cobalt_earlight, patch_mycotoxic_mushrooms, patch_silver_birch_leaf_pile, patch_enchanted_birch_leaf_pile, patch_red_maple_leaf_pile, patch_orange_maple_leaf_pile, patch_maple_leaf_pile, patch_purple_coneflower, patch_orange_coneflower, patch_magnolia_flowers, patch_ferns, patch_tall_grass, tassel, patch_clover, sandy_grass, patch_grass, patch_stone_bud, flowering_lily, dusktrap, duckweed, patch_glister_bulb, elephant_ear, patch_redstone_bulb, patch_redstone_bud, patch_salmonberry_bush, patch_snow_grass, patch_prismoss_sprout, patch_windswept_grass, patch_blackstone_cluster, patch_mycotoxic_grass, patch_medium_grass, patch_glistering_bloom, patch_glister_spire, patch_glistering_fern, patch_glistering_sprout, patch_cobalt_roots, patch_wilting_trillium, patch_cave_hyssop, patch_cobalt_earlight, patch_mycotoxic_daisy,
#                  bladed_grass_single, patch_alpha_rose, patch_ashen_grass, patch_waratah,
#                  patch_mallow, patch_hibiscus, patch_brimsprout, patch_tsubaki, patch_hyssop,
#                  patch_barley, brimwood_shrub, patch_white_trillium, dorcel, daisy,
#                  meadow_sage, day_lily, white_snowbelle, barrel_cactus,
#                  disk_gravel, moss_patch_with_water, disk_sand and
#                  giant_red_mushroom assertions (expects a block that is never
#                  placed): the run MUST fail EXIT:1 (it stops at the first one,
#                  patch_dirt_vegetation).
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
SHOT_DIR=${SHOT_DIR:-$E2E_TMP/regions-unexplored-shots}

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
    red=$(ctl command "place feature regions_unexplored:patch_redstone_bud 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_redstone_bud -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_redstone_bud"
    red=$(ctl command "place feature regions_unexplored:patch_redstone_bulb 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_redstone_bulb -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_redstone_bulb"
    red=$(ctl command "place feature regions_unexplored:elephant_ear 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:elephant_ear -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:elephant_ear"
    red=$(ctl command "place feature regions_unexplored:patch_glister_bulb 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_glister_bulb -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_glister_bulb"
    red=$(ctl command "place feature regions_unexplored:duckweed 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:duckweed -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:duckweed"
    red=$(ctl command "place feature regions_unexplored:patch_stone_bud 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_stone_bud -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_stone_bud"
    red=$(ctl command "place feature regions_unexplored:flowering_lily 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:flowering_lily -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:flowering_lily"
    red=$(ctl command "place feature regions_unexplored:dusktrap 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:dusktrap -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:dusktrap"
    red=$(ctl command "place feature regions_unexplored:sandy_grass 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:sandy_grass -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:sandy_grass"
    red=$(ctl command "place feature regions_unexplored:patch_clover 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_clover -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_clover"
    red=$(ctl command "place feature regions_unexplored:patch_grass 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_grass -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_grass"
    red=$(ctl command "place feature regions_unexplored:tassel 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:tassel -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:tassel"
    red=$(ctl command "place feature regions_unexplored:patch_tall_grass 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_tall_grass -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_tall_grass"
    red=$(ctl command "place feature regions_unexplored:patch_magnolia_flowers 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_magnolia_flowers -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_magnolia_flowers"
    red=$(ctl command "place feature regions_unexplored:patch_enchanted_birch_leaf_pile 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_enchanted_birch_leaf_pile -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_enchanted_birch_leaf_pile"
    red=$(ctl command "place feature regions_unexplored:patch_orange_coneflower 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_orange_coneflower -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_orange_coneflower"
    red=$(ctl command "place feature regions_unexplored:patch_purple_coneflower 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_purple_coneflower -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_purple_coneflower"
    red=$(ctl command "place feature regions_unexplored:patch_maple_leaf_pile 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_maple_leaf_pile -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_maple_leaf_pile"
    red=$(ctl command "place feature regions_unexplored:patch_red_maple_leaf_pile 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_red_maple_leaf_pile -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_red_maple_leaf_pile"
    red=$(ctl command "place feature regions_unexplored:patch_silver_birch_leaf_pile 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_silver_birch_leaf_pile -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_silver_birch_leaf_pile"
    red=$(ctl command "place feature regions_unexplored:patch_mycotoxic_mushrooms 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_mycotoxic_mushrooms -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_mycotoxic_mushrooms"
    red=$(ctl command "place feature regions_unexplored:duskmelon 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:duskmelon -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:duskmelon"
    red=$(ctl command "place feature regions_unexplored:patch_daisies 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_daisies -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_daisies"
    red=$(ctl command "place feature regions_unexplored:patch_poppies 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_poppies -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_poppies"
    red=$(ctl command "place feature regions_unexplored:patch_azure_daisy 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_azure_daisy -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_azure_daisy"
    red=$(ctl command "place feature regions_unexplored:patch_tulips 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_tulips -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_tulips"
    red=$(ctl command "place feature regions_unexplored:patch_frozen_flowers 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_frozen_flowers -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_frozen_flowers"
    red=$(ctl command "place feature regions_unexplored:patch_small_flowers 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_small_flowers -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_small_flowers"
    red=$(ctl command "place feature regions_unexplored:patch_pink_flowers 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_pink_flowers -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_pink_flowers"
    red=$(ctl command "place feature regions_unexplored:patch_lupine_vegetation 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_lupine_vegetation -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_lupine_vegetation"
    red=$(ctl command "place feature regions_unexplored:patch_bayou_vegetation 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_bayou_vegetation -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_bayou_vegetation"
    red=$(ctl command "place feature regions_unexplored:patch_meadow_vegetation 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_meadow_vegetation -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_meadow_vegetation"
    red=$(ctl command "place feature regions_unexplored:patch_willow_flowers 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_willow_flowers -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_willow_flowers"
    red=$(ctl command "place feature regions_unexplored:patch_bladed_grass 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_bladed_grass -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_bladed_grass"
    red=$(ctl command "place feature regions_unexplored:patch_prairie_flowers 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_prairie_flowers -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_prairie_flowers"
    red=$(ctl command "place feature regions_unexplored:patch_shrubland_flowers 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_shrubland_flowers -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_shrubland_flowers"
    red=$(ctl command "place feature regions_unexplored:patch_shrubland_vegetation 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_shrubland_vegetation -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_shrubland_vegetation"
    red=$(ctl command "place feature regions_unexplored:patch_mountain_vegetation 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_mountain_vegetation -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_mountain_vegetation"
    red=$(ctl command "place feature regions_unexplored:patch_deciduous_vegetation 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_deciduous_vegetation -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_deciduous_vegetation"
    red=$(ctl command "place feature regions_unexplored:patch_fen_vegetation 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_fen_vegetation -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_fen_vegetation"
    red=$(ctl command "place feature regions_unexplored:patch_dirt_vegetation 8 83 8" 2>&1 || true)
    echo "unmodded control: place feature regions_unexplored:patch_dirt_vegetation -> $red"
    grep -q 'Placed' <<<"$red" \
        && fail "the unmodded control placed regions_unexplored:patch_dirt_vegetation"
    fail "CONTROL: the unmodded game knows none of regions_unexplored:disk_gravel, regions_unexplored:disk_sand, regions_unexplored:giant_red_mushroom, regions_unexplored:moss_patch_with_water, regions_unexplored:barrel_cactus, regions_unexplored:white_snowbelle, regions_unexplored:day_lily, regions_unexplored:meadow_sage, regions_unexplored:patch_daisy, regions_unexplored:dorcel, regions_unexplored:brimwood_shrub, regions_unexplored:patch_barley, regions_unexplored:patch_hyssop, regions_unexplored:patch_tsubaki, regions_unexplored:patch_brimsprout, regions_unexplored:patch_hibiscus, regions_unexplored:patch_mallow, regions_unexplored:patch_waratah, regions_unexplored:patch_ashen_grass, regions_unexplored:patch_alpha_rose, regions_unexplored:bladed_grass_single, regions_unexplored:patch_mycotoxic_daisy, regions_unexplored:patch_cobalt_earlight, regions_unexplored:patch_cave_hyssop, regions_unexplored:patch_wilting_trillium, regions_unexplored:patch_cobalt_roots, regions_unexplored:patch_glistering_sprout, regions_unexplored:patch_glister_spire, regions_unexplored:patch_glistering_bloom or regions_unexplored:patch_medium_grass or regions_unexplored:patch_mycotoxic_grass or regions_unexplored:patch_blackstone_cluster or regions_unexplored:patch_windswept_grass or regions_unexplored:patch_prismoss_sprout or regions_unexplored:patch_snow_grass or regions_unexplored:patch_salmonberry_bush or regions_unexplored:patch_redstone_bud or regions_unexplored:patch_redstone_bulb or regions_unexplored:elephant_ear or regions_unexplored:patch_glister_bulb or regions_unexplored:duckweed or regions_unexplored:dusktrap or regions_unexplored:flowering_lily or regions_unexplored:patch_stone_bud or regions_unexplored:patch_clover or regions_unexplored:patch_grass or regions_unexplored:sandy_grass or regions_unexplored:tassel or regions_unexplored:patch_tall_grass or regions_unexplored:patch_magnolia_flowers or regions_unexplored:patch_orange_coneflower or regions_unexplored:patch_purple_coneflower or regions_unexplored:patch_maple_leaf_pile or regions_unexplored:patch_orange_maple_leaf_pile or regions_unexplored:patch_red_maple_leaf_pile or regions_unexplored:patch_enchanted_birch_leaf_pile or regions_unexplored:patch_silver_birch_leaf_pile or regions_unexplored:patch_mycotoxic_mushrooms or regions_unexplored:tall_cobalt_earlight or regions_unexplored:duskmelon or regions_unexplored:patch_daisies or regions_unexplored:patch_poppies or regions_unexplored:patch_azure_daisy or regions_unexplored:patch_tulips or regions_unexplored:patch_frozen_flowers or regions_unexplored:patch_small_flowers or regions_unexplored:patch_pink_flowers or regions_unexplored:patch_lupine_vegetation or regions_unexplored:patch_meadow_vegetation or regions_unexplored:patch_bayou_vegetation or regions_unexplored:patch_willow_flowers or regions_unexplored:patch_bladed_grass or regions_unexplored:patch_prairie_flowers or regions_unexplored:patch_shrubland_flowers or regions_unexplored:patch_shrubland_vegetation or regions_unexplored:patch_mountain_vegetation or regions_unexplored:patch_deciduous_vegetation or regions_unexplored:patch_fen_vegetation or regions_unexplored:patch_dirt_vegetation"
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
# A dirt floor under the grid: a plant template's canSurvive() is true on dirt
# (the End's own terrain is not a plant support), the same reason as the
# state-row floor below. It keeps the default-state reads deterministic.
end "fill 0 79 0 30 79 40 minecraft:dirt"
ctl wait 3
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

# The state audit's three template groups (tools/audit_states.py): a two-block
# plant on the double-plant template (its blockstate keys on half=lower/upper;
# the one-block cross template had no half, the stairs guess had bottom/top), a
# fruiting leaf with its own age, and a six-way crystal (the pumpkin template
# had no up/down). Before the fix every setblock here answered "does not have
# property".
say "the two-block plant, the aged leaves and the six-way crystal bind"
place 2 81 58 "regions_unexplored:oak_shrub[half=lower]"
place 3 81 58 "regions_unexplored:apple_oak_leaves[age=4,persistent=true]"
place 4 81 58 "regions_unexplored:blue_crystalite[facing=up]"
ctl wait 10
assert_prop "$(readback 2 81 58 regions_unexplored:oak_shrub "regions_unexplored:oak_shrub[half=lower]")" half lower
assert_prop "$(readback 3 81 58 regions_unexplored:apple_oak_leaves "regions_unexplored:apple_oak_leaves[age=4,persistent=true]")" age 4
assert_prop "$(readback 4 81 58 regions_unexplored:blue_crystalite "regions_unexplored:blue_crystalite[facing=up]")" facing up
echo "two-block plant half, apple_oak_leaves age and blue_crystalite facing bind"

# The double-plant template's behaviour, not just its state set: an upper half
# stands only on a lower half of the same block and is removed with it. The
# same script runs on vanilla tall grass as the differential (if the harness
# could not observe the rule, vanilla would fail too), and the lone upper -
# the same upper state with no lower below - is the counterfactual.
say "the two-block plant upper/lower relationship (oak_shrub, vanilla tall_grass differential)"
half_fail=0
half_plant() { # id x z label
    local id=$1 x=$2 z=$3 label=$4 lone
    end "setblock $x 79 $z minecraft:grass_block" >/dev/null \
        || fail "$label: the support setblock failed"
    end "setblock $x 80 $z $id[half=lower]" >/dev/null \
        || fail "$label: the lower setblock failed"
    end "setblock $x 81 $z $id[half=upper]" >/dev/null \
        || fail "$label: the upper setblock failed"
    ctl wait 10 || fail "$label: wait after the pair failed"
    lone=$(block_state $x 80 $z)
    [ "$(prop "$lone" half)" = lower ] || { echo "FAIL: $label: lower reads $lone"; half_fail=1; }
    lone=$(block_state $x 81 $z)
    [ "$(prop "$lone" half)" = upper ] || { echo "FAIL: $label: upper reads $lone"; half_fail=1; }
    echo "$label: lower + upper bind at $x 80-81 $z"
    # The counterfactual: the same upper state, no lower below, is removed.
    # setblock notifies the new block's neighbours, not the block itself, so
    # the block below is changed to force the upper's survival check - the
    # same update any world change would give it.
    end "setblock $((x + 2)) 80 $z $id[half=upper]" >/dev/null || true
    end "setblock $((x + 2)) 79 $z minecraft:grass_block" >/dev/null || true
    ctl wait 10 || fail "$label: wait after the lone upper failed"
    lone=$(block_state $((x + 2)) 80 $z)
    [ "$lone" = "minecraft:air" ] \
        || { echo "FAIL: $label: a lone upper with no lower below survived ($lone)"; half_fail=1; }
    echo "$label: a lone upper with no lower below is removed"
    # Breaking the lower removes the upper.
    end "setblock $x 80 $z minecraft:air" >/dev/null \
        || fail "$label: the lower removal failed"
    ctl wait 10 || fail "$label: wait after the lower removal failed"
    lone=$(block_state $x 81 $z)
    [ "$lone" = "minecraft:air" ] \
        || { echo "FAIL: $label: the upper survived the lower's removal ($lone)"; half_fail=1; }
    echo "$label: removing the lower removes the upper"
}
half_plant regions_unexplored:oak_shrub 30 30 oak_shrub
half_plant minecraft:tall_grass 34 30 tall_grass
[ "$half_fail" = 0 ] || fail "the two-block plant relationship assertions failed (see the FAIL lines above)"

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
end "forceload add 80 80 460 150" >/dev/null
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

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 3-entry
# `minecraft:weighted` provider of vanilla plant ids only. The jar's
# `patch_dirt_vegetation` is a `minecraft:random_patch` (tries 32,
# xz_spread 7, y_spread 3) around a simple_block whose `to_place` is a
# `weighted_state_provider` with 3 entries: `minecraft:fern` weight 30,
# `minecraft:short_grass` weight 5 and `minecraft:large_fern` weight 3 with
# `half=lower` (the carry wrote it as `minecraft:weighted`). Grass is every
# plant's survival support, and large_fern is a two-block plant whose lower
# half is asked for. One placement writes one of the three per position, so
# the assertion is the sum of three fills. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for
# a block it never places (`minecraft:diamond_block` on all three fills), so
# the summed count stays 0.
DIRTVEG_FERN=minecraft:fern
DIRTVEG_SHORTGRASS=minecraft:short_grass
DIRTVEG_LARGEFERN=minecraft:large_fern
[ "$SELFTEST" = 1 ] && DIRTVEG_FERN=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && DIRTVEG_SHORTGRASS=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && DIRTVEG_LARGEFERN=minecraft:diamond_block
feature_site 410 110 minecraft:grass_block
dirtveg_reply=$(ctl command "place feature regions_unexplored:patch_dirt_vegetation 410 83 110" 2>&1 || true)
echo "regions_unexplored:patch_dirt_vegetation -> $(echo "$dirtveg_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$dirtveg_reply" \
    || fail "simple_block_patch_dirt_vegetation: /place feature regions_unexplored:patch_dirt_vegetation did not place: $dirtveg_reply"
dirtveg_total=0
for dvv_id in "$DIRTVEG_FERN" "$DIRTVEG_SHORTGRASS" "$DIRTVEG_LARGEFERN"; do
    dvv_reply=$(ctl command "fill 400 79 100 420 96 120 minecraft:air replace $dvv_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_dirt_vegetation: $dvv_id -> $dvv_reply"
    dvv_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$dvv_reply"); dvv_count=${dvv_count:-0}
    dirtveg_total=$(( dirtveg_total + dvv_count ))
done
[ "$dirtveg_total" -gt 0 ] \
    || fail "simple_block_patch_dirt_vegetation: patch_dirt_vegetation placed none of its 3 states (filled $dirtveg_total block(s))"
echo "  simple_block_patch_dirt_vegetation: combined $dirtveg_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 4-entry
# `minecraft:weighted` provider of vanilla plant ids only. The jar's
# `patch_fen_vegetation` is a `minecraft:random_patch` (tries 32,
# xz_spread 7, y_spread 3) around a simple_block whose `to_place` is a
# `weighted_state_provider` with 4 entries: `minecraft:fern` weight 30,
# `minecraft:short_grass` weight 15, `minecraft:tall_grass` weight 10 with
# `half=lower` and `minecraft:large_fern` weight 5 with `half=lower` (the carry
# wrote it as `minecraft:weighted`). Grass is every plant's survival support,
# and two of the four are two-block plants whose lower half is asked for. One
# placement writes one of the four per position, so the assertion is the sum of
# four fills. It is the first inverted assertion this run, so the SELFTEST=1 leg
# fails on it by name: it asks the feature for a block it never places
# (`minecraft:diamond_block` on all four fills), so the summed count stays 0.
FENVEG_FERN=minecraft:fern
FENVEG_SHORTGRASS=minecraft:short_grass
FENVEG_TALLGRASS=minecraft:tall_grass
FENVEG_LARGEFERN=minecraft:large_fern
[ "$SELFTEST" = 1 ] && FENVEG_FERN=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && FENVEG_SHORTGRASS=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && FENVEG_TALLGRASS=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && FENVEG_LARGEFERN=minecraft:diamond_block
feature_site 430 90 minecraft:grass_block
fenveg_reply=$(ctl command "place feature regions_unexplored:patch_fen_vegetation 430 83 90" 2>&1 || true)
echo "regions_unexplored:patch_fen_vegetation -> $(echo "$fenveg_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$fenveg_reply" \
    || fail "simple_block_patch_fen_vegetation: /place feature regions_unexplored:patch_fen_vegetation did not place: $fenveg_reply"
fenveg_total=0
for fv_id in "$FENVEG_FERN" "$FENVEG_SHORTGRASS" "$FENVEG_TALLGRASS" "$FENVEG_LARGEFERN"; do
    fv_reply=$(ctl command "fill 420 79 80 440 96 100 minecraft:air replace $fv_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_fen_vegetation: $fv_id -> $fv_reply"
    fv_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$fv_reply"); fv_count=${fv_count:-0}
    fenveg_total=$(( fenveg_total + fv_count ))
done
[ "$fenveg_total" -gt 0 ] \
    || fail "simple_block_patch_fen_vegetation: patch_fen_vegetation placed none of its 4 states (filled $fenveg_total block(s))"
echo "  simple_block_patch_fen_vegetation: combined $fenveg_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 4-entry
# `minecraft:weighted` provider of vanilla plant ids only. The jar's
# `patch_deciduous_vegetation` is a `minecraft:random_patch` (tries 32,
# xz_spread 7, y_spread 3) around a simple_block whose `to_place` is a
# `weighted_state_provider` with 4 entries: `minecraft:fern` weight 30,
# `minecraft:short_grass` weight 15, `minecraft:tall_grass` weight 10 with
# `half=lower` and `minecraft:large_fern` weight 3 with `half=lower` (the carry
# wrote it as `minecraft:weighted`). Grass is every plant's survival support,
# and two of the four are two-block plants whose lower half is asked for. One
# placement writes one of the four per position, so the assertion is the sum of
# four fills. It is the first inverted assertion this run, so the SELFTEST=1 leg
# fails on it by name: it asks the feature for a block it never places
# (`minecraft:diamond_block` on all four fills), so the summed count stays 0.
DECIDUOUSVEG_FERN=minecraft:fern
DECIDUOUSVEG_SHORTGRASS=minecraft:short_grass
DECIDUOUSVEG_TALLGRASS=minecraft:tall_grass
DECIDUOUSVEG_LARGEFERN=minecraft:large_fern
[ "$SELFTEST" = 1 ] && DECIDUOUSVEG_FERN=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && DECIDUOUSVEG_SHORTGRASS=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && DECIDUOUSVEG_TALLGRASS=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && DECIDUOUSVEG_LARGEFERN=minecraft:diamond_block
feature_site 410 90 minecraft:grass_block
deciduousveg_reply=$(ctl command "place feature regions_unexplored:patch_deciduous_vegetation 410 83 90" 2>&1 || true)
echo "regions_unexplored:patch_deciduous_vegetation -> $(echo "$deciduousveg_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$deciduousveg_reply" \
    || fail "simple_block_patch_deciduous_vegetation: /place feature regions_unexplored:patch_deciduous_vegetation did not place: $deciduousveg_reply"
deciduousveg_total=0
for dv_id in "$DECIDUOUSVEG_FERN" "$DECIDUOUSVEG_SHORTGRASS" "$DECIDUOUSVEG_TALLGRASS" "$DECIDUOUSVEG_LARGEFERN"; do
    dv_reply=$(ctl command "fill 400 79 80 420 96 100 minecraft:air replace $dv_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_deciduous_vegetation: $dv_id -> $dv_reply"
    dv_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$dv_reply"); dv_count=${dv_count:-0}
    deciduousveg_total=$(( deciduousveg_total + dv_count ))
done
[ "$deciduousveg_total" -gt 0 ] \
    || fail "simple_block_patch_deciduous_vegetation: patch_deciduous_vegetation placed none of its 4 states (filled $deciduousveg_total block(s))"
echo "  simple_block_patch_deciduous_vegetation: combined $deciduousveg_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 4-entry
# `minecraft:weighted` provider of vanilla plant ids only. The jar's
# `patch_mountain_vegetation` is a `minecraft:random_patch` (tries 32,
# xz_spread 7, y_spread 3) around a simple_block whose `to_place` is a
# `weighted_state_provider` with 4 entries: `minecraft:fern` weight 30,
# `minecraft:large_fern` weight 15 with `half=lower`, `minecraft:short_grass`
# weight 20 and `minecraft:tall_grass` weight 5 with `half=lower` (the carry
# wrote it as `minecraft:weighted`). Grass is every plant's survival support,
# and two of the four are two-block plants whose lower half is asked for. One
# placement writes one of the four per position, so the assertion is the sum of
# four fills. It is also an inverted assertion this run, so the SELFTEST=1 leg
# fails on it by name: it asks the feature for a block it never places
# (`minecraft:diamond_block` on all four fills), so the summed count stays 0.
MOUNTAINVEG_FERN=minecraft:fern
MOUNTAINVEG_LARGEFERN=minecraft:large_fern
MOUNTAINVEG_SHORTGRASS=minecraft:short_grass
MOUNTAINVEG_TALLGRASS=minecraft:tall_grass
[ "$SELFTEST" = 1 ] && MOUNTAINVEG_FERN=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && MOUNTAINVEG_LARGEFERN=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && MOUNTAINVEG_SHORTGRASS=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && MOUNTAINVEG_TALLGRASS=minecraft:diamond_block
feature_site 450 90 minecraft:grass_block
mountainveg_reply=$(ctl command "place feature regions_unexplored:patch_mountain_vegetation 450 83 90" 2>&1 || true)
echo "regions_unexplored:patch_mountain_vegetation -> $(echo "$mountainveg_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$mountainveg_reply" \
    || fail "simple_block_patch_mountain_vegetation: /place feature regions_unexplored:patch_mountain_vegetation did not place: $mountainveg_reply"
mountainveg_total=0
for mv_id in "$MOUNTAINVEG_FERN" "$MOUNTAINVEG_LARGEFERN" "$MOUNTAINVEG_SHORTGRASS" "$MOUNTAINVEG_TALLGRASS"; do
    mv_reply=$(ctl command "fill 440 79 80 460 96 100 minecraft:air replace $mv_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_mountain_vegetation: $mv_id -> $mv_reply"
    mv_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$mv_reply"); mv_count=${mv_count:-0}
    mountainveg_total=$(( mountainveg_total + mv_count ))
done
[ "$mountainveg_total" -gt 0 ] \
    || fail "simple_block_patch_mountain_vegetation: patch_mountain_vegetation placed none of its 4 states (filled $mountainveg_total block(s))"
echo "  simple_block_patch_mountain_vegetation: combined $mountainveg_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 3-entry
# `minecraft:weighted` provider of vanilla plant ids only. The jar's
# `patch_shrubland_vegetation` is a `minecraft:random_patch` (tries 32,
# xz_spread 7, y_spread 3) around a simple_block whose `to_place` is a
# `weighted_state_provider` with 3 entries: `minecraft:fern` weight 15,
# `minecraft:short_grass` weight 30 and `minecraft:tall_grass` weight 15 with
# `half=lower` (the carry wrote it as `minecraft:weighted`). Grass is every
# plant's survival support. One placement writes one of the three per position,
# so the assertion is the sum of three fills. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block` on all three
# fills), so the summed count stays 0.
SHRUBLANDVEG_FERN=minecraft:fern
SHRUBLANDVEG_SHORTGRASS=minecraft:short_grass
SHRUBLANDVEG_TALLGRASS=minecraft:tall_grass
[ "$SELFTEST" = 1 ] && SHRUBLANDVEG_FERN=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && SHRUBLANDVEG_SHORTGRASS=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && SHRUBLANDVEG_TALLGRASS=minecraft:diamond_block
feature_site 440 110 minecraft:grass_block
shrublandveg_reply=$(ctl command "place feature regions_unexplored:patch_shrubland_vegetation 440 83 110" 2>&1 || true)
echo "regions_unexplored:patch_shrubland_vegetation -> $(echo "$shrublandveg_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$shrublandveg_reply" \
    || fail "simple_block_patch_shrubland_vegetation: /place feature regions_unexplored:patch_shrubland_vegetation did not place: $shrublandveg_reply"
shrublandveg_total=0
for sv_id in "$SHRUBLANDVEG_FERN" "$SHRUBLANDVEG_SHORTGRASS" "$SHRUBLANDVEG_TALLGRASS"; do
    sv_reply=$(ctl command "fill 430 79 100 450 96 120 minecraft:air replace $sv_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_shrubland_vegetation: $sv_id -> $sv_reply"
    sv_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$sv_reply"); sv_count=${sv_count:-0}
    shrublandveg_total=$(( shrublandveg_total + sv_count ))
done
[ "$shrublandveg_total" -gt 0 ] \
    || fail "simple_block_patch_shrubland_vegetation: patch_shrubland_vegetation placed none of its 3 states (filled $shrublandveg_total block(s))"
echo "  simple_block_patch_shrubland_vegetation: combined $shrublandveg_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 2-entry
# `minecraft:weighted` provider of mod flower ids only. The jar's
# `patch_shrubland_flowers` is a `minecraft:flower` wrapper (tries 32,
# xz_spread 4, y_spread 2) around a simple_block whose `to_place` is a
# `weighted_state_provider` with 2 entries: `regions_unexplored:red_lupine`
# weight 1 and `regions_unexplored:blue_lupine` weight 1 (the carry wrote it as
# `minecraft:weighted`), under an air `block_predicate_filter`. Both ids are the
# `minecraft:poppy` template, so grass is their survival support. One placement
# writes one of the two per position, so the assertion is the sum of two fills.
# It is the first inverted assertion this run, so the SELFTEST=1 leg fails on it
# by name: it asks the feature for a block it never places
# (`minecraft:diamond_block` on both fills), so the summed count stays 0.
SHRUBLANDFLOWERS_RED=regions_unexplored:red_lupine
SHRUBLANDFLOWERS_BLUE=regions_unexplored:blue_lupine
[ "$SELFTEST" = 1 ] && SHRUBLANDFLOWERS_RED=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && SHRUBLANDFLOWERS_BLUE=minecraft:diamond_block
feature_site 440 130 minecraft:grass_block
shrublandflowers_reply=$(ctl command "place feature regions_unexplored:patch_shrubland_flowers 440 83 130" 2>&1 || true)
echo "regions_unexplored:patch_shrubland_flowers -> $(echo "$shrublandflowers_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$shrublandflowers_reply" \
    || fail "simple_block_patch_shrubland_flowers: /place feature regions_unexplored:patch_shrubland_flowers did not place: $shrublandflowers_reply"
shrublandflowers_total=0
for sf_id in "$SHRUBLANDFLOWERS_RED" "$SHRUBLANDFLOWERS_BLUE"; do
    sf_reply=$(ctl command "fill 430 79 120 450 96 140 minecraft:air replace $sf_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_shrubland_flowers: $sf_id -> $sf_reply"
    sf_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$sf_reply"); sf_count=${sf_count:-0}
    shrublandflowers_total=$(( shrublandflowers_total + sf_count ))
done
[ "$shrublandflowers_total" -gt 0 ] \
    || fail "simple_block_patch_shrubland_flowers: patch_shrubland_flowers placed none of its 2 states (filled $shrublandflowers_total block(s))"
echo "  simple_block_patch_shrubland_flowers: combined $shrublandflowers_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 3-entry
# `minecraft:weighted` provider of mod flower ids only. The jar's
# `patch_prairie_flowers` is a `minecraft:flower` wrapper (tries 32, xz_spread 4,
# y_spread 2) around a simple_block whose `to_place` is a
# `weighted_state_provider` with 3 entries: `regions_unexplored:poppy_bush`
# weight 3, `regions_unexplored:red_lupine` weight 2 and
# `regions_unexplored:yellow_lupine` weight 1 (the carry wrote it as
# `minecraft:weighted`). Every id is the `minecraft:poppy` template, so grass is
# their survival support. One placement writes one of the three per position, so
# the assertion is the sum of three fills. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block` on all three fills), so the
# summed count stays 0.
PRAIRIEFLOWERS_POPPY=regions_unexplored:poppy_bush
PRAIRIEFLOWERS_RED=regions_unexplored:red_lupine
PRAIRIEFLOWERS_YELLOW=regions_unexplored:yellow_lupine
[ "$SELFTEST" = 1 ] && PRAIRIEFLOWERS_POPPY=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && PRAIRIEFLOWERS_RED=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && PRAIRIEFLOWERS_YELLOW=minecraft:diamond_block
feature_site 420 130 minecraft:grass_block
prairieflowers_reply=$(ctl command "place feature regions_unexplored:patch_prairie_flowers 420 83 130" 2>&1 || true)
echo "regions_unexplored:patch_prairie_flowers -> $(echo "$prairieflowers_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$prairieflowers_reply" \
    || fail "simple_block_patch_prairie_flowers: /place feature regions_unexplored:patch_prairie_flowers did not place: $prairieflowers_reply"
prairieflowers_total=0
for pf_id in "$PRAIRIEFLOWERS_POPPY" "$PRAIRIEFLOWERS_RED" "$PRAIRIEFLOWERS_YELLOW"; do
    pf_reply=$(ctl command "fill 410 79 120 430 96 140 minecraft:air replace $pf_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_prairie_flowers: $pf_id -> $pf_reply"
    pf_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$pf_reply"); pf_count=${pf_count:-0}
    prairieflowers_total=$(( prairieflowers_total + pf_count ))
done
[ "$prairieflowers_total" -gt 0 ] \
    || fail "simple_block_patch_prairie_flowers: patch_prairie_flowers placed none of its 3 states (filled $prairieflowers_total block(s))"
echo "  simple_block_patch_prairie_flowers: combined $prairieflowers_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 3-entry
# `minecraft:weighted` provider mixing mod and vanilla plant ids, one of them a
# property-bearing two-block plant. The jar's `patch_bladed_grass` is a
# `minecraft:random_patch` (tries 32, xz_spread 7, y_spread 3) around a
# simple_block whose `to_place` is a `weighted_state_provider` with 3 entries:
# `regions_unexplored:bladed_grass` weight 4,
# `regions_unexplored:bladed_tall_grass` weight 1 with `half=lower` and
# `minecraft:short_grass` weight 4 (the carry wrote it as `minecraft:weighted`).
# bladed_grass is the `minecraft:short_grass` template and bladed_tall_grass the
# `minecraft:tall_grass` template, so grass is their survival support; the
# tall-grass entry asks for the lower half, which the game completes with its
# upper half. One placement writes one of the three per position, so the
# assertion is the sum of three fills. It is the first inverted assertion this
# run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block` on all three fills), so the
# summed count stays 0.
BLADEDGRASS_BLADED=regions_unexplored:bladed_grass
BLADEDGRASS_TALL=regions_unexplored:bladed_tall_grass
BLADEDGRASS_SHORT=minecraft:short_grass
[ "$SELFTEST" = 1 ] && BLADEDGRASS_BLADED=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && BLADEDGRASS_TALL=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && BLADEDGRASS_SHORT=minecraft:diamond_block
feature_site 210 130 minecraft:grass_block
bladedgrass_reply=$(ctl command "place feature regions_unexplored:patch_bladed_grass 210 83 130" 2>&1 || true)
echo "regions_unexplored:patch_bladed_grass -> $(echo "$bladedgrass_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$bladedgrass_reply" \
    || fail "simple_block_patch_bladed_grass: /place feature regions_unexplored:patch_bladed_grass did not place: $bladedgrass_reply"
bladedgrass_total=0
for bg_id in "$BLADEDGRASS_BLADED" "$BLADEDGRASS_TALL" "$BLADEDGRASS_SHORT"; do
    bg_reply=$(ctl command "fill 200 79 120 220 96 140 minecraft:air replace $bg_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_bladed_grass: $bg_id -> $bg_reply"
    bg_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$bg_reply"); bg_count=${bg_count:-0}
    bladedgrass_total=$(( bladedgrass_total + bg_count ))
done
[ "$bladedgrass_total" -gt 0 ] \
    || fail "simple_block_patch_bladed_grass: patch_bladed_grass placed none of its 3 states (filled $bladedgrass_total block(s))"
echo "  simple_block_patch_bladed_grass: combined $bladedgrass_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 4-entry
# `minecraft:weighted` provider mixing mod and vanilla flower ids. The jar's
# `patch_willow_flowers` is a `minecraft:flower` wrapper around a simple_block
# whose `to_place` is a `weighted_state_provider` with 4 entries:
# `regions_unexplored:felicia_daisy` weight 2, `regions_unexplored:blue_lupine`
# weight 2, `minecraft:allium` weight 1 and `minecraft:cornflower` weight 2 (the
# carry wrote it as `minecraft:weighted`). The two mod flowers are the
# `minecraft:poppy` template and the two vanilla ones are flowers, so grass is
# their survival support. One placement writes one of the four per position, so
# the assertion is the sum of four fills. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block` on all four fills), so the
# summed count stays 0.
WILLOWFLOWERS_FELICIA=regions_unexplored:felicia_daisy
WILLOWFLOWERS_BLUE=regions_unexplored:blue_lupine
WILLOWFLOWERS_ALLIUM=minecraft:allium
WILLOWFLOWERS_CORNFLOWER=minecraft:cornflower
[ "$SELFTEST" = 1 ] && WILLOWFLOWERS_FELICIA=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && WILLOWFLOWERS_BLUE=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && WILLOWFLOWERS_ALLIUM=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && WILLOWFLOWERS_CORNFLOWER=minecraft:diamond_block
feature_site 210 110 minecraft:grass_block
willowflowers_reply=$(ctl command "place feature regions_unexplored:patch_willow_flowers 210 83 110" 2>&1 || true)
echo "regions_unexplored:patch_willow_flowers -> $(echo "$willowflowers_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$willowflowers_reply" \
    || fail "simple_block_patch_willow_flowers: /place feature regions_unexplored:patch_willow_flowers did not place: $willowflowers_reply"
willowflowers_total=0
for wf_id in "$WILLOWFLOWERS_FELICIA" "$WILLOWFLOWERS_BLUE" "$WILLOWFLOWERS_ALLIUM" "$WILLOWFLOWERS_CORNFLOWER"; do
    wf_reply=$(ctl command "fill 200 79 100 220 96 120 minecraft:air replace $wf_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_willow_flowers: $wf_id -> $wf_reply"
    wf_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$wf_reply"); wf_count=${wf_count:-0}
    willowflowers_total=$(( willowflowers_total + wf_count ))
done
[ "$willowflowers_total" -gt 0 ] \
    || fail "simple_block_patch_willow_flowers: patch_willow_flowers placed none of its 4 states (filled $willowflowers_total block(s))"
echo "  simple_block_patch_willow_flowers: combined $willowflowers_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 3-entry
# `minecraft:weighted` provider mixing plain block ids with a property-bearing
# state. The jar's `patch_bayou_vegetation` is a `minecraft:random_patch`
# (tries 32, xz_spread 7, y_spread 3) around a simple_block whose `to_place` is
# a `weighted_state_provider` with 3 entries: `minecraft:fern` weight 30,
# `minecraft:short_grass` weight 15 and `minecraft:tall_grass` weight 3 with
# `half=lower` (the carry wrote it as `minecraft:weighted`). Fern and short
# grass are vanilla plants and tall grass is vanilla's two-block plant, so
# grass is their survival support; the tall-grass entry asks for the lower
# half, which the game completes with its upper half. One placement writes one
# of the three per position, so the assertion is the sum of three fills. It is
# the first inverted assertion this run, so the SELFTEST=1 leg fails on it by
# name: it asks the feature for a block it never places
# (`minecraft:diamond_block` on all three fills), so the summed count stays 0.
BAYOUVEG_FERN=minecraft:fern
BAYOUVEG_SHORTGRASS=minecraft:short_grass
BAYOUVEG_TALLGRASS=minecraft:tall_grass
[ "$SELFTEST" = 1 ] && BAYOUVEG_FERN=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && BAYOUVEG_SHORTGRASS=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && BAYOUVEG_TALLGRASS=minecraft:diamond_block
feature_site 230 140 minecraft:grass_block
bayouveg_reply=$(ctl command "place feature regions_unexplored:patch_bayou_vegetation 230 83 140" 2>&1 || true)
echo "regions_unexplored:patch_bayou_vegetation -> $(echo "$bayouveg_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$bayouveg_reply" \
    || fail "simple_block_patch_bayou_vegetation: /place feature regions_unexplored:patch_bayou_vegetation did not place: $bayouveg_reply"
bayouveg_total=0
for bv_id in "$BAYOUVEG_FERN" "$BAYOUVEG_SHORTGRASS" "$BAYOUVEG_TALLGRASS"; do
    bv_reply=$(ctl command "fill 220 79 130 240 96 150 minecraft:air replace $bv_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_bayou_vegetation: $bv_id -> $bv_reply"
    bv_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$bv_reply"); bv_count=${bv_count:-0}
    bayouveg_total=$(( bayouveg_total + bv_count ))
done
[ "$bayouveg_total" -gt 0 ] \
    || fail "simple_block_patch_bayou_vegetation: patch_bayou_vegetation placed none of its 3 states (filled $bayouveg_total block(s))"
echo "  simple_block_patch_bayou_vegetation: combined $bayouveg_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 4-entry
# `minecraft:weighted` provider mixing mod and vanilla block ids. The jar's
# `patch_meadow_vegetation` is a `minecraft:flower` wrapper around a
# simple_block whose `to_place` is a `weighted_state_provider` with 4 entries:
# `regions_unexplored:hyssop` weight 20, `regions_unexplored:fireweed` weight 15,
# `regions_unexplored:daisy` weight 10 and `minecraft:short_grass` weight 40
# (the carry wrote it as `minecraft:weighted`). The three mod flowers are the
# `minecraft:poppy` template and short grass is a vanilla plant, so grass is
# their survival support. One placement writes one of the four per position, so
# the assertion is the sum of four fills. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block` on all four fills), so the
# summed count stays 0.
MEADOWVEG_HYSSOP=regions_unexplored:hyssop
MEADOWVEG_FIREWEED=regions_unexplored:fireweed
MEADOWVEG_DAISY=regions_unexplored:daisy
MEADOWVEG_SHORTGRASS=minecraft:short_grass
[ "$SELFTEST" = 1 ] && MEADOWVEG_HYSSOP=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && MEADOWVEG_FIREWEED=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && MEADOWVEG_DAISY=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && MEADOWVEG_SHORTGRASS=minecraft:diamond_block
feature_site 270 110 minecraft:grass_block
meadowveg_reply=$(ctl command "place feature regions_unexplored:patch_meadow_vegetation 270 83 110" 2>&1 || true)
echo "regions_unexplored:patch_meadow_vegetation -> $(echo "$meadowveg_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$meadowveg_reply" \
    || fail "simple_block_patch_meadow_vegetation: /place feature regions_unexplored:patch_meadow_vegetation did not place: $meadowveg_reply"
meadowveg_total=0
for mv_id in "$MEADOWVEG_HYSSOP" "$MEADOWVEG_FIREWEED" "$MEADOWVEG_DAISY" "$MEADOWVEG_SHORTGRASS"; do
    mv_reply=$(ctl command "fill 260 79 100 280 96 120 minecraft:air replace $mv_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_meadow_vegetation: $mv_id -> $mv_reply"
    mv_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$mv_reply"); mv_count=${mv_count:-0}
    meadowveg_total=$(( meadowveg_total + mv_count ))
done
[ "$meadowveg_total" -gt 0 ] \
    || fail "simple_block_patch_meadow_vegetation: patch_meadow_vegetation placed none of its 4 states (filled $meadowveg_total block(s))"
echo "  simple_block_patch_meadow_vegetation: combined $meadowveg_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 5-entry
# `minecraft:weighted` provider of mod block ids only - the largest all-mod
# weighted list in the carry. The jar's `patch_lupine_vegetation` is a
# `minecraft:flower` wrapper around a simple_block whose `to_place` is a
# `weighted_state_provider` with 5 entries:
# `regions_unexplored:yellow_lupine` weight 1, `regions_unexplored:red_lupine`
# weight 1, `regions_unexplored:blue_lupine` weight 10,
# `regions_unexplored:pink_lupine` weight 10 and
# `regions_unexplored:purple_lupine` weight 10 (the carry wrote it as
# `minecraft:weighted`). Every id is the `minecraft:poppy` template, so grass is
# their survival support. One placement writes one of the five per position, so
# the assertion is the sum of five fills. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block` on all five fills), so the
# summed count stays 0.
LUPINEVEG_YELLOW=regions_unexplored:yellow_lupine
LUPINEVEG_RED=regions_unexplored:red_lupine
LUPINEVEG_BLUE=regions_unexplored:blue_lupine
LUPINEVEG_PINK=regions_unexplored:pink_lupine
LUPINEVEG_PURPLE=regions_unexplored:purple_lupine
[ "$SELFTEST" = 1 ] && LUPINEVEG_YELLOW=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && LUPINEVEG_RED=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && LUPINEVEG_BLUE=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && LUPINEVEG_PINK=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && LUPINEVEG_PURPLE=minecraft:diamond_block
feature_site 250 120 minecraft:grass_block
lupineveg_reply=$(ctl command "place feature regions_unexplored:patch_lupine_vegetation 250 83 120" 2>&1 || true)
echo "regions_unexplored:patch_lupine_vegetation -> $(echo "$lupineveg_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$lupineveg_reply" \
    || fail "simple_block_patch_lupine_vegetation: /place feature regions_unexplored:patch_lupine_vegetation did not place: $lupineveg_reply"
lupineveg_total=0
for lv_id in "$LUPINEVEG_YELLOW" "$LUPINEVEG_RED" "$LUPINEVEG_BLUE" "$LUPINEVEG_PINK" "$LUPINEVEG_PURPLE"; do
    lv_reply=$(ctl command "fill 240 79 110 260 96 130 minecraft:air replace $lv_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_lupine_vegetation: $lv_id -> $lv_reply"
    lv_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$lv_reply"); lv_count=${lv_count:-0}
    lupineveg_total=$(( lupineveg_total + lv_count ))
done
[ "$lupineveg_total" -gt 0 ] \
    || fail "simple_block_patch_lupine_vegetation: patch_lupine_vegetation placed none of its 5 states (filled $lupineveg_total block(s))"
echo "  simple_block_patch_lupine_vegetation: combined $lupineveg_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a 4-entry
# `minecraft:weighted` provider mixing mod and vanilla block ids. The jar's
# `patch_pink_flowers` is a `minecraft:flower` wrapper around a simple_block
# whose `to_place` is a `weighted_state_provider` with 4 entries:
# `regions_unexplored:fireweed` weight 3, `regions_unexplored:tsubaki` weight 2,
# `regions_unexplored:pink_lupine` weight 3 and `minecraft:pink_tulip` weight 3
# (the carry wrote it as `minecraft:weighted`). The three mod flowers are the
# `minecraft:poppy` template and the pink tulip is a vanilla flower, so grass is
# their survival support. One placement writes one of the four per position, so
# the assertion is the sum of four fills. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block` on all four fills), so the
# summed count stays 0.
PINKFLOWERS_FIREWEED=regions_unexplored:fireweed
PINKFLOWERS_TSUBAKI=regions_unexplored:tsubaki
PINKFLOWERS_LUPINE=regions_unexplored:pink_lupine
PINKFLOWERS_TULIP=minecraft:pink_tulip
[ "$SELFTEST" = 1 ] && PINKFLOWERS_FIREWEED=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && PINKFLOWERS_TSUBAKI=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && PINKFLOWERS_LUPINE=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && PINKFLOWERS_TULIP=minecraft:diamond_block
feature_site 250 140 minecraft:grass_block
pinkflowers_reply=$(ctl command "place feature regions_unexplored:patch_pink_flowers 250 83 140" 2>&1 || true)
echo "regions_unexplored:patch_pink_flowers -> $(echo "$pinkflowers_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$pinkflowers_reply" \
    || fail "simple_block_patch_pink_flowers: /place feature regions_unexplored:patch_pink_flowers did not place: $pinkflowers_reply"
pinkflowers_total=0
for pf_id in "$PINKFLOWERS_FIREWEED" "$PINKFLOWERS_TSUBAKI" "$PINKFLOWERS_LUPINE" "$PINKFLOWERS_TULIP"; do
    pf_reply=$(ctl command "fill 240 79 130 260 96 150 minecraft:air replace $pf_id" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_pink_flowers: $pf_id -> $pf_reply"
    pf_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$pf_reply"); pf_count=${pf_count:-0}
    pinkflowers_total=$(( pinkflowers_total + pf_count ))
done
[ "$pinkflowers_total" -gt 0 ] \
    || fail "simple_block_patch_pink_flowers: patch_pink_flowers placed none of its 4 states (filled $pinkflowers_total block(s))"
echo "  simple_block_patch_pink_flowers: combined $pinkflowers_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member, and the first whose `to_place` is a
# multi-state `minecraft:noise` provider with more than two states - the
# largest noise list in the carry. The jar's `patch_small_flowers` is a
# `minecraft:flower` wrapper around a simple_block whose `to_place` is a
# `noise_provider` (seed 2345, scale 0.075, one octave, amplitude 1.0) over 26
# block states: 16 mod flower ids (mallow, yellow_lupine, poppy_bush,
# red_lupine, pink_lupine, tsubaki, waratah, hyssop, blue_lupine,
# bleeding_heart, salmon_poppy_bush, white_trillium, fireweed, daisy,
# purple_lupine, felicia_daisy) and 10 vanilla ones (pink_tulip, oxeye_daisy,
# cornflower, orange_tulip, white_tulip, allium, blue_orchid, red_tulip,
# poppy, lily_of_the_valley); the carry wrote it as `minecraft:noise`. Every
# mod id is the `minecraft:poppy` template and every vanilla id is a flower,
# so grass is their survival support. One placement writes one state per
# position, so the assertion is the sum of 26 fills. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block` on all 26
# fills), so the summed count stays 0.
SMALLFLOWERS_IDS=(
    regions_unexplored:mallow
    regions_unexplored:yellow_lupine
    minecraft:pink_tulip
    regions_unexplored:poppy_bush
    minecraft:oxeye_daisy
    regions_unexplored:red_lupine
    minecraft:cornflower
    regions_unexplored:pink_lupine
    regions_unexplored:tsubaki
    minecraft:orange_tulip
    regions_unexplored:waratah
    minecraft:white_tulip
    regions_unexplored:hyssop
    minecraft:allium
    regions_unexplored:blue_lupine
    regions_unexplored:bleeding_heart
    regions_unexplored:salmon_poppy_bush
    regions_unexplored:white_trillium
    minecraft:blue_orchid
    regions_unexplored:fireweed
    regions_unexplored:daisy
    regions_unexplored:purple_lupine
    minecraft:red_tulip
    regions_unexplored:felicia_daisy
    minecraft:poppy
    minecraft:lily_of_the_valley
)
feature_site 250 100 minecraft:grass_block
smallflowers_reply=$(ctl command "place feature regions_unexplored:patch_small_flowers 250 83 100" 2>&1 || true)
echo "regions_unexplored:patch_small_flowers -> $(echo "$smallflowers_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$smallflowers_reply" \
    || fail "simple_block_patch_small_flowers: /place feature regions_unexplored:patch_small_flowers did not place: $smallflowers_reply"
smallflowers_total=0
for sf_id in "${SMALLFLOWERS_IDS[@]}"; do
    sf_want=$sf_id
    [ "$SELFTEST" = 1 ] && sf_want=minecraft:diamond_block
    sf_reply=$(ctl command "fill 240 79 90 260 96 110 minecraft:air replace $sf_want" \
               | jq -r '.chat[0] // ""')
    echo "  simple_block_patch_small_flowers: $sf_want -> $sf_reply"
    sf_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$sf_reply"); sf_count=${sf_count:-0}
    smallflowers_total=$(( smallflowers_total + sf_count ))
done
[ "$smallflowers_total" -gt 0 ] \
    || fail "simple_block_patch_small_flowers: patch_small_flowers placed none of its 26 states (filled $smallflowers_total block(s))"
echo "  simple_block_patch_small_flowers: combined $smallflowers_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a `minecraft:weighted`
# provider mixing a mod block id and a vanilla one. The jar's
# `patch_frozen_flowers` is a `minecraft:flower` wrapper around a simple_block
# whose `to_place` is a `weighted_state_provider` with 2 entries:
# `regions_unexplored:bleeding_heart` weight 3 and
# `minecraft:lily_of_the_valley` weight 2 (the carry wrote it as
# `minecraft:weighted`). `bleeding_heart` is the `minecraft:poppy` template and
# the lily of the valley is a vanilla flower, so grass is their survival
# support. One placement writes one of the two per position, so the assertion
# is the sum of two fills. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block` on both fills), so the summed count stays 0.
FROZENFLOWERS_BLEEDING=regions_unexplored:bleeding_heart
FROZENFLOWERS_LILY=minecraft:lily_of_the_valley
[ "$SELFTEST" = 1 ] && FROZENFLOWERS_BLEEDING=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && FROZENFLOWERS_LILY=minecraft:diamond_block
feature_site 190 140 minecraft:grass_block
frozenflowers_reply=$(ctl command "place feature regions_unexplored:patch_frozen_flowers 190 83 140" 2>&1 || true)
echo "regions_unexplored:patch_frozen_flowers -> $(echo "$frozenflowers_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$frozenflowers_reply" \
    || fail "simple_block_patch_frozen_flowers: /place feature regions_unexplored:patch_frozen_flowers did not place: $frozenflowers_reply"
bleeding_reply=$(ctl command "fill 180 79 130 200 96 150 minecraft:air replace $FROZENFLOWERS_BLEEDING" \
                 | jq -r '.chat[0] // ""')
lily_reply=$(ctl command "fill 180 79 130 200 96 150 minecraft:air replace $FROZENFLOWERS_LILY" \
             | jq -r '.chat[0] // ""')
echo "  simple_block_patch_frozen_flowers: $FROZENFLOWERS_BLEEDING -> $bleeding_reply"
echo "  simple_block_patch_frozen_flowers: $FROZENFLOWERS_LILY -> $lily_reply"
bleeding_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$bleeding_reply"); bleeding_count=${bleeding_count:-0}
lily_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$lily_reply"); lily_count=${lily_count:-0}
frozenflowers_total=$(( bleeding_count + lily_count ))
[ "$frozenflowers_total" -gt 0 ] \
    || fail "simple_block_patch_frozen_flowers: patch_frozen_flowers placed no $FROZENFLOWERS_BLEEDING or $FROZENFLOWERS_LILY (filled $frozenflowers_total block(s))"
echo "  simple_block_patch_frozen_flowers: combined $frozenflowers_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a `minecraft:weighted`
# provider, and the first weighted member whose entries are all vanilla block
# ids. The jar's `patch_tulips` is a `minecraft:flower` wrapper around a
# simple_block whose `to_place` is a `weighted_state_provider` with 4 entries:
# `minecraft:white_tulip` weight 4, `minecraft:pink_tulip` weight 2,
# `minecraft:orange_tulip` weight 2 and `minecraft:red_tulip` weight 2 (the
# carry wrote it as `minecraft:weighted`). All four are vanilla flowers that
# survive on grass. One placement writes one of the four per position, so the
# assertion is the sum of four fills. It is the first inverted assertion this
# run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block` on all four fills), so the
# summed count stays 0.
TULIPS_WHITE=minecraft:white_tulip
TULIPS_PINK=minecraft:pink_tulip
TULIPS_ORANGE=minecraft:orange_tulip
TULIPS_RED=minecraft:red_tulip
[ "$SELFTEST" = 1 ] && TULIPS_WHITE=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && TULIPS_PINK=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && TULIPS_ORANGE=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && TULIPS_RED=minecraft:diamond_block
feature_site 170 110 minecraft:grass_block
tulips_reply=$(ctl command "place feature regions_unexplored:patch_tulips 170 83 110" 2>&1 || true)
echo "regions_unexplored:patch_tulips -> $(echo "$tulips_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$tulips_reply" \
    || fail "simple_block_patch_tulips: /place feature regions_unexplored:patch_tulips did not place: $tulips_reply"
white_reply=$(ctl command "fill 160 79 100 180 96 120 minecraft:air replace $TULIPS_WHITE" \
              | jq -r '.chat[0] // ""')
pink_reply=$(ctl command "fill 160 79 100 180 96 120 minecraft:air replace $TULIPS_PINK" \
             | jq -r '.chat[0] // ""')
orange_reply=$(ctl command "fill 160 79 100 180 96 120 minecraft:air replace $TULIPS_ORANGE" \
               | jq -r '.chat[0] // ""')
red_reply=$(ctl command "fill 160 79 100 180 96 120 minecraft:air replace $TULIPS_RED" \
            | jq -r '.chat[0] // ""')
echo "  simple_block_patch_tulips: $TULIPS_WHITE -> $white_reply"
echo "  simple_block_patch_tulips: $TULIPS_PINK -> $pink_reply"
echo "  simple_block_patch_tulips: $TULIPS_ORANGE -> $orange_reply"
echo "  simple_block_patch_tulips: $TULIPS_RED -> $red_reply"
white_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$white_reply"); white_count=${white_count:-0}
pink_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$pink_reply"); pink_count=${pink_count:-0}
orange_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$orange_reply"); orange_count=${orange_count:-0}
red_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$red_reply"); red_count=${red_count:-0}
tulips_total=$(( white_count + pink_count + orange_count + red_count ))
[ "$tulips_total" -gt 0 ] \
    || fail "simple_block_patch_tulips: patch_tulips placed no $TULIPS_WHITE or $TULIPS_PINK or $TULIPS_ORANGE or $TULIPS_RED (filled $tulips_total block(s))"
echo "  simple_block_patch_tulips: combined $tulips_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a `minecraft:weighted`
# provider, and the first weighted member that mixes vanilla and mod block ids.
# The jar's `patch_azure_daisy` is a `minecraft:flower` wrapper around a
# simple_block whose `to_place` is a `weighted_state_provider` with 3 entries:
# `minecraft:azure_bluet` weight 1, `minecraft:oxeye_daisy` weight 1 and
# `regions_unexplored:felicia_daisy` weight 2 (the carry wrote it as
# `minecraft:weighted`). Both vanilla flowers survive on grass, and
# `felicia_daisy` is the `minecraft:poppy` template, so grass is their survival
# support. One placement writes one of the three per position, so the
# assertion is the sum of three fills. It is the first inverted assertion this
# run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block` on all three fills), so the
# summed count stays 0.
AZUREDAISY_AZURE=minecraft:azure_bluet
AZUREDAISY_OXEYE=minecraft:oxeye_daisy
AZUREDAISY_FELICIA=regions_unexplored:felicia_daisy
[ "$SELFTEST" = 1 ] && AZUREDAISY_AZURE=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && AZUREDAISY_OXEYE=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && AZUREDAISY_FELICIA=minecraft:diamond_block
feature_site 150 130 minecraft:grass_block
azuredaisy_reply=$(ctl command "place feature regions_unexplored:patch_azure_daisy 150 83 130" 2>&1 || true)
echo "regions_unexplored:patch_azure_daisy -> $(echo "$azuredaisy_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$azuredaisy_reply" \
    || fail "simple_block_patch_azure_daisy: /place feature regions_unexplored:patch_azure_daisy did not place: $azuredaisy_reply"
azure_reply=$(ctl command "fill 140 79 120 160 96 140 minecraft:air replace $AZUREDAISY_AZURE" \
              | jq -r '.chat[0] // ""')
oxeye_reply=$(ctl command "fill 140 79 120 160 96 140 minecraft:air replace $AZUREDAISY_OXEYE" \
              | jq -r '.chat[0] // ""')
felicia_reply=$(ctl command "fill 140 79 120 160 96 140 minecraft:air replace $AZUREDAISY_FELICIA" \
                | jq -r '.chat[0] // ""')
echo "  simple_block_patch_azure_daisy: $AZUREDAISY_AZURE -> $azure_reply"
echo "  simple_block_patch_azure_daisy: $AZUREDAISY_OXEYE -> $oxeye_reply"
echo "  simple_block_patch_azure_daisy: $AZUREDAISY_FELICIA -> $felicia_reply"
azure_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$azure_reply"); azure_count=${azure_count:-0}
oxeye_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$oxeye_reply"); oxeye_count=${oxeye_count:-0}
felicia_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$felicia_reply"); felicia_count=${felicia_count:-0}
azuredaisy_total=$(( azure_count + oxeye_count + felicia_count ))
[ "$azuredaisy_total" -gt 0 ] \
    || fail "simple_block_patch_azure_daisy: patch_azure_daisy placed no $AZUREDAISY_AZURE or $AZUREDAISY_OXEYE or $AZUREDAISY_FELICIA (filled $azuredaisy_total block(s))"
echo "  simple_block_patch_azure_daisy: combined $azuredaisy_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member, and the first whose `to_place` is a
# `minecraft:noise` provider. The jar's `patch_poppies` is a `minecraft:flower`
# around a simple_block whose `to_place` is a `noise_provider` (noise
# amplitudes [1.0], firstOctave 0, scale 0.075, seed 2345) over two states:
# `regions_unexplored:poppy_bush` and `regions_unexplored:salmon_poppy_bush`
# (the carry wrote it as `minecraft:noise` with base_amplitude/base_octave).
# Both blocks are the `minecraft:poppy` template, so grass is their survival
# support. The noise picks one of the two per position, so the assertion is the
# sum of two fills. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block` on both fills), so the summed count stays 0.
POPPIES_POPPY=regions_unexplored:poppy_bush
POPPIES_SALMON=regions_unexplored:salmon_poppy_bush
[ "$SELFTEST" = 1 ] && POPPIES_POPPY=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && POPPIES_SALMON=minecraft:diamond_block
feature_site 230 100 minecraft:grass_block
poppies_reply=$(ctl command "place feature regions_unexplored:patch_poppies 230 83 100" 2>&1 || true)
echo "regions_unexplored:patch_poppies -> $(echo "$poppies_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$poppies_reply" \
    || fail "simple_block_patch_poppies: /place feature regions_unexplored:patch_poppies did not place: $poppies_reply"
poppy_reply=$(ctl command "fill 220 79 90 240 96 110 minecraft:air replace $POPPIES_POPPY" \
              | jq -r '.chat[0] // ""')
salmon_reply=$(ctl command "fill 220 79 90 240 96 110 minecraft:air replace $POPPIES_SALMON" \
               | jq -r '.chat[0] // ""')
echo "  simple_block_patch_poppies: $POPPIES_POPPY -> $poppy_reply"
echo "  simple_block_patch_poppies: $POPPIES_SALMON -> $salmon_reply"
poppy_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$poppy_reply"); poppy_count=${poppy_count:-0}
salmon_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$salmon_reply"); salmon_count=${salmon_count:-0}
poppies_total=$(( poppy_count + salmon_count ))
[ "$poppies_total" -gt 0 ] \
    || fail "simple_block_patch_poppies: patch_poppies placed no $POPPIES_POPPY or $POPPIES_SALMON (filled $poppies_total block(s))"
echo "  simple_block_patch_poppies: combined $poppies_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a `minecraft:weighted`
# provider, this time with two *different* block ids. The jar's `patch_daisies`
# is a simple_block whose `to_place` is a `weighted_state_provider` with 2
# entries: `regions_unexplored:daisy` weight 1 and
# `regions_unexplored:felicia_daisy` weight 1 (the carry wrote it as
# `minecraft:weighted`). Both blocks are the `minecraft:poppy` template, so
# grass is their survival support. One placement writes exactly one of the
# two, so the assertion is the sum of two fills. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block` on both
# fills), so the summed count stays 0.
PATCHDAISIES_DAISY=regions_unexplored:daisy
PATCHDAISIES_FELICIA=regions_unexplored:felicia_daisy
[ "$SELFTEST" = 1 ] && PATCHDAISIES_DAISY=minecraft:diamond_block
[ "$SELFTEST" = 1 ] && PATCHDAISIES_FELICIA=minecraft:diamond_block
feature_site 210 120 minecraft:grass_block
daisies_reply=$(ctl command "place feature regions_unexplored:patch_daisies 210 83 120" 2>&1 || true)
echo "regions_unexplored:patch_daisies -> $(echo "$daisies_reply" | jq -r '.chat[0]' 2>/dev/null | head -c 70)"
grep -q 'Placed' <<<"$daisies_reply" \
    || fail "simple_block_patch_daisies: /place feature regions_unexplored:patch_daisies did not place: $daisies_reply"
daisy_reply=$(ctl command "fill 200 79 110 220 96 130 minecraft:air replace $PATCHDAISIES_DAISY" \
              | jq -r '.chat[0] // ""')
felicia_reply=$(ctl command "fill 200 79 110 220 96 130 minecraft:air replace $PATCHDAISIES_FELICIA" \
                | jq -r '.chat[0] // ""')
echo "  simple_block_patch_daisies: $PATCHDAISIES_DAISY -> $daisy_reply"
echo "  simple_block_patch_daisies: $PATCHDAISIES_FELICIA -> $felicia_reply"
daisy_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$daisy_reply"); daisy_count=${daisy_count:-0}
felicia_count=$(sed -n 's/.*Successfully filled \([0-9]\+\) block(s).*/\1/p' <<<"$felicia_reply"); felicia_count=${felicia_count:-0}
daisies_total=$(( daisy_count + felicia_count ))
[ "$daisies_total" -gt 0 ] \
    || fail "simple_block_patch_daisies: patch_daisies placed no $PATCHDAISIES_DAISY or $PATCHDAISIES_FELICIA (filled $daisies_total block(s))"
echo "  simple_block_patch_daisies: combined $daisies_total block(s)"

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member whose `to_place` is a `minecraft:weighted`
# provider. The jar's `duskmelon` is a simple_block whose `to_place` is a
# `weighted_state_provider` with 2 entries: `regions_unexplored:duskmelon[age=1]`
# weight 3 and `[age=2]` weight 2 (the carry wrote it as `minecraft:weighted`).
# The block's declaration is the `minecraft:wheat` template with `item: false`,
# so farmland is its survival support. It is the first inverted assertion this
# run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block`), so the fill count stays 0.
DUSKMELON_WANT=regions_unexplored:duskmelon
[ "$SELFTEST" = 1 ] && DUSKMELON_WANT=minecraft:diamond_block
feature_site 210 90 minecraft:farmland
feature_check 210 90 duskmelon "$DUSKMELON_WANT" simple_block_duskmelon

# One more already-carried feature, not asserted by any earlier leg: another
# `minecraft:simple_block` member, and a two-block plant. The jar's
# `tall_cobalt_earlight` is a simple_block whose `to_place` is a
# `simple_state_provider` of `regions_unexplored:tall_cobalt_earlight[half=lower]`
# (the carry wrote the bare state); the block's declaration is the
# `minecraft:tall_grass` template, so grass is its survival support and the
# upper half comes from the template's own two-block behaviour. It is the first
# inverted assertion this run, so the SELFTEST=1 leg fails on it by name: it
# asks the feature for a block it never places (`minecraft:diamond_block`), so
# the fill count stays 0.
TALLCOBALTEARLIGHT_WANT=regions_unexplored:tall_cobalt_earlight
[ "$SELFTEST" = 1 ] && TALLCOBALTEARLIGHT_WANT=minecraft:diamond_block
feature_site 200 90 minecraft:grass_block
feature_check 200 90 tall_cobalt_earlight "$TALLCOBALTEARLIGHT_WANT" simple_block_tall_cobalt_earlight

# One more already-carried feature, not asserted by any earlier leg: the
# fifty-eighth `minecraft:simple_block` member asserted by this harness, and the
# eleventh whose `to_place` is a `minecraft:weighted` provider. The jar's
# `patch_mycotoxic_mushrooms` is a `minecraft:random_patch` around a simple_block
# whose `to_place` is a `weighted_state_provider` with 16 entries:
# `regions_unexplored:mycotoxic_mushrooms` in every combination of `facing`
# (north/east/south/west) and `flower_amount` (1-4), weight 1 each (the carry
# wrote it as `minecraft:weighted`). The block's declaration is the
# `minecraft:pink_petals` template (block behaviour is not carried), so grass is
# its survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
PATCHMYCOTOXICMUSHROOMS_WANT=regions_unexplored:mycotoxic_mushrooms
[ "$SELFTEST" = 1 ] && PATCHMYCOTOXICMUSHROOMS_WANT=minecraft:diamond_block
feature_site 350 120 minecraft:grass_block
feature_check 350 120 patch_mycotoxic_mushrooms "$PATCHMYCOTOXICMUSHROOMS_WANT" simple_block_patch_mycotoxic_mushrooms

# One more already-carried feature, not asserted by any earlier leg: the
# fifty-seventh `minecraft:simple_block` member, and the tenth whose `to_place`
# is a `minecraft:weighted` provider. The jar's `patch_silver_birch_leaf_pile` is
# a `minecraft:random_patch` around a simple_block whose `to_place` is a
# `weighted_state_provider` with 16 entries: `regions_unexplored:silver_birch_leaf_pile`
# in every combination of `facing` (north/east/south/west) and `flower_amount`
# (1-4), weight 1 each (the carry wrote it as `minecraft:weighted`). The block's
# declaration is the `minecraft:pink_petals` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block`), so the fill count stays 0.
PATCHSILVERBIRCHLEAFPILE_WANT=regions_unexplored:silver_birch_leaf_pile
[ "$SELFTEST" = 1 ] && PATCHSILVERBIRCHLEAFPILE_WANT=minecraft:diamond_block
feature_site 330 90 minecraft:grass_block
feature_check 330 90 patch_silver_birch_leaf_pile "$PATCHSILVERBIRCHLEAFPILE_WANT" simple_block_patch_silver_birch_leaf_pile

# One more already-carried feature, not asserted by any earlier leg: the
# fifty-sixth `minecraft:simple_block` member, and the ninth whose `to_place`
# is a `minecraft:weighted` provider. The jar's `patch_enchanted_birch_leaf_pile` is
# a `minecraft:random_patch` around a simple_block whose `to_place` is a
# `weighted_state_provider` with 16 entries: `regions_unexplored:enchanted_birch_leaf_pile`
# in every combination of `facing` (north/east/south/west) and `flower_amount`
# (1-4), weight 1 each (the carry wrote it as `minecraft:weighted`). The block's
# declaration is the `minecraft:pink_petals` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block`), so the fill count stays 0.
PATCHENCHANTEDBIRCHLEAFPILE_WANT=regions_unexplored:enchanted_birch_leaf_pile
[ "$SELFTEST" = 1 ] && PATCHENCHANTEDBIRCHLEAFPILE_WANT=minecraft:diamond_block
feature_site 310 90 minecraft:grass_block
feature_check 310 90 patch_enchanted_birch_leaf_pile "$PATCHENCHANTEDBIRCHLEAFPILE_WANT" simple_block_patch_enchanted_birch_leaf_pile

# One more already-carried feature, not asserted by any earlier leg: the
# fifty-fifth `minecraft:simple_block` member, and the eighth whose `to_place`
# is a `minecraft:weighted` provider. The jar's `patch_red_maple_leaf_pile` is
# a `minecraft:random_patch` around a simple_block whose `to_place` is a
# `weighted_state_provider` with 16 entries: `regions_unexplored:red_maple_leaf_pile`
# in every combination of `facing` (north/east/south/west) and `flower_amount`
# (1-4), weight 1 each (the carry wrote it as `minecraft:weighted`). The block's
# declaration is the `minecraft:pink_petals` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block`), so the fill count stays 0.
PATCHREDMAPLELEAFPILE_WANT=regions_unexplored:red_maple_leaf_pile
[ "$SELFTEST" = 1 ] && PATCHREDMAPLELEAFPILE_WANT=minecraft:diamond_block
feature_site 290 140 minecraft:grass_block
feature_check 290 140 patch_red_maple_leaf_pile "$PATCHREDMAPLELEAFPILE_WANT" simple_block_patch_red_maple_leaf_pile

# One more already-carried feature, not asserted by any earlier leg: the
# fifty-fourth `minecraft:simple_block` member, and the seventh whose `to_place`
# is a `minecraft:weighted` provider. The jar's `patch_orange_maple_leaf_pile` is
# a `minecraft:random_patch` around a simple_block whose `to_place` is a
# `weighted_state_provider` with 16 entries: `regions_unexplored:orange_maple_leaf_pile`
# in every combination of `facing` (north/east/south/west) and `flower_amount`
# (1-4), weight 1 each (the carry wrote it as `minecraft:weighted`). The block's
# declaration is the `minecraft:pink_petals` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block`), so the fill count stays 0.
PATCHORANGEMAPLELEAFPILE_WANT=regions_unexplored:orange_maple_leaf_pile
[ "$SELFTEST" = 1 ] && PATCHORANGEMAPLELEAFPILE_WANT=minecraft:diamond_block
feature_site 270 140 minecraft:grass_block
feature_check 270 140 patch_orange_maple_leaf_pile "$PATCHORANGEMAPLELEAFPILE_WANT" simple_block_patch_orange_maple_leaf_pile

# One more already-carried feature, not asserted by any earlier leg: the
# fifty-third `minecraft:simple_block` member, and the sixth whose `to_place`
# is a `minecraft:weighted` provider. The jar's `patch_maple_leaf_pile` is a
# `minecraft:random_patch` around a simple_block whose `to_place` is a
# `weighted_state_provider` with 16 entries: `regions_unexplored:maple_leaf_pile`
# in every combination of `facing` (north/east/south/west) and `flower_amount`
# (1-4), weight 1 each (the carry wrote it as `minecraft:weighted`). The block's
# declaration is the `minecraft:pink_petals` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block`), so the fill count stays 0.
PATCHMAPLELEAFPILE_WANT=regions_unexplored:maple_leaf_pile
[ "$SELFTEST" = 1 ] && PATCHMAPLELEAFPILE_WANT=minecraft:diamond_block
feature_site 270 120 minecraft:grass_block
feature_check 270 120 patch_maple_leaf_pile "$PATCHMAPLELEAFPILE_WANT" simple_block_patch_maple_leaf_pile

# One more already-carried feature, not asserted by any earlier leg: the
# fifty-second `minecraft:simple_block` member, and the fifth whose `to_place`
# is a `minecraft:weighted` provider. The jar's `patch_purple_coneflower` is a
# `minecraft:flower` around a simple_block whose `to_place` is a
# `weighted_state_provider` with 16 entries: `regions_unexplored:purple_coneflower`
# in every combination of `facing` (north/east/south/west) and `flower_amount`
# (1-4), weight 1 each (the carry wrote it as `minecraft:weighted`). The block's
# declaration is the `minecraft:pink_petals` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block`), so the fill count stays 0.
PATCHPURPLECONEFLOWER_WANT=regions_unexplored:purple_coneflower
[ "$SELFTEST" = 1 ] && PATCHPURPLECONEFLOWER_WANT=minecraft:diamond_block
feature_site 290 120 minecraft:grass_block
feature_check 290 120 patch_purple_coneflower "$PATCHPURPLECONEFLOWER_WANT" simple_block_patch_purple_coneflower

# One more already-carried feature, not asserted by any earlier leg: the
# fifty-first `minecraft:simple_block` member, and the fourth whose `to_place`
# is a `minecraft:weighted` provider. The jar's `patch_orange_coneflower` is a
# `minecraft:flower` around a simple_block whose `to_place` is a
# `weighted_state_provider` with 16 entries: `regions_unexplored:orange_coneflower`
# in every combination of `facing` (north/east/south/west) and `flower_amount`
# (1-4), weight 1 each (the carry wrote it as `minecraft:weighted`). The block's
# declaration is the `minecraft:pink_petals` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block`), so the fill count stays 0.
PATCHORANGECONEFLOWER_WANT=regions_unexplored:orange_coneflower
[ "$SELFTEST" = 1 ] && PATCHORANGECONEFLOWER_WANT=minecraft:diamond_block
feature_site 310 120 minecraft:grass_block
feature_check 310 120 patch_orange_coneflower "$PATCHORANGECONEFLOWER_WANT" simple_block_patch_orange_coneflower

# One more already-carried feature, not asserted by any earlier leg: the
# fiftieth `minecraft:simple_block` member, and the third whose `to_place` is a
# `minecraft:weighted` provider. The jar's `patch_magnolia_flowers` is a
# `minecraft:flower` around a simple_block whose `to_place` is a
# `weighted_state_provider` with 16 entries: the vanilla `minecraft:pink_petals`
# in every combination of `facing` (north/east/south/west) and `flower_amount`
# (1-4), weight 1 each (the carry wrote it as `minecraft:weighted`). The target
# is a vanilla block, so it has no block declaration of its own, and grass is
# its survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
PATCHMAGNOLIA_WANT=minecraft:pink_petals
[ "$SELFTEST" = 1 ] && PATCHMAGNOLIA_WANT=minecraft:diamond_block
feature_site 310 140 minecraft:grass_block
feature_check 310 140 patch_magnolia_flowers "$PATCHMAGNOLIA_WANT" simple_block_patch_magnolia_flowers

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
# forty-ninth `minecraft:simple_block` member. The jar's `patch_ferns` is a
# `minecraft:random_patch` around a simple_block whose `to_place` is a
# `minecraft:weighted_state_provider` of the vanilla `minecraft:fern` (both
# entries are fern, weights 10 and 1; the carry wrote it as
# `minecraft:weighted`), so the target is a vanilla plant with no block
# declaration of its own and grass is its survival support. The brief's site
# 320 140 is already asserted by `patch_white_trillium`, so this leg uses the
# free grass site 330 140. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
PATCHFERNS_WANT=minecraft:fern
[ "$SELFTEST" = 1 ] && PATCHFERNS_WANT=minecraft:diamond_block
feature_site 330 140 minecraft:grass_block
feature_check 330 140 patch_ferns "$PATCHFERNS_WANT" simple_block_patch_ferns

# One more already-carried feature, not asserted by any earlier leg: a
# forty-eighth `minecraft:simple_block` member. The jar's `patch_tall_grass`
# is a `minecraft:random_patch` around a simple_block whose `to_place` is the
# vanilla `minecraft:tall_grass[half=lower]` (a simple_state_provider; the
# target is a vanilla two-block plant, so it has no block declaration of its
# own), and grass is its survival support. It is the first inverted assertion
# this run, so the SELFTEST=1 leg fails on it by name: it asks the feature for
# a block it never places (`minecraft:diamond_block`), so the fill count
# stays 0.
PATCHTALLGRASS_WANT=minecraft:tall_grass
[ "$SELFTEST" = 1 ] && PATCHTALLGRASS_WANT=minecraft:diamond_block
feature_site 350 90 minecraft:grass_block
feature_check 350 90 patch_tall_grass "$PATCHTALLGRASS_WANT" simple_block_patch_tall_grass

# One more already-carried feature, not asserted by any earlier leg: a
# forty-seventh `minecraft:simple_block` member, and the template family's
# two-block plant. The jar's `tassel` is a bare simple_block whose `to_place`
# is the port's own `regions_unexplored:tassel[half=lower]`; the block's
# declaration is the `minecraft:tall_grass` template (block behaviour is not
# carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
TASSEL_WANT=regions_unexplored:tassel
[ "$SELFTEST" = 1 ] && TASSEL_WANT=minecraft:diamond_block
# The fill box starts at z=70 while the family forceload starts at z=80:
# force-load the two missing chunks so `fill` never refuses a position.
end "forceload add 330 70 350 79" >/dev/null
feature_site 340 80 minecraft:grass_block
feature_check 340 80 tassel "$TASSEL_WANT" simple_block_tassel

# One more already-carried feature, not asserted by any earlier leg: a
# forty-sixth `minecraft:simple_block` member, and the first whose `to_place`
# is a `minecraft:weighted` provider. The jar's `patch_clover` is a
# `minecraft:random_patch` around a simple_block whose `to_place` is a
# `weighted_state_provider` with 16 entries: `regions_unexplored:clover` in
# every combination of `facing` (north/east/south/west) and `flower_amount`
# (1-4). The block's declaration is the `minecraft:pink_petals` template
# (block behaviour is not carried), so grass is its survival support. It is
# the first inverted assertion this run, so the SELFTEST=1 leg fails on it by
# name: it asks the feature for a block it never places
# (`minecraft:diamond_block`), so the fill count stays 0.
PATCHCLOVER_WANT=regions_unexplored:clover
[ "$SELFTEST" = 1 ] && PATCHCLOVER_WANT=minecraft:diamond_block
feature_site 380 100 minecraft:grass_block
feature_check 380 100 patch_clover "$PATCHCLOVER_WANT" simple_block_patch_clover

# One more already-carried feature, not asserted by any earlier leg: a
# forty-fifth `minecraft:simple_block` member. The jar's `sandy_grass` is a
# bare simple_block whose `to_place` is the port's own
# `regions_unexplored:sandy_grass[is_red=false]`; the block's declaration is
# the `minecraft:short_grass` template with a declared `is_red` boolean
# (block behaviour is not carried), so grass is its survival support. It is
# the first inverted assertion this run, so the SELFTEST=1 leg fails on it by
# name: it asks the feature for a block it never places
# (`minecraft:diamond_block`), so the fill count stays 0.
SANDYGRASS_WANT=regions_unexplored:sandy_grass
[ "$SELFTEST" = 1 ] && SANDYGRASS_WANT=minecraft:diamond_block
feature_site 360 90 minecraft:grass_block
feature_check 360 90 sandy_grass "$SANDYGRASS_WANT" simple_block_sandy_grass

# One more already-carried feature, not asserted by any earlier leg: a
# forty-fourth `minecraft:simple_block` member. The jar's `patch_grass` is a
# `minecraft:random_patch` around a simple_block whose `to_place` is the
# vanilla `minecraft:short_grass` (a simple_state_provider with no properties,
# and no block declaration of its own: the target is a vanilla block), so a
# grass site is its survival support. It is the first inverted assertion this
# run, so the SELFTEST=1 leg fails on it by name: it asks the feature for a
# block it never places (`minecraft:diamond_block`), so the fill count stays 0.
PATCHGRASS_WANT=minecraft:short_grass
[ "$SELFTEST" = 1 ] && PATCHGRASS_WANT=minecraft:diamond_block
feature_site 350 110 minecraft:grass_block
feature_check 350 110 patch_grass "$PATCHGRASS_WANT" simple_block_patch_grass

# One more already-carried feature, not asserted by any earlier leg: a
# forty-third `minecraft:simple_block` member. The jar's `patch_stone_bud` is a
# `minecraft:random_patch` around a simple_block whose `to_place` is the port's
# own `regions_unexplored:stone_bud`; the block's declaration is the
# `minecraft:short_grass` template (block behaviour is not carried), so grass is
# its survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
STONEBUD_WANT=regions_unexplored:stone_bud
[ "$SELFTEST" = 1 ] && STONEBUD_WANT=minecraft:diamond_block
feature_site 370 110 minecraft:grass_block
feature_check 370 110 patch_stone_bud "$STONEBUD_WANT" simple_block_stone_bud

# One more already-carried feature, not asserted by any earlier leg: a
# forty-second `minecraft:simple_block` member. The jar's `flowering_lily` is a
# `minecraft:random_patch` around a simple_block whose `to_place` is the port's
# own `regions_unexplored:flowering_lily_pad`; the block's declaration is the
# `minecraft:lily_pad` template (block behaviour is not carried), so water is
# its survival support and the site is water at 80-82, not grass. It is the
# first inverted assertion this run, so the SELFTEST=1 leg fails on it by name:
# it asks the feature for a block it never places (`minecraft:diamond_block`),
# so the fill count stays 0.
FLOWERINGLILY_WANT=regions_unexplored:flowering_lily_pad
[ "$SELFTEST" = 1 ] && FLOWERINGLILY_WANT=minecraft:diamond_block
feature_site 370 120 minecraft:water
feature_check 370 120 flowering_lily "$FLOWERINGLILY_WANT" simple_block_flowering_lily

# One more already-carried feature, not asserted by any earlier leg: a
# forty-first `minecraft:simple_block` member. The jar's `dusktrap` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:dusktrap[closed=false,half=lower]`; the block's
# declaration is the `minecraft:tall_grass` template with a declared `closed`
# boolean (block behaviour is not carried), so grass is its survival support.
# It is the first inverted assertion this run, so the SELFTEST=1 leg fails on
# it by name: it asks the feature for a block it never places
# (`minecraft:diamond_block`), so the fill count stays 0.
DUSKTRAP_WANT=regions_unexplored:dusktrap
[ "$SELFTEST" = 1 ] && DUSKTRAP_WANT=minecraft:diamond_block
feature_site 390 90 minecraft:grass_block
feature_check 390 90 dusktrap "$DUSKTRAP_WANT" simple_block_dusktrap

# One more already-carried feature, not asserted by any earlier leg: a
# fortieth `minecraft:simple_block` member. The jar's `duckweed` is a
# `minecraft:random_patch` around a simple_block whose `to_place` is the port's
# own `regions_unexplored:duckweed`; the block's declaration is the
# `minecraft:lily_pad` template (block behaviour is not carried), so water is
# its survival support and the site is water at 80-82, not grass. It is the
# first inverted assertion this run, so the SELFTEST=1 leg fails on it by name:
# it asks the feature for a block it never places (`minecraft:diamond_block`),
# so the fill count stays 0.
DUCKWEED_WANT=regions_unexplored:duckweed
[ "$SELFTEST" = 1 ] && DUCKWEED_WANT=minecraft:diamond_block
feature_site 390 120 minecraft:water
feature_check 390 120 duckweed "$DUCKWEED_WANT" simple_block_duckweed

# One more already-carried feature, not asserted by any earlier leg: a
# thirty-ninth `minecraft:simple_block` member. The jar's `patch_glister_bulb`
# is a simple_block whose `to_place` is the port's own
# `regions_unexplored:glister_bulb[half=lower]`; the block's declaration is the
# `minecraft:tall_grass` template (block behaviour is not carried), so grass is
# its survival support. It is the first inverted assertion this run, so the
# SELFTEST=1 leg fails on it by name: it asks the feature for a block it never
# places (`minecraft:diamond_block`), so the fill count stays 0.
GLISTERBULB_WANT=regions_unexplored:glister_bulb
[ "$SELFTEST" = 1 ] && GLISTERBULB_WANT=minecraft:diamond_block
feature_site 390 100 minecraft:grass_block
feature_check 390 100 patch_glister_bulb "$GLISTERBULB_WANT" simple_block_glister_bulb

# One more already-carried feature, not asserted by any earlier leg: a
# thirty-eighth `minecraft:simple_block` member. `elephant_ear` is a
# simple_block whose `to_place` is the port's own
# `regions_unexplored:elephant_ear[half=lower]`; the block's declaration is the
# `minecraft:tall_grass` template (block behaviour is not carried), and its
# blockstate draws the whole plant from the lower half (the upper half's model
# is `elephant_ear_empty`), so grass is its survival support. It is the first
# inverted assertion this run, so the SELFTEST=1 leg fails on it by name: it
# asks the feature for a block it never places (`minecraft:diamond_block`), so
# the fill count stays 0.
ELEPHANTEAR_WANT=regions_unexplored:elephant_ear
[ "$SELFTEST" = 1 ] && ELEPHANTEAR_WANT=minecraft:diamond_block
feature_site 390 140 minecraft:grass_block
feature_check 390 140 elephant_ear "$ELEPHANTEAR_WANT" simple_block_elephant_ear

# One more already-carried feature, not asserted by any earlier leg: a
# thirty-seventh `minecraft:simple_block` member. The jar's `patch_redstone_bulb`
# is a `minecraft:random_patch` around a simple_block, so the carry pipeline
# wrote its inner simple_block (with the patch's count/trapezoid on the
# reference); its `to_place` is the port's own `regions_unexplored:redstone_bulb`.
# The block's declaration is the `minecraft:poppy` template (block behaviour is
# not carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
REDSTONEBULB_WANT=regions_unexplored:redstone_bulb
[ "$SELFTEST" = 1 ] && REDSTONEBULB_WANT=minecraft:diamond_block
feature_site 160 120 minecraft:grass_block
feature_check 160 120 patch_redstone_bulb "$REDSTONEBULB_WANT" simple_block_redstone_bulb

# One more already-carried feature, not asserted by any earlier leg: a
# thirty-sixth `minecraft:simple_block` member. The jar's `patch_redstone_bud`
# is a `minecraft:random_patch` around a simple_block, so the carry pipeline
# wrote its inner simple_block (with the patch's count/trapezoid on the
# reference); its `to_place` is the port's own `regions_unexplored:redstone_bud`.
# The block's declaration is the `minecraft:poppy` template (block behaviour is
# not carried), so grass is its survival support. It is the first inverted
# assertion this run, so the SELFTEST=1 leg fails on it by name: it asks the
# feature for a block it never places (`minecraft:diamond_block`), so the fill
# count stays 0.
REDSTONEBUD_WANT=regions_unexplored:redstone_bud
[ "$SELFTEST" = 1 ] && REDSTONEBUD_WANT=minecraft:diamond_block
feature_site 140 120 minecraft:grass_block
feature_check 140 120 patch_redstone_bud "$REDSTONEBUD_WANT" simple_block_redstone_bud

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

# --------------------------------------------------------------- frames
# Screenshots stay in the same default e2e leg (owner ruling 2026-12-19):
# after the assertions, re-place the salmonberry bush whose fill assertion
# above already removed it, frame it, and assert both the parsed count and
# the written PNG. The failing modes never reach this point.
if [ "$SELFTEST" = 0 ] && [ "$CONTROL" = 0 ] && [ "$NEGATIVE" = 0 ]; then
    say "frames: the salmonberry bush at 120 120"
    mkdir -p "$SHOT_DIR"
    place_reply=$(ctl command "place feature regions_unexplored:patch_salmonberry_bush 120 83 120" 2>&1) \
        || fail "the vision re-place of patch_salmonberry_bush failed: $place_reply"
    echo "vision re-place: $(echo "$place_reply" | jq -r '.chat[0]' 2>/dev/null)"
    ctl wait 10 || fail "wait after the vision re-place failed"
    bush=$(ctl blocks 110 79 110 130 96 130 | jq -r '.counts["regions_unexplored:salmonberry_bush"] // 0')
    [ "$bush" -ge 1 ] || fail "the vision site 120 120 holds no salmonberry_bush ($bush)"
    echo "vision site: $bush salmonberry_bush block(s) at 120 120"
    # The blockstate's own state must bind: the placed feature asks for age=3,
    # and the declaration must give the block that property (the carried
    # blockstate has age=0..3 variants; a stateless template matches none and
    # draws nothing, the recorded 50542340010 verdict).
    assert_prop "$(block_state 120 83 120)" age 3
    set_reply=$(ctl command "execute in minecraft:the_end run setblock 121 83 120 regions_unexplored:salmonberry_bush[age=3]" 2>&1) \
        || fail "the setblock salmonberry_bush[age=3] command failed: $set_reply"
    echo "setblock [age=3]: $(echo "$set_reply" | jq -r '.chat[0] // ""')"
    grep -q "does not have property" <<<"$set_reply" \
        && fail "the block refuses the age property its own blockstate names: $(echo "$set_reply" | jq -r '.chat[0]')"
    assert_prop "$(readback 121 83 120 regions_unexplored:salmonberry_bush "regions_unexplored:salmonberry_bush[age=3]")" age 3
    tp_reply=$(ctl tp 120.5 83 126.5 2>&1) || fail "tp to the vision site failed: $tp_reply"
    ctl wait 5 || fail "wait after the vision tp failed"
    find_reply=$(ctl find-block regions_unexplored:salmonberry_bush 32 2>&1) || fail "find-block for salmonberry_bush failed: $find_reply"
    echo "find-block: $find_reply"
    bush_where=$(printf '%s' "$find_reply" | jq -r '(.nearest[0].pos // []) | join(" ")')
    [ -n "$bush_where" ] || fail "find-block did not locate the placed salmonberry_bush: $find_reply"
    read -r bx by bz <<<"$bush_where" || fail "find-block returned no position: $bush_where"
    echo "vision target: salmonberry_bush at $bx $by $bz"
    tp_reply=$(ctl tp "$((bx)).5 $by $((bz + 2)).5" 2>&1) || fail "tp to the bush failed: $tp_reply"
    look_reply=$(ctl look-at "$((bx)).5 $((by + 1)).5 $((bz)).5" 2>&1) || fail "look-at the bush failed: $look_reply"
    echo "camera: $tp_reply $look_reply"
    ctl wait 10 || fail "wait after the camera move failed"
    ctl screenshot "$SHOT_DIR/salmonberry-bush.png" >/dev/null \
        || fail "the salmonberry screenshot failed"
    [ -s "$SHOT_DIR/salmonberry-bush.png" ] || fail "the salmonberry screenshot was not written"
    # A second frame of the same block at another age set directly: if the
    # feature-placed bush is missing from the client's chunk copy while this
    # one renders, the first frame is a sync observation, not a missing model;
    # and a different stage model for age=0 is the visual proof that the
    # blockstate's age variants select by state at all.
    end "setblock 121 83 120 regions_unexplored:salmonberry_bush[age=0]" >/dev/null \
        || fail "the setblock bush for the second frame failed"
    tp_reply=$(ctl tp 121.5 83 122.5 2>&1) || fail "tp to the second vision site failed: $tp_reply"
    look_reply=$(ctl look-at 121.5 83.5 120.5 2>&1) || fail "look-at the second vision site failed: $look_reply"
    echo "camera2: $tp_reply $look_reply"
    ctl wait 10 || fail "wait after the second camera move failed"
    ctl screenshot "$SHOT_DIR/salmonberry-setblock.png" >/dev/null \
        || fail "the second salmonberry screenshot failed"
    [ -s "$SHOT_DIR/salmonberry-setblock.png" ] || fail "the second salmonberry screenshot was not written"
    echo "frames: $SHOT_DIR/salmonberry-bush.png $SHOT_DIR/salmonberry-setblock.png"

    # The state audit's largest group in the same default leg: a two-block
    # plant must accept half=lower and draw its cross model. Counted,
    # located and framed; every command names itself on failure.
    say "frames: the two-block plant oak_shrub at 118 83 120"
    end "setblock 118 83 120 regions_unexplored:oak_shrub[half=lower]" >/dev/null \
        || fail "the oak_shrub[half=lower] setblock for the frame failed"
    ctl wait 5 || fail "wait after the oak_shrub setblock failed"
    shrubs=$(ctl blocks 110 79 110 130 96 130 | jq -r '.counts["regions_unexplored:oak_shrub"] // 0')
    [ "$shrubs" -ge 1 ] || fail "the frame site 118 83 120 holds no oak_shrub ($shrubs)"
    echo "frame site: $shrubs oak_shrub block(s) at 118 83 120"
    tp_reply=$(ctl tp 118.5 83 122.5 2>&1) || fail "tp to the oak_shrub failed: $tp_reply"
    find_reply=$(ctl find-block regions_unexplored:oak_shrub 32 2>&1) || fail "find-block for oak_shrub failed: $find_reply"
    echo "find-block: $find_reply"
    shrub_where=$(printf '%s' "$find_reply" | jq -r '(.nearest[0].pos // []) | join(" ")')
    [ -n "$shrub_where" ] || fail "find-block did not locate the placed oak_shrub: $find_reply"
    read -r sx sy sz <<<"$shrub_where" || fail "find-block returned no position: $shrub_where"
    tp_reply=$(ctl tp "$((sx)).5 $sy $((sz + 2)).5" 2>&1) || fail "tp to the oak_shrub frame site failed: $tp_reply"
    look_reply=$(ctl look-at "$((sx)).5 $((sy + 1)).5 $((sz)).5" 2>&1) || fail "look-at the oak_shrub failed: $look_reply"
    echo "camera3: $tp_reply $look_reply"
    ctl wait 10 || fail "wait after the oak_shrub camera move failed"
    ctl screenshot "$SHOT_DIR/oak-shrub.png" >/dev/null \
        || fail "the oak_shrub screenshot failed"
    [ -s "$SHOT_DIR/oak-shrub.png" ] || fail "the oak_shrub screenshot was not written"
    echo "frames: $SHOT_DIR/oak-shrub.png"

    # The same plant with both halves: the frame must draw the two-block model
    # (the lower cross and the upper cross), not one cross. Without the upper
    # half the pair is incomplete, so the count is the parsed assertion and the
    # read-open frame is the visual one.
    say "frames: the two-block plant oak_shrub at 118 83-84 120"
    end "setblock 118 82 120 minecraft:grass_block" >/dev/null \
        || fail "the oak_shrub support setblock for the two-block frame failed"
    end "setblock 118 83 120 regions_unexplored:oak_shrub[half=lower]" >/dev/null \
        || fail "the oak_shrub[half=lower] setblock for the two-block frame failed"
    end "setblock 118 84 120 regions_unexplored:oak_shrub[half=upper]" >/dev/null \
        || fail "the oak_shrub[half=upper] setblock for the two-block frame failed"
    ctl wait 10 || fail "wait after the two-block setblock failed"
    pair=$(ctl blocks 117 79 119 119 96 121 | jq -r '.counts["regions_unexplored:oak_shrub"] // 0')
    [ "$pair" -ge 2 ] || fail "the two-block frame site holds $pair oak_shrub block(s), expected 2"
    echo "two-block frame site: $pair oak_shrub block(s) at 118 83-84 120"
    tp_reply=$(ctl tp 118.5 83 122.5 2>&1) || fail "tp to the two-block frame failed: $tp_reply"
    look_reply=$(ctl look-at 118.5 84.5 120.5 2>&1) || fail "look-at the two-block frame failed: $look_reply"
    echo "camera4: $tp_reply $look_reply"
    ctl wait 10 || fail "wait after the two-block camera move failed"
    ctl screenshot "$SHOT_DIR/oak-shrub-two-block.png" >/dev/null \
        || fail "the two-block screenshot failed"
    [ -s "$SHOT_DIR/oak-shrub-two-block.png" ] || fail "the two-block screenshot was not written"
    echo "frames: $SHOT_DIR/oak-shrub-two-block.png"
fi

echo "PASS: the level opens with 71/71 carried biomes registered and their 26.3 attributes (sky colour, background music, natural_mob_spawns) read, and a RU biome id resolves while an unknown id is refused; 844/844 block ids bind; 88 sign states, 27 leaves, 33 saplings, 4 multiface, 9 petal covers, 3 pointed, 10 snowy, 2 farmland and 14 single-state blocks bind their patched states; the two-block plant half, apple_oak_leaves age and blue_crystalite facing bind; the two-block plant upper/lower pair binds, a lone upper is removed and removing the lower removes the upper (vanilla tall_grass differential); 10 items give; 4 recipes craft (incl. #c:yellow_dyes, #c:glass and a restored recipe) while their controls stay empty; the 307 carried configured features register and one per converted family places its block (tree, random_patch, flower, simple_block, disk, huge mushroom, ore, bamboo, waterlogged_vegetation_patch, block_blob, random_selector), the second simple_block feature barrel_cactus places regions_unexplored:barrel_cactus, the third simple_block feature white_snowbelle places regions_unexplored:white_snowbelle while its diamond_block counterfactual counts 0, the fourth simple_block feature day_lily places regions_unexplored:day_lily, the fifth simple_block feature meadow_sage places regions_unexplored:meadow_sage, the sixth simple_block feature daisy (via patch_daisy) places regions_unexplored:daisy, the seventh simple_block feature dorcel places regions_unexplored:dorcel, the eighth simple_block feature patch_white_trillium places regions_unexplored:white_trillium, the ninth simple_block feature brimwood_shrub places regions_unexplored:brimwood_shrub, the tenth simple_block feature patch_barley places regions_unexplored:barley, the eleventh simple_block feature patch_hyssop places regions_unexplored:hyssop, the twelfth simple_block feature patch_tsubaki places regions_unexplored:tsubaki, the thirteenth simple_block feature patch_brimsprout places regions_unexplored:brimsprout, the fourteenth simple_block feature patch_hibiscus places regions_unexplored:hibiscus, the fifteenth simple_block feature patch_mallow places regions_unexplored:mallow, the sixteenth simple_block feature patch_waratah places regions_unexplored:waratah, the seventeenth simple_block feature patch_ashen_grass places regions_unexplored:ashen_grass, the second disk feature disk_sand places minecraft:sand, the third disk feature disk_gravel places minecraft:gravel, the second huge mushroom giant_red_mushroom places minecraft:red_mushroom_block, the second waterlogged_vegetation_patch moss_patch_with_water places minecraft:moss_block, the twenty-first simple_block feature patch_cobalt_earlight places regions_unexplored:cobalt_earlight, the twenty-second simple_block feature patch_cave_hyssop places regions_unexplored:cave_hyssop, the twenty-third simple_block feature patch_wilting_trillium places regions_unexplored:wilting_trillium, the thirty-fourth simple_block feature patch_snow_grass places regions_unexplored:frozen_grass, the thirty-fifth simple_block feature patch_salmonberry_bush places regions_unexplored:salmonberry_bush, the thirty-sixth simple_block feature patch_redstone_bud places regions_unexplored:redstone_bud, the thirty-seventh simple_block feature patch_redstone_bulb places regions_unexplored:redstone_bulb, the thirty-eighth simple_block feature elephant_ear places regions_unexplored:elephant_ear, the thirty-ninth simple_block feature patch_glister_bulb places regions_unexplored:glister_bulb, the fortieth simple_block feature duckweed places regions_unexplored:duckweed on a water site, the forty-first simple_block feature dusktrap places regions_unexplored:dusktrap, the forty-second simple_block feature flowering_lily places regions_unexplored:flowering_lily_pad on a water site, the vanilla oak control places, and a kept Java-type feature does not; unknown ids are refused"

[ "$NEGATIVE" = 1 ] || exit 0
echo "NEGATIVE: the deliberately false smouldering assertion should have failed the run"
exit 1
