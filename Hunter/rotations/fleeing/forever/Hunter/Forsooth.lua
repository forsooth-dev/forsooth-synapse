return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5384,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_feigndeath]],
      ["name"] = [[Feign Death]],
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
    ["lua"] = [[local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return melee >= 1]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1499,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_chainsofice]],
      ["name"] = [[Freezing Trap]],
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
    ["lua"] = [[local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return near >= 1 and near < 2]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 13809,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_freezingbreath]],
      ["name"] = [[Frost Trap]],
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
    ["lua"] = [[local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function ready(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) <= 1.5 end if near == 0 or not ready(1499) then return false end return near >= 2 or sn.IsSpellKnown(1499) ~= true]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19503,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/ability_golemstormbolt]],
      ["name"] = [[Scatter Shot]],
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
        ["max"] = 15,
        ["min"] = 0,
      },
      ["los"] = 1,
    },
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5116,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_stun]],
      ["name"] = [[Concussive Shot]],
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
        ["max"] = 41,
        ["min"] = 0,
      },
      ["los"] = 1,
    },
    ["lua"] = [[return not sn.HasDebuff("target", 5116)]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2974,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_trip]],
      ["name"] = [[Wing Clip]],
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
        ["max"] = 5,
        ["min"] = 0,
      },
    },
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5118,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_mount_jungletiger]],
      ["name"] = [[Aspect of the Cheetah]],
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
    ["lua"] = [[local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if sn.HasBuff("player", 5118) or sn.HasBuff("player", 13159) then return false end return melee == 0]],
  },

}