return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 12975,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_ashestoashes]],
      ["name"] = [[Last Stand]],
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
        ["value"] = 20,
      },
    },
    ["target"] = {},
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2687,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_racial_bloodrage]],
      ["name"] = [[Bloodrage]],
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
        ["operator"] = [[>]],
        ["value"] = 40,
      },
    },
    ["target"] = {},
    ["lua"] = [[local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return rage < 10 and near > 0]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5246,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_golemthunderclap]],
      ["name"] = [[Intimidating Shout]],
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
        ["max"] = 10,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return near >= 2]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 12323,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_deathscream]],
      ["name"] = [[Piercing Howl]],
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
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if near == 0 then return false end for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.IsAlive(u) and sn.IsWithinDistance("player", u, 10) == true and not sn.HasDebuff(u, 12323) then return true end end return false]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1715,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/ability_shockwave]],
      ["name"] = [[Hamstring]],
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
      ["los"] = 1,
    },
    ["lua"] = [[local stance = sn.GetStance() or 1 return stance ~= 2]],
  },

}