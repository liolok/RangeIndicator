-- stylua: ignore
local COLOR = {
  black  = { 0, 0, 0, 1 },
  blue   = { 0, 0, 1, 1 }, -- cold,
  green  = { 0, 1, 0, 1 },
  cyan   = { 0, 1, 1, 1 }, -- light
  red    = { 1, 0, 0, 1 }, -- heat
  pink   = { 1, 0, 1, 1 }, -- attack
  yellow = { 1, 1, 0, 1 },
  white  = { 1, 1, 1, 1 }, -- default
}
function GetColor(name) return GLOBAL.unpack(COLOR[name] or COLOR.white) end

TUNING.RANGE_INDICATOR = { data = { click = {}, place = {}, hover = {} } }
local data = TUNING.RANGE_INDICATOR.data
local function Circle(feature, prefabs, radius, color, name)
  local data = data[feature]
  local prefab_suffix = feature == 'place' and '_placer' or ''
  for _, prefab in ipairs(type(prefabs) == 'table' and prefabs or { prefabs }) do
    local prefab = prefab .. prefab_suffix
    if not data[prefab] then data[prefab] = {} end
    local data = data[prefab]
    for _, r in ipairs(type(radius) == 'table' and radius or { radius }) do
      data[name or (#data + 1)] = { radius = r, color = color }
    end
  end
end

TUNING.RANGE_INDICATOR.IS_STANDALONE = {}
local function Standalone(prefab) TUNING.RANGE_INDICATOR.IS_STANDALONE[prefab] = true end

--------------------------------------------------------------------------------
-- Feature: Click to Toggle

local function Click(...) Circle('click', ...) end

-- Nautopilot and Nautopilot Beacon
Click({ 'boat_magnet', 'boat_magnet_beacon' }, 24, 'yellow')
-- Cactus: regrowth
Click({ 'cactus', 'oasis_cactus' }, 20)
-- Hollow Stump: regrowth
Click('catcoonden', 20)
-- Cave Banana Tree: regrowth
Click('cave_banana_tree', 20)
-- Cuckoo Spinwheel: block birds
Click('carnivalgame_wheelspin_station', 4, 'yellow')
-- Cannon Tower
Click('crabking_cannontower', 15, 'pink')
-- Gem Deer: Cast magical circle
Click('deer_blue', 15, 'blue')
Click('deer_red', 15, 'red') -- DEER_GEMMED_CAST_MAX_RANGE rather than 12 from DEER_GEMMED_CAST_RANGE
-- Ice Crystaleyezer: freeze/light, generate Mini Glacier, cold
Click('deerclopseyeball_sentryward', 3.5, 'cyan')
Click('deerclopseyeball_sentryward', { 5, 12 })
Click('deerclopseyeball_sentryward', 35, 'blue')
-- Scaled Furnace: heat
Click('dragonflyfurnace', 9.5, 'red')
-- Houndius Shootius
Click('eyeturret', 18, 'pink')
-- T.I.N.G.L.E. Node
Click('fence_electric', 10, 'yellow')
-- Ice Flingomatic
Click('firesuppressor', 15)
-- Flower, Rose, Evil Flower: Butterfly spawn range, simplified model of honey production range
Click({ 'flower', 'flower_rose', 'flower_evil' }, { 6, 25 }, 'green')
Click({ 'flower', 'flower_rose', 'flower_evil' }, 42, 'yellow')
-- Light Flower: regrowth
Click({ 'flower_cave', 'flower_cave_double', 'flower_cave_triple', 'lightflier_flower' }, 20)
-- Icker Preserve with Scorching Sunfish: keep warm in range of Ice Crystaleyezer
Click('gelblob_storage', 9, 'red')
-- Gunpowder, Slurtle Slime: Explosion
Click({ 'gunpowder', 'slurtleslime' }, 3, 'pink')
-- Sign, Directional Sign: block Lunar/Shadow Rift
Click({ 'homesign', 'arrowsign_post' }, 24)
-- Magma: burn, heat
Click('lava_pond', 3.25, 'pink')
Click('lava_pond', 10, 'red')
-- Treeguard Idol
Click('leif_idol', 10, 'green')
-- Lightning Rod
Click('lightning_rod', 40, 'yellow')
Standalone('lightning_rod')
-- Deadly Brightshade, Grass, (Lunar) Sapling: Brightshade aggro and protect infection
Click({ 'lunarthrall_plant', 'grass', 'sapling', 'sapling_moon' }, 12, 'pink')
Click({ 'lunarthrall_plant', 'grass', 'sapling', 'sapling_moon' }, 30, 'green')
-- Lureplant: Attract Wild Fire
Click('lureplant', 25)
-- Queen of Moon Quay: Risk of Pirate Raid, Red/Yellow/Green for High/Med/Low.
Click('monkeyqueen', 300, 'red')
Click('monkeyqueen', 600, 'yellow')
Click('monkeyqueen', 800, 'green')
Standalone('monkeyqueen')
-- Celestial Altar/Sanctum/Tribute/Fissure: max linking distance between two Lunar Altars
Click({ 'moon_altar', 'moon_altar_astral', 'moon_altar_cosmic', 'moon_fissure' }, 20, 'black')
-- Mysterious Energy, Lunar Siphonator: max range of meteors when spawning Celestial Champion
Click('moon_altar_link', 19, 'pink')
Click({ 'moon_device_construction1', 'moon_device_construction2', 'moon_device_construction3' }, 19, 'pink')
-- Moon Stone: cold (with a Moon Caller's Staff), attract Hounds and Werepigs
Click('moonbase', 8, 'blue')
Click('moonbase', 30)
-- Mushlight, Glowcap: max light range
Click('mushroom_light', 11.5, 'cyan')
Click('mushroom_light2', 10.7, 'cyan')
-- (Superior) Communal Kelp Dish: make Merms respawn faster
Click({ 'offering_pot', 'offering_pot_upgraded' }, 7, 'green')
-- Gramophone, B.U.D.D.Y., Shell Bell: tend Farm Plants
Click({ 'phonograph', 'w_radio' }, 8, 'green')
Click({ 'singingshell_octave3', 'singingshell_octave4', 'singingshell_octave5' }, 2, 'green')
-- Pig King: The area around must be clear to initiate Wrestling Match
Click('pigking', 12)
-- Queen's Torch
Click('queen_torch', 16)
-- Rabbit Hole: regrowth
Click('rabbithole', 20)
-- Red Mushroom, Green Mushroom, Blue Mushroom: regrowth
Click({ 'red_mushroom', 'green_mushroom', 'blue_mushroom' }, 20)
-- Reeds: regrowth
Click('reeds', 20)
-- Friendly Scarecrow: replace Crow with Canary
Click('scarecrow', 12)
-- Spider Den: Attack back (other seasons and Spring), (tier 3) spawn Spider Queen with player nearby.
Click('spiderden', { 12, 16, 30 })
-- Polar Light: cold
Click('staffcoldlight', 8, 'blue')
-- Dwarf Star: heat
Click('stafflight', 10, 'red')
-- W.O.B.O.T. / W.I.N.bot
Click({ 'storage_robot', 'winona_storage_robot' }, 15, 'yellow')
Standalone('storage_robot')
Standalone('winona_storage_robot')
-- Support Pillar, Dreadstone Pillar
Click({ 'support_pillar', 'support_pillar_dreadstone' }, 40, 'yellow')
Standalone('support_pillar')
Standalone('support_pillar_dreadstone')
-- Tentacle: pop up, attack
Click('tentacle', { 4, 4.5 }, 'pink')
-- Shadow Thurible: prevent bone cage
Click('thurible', 6, 'green')
-- Anenemy: attack, block birds
Click('trap_starfish', 1.5, 'pink')
Click('trap_starfish', 4, 'yellow')
-- Guard Tower
Click('vault_pillar_guard_constr', 20, 'green') -- VAULT_PILLAR_GUARD_COMBAT_RANGE
Click('vault_pillar_guard_dormant', 20, 'green') -- VAULT_PILLAR_GUARD_COMBAT_RANGE
-- Umbralla: protection (while activated on the ground)
Click('voidcloth_umbrella', 16, 'green')
-- Terramite: work
Click('wagdrone_rolling', 20, 'yellow')
Standalone('wagdrone_rolling')
-- Varg， Possessed Varg: howl and summon hounds
Click({ 'warg', 'mutatedwarg' }, 30) -- SPAWN_DIST from components/hounded.lua
-- Killer Bee Hive
Click('wasphive', 10, 'pink')
-- Great Tree Trunk, Above-Average Tree Trunk, Knobbly Tree and Nut: canopy shade
Click('watertree_pillar', 28, 'green')
Click({ 'oceantree_pillar', 'oceantree', 'oceantreenut' }, 22, 'green')
-- Pinchin' Winch: salvage, Above-Average Tree Trunk's canopy shade
Click('winch', { 2, 22 }, 'green')
-- Winona's Catapult: min and max attack range
Click('winona_catapult', { 6, 15 }, 'pink')
-- Winona's Spotlight: normal and "spacious" light range
Click('winona_spotlight', { 31, 37 }, 'cyan')

--------------------------------------------------------------------------------
-- Feature: Place

local function Place(...) Circle('place', ...) end

-- Nautopilot Kit
Place('boat_magnet_kit', 24, 'yellow')
-- Cuckoo Spinwheel: block birds
Place('carnivalgame_wheelspin_kit', 4, 'yellow')
-- Scaled Furnace: heat
Place('dragonflyfurnace', 9.5, 'red')
-- Anenemy Trap: attack, block birds
Place('dug_trap_starfish', 1.5, 'pink')
Place('dug_trap_starfish', 4, 'yellow')
-- Houndius Shootius
Place('eyeturret_item', 18, 'pink')
-- Icker Preserve with Scorching Sunfish: keep warm in range of Ice Crystaleyezer
Place('gelblob_storage_kit', 9, 'red')
-- Sign, Directional Sign: block Lunar/Shadow Rift
Place({ 'homesign', 'arrowsign_post' }, 24)
-- Lightning Rod
Place('lightning_rod', 40, 'yellow')
-- Lureplant: Attract Wild Fire
Place('lureplantbulb', 25)
-- Incomplete Experiment: max range of meteors when spawning Celestial Champion
Place('moon_device_construction1', 19, 'pink')
-- Mushlight, Glowcap: max light range
Place('mushroom_light', 11.5, 'cyan')
Place('mushroom_light2', 10.7, 'cyan')
-- Friendly Scarecrow: replace Crow with Canary
Place('scarecrow', 12)
-- Guard Tower
Place('vault_pillar_guard_constr_plans', 20, 'green') -- VAULT_PILLAR_GUARD_COMBAT_RANGE
-- Pinchin' Winch: salvage, Above-Average Tree Trunk's canopy shade
Place('winch', { 2, 22 }, 'green')

--------------------------------------------------------------------------------
-- Feature: Hover

local HOVER_BOOKS = GetModConfigData('hover_books')
local HOVER_SONGS = GetModConfigData('hover_songs')
local HOVER_OTHER = GetModConfigData('hover_other')
TUNING.RANGE_INDICATOR.ENABLE_HOVER = HOVER_BOOKS or HOVER_SONGS or HOVER_OTHER

local function Hover(...) Circle('hover', ...) end

if HOVER_BOOKS then
  Hover('book_birds', { 3, 11.5 })
  Hover('book_fire', 16, 'green')
  Hover('book_fish', 13) -- 10 + 3 from prefabs/books.lua
  Hover({ 'book_gardening', 'book_silviculture', 'book_sleep' }, 30, 'green')
  Hover({ 'book_horticulture', 'book_horticulture_upgraded' }, 30, 'green')
  Hover({ 'book_light', 'book_light_upgraded' }, 3, 'cyan')
  Hover('book_rain', 4, 'green')
  Hover({ 'book_research_station', 'book_temperature' }, 16, 'green')
  Hover('book_tentacles', { 3, 8 }, 'pink')
  Hover('book_web', 6) -- BOOK_WEB_GROUND_RADIUS
end

if HOVER_SONGS then
  Hover({
    'battlesong_durability',
    'battlesong_healthgain',
    'battlesong_sanitygain',
    'battlesong_sanityaura',
    'battlesong_fireresistance',
    'battlesong_shadowaligned',
    'battlesong_lunaraligned',
    'battlesong_instant_taunt',
    'battlesong_instant_panic',
    'battlesong_instant_revive',
  }, 12, 'green')
end

if HOVER_OTHER then
  -- Nautopilot Beacon
  Hover('boat_magnet_beacon', 24, 'yellow')
  -- Luxury Fan: cool down body temperature, put out fire
  Hover('featherfan', 7, 'green')
  -- Gunpowder, Slurtle Slime: Explosion
  Hover({ 'gunpowder', 'slurtleslime' }, 3, 'pink')
  -- Beefalo Horn: gather Beefalo, tend Farm Plants
  Hover('horn', 25, 'green')
  -- Treeguard Idol
  Hover('leif_idol', 10, 'green')
  -- One-man Band: befriend Pigs or Bunnymen, tend Farm Plants
  Hover('onemanband', 12, 'green')
  -- The Lazy Forager
  Hover('orangeamulet', 4)
  -- Pan Flute
  Hover('panflute', 15, 'green')
  -- Gramophone, B.U.D.D.Y., Shell Bell, Strident Trident, Gnarwail Horn: tend Farm Plants
  Hover({ 'phonograph', 'w_radio' }, 8, 'green')
  Hover({ 'singingshell_octave3', 'singingshell_octave4', 'singingshell_octave5' }, 2, 'green')
  Hover({ 'trident', 'gnarwail_horn' }, 20, 'green')
  -- Polly Roger's Hat
  Hover('polly_rogershat', 15)
  -- Queen's Torch
  Hover('queen_torch', 16)
  -- Webby Whistle
  Hover('spider_whistle', 16, 'green')
  -- W.O.B.O.T.
  Hover('storage_robot', 15, 'yellow')
  -- Shadow Thurible: prevent bone cage
  Hover('thurible', 6, 'green')
  -- Gloomerang: Attack
  Hover('voidcloth_boomerang', 10, 'pink')
  -- Umbralla: protection (while activated on the ground)
  Hover('voidcloth_umbrella', 16, 'green')
  -- Terramite: work
  Hover('wagdrone_rolling', 20, 'yellow')
  -- Soul: heal after release
  Hover('wortox_soul', 8, 'green', 'heal')
end
