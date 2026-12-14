# Forsooth rotations for Synapse

Combat, Preparation and Fleeing rotations for the Synapse levelling bot on Forever. They play solo
levelling from level 1 to 60, using whatever spells you have learned so far.

| Class | Download (always the latest build) |
|---|---|
| Paladin (Ret / Prot / Holy) | [Forsooth_Paladin.zip](https://github.com/forsooth-dev/forsooth-synapse/releases/latest/download/Forsooth_Paladin.zip) |

Older builds are on the [Releases](https://github.com/forsooth-dev/forsooth-synapse/releases) page. To get
told about new builds, click **Watch → Custom → Releases** at the top of this page.

## Install

1. Download the zip for your class.
2. Extract it into `scripts_data/scripts/synapse/`. The zip already holds the `rotations/…/forever/<Class>/`
   folders, so it puts `Forsooth.lua` in the right place for each list.
3. In Synapse, choose **Forsooth** as the rotation for Combat, Preparation and Fleeing.
4. **After updating, reload the rotation in Synapse.** Each character keeps its own copy of the entries,
   so it keeps running the old build until you do.

Synapse's own `Default` rotations are left alone.

## Options

The rotations can't read settings, so you turn an option on or off by ticking or unticking its entry
in Synapse's list.

**Paladin**
- **Devotion Aura switch:** below 60% HP in combat, Retribution Aura is swapped for Devotion Aura and
  kept until combat ends. To always keep Retribution, untick *Devotion Aura*.
- **Sustain seals:** *Seal of Light* and *Seal of Wisdom* with Judgement. With both ticked, Wisdom goes
  when your mana % is below your health %; otherwise Light goes.

## Changelog

### Paladin
- **2026-12-12:** Devotion Aura switch below 60% HP.
- **2026-12-09:** Divine Shield is the first emergency button (Divine Protection only if Shield isn't
  learned). Pack and heal checks now count casters as well as melee. Sustain seals are on by default.
  Prot uses Holy Shield.
- **2026-12-08:** First release.
