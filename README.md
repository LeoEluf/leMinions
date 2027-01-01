<div align="center">

<img src="banner.png" alt="LeMinions" width="320">

# LeMinions

**Little helpers that produce and collect resources in your Minecraft world.**

[![Version](https://img.shields.io/badge/version-1.7-57c7b6)](https://github.com/LeoEluf/leMinions)
![Minecraft Java](https://img.shields.io/badge/Minecraft_Java-26.4_%7C_26.4.1-5f9d46)
![Minions](https://img.shields.io/badge/minions-69-7f67d5)
[![License: GPL v3](https://img.shields.io/badge/license-GPLv3-blue.svg)](LICENSE)

[Install](#installation) · [Minions](#minions) · [Barrel controls](#barrel-controls) · [Upgrades](#upgrades) · [Updating a world](#updating-a-world) · [License](#license)

</div>

Inspired by Hypixel SkyBlock, LeMinions adds craftable helpers for mining, gathering, farming, trees, mobs and fishing. Place one on a barrel, prepare its work area, then manage production from the barrel's 27-slot interface.

> **Version 1.7 supports Minecraft Java 26.4 and 26.4.1.** The datapack includes recipes and advancements for all 69 minions.

## Installation

1. Download the ZIP from the [latest release](https://github.com/LeoEluf/leMinions/releases/latest).
2. Move it into your world's `datapacks` folder. There is no need to extract it. If you prefer a folder, `pack.mcmeta` and `data/` must be directly inside it.
3. Enter the world and run `/reload`. Use `/datapack list enabled` to confirm that LeMinions loaded.

For an existing installation, make a world backup first and remove the old LeMinions ZIP or folder. Keep only one copy of the datapack enabled.

## Getting started

1. Craft a minion from its recipe. Recipe advancements help reveal the available types.
2. Place a barrel with free space above it, then use the minion item on top of the barrel.
3. Prepare the surrounding work area: point at the minion head in the menu to read what it needs.
4. Open the barrel to collect resources, equip storage and fuel, or configure extraction.

For a quick demonstration, watch the [LeMinions video](https://youtu.be/j01QNZviIbw).

## Minion Handbook

Every player receives a help book once, on the first visit to a world with the datapack. Worlds that already had LeMinions count too. It covers the first steps, levels, storage and fuel items, chest export and the settings panel, and it has a page with the 3×3 recipe of each of the 69 minions and 12 upgrades. Click the underlined text to move between pages.

- With a full inventory the book waits until you free one slot.
- Lost it? Open `/trigger leMinions.config` and pick **Minion Handbook** under More.
- When a new edition comes out, a message with a link appears once to whoever carries an older one. The link, **Update this book** on the first page and the panel rewrite the book in the same slot and keep the name you gave it. Books in chests or on lecterns stay as they are until you carry them. The very first books have no link: use the message or the panel.
- Bedrock players on a Geyser server may not be able to click the shortcuts or see the item icons. The index shows page numbers and the recipes use letters for that reason.

## Minions

| Type | Count | Available minions |
|:--|--:|:--|
| Mining and gathering | 35 | Basalt, Blackstone, Calcite, Clay, Coal, Cobblestone, Copper, Crying Obsidian, Diamond, Dirt, Dripstone, Emerald, End Stone, Glowstone, Gold, Iron, Lapis, Magma, Moss, Mud, Mycelium, Netherite, Netherrack, Obsidian, Packed Ice, Pale Moss, Podzol, Prismarine, Quartz, Redstone, Snow, Soul Sand, Soul Soil, Terracotta, Tuff |
| Sand and gravel | 3 | Gravel, Red Sand, Sand |
| Farming and growth | 8 | Amethyst, Beetroot, Carrot, Chorus Fruit, Nether Wart, Potato, Sweet Berries, Wheat |
| Trees | 10 | Acacia, Birch, Cherry, Dark Oak, Jungle, Mangrove, Oak, Pale Oak, Poplar, Spruce |
| Mobs | 12 | Blaze, Chicken, Cow, Creeper, Enderman, Pig, Rabbit, Sheep, Skeleton, Slime, Spider, Zombie |
| Fishing | 1 | Fisher |

Some minions store more than one resource type. For example, Prismarine can yield shards and crystals, while Wheat and Beetroot can also collect seeds. The storage keeps a separate count for each resource.

### Tree minions

A tree minion grows one small tree of its species on a spot you choose. The spot is 2 blocks from the barrel on the chosen side (north, east, south or west), at the minion's height, with dirt, grass, moss or mud below it and a free 3 × 3 column of air 6 blocks high above it. Click slot 23 in the barrel menu to change the side (North → East → South → West → All positions); a short particle burst marks the new spot, or all four spots for **All positions**. A tree already growing or being cut finishes on its old side first.

With **All positions**, each of the four spots keeps its own tree and the spots take turns, one action each, in button order. A spot that is blocked, unloaded or without soil is skipped and the minion works another spot in the same action. Neighbouring spots share one corner leaf, so two trees on neighbouring sides cannot stand at the same time: the second one waits as a sapling until the first is cut. This mode does not make the minion faster; it spreads the same actions over more spots. Switching back to one side lets the other trees finish first; no tree, log or sapling display is lost.

Each action advances one step: it places an artificial sapling (a display only, so bone meal and random ticks do not affect it), grows it, turns it into a real tree with 4 or 5 logs, then cuts one log per action from the top down. The minion never replaces your blocks: if the spot is blocked or has no soil it waits and says why on its head. It only collects logs it can still find in its own tree, and it stops cutting while its storage is full. After the last log, the minion harvests the leaves of its own tree: they drop what leaves broken by hand drop, the saplings go to the minion's storage as a separate product (up to the free space), and sticks, apples and saplings that do not fit stay on the ground. Leaves you break yourself, and leaves that decay after you cut the logs, drop normally and are not stored. When the next tree is planted, loose leaves still inside its 3 × 3 column are broken at once with the same drops, so the new tree does not wait for them. Leaves you placed yourself are never touched. Two tree minions never share a tree spot: the first one to plant keeps it. Every species uses the same compact tree (one trunk of 4 or 5 logs and a small crown), including dark oak and pale oak, which need four saplings in vanilla, and the irregular acacia, jungle, mangrove, cherry and poplar trees. The Poplar minion picks orange, red or yellow leaves for each tree.

Each action takes 10 seconds before fuel (200 ticks); Cherry and Pale Oak take 12 seconds (240 ticks). A tree costs about 7 or 8 actions (plant, wait, grow and 4 or 5 cuts), so a tree minion makes about one log every 17 seconds, close to a 10-second mining minion such as Cobblestone (about one block every 20 seconds). Crimson and warped fungi are not included: they grow on nylium with stems, so they would need their own minion family.

### Crafting costs

Minions are mid and late game: every recipe asks for a diamond tool (or an equivalent station) and themed items from exploration, the Nether or the End. Netherite is only needed for the Netherite and Diamond minions and the Fortune upgrade. Each recipe unlocks in the recipe book when you first get its main material. Ingredients are consumed, including enchanted tools.

### Mob minions

Twelve mob minions keep live mobs around them. Each recipe uses 4 of its main drop, two pairs of themed items and a diamond sword (the recipe book shows them).

- **Area.** Mobs appear on random free cells of the 5×5 around the minion, on solid ground level with the barrel top or one block lower. Cows, sheep, pigs and spiders also need the four neighbouring blocks free.
- **Rhythm.** The minion alternates between spawning and hunting, each step taking half its action time, and only hunts the oldest mob once the area is full (3 mobs, more with upgrades). So it pays at most once per action time, and a mob stays for several steps before the minion takes it.
- **Hunting it yourself.** Every mob shows its health. Bare hands deal 2, swords and axes 4 to 8. A kill goes to the minion storage, never to the ground or your inventory, and frees room for the next spawn. It does not make spawns come faster. After a hit lands, you wait half a second before your next one on any minion mob; clicks during the wait do nothing. Each player has their own wait.
- **Wider Area.** 7×7, up to 5 mobs, and 20% shorter action time (25% more products).
- **Safety.** The mobs have no AI and cannot be hurt by anything but your hits. No vanilla XP and no items on the ground.
- **Drops.** Each kill asks the vanilla loot table of your game version. When the minion kills, it counts as a death without a player. When your hit kills, it counts as your kill: Looting and Fire Aspect of the held weapon apply and rare drops can happen. Blaze is the exception: the minion also gets 0 or 1 Blaze Rod, which vanilla only gives to players.
- **Room.** If the rolled drops do not fit, the mob stays with that same result until you free space.
- **Not available.** Equipment (such as the skeleton's bow), music discs, drops of baby mobs, jockeys or frog kills, and random variants (sheep are white).
- **Distance.** With no player within 24 blocks the minion keeps the same mobs and rhythm without entities. Unloaded chunks do not produce.
- **Peaceful.** Spider, Zombie, Skeleton, Creeper, Blaze, Enderman and Slime minions turn off in Peaceful and stay off until you turn them on. Stock is kept.
- **Beds.** Hostile mob minions count as monsters nearby, so you cannot sleep next to them.

| Minion | Any kill | Only your kill | Action time |
|:--|:--|:--|--:|
| Cow | 1–3 Raw Beef, 0–2 Leather | — | 30 s |
| Sheep | 1 White Wool, 1–2 Raw Mutton | — | 30 s |
| Pig | 1–3 Raw Porkchop | — | 25 s |
| Chicken | 1 Raw Chicken, 0–2 Feathers | — | 25 s |
| Rabbit | 1 Raw Rabbit, 0–1 Rabbit Hide | Rabbit's Foot (10%) | 30 s |
| Spider | 0–2 String | 0–1 Spider Eye | 35 s |
| Zombie | 0–2 Rotten Flesh | Iron Ingot, Carrot or Potato (2.5%) | 25 s |
| Skeleton | 0–2 Bones, 0–2 Arrows | — | 35 s |
| Creeper | 0–2 Gunpowder | — | 45 s |
| Blaze | 0–1 Blaze Rod | — | 75 s |
| Enderman | 0–1 Ender Pearl | — | 90 s |
| Slime | 0–2 Slimeballs | — | 45 s |

Times are for level 4 without fuel; levels and fuel change them as for other minions.

### Fisher minion

The Fisher catches fish, some junk and, rarely, treasure. It places and breaks nothing: put water around its barrel.

- **Water.** It needs 8 water source blocks in the 5×5 around the barrel, level with the barrel. Kelp and seagrass count; flowing water does not. With **Wider Area** it needs 16 in the 7×7.
- **Rhythm.** It casts and then reels in: one catch every 25 seconds at level 4 without fuel.
- **Not enough water.** It stops, shows how many blocks it found (for example 5/8) and looks again every 5 seconds. A pond that freezes also stops it.
- **Recipe.** 4 raw cod, 2 nautilus shells, 2 water buckets and a fishing rod.

| Catch | Chance | Items |
|:--|--:|:--|
| Fish | 88% | Cod, Salmon, Pufferfish, Tropical Fish, in the game's own proportions |
| Junk | 10% | Lily Pad, Leather, Bone, String, Bowl, Stick, 10 Ink Sacs, Tripwire Hook, Rotten Flesh; Bamboo in jungles |
| Treasure | 2% | Name Tag, Nautilus Shell |

It never catches damaged, enchanted or unstackable items (rods, bows, books, boots, potions, saddles).

### Work routine of placing minions

Mining and gravity minions prepare first: they place blocks until about 60% of the usable cells of their area are filled. Then they harvest until about 30% remain, breaking up to two blocks at once; a double break takes 1.5 times the normal interval. The barrel menu shows the current phase. Farming and tree minions are unchanged.

## Barrel controls

All controls fit on one shared 27-slot barrel page (slots are numbered 0–26, left to right, top to bottom). Each player's action is validated against the current minion and interface state.

```text
┌─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┐
│ ST1 │ ST2 │     │     │ HEAD│     │     │ IT1 │ ALL │
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│ FL1 │ FL2 │     │ MOVE│ PLAN│ BONU│     │ IT2 │ MORE│
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│ UP1 │ UP2 │     │ LOOK│ EXT │ SIDE│     │ IT3 │ PICK│
└─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┘
```

| Slots | Control | What it does |
|:--|:--|:--|
| 0–1 | Storage upgrades | Insert, replace or remove capacity upgrades. A green pane is empty, iron bars are locked, a glint means equipped. |
| 2, 11, 20 and 6, 15, 24 | Separators | Split the menu into upgrades, minion and products. With Pantry installed, slot 20 is its edit button. |
| 4 | Minion head | Shows the state, the placement help and, below it, action time and storage with their base and upgrade parts, the total produced and the items per hour, work area, level and XP. Click to turn the minion on or off. Off stops production, growth, chest export and work effects; the menu, collecting and pickup keep working. |
| 7, 16, 25 | Products | Three resource types and their stored amounts. Click takes up to a stack, right-click takes half of that, Shift-click takes all of the product. Pantry can pin which product each one shows. |
| 8 | Collect all | Shows storage use and collects as many resources as fit in your inventory. Right-click takes one stack of each product. |
| 9–10 | Fuel | Speed upgrades; both bonuses apply, up to an 80% reduction. |
| 12 | Move minion | Takes the minion to another place with everything it has. While it is being moved, click for 30 more seconds or right-click to cancel. See [Moving a minion](#moving-a-minion). |
| 13 | Holographic plan | Shows the work area with particles. While it runs, right-click hides it. |
| 14 | Bonuses | With a milestone prize waiting, one click receives it. With a level choice waiting: click marks the next option, right-click chooses it, and the same slot asks for confirmation. Otherwise it lists the bonuses of the minion and the next milestone. |
| 17 | More items | Only with more than three types. Click moves the » mark down the list; right-click takes a stack of the marked item, Shift-click takes all of it. |
| 18–19 | Upgrades | Accept minion upgrade items. Click an installed upgrade to get it back. |
| 21 | Appearance | Place a dye, a head, helmet or carved pumpkin, a tool or a renamed name tag to change how the minion looks. Click cycles between clothes, head, hand and name; right-click resets the marked one; Shift-click resets all. Anything that is not the default is named in green. |
| 22 | Chest export | Toggle automatic transfer to the container directly below the minion barrel. |
| 23 | Planting side or mob XP | Tree minions: click cycles the listed sides, right-click goes back. Mob minions: stored XP; click takes all, right-click takes half. |
| 26 | Pick up minion | The first click asks for confirmation. Click again to remove the minion and get its contents and equipped upgrades back; right-click, any other button or closing the barrel cancels. |

Buttons with a right-click action show a stack of 3; without one they show a single item. Every click acts at once; only Pick Up Minion and level bonuses ask for a second one.

If your inventory or the receiving container is full, untransferred resources remain in the minion's storage. Decorative icons are interface elements, not stored resources.

### Moving a minion

Click **Move Minion**, close the barrel, look at the new place and press **Shift** (sneak). You have 30 seconds, and the place can be up to 20 blocks from the current one, in the same dimension.

- An outline that only you see shows where the barrel goes: green is fine, red is refused, and the text above the hotbar says why.
- The barrel takes the free space in front of the block you look at. For a farm or a tree, look into a hole in the soil. For the Fisher, look at the water.
- The barrel and the minion need free space, and no other minion may be within 3 blocks.
- The minion keeps its stock, upgrades, level, XP, name, looks and pins. It stops working until you finish or cancel.
- A growing tree stays behind: its logs and leaves remain in the world. Mobs disappear and spawn again at the new place.
- Press Shift on its own place, right-click the button or wait to cancel. Shift does not count while you fly.

### Export destinations

Chest, trapped chest, copper chests, double chests, barrel and shulker boxes. In a double chest the half below the barrel fills first, then the other one. Containers with unopened loot and the barrel of another minion are refused. At most one stack moves per check.

### Production statistics

**Produced** is everything the minion ever added to its storage, seeds and rare events included, counted before the Compactor. Collecting and exporting do not lower it, and it stays with the minion when picked up. **Per hour** is the real rate of the last 10 minutes; it needs 2 minutes to start and drops to 0 when the minion stops. Minions placed before 1.7 start counting from zero.

### Mob XP

Mob minions store the vanilla XP of each mob: all of it when you land the killing blow, half when the minion does. Click the bottle in slot 23 to take it, or right-click to take half. A minion holds up to 1,395 points (levels 0 to 30) and keeps working when full. The points go straight to you, so they do not repair Mending items. Stored XP stays with the minion when picked up.

### Appearance

One dye colors the clothes and is used up. Hats and tools are kept as they are, with names, enchantments and wear, and come back when you replace them or remove them from the slot. Production never changes. The look stays with the minion when picked up.

The text above a minion can show its name: Off, Type, or Type and level, chosen for the whole world in the Visual page of the settings panel. The default is type and level. A name tag renamed in an anvil and placed in the Appearance slot sets a nickname, shown instead of the type, and is used up. Messages such as **Storage full** appear above the name.

## Upgrades

A level 1 minion holds **32 items** and the base grows with its level (see below). Each of the two storage slots adds its own capacity; the maximum at level 5 with two shulker box upgrades is **480 items**.

| Storage item | Added capacity | Capacity with one |
|:--|--:|--:|
| Hopper | +32 | 64 |
| Chest | +48 | 80 |
| Barrel | +64 | 96 |
| Trapped Chest | +96 | 128 |
| Ender Chest | +128 | 160 |
| Shulker Box | +192 | 224 |

| Fuel item | Action interval reduction |
|:--|--:|
| Charcoal | 5% |
| Coal | 8% |
| Block of Coal | 12% |
| Heart of the Sea | 20% |
| Nether Star | 30% |
| Dragon Egg | 40% |

Fuel items remain equipped; they are not consumed over time. The combined reduction cannot exceed 80%.

Placing a stack in an upgrade slot equips one item and gives the rest back: to your cursor when it is empty, otherwise to an empty inventory slot, otherwise at your feet. Placing an item identical to the equipped one (same item and same name, enchantments or other data) changes nothing and gives the whole stack back. Placing a different upgrade swaps them and returns the old one the same way.

## Configuration and testing

**Discard Seeds & Saplings** (Wood, Wheat and Beetroot minions) is crafted from 4 cactus, 2 hoppers, 2 composters and a lava bucket. While installed, seeds are not stored and saplings from the minion's own trees stay on the ground; replanting still works. It cannot be installed with Fertilizer.

**Fertilizer** (Wheat and Beetroot minions) is crafted from 4 bone blocks, 2 hay bales, 2 composters and a diamond hoe. Every 8 stored seeds become 1 bone meal, up to 16 kept. Every 30 seconds it spends 1 bone meal for each of up to 4 farming minions within 16 blocks, itself included: wheat, carrot, potato, beetroot and sweet berries. Each one gets a growth boost, holds up to 4, and uses one per action on a growing plant, as with bone meal in your hand. Minions that are off, paused or full receive nothing, and nothing is spent when nobody can receive. While installed, chest export leaves the bone meal, and the seeds until the 16 are stored. It cannot be installed with Discard Seeds & Saplings.

**Full Tree Cut** (Wood minions) is crafted from 4 blocks of redstone, 2 sticky pistons, 2 observers and a diamond axe. The minion cuts all logs that fit in one action, then rests for half of the time saved.

**Compactor** is crafted from 4 blocks of iron, 2 pistons, 2 blocks of redstone and a crafter. It turns every 9 coal, diamonds, emeralds, lapis, redstone, raw iron, raw gold, raw copper, wheat or slime balls (Slime minion) in the minion stock into their block, including stock already held.

**Smelter** is crafted from 4 blaze rods, 2 blast furnaces, 2 blocks of coal and a lava bucket. New cobblestone, raw iron, raw gold, raw copper and ancient debris go into storage already smelted, with no fuel cost. Items already stored are not converted.

**Fortune** (ore minions: coal, diamond, emerald, lapis, redstone, quartz, iron, gold and copper) is crafted from 4 blocks of emerald, 2 totems of undying, 2 blocks of lapis and a netherite pickaxe. Each action gives 1x, 2x or 3x its normal amount, like Fortune II, never above the free space. It cannot be installed with Silk Touch.

**Silk Touch** (the ore minions above, plus Glowstone, Clay and Amethyst) is crafted from 4 honeycomb blocks, 4 blocks of amethyst and a golden pickaxe. New production is the mined block itself, one per action (for example Iron Ore, or a Small Amethyst Bud). Items already stored are not changed. It cannot be installed with Fortune or Smelter.

**Wider Area** (mining, farming, mob and Fisher minions, not trees) is crafted from 4 scaffolding, 2 spyglasses, 2 eyes of ender and a beacon. The work area grows from 5×5 to 7×7 around the minion and the time between actions is 5% shorter. After installing it the minion shows the plan and waits 8 seconds: clear the new edge, because blocks that match the minion are mined. The Fisher then needs 16 water blocks and its time is 20% shorter. Only one area upgrade per minion. Removing it restores 5×5 and the previous time; blocks and stock are kept.

**Looting** (mob minions) is crafted from 4 bone blocks, 2 bottles o' enchanting, 2 blocks of gold and a diamond sword. Kills made by the minion roll the loot table with Looting II. Drops that need a player (rabbit foot, spider eye, the zombie's iron, carrot and potato) stay player-only, and your own hits use only your weapon. Extra drops need extra room, so a small storage fills sooner.

**Kitchen** (Cow, Sheep, Pig, Chicken, Rabbit and Fisher minions) is crafted from 4 bricks, 2 smokers, 2 campfires and a flint and steel. New beef, mutton, porkchop, chicken, rabbit, cod and salmon are stored cooked. Meat already stored is not changed, and meat that already dropped cooked stays as it is.

**Pantry** (every minion) is crafted from 4 barrels, 2 item frames, 2 comparators and an ender chest. Turn on the edit button (slot 20), then click a product slot to cycle the product pinned there, or right-click for the previous one. Pins only change while editing. A pinned product with nothing stored shows an empty slot with its name. Products that are not pinned stay reachable through the other slots and **+N**. Pins stay with the minion after reload, pickup and reinstall. Removing the upgrade restores the automatic order. Pins reserve no space and filter nothing.

**More Mobs** (mob minions) is crafted from 4 hay bales, 2 golden carrots, 2 golden apples and a name tag. Up to 2 more mobs are alive at once (5, or 7 with Wider Area) and the action time is 15% shorter, about 18% more products. It stacks with Wider Area (about 47% more than a plain 5×5). The first hunt after installing takes a little longer while the area fills.

The new upgrades can be combined with each other and with the older ones, within the two upgrade slots.

Working minions have a 1% chance per productive action of a rare event that adds a small bonus to their stock. Each minion also saves its own chest extraction and, where supported, seed collection setting.

### Settings and control panel

`/trigger leMinions.config` opens a panel in the chat. Every button explains its scope when you hover it.

| Page | What it does |
|---|---|
| Home | A short index: Minions (Status, Minion list, Pause & export), Settings (Visual, Sounds & alerts) and More (Minion Handbook, Links, Help). |
| Minion Handbook | Gives the help book, or updates the one you carry; only to you. |
| Status | How many minions are installed, working, paused, full, blocked or failing to export. |
| Minion list | Every registered minion, five per page, with filters by state and family, **Details** and **Locate**. |
| Pause & export | Pause or resume all minions, hostile mob minions and chest export; **By family** has one row per family. Every action asks for confirmation first. |
| Visual | Animations, rotation, text displays and names (for everyone), particles (only you), and a **Mobs & performance** page with mob details, distance and the Quality, Balanced and Light profiles. |
| Sounds & alerts | Your own sounds (minion work, mobs, interface, warnings) and hotbar alerts. Discreet mob sounds skip the spawn sound and only play within 6 blocks; volume itself is not changed. |
| Links | CurseForge, Modrinth, GitHub and bug reports. |
| Help | How resuming and permissions work. |

- **Pauses are a separate layer.** Resuming never turns on a minion you turned off at its barrel, or one paused by Peaceful.
- **Unloaded chunks.** Nothing is force-loaded. Pauses apply when the chunk loads; The minion list shows the last known data and says so.
- **Old worlds.** A minion placed before this version appears in the panel after its chunk has loaded once.
- **Visual options never change production.** Speed, yield, loot, storage and progress stay the same.
- **Who can change world options.** Everyone, until an operator runs `/function le_minions:admin`; from then on only operators who ran it (managers). `/function le_minions:panel/open_access` opens it again. Everyone can always view the panel, including minion positions.

### Admin menu

Operators only: run `/function le_minions:admin`. A menu window (dialog) opens: get a single minion, every minion of one type, all 69 minions, single upgrades or all of them, choose the level of the eggs you receive, and act on the nearest minion (info, work now, show area, set level, list loaded minions). Pick the egg level at the top of a page. Every action runs a `/function`, so the game checks operator permission and may ask you to confirm; moving between pages does not.

The commands still work: `/function le_minions:minions/admin/give_all` and `/function le_minions:minions/admin/give {type:"3",material:"beetroot"}`.

## Updating a world

Back up the world, replace the old datapack and run `/reload`. Loaded minions migrate immediately; minions in unloaded chunks migrate when their chunks load. The migration retains stock, equipped upgrades, extraction and seed settings, and production progress. Running `/reload` again is supported.

Updating from 1.5 or older also applies the current balance to placed minions once: action times and yields from the tables above, and the values of equipped storage and fuel upgrades. Stock is kept. If a minion now holds more than its new capacity, it pauses with a full storage until you collect some items.

Version 1.7 lowers the storage of levels and storage upgrades and raises the XP needed for each level. No minion loses items, levels or upgrades. One that holds more than its new capacity pauses until you collect, and its storage upgrade can only be removed after that.

Check a few existing minions after updating, including one in a chunk that was initially unloaded. Some minions still use the head of another resource as a placeholder.

## What's new in 1.7

- **Minion Handbook:** an illustrated help book with every recipe, given once to each player.
- **Level bonuses:** choose one of three bonuses at each level from 2 to 5.
- **Milestones:** four production goals per minion, each with a prize.
- **Move Minion:** take a placed minion up to 20 blocks away with everything it has.
- **Names:** type, level or your own nickname above each minion.
- **Fertilizer** upgrade: wheat and beetroot minions turn seeds into bone meal for nearby farms.
- New menu layout, with right-click and Shift-click actions and a confirmation before picking a minion up.
- New **Fisher** minion: catches fish, junk and treasure from the water around its barrel.
- Export to double chests, copper chests, barrels and shulker boxes.
- Total produced and items per hour in the minion head.
- Mob minions store the XP of their kills; take it from the menu.
- Dyes, hats and tools change how a minion looks.
- New upgrades tab: four branches, the recipe of each upgrade, then the upgrade.
- Rebalanced storage and level XP: see [Updating a world](#updating-a-world).
- Placed minions from 1.4.3, 1.5 and 1.6 migrate on load and keep their stock, level and upgrades.

See the [release notes](https://github.com/LeoEluf/leMinions/releases) for the full list.

## License

Copyright © 2024–2026 LeoEluf.

The original source code and functional datapack files of LeMinions, including version 1.7, are licensed under the [GNU General Public License, version 3 only](LICENSE) (SPDX: `GPL-3.0-only`).

You may use, study, modify, and redistribute the covered work in accordance with the GPLv3. If you distribute modified versions, you must comply with the license, including its source code and license notice requirements.

The project's original branding artwork, including the original visual elements of `pack.png`, is not included in this GPL license grant. All rights to those original branding elements are reserved. Third-party content, names, and trademarks remain subject to their respective owners' rights. LeMinions is not an official Minecraft product and is not affiliated with Mojang or Hypixel.

Older release archives may not yet include the license file; the full license is available in this repository.

Found a problem or have an idea? [Open a GitHub issue](https://github.com/LeoEluf/leMinions/issues). Created by [LeoEluf](https://github.com/LeoEluf).

Official pages: [CurseForge](https://www.curseforge.com/minecraft/data-packs/leminions) · [Modrinth](https://modrinth.com/project/5Ssk6Kim) · [GitHub](https://github.com/LeoEluf/leMinions). In the game, open them from **Links** in the settings menu.

## Progress journey

The "LeMinions Journey" advancement tab starts with receiving the Minion Handbook, followed by eight milestones and six optional goals. Actions done before updating do not count.

The "Minion Upgrades" tab has four branches: any minion, mining, farming and trees, and mobs. Each upgrade comes after its recipe, which lists the ingredients with their place in the grid and counts the ones you already found. Placing a minion adds the recipes of its branch to the recipe book. The recipe book cannot fill in worn, enchanted or renamed tools (a Minecraft rule); place them in the crafting grid by hand.

## Minion levels

Minions earn XP when an action adds items to their storage: 1 XP per 10 seconds of base time of its successful actions; preparation (placing, tilling, planting, growing) is counted when the next item is stored. Total XP for levels 2 to 5: 50, 200, 650 and 2,000. The level multiplier is applied before fuel.

| Level | Title | Action time | Base capacity | Opens |
|--:|:--|--:|--:|:--|
| 1 | Apprentice | ×1.60 | 32 | 1 storage, 1 fuel, 1 upgrade slot |
| 2 | Worker | ×1.35 | 40 | 2nd storage slot |
| 3 | Experienced | ×1.15 | 48 | 2nd fuel slot |
| 4 | Veteran | ×1.00 | 64 | 2nd upgrade slot |
| 5 | Master | ×0.85 | 96 | — |

### Level bonuses

Each level from 2 to 5 lets you choose one of three bonuses, drawn for that minion. A choice is permanent, and it waits as long as you like: the minion keeps working with **★ Choice waiting** above it.

| Bonus | Levels 2 to 4 | Level 5 |
|:--|:--|:--|
| Deep Pockets | +16 storage | +32 storage |
| Quick Hands | 5% faster | 8% faster |
| Lucky Find | +50% rare events | +100% rare events |
| Fast Learner | +25% level XP | not offered |
| Bonus Yield (not for mobs) | 3% chance of an extra product | 6% |
| Trophy Hunter (mobs only) | +25% stored mob XP | +50% |

The same bonus can be chosen again at another level and adds up. Bonuses never make an action faster than once per second. Minions that already had levels have one choice waiting for each level from 2 up.

### Milestones

Each minion has four goals for the total it has produced. They depend on the minion: about 10, 40, 120 and 300 hours of basic work. The head in the menu shows the next one.

| Milestone | Cobblestone | Iron | Prize |
|:--|--:|--:|---|
| Bronze | 2,000 | 350 | +16 storage |
| Silver | 8,000 | 1,400 | Rare events add the whole yield instead of half |
| Gold | 25,000 | 4,000 | +32 storage; chest export moves two stacks at a time |
| Diamond | 60,000 | 10,000 | +5% chance of an extra product (mob minions: one more mob at once); a frame around the name |

**✦ Prize waiting** appears above the minion until somebody takes the prize in its menu, and it only counts from then on. Minions that already passed a goal have their prizes waiting. Each prize is given once, also after picking the minion up.

Picking a minion up keeps its level, XP and bonuses in the egg. Minions placed (and eggs crafted) before levels existed are level 4.
