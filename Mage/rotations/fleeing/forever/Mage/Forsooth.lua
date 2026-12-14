return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 11958,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_frost]],
      ["name"] = [[Ice Block]],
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
    },
    ["player"] = {},
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local dying = hp <= 15 or (hp <= 40 and sn.GetTimeToDie("player") < 3) return dying and not sn.HasBuff("player", 11958)]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 122,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_frostnova]],
      ["name"] = [[Frost Nova]],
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
    },
    ["player"] = {},
    ["target"] = {},
    ["lua"] = [[local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local free = 0 for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.IsWithinDistance("player", u, 10) == true and sn.IsUnitFrozen(u) ~= true and sn.IsUnitStunned(u) ~= true then free = free + 1 end end return free > 0]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1953,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_arcane_blink]],
      ["name"] = [[Blink]],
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
    },
    ["player"] = {},
    ["target"] = {},
    ["lua"] = [[local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if sn.IsUnitRooted("player") == true or sn.IsUnitStunned("player") == true then return true end for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.IsWithinDistance("player", u, 10) == true and sn.IsUnitFrozen(u) ~= true and sn.IsUnitStunned(u) ~= true then return true end end return false]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 11426,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_ice_lament]],
      ["name"] = [[Ice Barrier]],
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
    },
    ["player"] = {},
    ["target"] = {},
    ["lua"] = [[return not sn.HasBuff("player", 11426)]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1463,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_detectlesserinvisibility]],
      ["name"] = [[Mana Shield]],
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
    },
    ["player"] = {
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 50,
      },
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return mana >= 30 and not sn.HasBuff("player", 1463) and not sn.HasBuff("player", 11426)]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 120,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_glacier]],
      ["name"] = [[Cone of Cold]],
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
    },
    ["player"] = {},
    ["target"] = {
      ["alive"] = 1,
      ["attackable"] = 1,
      ["distance"] = {
        ["max"] = 10,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
  },

}