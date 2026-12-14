return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 706,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_ragingscream]],
      ["name"] = [[Demon Armor]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return not sn.HasBuff("player", 706) and true]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 687,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_ragingscream]],
      ["name"] = [[Demon Skin]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 if sn.IsSpellKnown(706) == true then return false end return not sn.HasBuff("player", 687) and true]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 427733,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_summonfelguard]],
      ["name"] = [[Summon Felguard]],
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true return want == "Felguard" and want_id == 427733 and not have_want and want_ready]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 712,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_summonsuccubus]],
      ["name"] = [[Summon Succubus]],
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true return want == "Sayaad" and want_id == 712 and not have_want and want_ready]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 713,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_summonsuccubus]],
      ["name"] = [[Summon Incubus]],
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true return want == "Sayaad" and want_id == 713 and not have_want and want_ready]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 697,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_summonvoidwalker]],
      ["name"] = [[Summon Voidwalker]],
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true return want == "Voidwalker" and want_id == 697 and not have_want and want_ready]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 691,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_summonfelhunter]],
      ["name"] = [[Summon Felhunter]],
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true return want == "Felhunter" and want_id == 691 and not have_want and want_ready]],
  },
  [8] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 688,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_summonimp]],
      ["name"] = [[Summon Imp]],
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true return not pet_out and (want == "Imp" or not want_ready)]],
  },
  [9] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19028,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_gathershadows]],
      ["name"] = [[Soul Link]],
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
    ["lua"] = [[local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true return pet_out and not sn.HasBuff("player", 19028)]],
  },
  [10] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 17767,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_antishadow]],
      ["name"] = [[Consume Shadows]],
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
    ["player"] = {},
    ["target"] = {},
    ["lua"] = [[local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true return pet_name == "Voidwalker" and pet_hp > 0 and pet_hp < 70 and not sn.HasBuff("pet", 17767)]],
  },
  [11] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 755,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_lifedrain]],
      ["name"] = [[Health Funnel]],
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
    ["player"] = {
      ["health"] = {
        ["operator"] = [[>]],
        ["value"] = 70,
      },
    },
    ["target"] = {},
    ["lua"] = [[local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true if not pet_out or pet_hp <= 0 or pet_hp >= 50 then return false end if pet_name == "Voidwalker" and sn.IsSpellKnown(17767) == true then return false end return sn.IsWithinDistance("player", "pet", 20) == true]],
  },
  [12] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6201,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/inv_stone_04]],
      ["name"] = [[Create Healthstone]],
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
    ["lua"] = [[return sn.HasHealthstone() ~= true and sn.IsSpellUsable(6201) == true]],
  },
  [13] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1454,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_burningspirit]],
      ["name"] = [[Life Tap]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 return hp > 75 and mana < 90]],
  },

}