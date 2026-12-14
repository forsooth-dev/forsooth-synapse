return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 408510,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_shaman_watershield]],
      ["name"] = [[Water Shield]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return not sn.HasBuff("player", 408510) and true]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 324,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_lightningshield]],
      ["name"] = [[Lightning Shield]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 if sn.IsSpellKnown(408510) == true then return false end return not sn.HasBuff("player", 324) and true]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8232,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_cyclone]],
      ["name"] = [[Windfury Weapon]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster local slot = sn.GetEnchantableWeaponSlot() return slot == 16 and melee_build and true]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8024,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_flametounge]],
      ["name"] = [[Flametongue Weapon]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster local slot = sn.GetEnchantableWeaponSlot() if slot == nil then return false end return (caster or slot == 17) and true]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8017,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_rockbiter]],
      ["name"] = [[Rockbiter Weapon]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster local slot = sn.GetEnchantableWeaponSlot() if slot == nil then return false end local better if caster or slot == 17 then better = sn.IsSpellKnown(8024) == true else better = sn.IsSpellKnown(8232) == true end return not better and true]],
  },

}