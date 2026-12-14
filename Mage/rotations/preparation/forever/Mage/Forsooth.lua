return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1459,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_magicalsentry]],
      ["name"] = [[Arcane Intellect]],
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
      ["buff"] = {
        ["absent"] = {
          ["id"] = 1459,
        },
      },
    },
    ["target"] = {},
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6117,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_magearmor]],
      ["name"] = [[Mage Armor]],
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
    ["lua"] = [[local spec = 0 for _, row in ipairs({ { 1, { 11426 } }, { 2, { 11129 } }, { 3, { 12042 } }, { 1, { 11180 } }, { 2, { 11124 } }, { 3, { 15058 } }, { 1, { 12472, 400647, 400669, 400670, 11190 } }, { 2, { 11113, 11115 } }, { 3, { 12043, 11232 } }, { 1, { 11958, 11170, 16757 } }, { 2, { 400624, 29074, 11095, 11094 } }, { 3, { 1326079, 18462, 11252, 11255 } }, { 1, { 1312002, 11160, 11185 } }, { 2, { 11366, 11083, 11108, 11078 } }, { 3, { 400574, 11247, 11242 } }, { 1, { 11207, 11071, 11165, 11175 } }, { 2, { 11119, 11100, 11103 } }, { 3, { 11213, 400588, 1326083, 11210, 29441 } }, { 1, { 11070, 11189, 29438 } }, { 2, { 18459, 11069 } }, { 3, { 6057, 11237, 28574 } } }) do for _, id in ipairs(row[2]) do if sn.IsSpellKnown(id) == true then spec = row[1] break end end if spec ~= 0 then break end end local frost, fire, arcane = spec == 1, spec == 2, spec == 3 local frost_style = spec == 0 or spec == 1 return (arcane or fire) and not sn.HasBuff("player", 6117)]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 7302,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_frostarmor02]],
      ["name"] = [[Ice Armor]],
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
    ["lua"] = [[local spec = 0 for _, row in ipairs({ { 1, { 11426 } }, { 2, { 11129 } }, { 3, { 12042 } }, { 1, { 11180 } }, { 2, { 11124 } }, { 3, { 15058 } }, { 1, { 12472, 400647, 400669, 400670, 11190 } }, { 2, { 11113, 11115 } }, { 3, { 12043, 11232 } }, { 1, { 11958, 11170, 16757 } }, { 2, { 400624, 29074, 11095, 11094 } }, { 3, { 1326079, 18462, 11252, 11255 } }, { 1, { 1312002, 11160, 11185 } }, { 2, { 11366, 11083, 11108, 11078 } }, { 3, { 400574, 11247, 11242 } }, { 1, { 11207, 11071, 11165, 11175 } }, { 2, { 11119, 11100, 11103 } }, { 3, { 11213, 400588, 1326083, 11210, 29441 } }, { 1, { 11070, 11189, 29438 } }, { 2, { 18459, 11069 } }, { 3, { 6057, 11237, 28574 } } }) do for _, id in ipairs(row[2]) do if sn.IsSpellKnown(id) == true then spec = row[1] break end end if spec ~= 0 then break end end local frost, fire, arcane = spec == 1, spec == 2, spec == 3 local frost_style = spec == 0 or spec == 1 if (arcane or fire) and sn.IsSpellKnown(6117) == true then return false end return not sn.HasBuff("player", 7302)]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 168,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_frostarmor02]],
      ["name"] = [[Frost Armor]],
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
    ["lua"] = [[local spec = 0 for _, row in ipairs({ { 1, { 11426 } }, { 2, { 11129 } }, { 3, { 12042 } }, { 1, { 11180 } }, { 2, { 11124 } }, { 3, { 15058 } }, { 1, { 12472, 400647, 400669, 400670, 11190 } }, { 2, { 11113, 11115 } }, { 3, { 12043, 11232 } }, { 1, { 11958, 11170, 16757 } }, { 2, { 400624, 29074, 11095, 11094 } }, { 3, { 1326079, 18462, 11252, 11255 } }, { 1, { 1312002, 11160, 11185 } }, { 2, { 11366, 11083, 11108, 11078 } }, { 3, { 400574, 11247, 11242 } }, { 1, { 11207, 11071, 11165, 11175 } }, { 2, { 11119, 11100, 11103 } }, { 3, { 11213, 400588, 1326083, 11210, 29441 } }, { 1, { 11070, 11189, 29438 } }, { 2, { 18459, 11069 } }, { 3, { 6057, 11237, 28574 } } }) do for _, id in ipairs(row[2]) do if sn.IsSpellKnown(id) == true then spec = row[1] break end end if spec ~= 0 then break end end local frost, fire, arcane = spec == 1, spec == 2, spec == 3 local frost_style = spec == 0 or spec == 1 if (arcane or fire) and sn.IsSpellKnown(6117) == true then return false end if sn.IsSpellKnown(7302) == true then return false end return not sn.HasBuff("player", 168)]],
  },
  [5] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return not sn.HasBuff("player", 11426) and mana >= 60]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 12051,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_purge]],
      ["name"] = [[Evocation]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return mana <= 35]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 10054,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/inv_misc_gem_ruby_01]],
      ["name"] = [[Conjure Mana Ruby]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return sn.HasManaGem() ~= true and mana >= 60]],
  },
  [8] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 10053,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/inv_misc_gem_opal_01]],
      ["name"] = [[Conjure Mana Citrine]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return sn.HasManaGem() ~= true and mana >= 60 and sn.IsSpellKnown(10054) ~= true]],
  },
  [9] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 3552,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/inv_misc_gem_emerald_02]],
      ["name"] = [[Conjure Mana Jade]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return sn.HasManaGem() ~= true and mana >= 60 and sn.IsSpellKnown(10054) ~= true and sn.IsSpellKnown(10053) ~= true]],
  },
  [10] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 759,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/inv_misc_gem_emerald_01]],
      ["name"] = [[Conjure Mana Agate]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return sn.HasManaGem() ~= true and mana >= 60 and sn.IsSpellKnown(10054) ~= true and sn.IsSpellKnown(10053) ~= true and sn.IsSpellKnown(3552) ~= true]],
  },
  [11] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 604,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_abolishmagic]],
      ["name"] = [[Dampen Magic]],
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
      ["buff"] = {
        ["absent"] = {
          ["id"] = 604,
        },
      },
    },
    ["target"] = {},
  },
  [12] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 1008,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_flashheal]],
      ["name"] = [[Amplify Magic]],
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
      ["buff"] = {
        ["absent"] = {
          ["id"] = 1008,
        },
      },
    },
    ["target"] = {},
  },

}