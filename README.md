# Forsooth rotations for Synapse

My combat / preparation / fleeing rotations for Synapse on Forever, for solo levelling 1-60. They use
whatever you've learned so far and pick your spec from your talents.

Paladin and Druid have been levelled with these. Shaman is being levelled now (around 30). The rest
haven't been played yet. They pass my offline tests, but that's not the same as playing them, so if
something looks off, [open an issue](https://github.com/forsooth-dev/forsooth-synapse/issues) with your
class, level and what it did.

## Download

These links always give you the latest version.

| Class | Specs | Tested in game? | |
|---|---|---|---|
| Paladin | Ret / Prot / Holy | Yes, 1-60 | [zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Paladin.zip) |
| Druid | Feral / Balance / Resto | Yes, 1-60 | [zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Druid.zip) |
| Shaman | Enh / Ele / Resto | In progress | [zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Shaman.zip) |
| Hunter | BM / MM / Survival | Not yet | [zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Hunter.zip) |
| Mage | Frost / Fire / Arcane | Not yet | [zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Mage.zip) |
| Priest | Shadow / Disc / Holy | Not yet | [zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Priest.zip) |
| Rogue | Combat / Assassination / Sub | Not yet | [zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Rogue.zip) |
| Warlock | Affliction / Demo / Destro | Not yet | [zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Warlock.zip) |
| Warrior | Arms / Fury / Prot | Not yet | [zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Warrior.zip) |

Or grab [all of them in one zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_All.zip).

If you want a ping when I update, use Watch > Custom > Releases. Old versions are under
[Releases](https://github.com/forsooth-dev/forsooth-synapse/releases).

## Install

Extract the zip into `scripts_data/scripts/synapse/`. The folders are already laid out right, so the
files land in `rotations/<list>/forever/<Class>/Forsooth.lua`. Then pick Forsooth for Combat,
Preparation and Fleeing in Synapse.

When you update, reload the rotation in Synapse. Each character keeps its own copy, so it'll keep
running the old version until you do.

Synapse's Default rotations aren't touched. Travel (mounts, Ghost Wolf, travel form), potions,
bandages and eating/drinking are still Synapse's own settings.

## Known issues

- Shaman: if you have Ghost Wolf turned on for travel in Synapse, Synapse will wolf out of quest
  disguises like Dartol's Rod and you can't turn the quest in. That's Synapse's travel, not the
  rotation. Turn Ghost Wolf travel off for that quest.

## Options

Synapse boxes can't read settings, so options are just entries you tick or untick in the list.

Paladin:
- Devotion Aura: drops below 60% HP in combat, it swaps Retribution Aura for Devotion until the fight
  ends. Untick Devotion Aura if you always want Ret.
- Seal of Light / Seal of Wisdom: with both ticked it uses Wisdom when your mana is lower than your
  health, Light otherwise.

## Changes

**Dec 18**
- Mage: melee auto-attack when you have no wand (but not on a frozen target). Adds Fire Ward,
  Frost Ward and Cone of Cold, and more spells now look at your health.
- Priest: melee auto-attack only when the target is in range and not running. Smite and Mind Flay
  wait for their cooldowns instead of holding up the rotation.
- Warlock: melee auto-attack when you have no wand (not on fleeing targets). Searing Pain and
  Immolate wait for their cooldowns, and Shoot is reordered.

**Dec 14**
- Put up all 9 classes.
- Shaman: fleeing Ghost Wolf only goes off when something's actually on you, and not while you're
  in a quest disguise.

**Dec 12**
- Paladin: Devotion Aura swap at 60% HP.

**Dec 9**
- Paladin: Divine Shield is now the first panic button (Divine Protection if you don't have Shield
  yet). It counts casters on you now, not just melee, when deciding to bubble or heal. Light/Wisdom
  seals on by default. Prot uses Holy Shield.

**Dec 8**
- First version (Paladin).
