return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 22812,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_stoneclawtotem]],
      ["name"] = [[Barkskin]],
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
      ["buff"] = {
        ["absent"] = {
          ["id"] = 22812,
        },
      },
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 50,
      },
    },
    ["target"] = {},
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 783,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_travelform]],
      ["name"] = [[Travel Form]],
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil return not travel and not (cat and sn.HasBuff("player", 1850))]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 768,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_catform]],
      ["name"] = [[Cat Form]],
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil return not cat and not travel and sn.IsCastable(783) ~= true]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1850,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_dash]],
      ["name"] = [[Dash]],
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil return cat and not sn.HasBuff("player", 1850)]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 16689,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_natureswrath]],
      ["name"] = [[Nature's Grasp]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return near >= 1 and not sn.HasBuff("player", 16689)]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 774,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_rejuvenation]],
      ["name"] = [[Rejuvenation]],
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil return caster_form and not sn.HasBuff("player", 774)]],
  },

}