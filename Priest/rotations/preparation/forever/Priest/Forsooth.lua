return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1243,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_wordfortitude]],
      ["name"] = [[Power Word: Fortitude]],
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
    ["lua"] = [[return sn.UnitBuffExpiration("player", 1243) < 60 and not sn.HasBuff("player", 21562)]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 588,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_innerfire]],
      ["name"] = [[Inner Fire]],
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
    ["lua"] = [[return not sn.HasBuff("player", 588)]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 14752,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_divinespirit]],
      ["name"] = [[Divine Spirit]],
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
    ["lua"] = [[return sn.UnitBuffExpiration("player", 14752) < 60 and not sn.HasBuff("player", 27681)]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2652,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_deadofnight]],
      ["name"] = [[Touch of Weakness]],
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
    ["lua"] = [[return not sn.HasBuff("player", 2652)]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 18137,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_lightningshield]],
      ["name"] = [[Shadowguard]],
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
    ["lua"] = [[return not sn.HasBuff("player", 18137)]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 976,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_antishadow]],
      ["name"] = [[Shadow Protection]],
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
    ["lua"] = [[return sn.UnitBuffExpiration("player", 976) < 60 and not sn.HasBuff("player", 27683)]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 527,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_dispelmagic]],
      ["name"] = [[Dispel Magic]],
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
    ["lua"] = [[if sn.GetTimeToDie("player") < 3 then return false end for i = 1, 40 do local dname, _, _, a, b = sn.UnitDebuff("player", i) if not dname then return false end local dkind = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if dkind == "Magic" then return true end end return false]],
  },
  [8] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 552,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_nullifydisease]],
      ["name"] = [[Abolish Disease]],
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
    ["lua"] = [[if sn.HasBuff("player", 552) or sn.IsSpellUsable(552) ~= true then return false end if sn.GetTimeToDie("player") < 3 then return false end for i = 1, 40 do local dname, _, _, a, b = sn.UnitDebuff("player", i) if not dname then return false end local dkind = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if dkind == "Disease" then return true end end return false]],
  },
  [9] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 528,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_nullifydisease]],
      ["name"] = [[Cure Disease]],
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
    ["lua"] = [[if sn.IsSpellKnown(552) == true or sn.IsSpellUsable(528) ~= true then return false end if sn.GetTimeToDie("player") < 3 then return false end for i = 1, 40 do local dname, _, _, a, b = sn.UnitDebuff("player", i) if not dname then return false end local dkind = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if dkind == "Disease" then return true end end return false]],
  },
  [10] = {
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
        ["value"] = 80,
      },
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 return not in_form and mana >= 30 and not sn.HasBuff("player", 139, { player = true })]],
  },
  [11] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2054,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_heal]],
      ["name"] = [[Heal]],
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
    ["player"] = {
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 60,
      },
    },
    ["target"] = {},
    ["lua"] = [[local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 return not in_form]],
  },
  [12] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2050,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_lesserheal]],
      ["name"] = [[Lesser Heal]],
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
    ["player"] = {
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 60,
      },
    },
    ["target"] = {},
    ["lua"] = [[local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 return not in_form and sn.IsSpellKnown(2054) ~= true]],
  },
  [13] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 15473,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_shadowform]],
      ["name"] = [[Shadowform]],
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
    ["lua"] = [[local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 return not in_form]],
  },
  [14] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local shielded = sn.HasBuff("player", 17) local can_shield = not shielded and not sn.HasDebuff("player", 6788) if not can_shield or mana < 40 then return false end return sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") and sn.IsWithinDistance("player", "target", 40) == true]],
  },

}