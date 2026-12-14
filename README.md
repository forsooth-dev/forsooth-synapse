# Forsooth rotations for Synapse

Combat, Preparation and Fleeing rotations for the Synapse levelling bot on Forever. They play solo
levelling from level 1 to 60, using whatever spells you have learned so far. Each class reads your talents to
pick its spec.

> **⚠️ Untested** means the rotation is built and passes its offline tests (70 to 130 scenario checks per class),
> but nobody has played it in game yet. Expect rough edges, and please
> [report what you see](https://github.com/forsooth-dev/forsooth-synapse/issues): your class and level, what it
> did, and what you expected it to do.

| Class | Specs | Status | Download (always the latest build) |
|---|---|---|---|
| Paladin | Retribution / Protection / Holy | ✅ Played live (to 57) | [Forsooth_Paladin.zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Paladin.zip) |
| Shaman | Enhancement / Elemental / Restoration | 🧪 In testing (levelling now, ~30) | [Forsooth_Shaman.zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Shaman.zip) |
| Druid | Feral / Balance / Restoration | ✅ Played live (1-60) | [Forsooth_Druid.zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Druid.zip) |
| Hunter | Beast Mastery / Marksmanship / Survival | ⚠️ Untested | [Forsooth_Hunter.zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Hunter.zip) |
| Mage | Frost / Fire / Arcane | ⚠️ Untested | [Forsooth_Mage.zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Mage.zip) |
| Priest | Shadow / Discipline / Holy | ⚠️ Untested | [Forsooth_Priest.zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Priest.zip) |
| Rogue | Combat / Assassination / Subtlety | ⚠️ Untested | [Forsooth_Rogue.zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Rogue.zip) |
| Warlock | Affliction / Demonology / Destruction | ⚠️ Untested | [Forsooth_Warlock.zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Warlock.zip) |
| Warrior | Arms / Fury / Protection | ⚠️ Untested | [Forsooth_Warrior.zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Warrior.zip) |
| **All 9 classes** | | | [Forsooth_All.zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_All.zip) |

Older builds are on the [Releases](https://github.com/forsooth-dev/forsooth-synapse/releases) page. To get
told about new builds, click **Watch → Custom → Releases** at the top of this page.

## Install

1. Download the zip for your class, or the All zip for every class.
2. Extract it into `scripts_data/scripts/synapse/`. The zip already holds the `rotations/…/forever/<Class>/`
   folders, so it puts `Forsooth.lua` in the right place for each list.
3. In Synapse, choose **Forsooth** as the rotation for Combat, Preparation and Fleeing.
4. **After updating, reload the rotation in Synapse.** Each character keeps its own copy of the entries,
   so it keeps running the old build until you do.

Synapse's own `Default` rotations are left alone. Travel (mounts, Ghost Wolf, travel forms), potions,
bandages, food and drink are Synapse's own settings; the rotations don't touch them.

## Known issues
- **Shaman, quest disguises:** with Synapse's Ghost Wolf travel option on, Synapse casts Ghost Wolf while
  you're disguised (e.g. Dartol's Rod of Transformation), which clears the disguise. This is Synapse's travel,
  not the rotation: untick Ghost Wolf travel for that quest.

## Options

The rotations can't read settings, so you turn an option on or off by ticking or unticking its entry
in Synapse's list.

**Paladin**
- **Devotion Aura switch:** below 60% HP in combat, Retribution Aura is swapped for Devotion Aura and
  kept until combat ends. To always keep Retribution, untick *Devotion Aura*.
- **Sustain seals:** *Seal of Light* and *Seal of Wisdom* with Judgement. With both ticked, Wisdom goes
  when your mana % is below your health %; otherwise Light goes.

## Changelog

### All classes
- **2026-12-14:** Druid, Hunter, Mage, Priest, Rogue, Shaman, Warlock and Warrior published (Druid played 1-60, Shaman in testing, the rest untested).

### Shaman
- **2026-12-14:** The Fleeing Ghost Wolf only goes with a mob on you, and never while you're in a quest disguise
  (Furbolg Form).

### Paladin
- **2026-12-12:** Devotion Aura switch below 60% HP.
- **2026-12-09:** Divine Shield is the first emergency button (Divine Protection only if Shield isn't
  learned). Pack and heal checks now count casters as well as melee. Sustain seals are on by default.
  Prot uses Holy Shield.
- **2026-12-08:** First release.
