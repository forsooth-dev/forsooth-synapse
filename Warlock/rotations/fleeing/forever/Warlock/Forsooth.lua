return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6789,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_deathcoil]],
      ["name"] = [[Death Coil]],
      ["type"] = {
        ["casting"] = {
          ["id"] = 3,
          ["name"] = [[Instant]],
        },
        ["targeting"] = {
          ["id"] = 1,
          ["name"] = [[Direct]],
        },
      },
    },
    ["player"] = {},
    ["target"] = {
      ["alive"] = 1,
      ["attackable"] = 1,
      ["distance"] = {
        ["max"] = 30,
        ["min"] = 0,
      },
      ["los"] = 1,
    },
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5484,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_deathscream]],
      ["name"] = [[Howl of Terror]],
      ["type"] = {
        ["casting"] = {
          ["id"] = 1,
          ["name"] = [[Cast]],
        },
        ["targeting"] = {
          ["id"] = 3,
          ["name"] = [[None]],
        },
      },
    },
    ["player"] = {},
    ["target"] = {},
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return near >= 2]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5782,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_possession]],
      ["name"] = [[Fear]],
      ["type"] = {
        ["casting"] = {
          ["id"] = 1,
          ["name"] = [[Cast]],
        },
        ["targeting"] = {
          ["id"] = 1,
          ["name"] = [[Direct]],
        },
      },
    },
    ["player"] = {},
    ["target"] = {
      ["alive"] = 1,
      ["attackable"] = 1,
      ["distance"] = {
        ["max"] = 20,
        ["min"] = 0,
      },
      ["los"] = 1,
    },
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return active >= 1 and sn.IsCastable(6789) ~= true]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 18223,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_grimward]],
      ["name"] = [[Curse of Exhaustion]],
      ["type"] = {
        ["casting"] = {
          ["id"] = 3,
          ["name"] = [[Instant]],
        },
        ["targeting"] = {
          ["id"] = 1,
          ["name"] = [[Direct]],
        },
      },
    },
    ["player"] = {},
    ["target"] = {
      ["alive"] = 1,
      ["attackable"] = 1,
      ["distance"] = {
        ["max"] = 30,
        ["min"] = 0,
      },
      ["los"] = 1,
    },
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 7812,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_sacrificialshield]],
      ["name"] = [[Sacrifice]],
      ["type"] = {
        ["casting"] = {
          ["id"] = 3,
          ["name"] = [[Instant]],
        },
        ["targeting"] = {
          ["id"] = 3,
          ["name"] = [[None]],
        },
      },
      ["pet"] = true,
    },
    ["player"] = {
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 50,
      },
    },
    ["target"] = {},
    ["lua"] = [[return sn.IsPetSummoned("Voidwalker") == true]],
  },

}