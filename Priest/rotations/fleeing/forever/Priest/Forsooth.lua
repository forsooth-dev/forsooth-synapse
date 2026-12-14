return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 7744,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_raisedead]],
      ["name"] = [[Will of the Forsaken]],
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
    ["lua"] = [[return sn.IsUnitFleeing("player") == true]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8122,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_psychicscream]],
      ["name"] = [[Psychic Scream]],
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
    ["lua"] = [[for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.IsWithinDistance("player", u, 8) == true and sn.IsUnitFleeing(u) ~= true then return true end end return false]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 17,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_powerwordshield]],
      ["name"] = [[Power Word: Shield]],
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
    ["target"] = {},
    ["lua"] = [[local shielded = sn.HasBuff("player", 17) local can_shield = not shielded and not sn.HasDebuff("player", 6788) return can_shield]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2651,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_elunesgrace]],
      ["name"] = [[Elune's Grace]],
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
    ["lua"] = [[local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return melee >= 1]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 13908,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_restoration]],
      ["name"] = [[Desperate Prayer]],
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
        ["value"] = 60,
      },
    },
    ["target"] = {},
    ["lua"] = [[local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 return not in_form]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 139,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_renew]],
      ["name"] = [[Renew]],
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
    ["player"] = {
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 70,
      },
    },
    ["target"] = {},
    ["lua"] = [[local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 return not in_form and not sn.HasBuff("player", 139, { player = true })]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 586,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_magic_lesserinvisibilty]],
      ["name"] = [[Fade]],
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
    ["lua"] = [[local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return attackers > 0]],
  },

}