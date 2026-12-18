return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6603,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/inv_sword_04]],
      ["name"] = [[Auto Attack]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[if sn.IsAutoAttacking() or sn.HasWandEquipped() == true or sn.IsUnitFleeing("target") == true then return false end return sn.UnitExists("target") and sn.IsAlive("target") and sn.IsWithinDistance("player", "target", 5) == true]],
  },
  [2] = {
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
    ["player"] = {
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[return sn.IsUnitFleeing("player") == true]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = false,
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
    ["player"] = {
      ["combat"] = 1,
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 25,
      },
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local shielded = sn.HasBuff("player", 17) local can_shield = not shielded and not sn.HasDebuff("player", 6788) if not in_form or fight_ending or can_shield or mana < 20 then return false end local winning = attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") return attackers > 0 and not winning and (sn.IsSpellKnown(2061) == true or sn.IsSpellKnown(2054) == true)]],
  },
  [4] = {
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
      ["combat"] = 1,
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 30,
      },
    },
    ["target"] = {},
    ["lua"] = [[local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 return attackers > 0 and not fight_ending and not in_form]],
  },
  [5] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local shielded = sn.HasBuff("player", 17) local can_shield = not shielded and not sn.HasDebuff("player", 6788) if not can_shield or attackers == 0 or fight_ending then return false end if hp <= 60 then return true end if attackers == 1 and ttd < 6 then return false end return mana >= 15]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 14751,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_windwalkon]],
      ["name"] = [[Inner Focus]],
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
      ["combat"] = 1,
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 35,
      },
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local shadow = knows_any({ 15473, 15286, 15487, 15407, 15257, 15259, 1225139, 1309950, 1310076, 1326159 }) local disc = not shadow and knows_any({ 402174, 10060, 402000, 425280, 431622 }) local holy = not shadow and not disc and knows_any({ 20711, 401859, 1328569, 14901, 14898, 1317006, 14909 }) if not shadow and not disc and not holy then shadow = knows_any({ 15270, 15268, 15275, 15260, 15392, 15273, 17322, 15318 }) disc = not shadow and knows_any({ 14524, 14523, 14748, 14531, 14751, 14521, 14747, 14520, 14750, 18551, 1309969, 1225132, 1309957 }) holy = not shadow and not disc and knows_any({ 14913, 14908, 14889, 27900, 18530, 15237, 27811, 14892, 27789, 14912 }) end local healer = disc or holy local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local winning = attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") local line = healer and 60 or 50 local heal_want = hp <= line and not fight_ending and not in_form if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if winning then heal_want = false end end if not heal_want or mana > 30 or sn.HasBuff("player", 14751) then return false end return sn.IsSpellKnown(2061) == true or sn.IsSpellKnown(2054) == true or sn.IsSpellKnown(2050) == true]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 402174,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_penance]],
      ["name"] = [[Penance]],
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local shadow = knows_any({ 15473, 15286, 15487, 15407, 15257, 15259, 1225139, 1309950, 1310076, 1326159 }) local disc = not shadow and knows_any({ 402174, 10060, 402000, 425280, 431622 }) local holy = not shadow and not disc and knows_any({ 20711, 401859, 1328569, 14901, 14898, 1317006, 14909 }) if not shadow and not disc and not holy then shadow = knows_any({ 15270, 15268, 15275, 15260, 15392, 15273, 17322, 15318 }) disc = not shadow and knows_any({ 14524, 14523, 14748, 14531, 14751, 14521, 14747, 14520, 14750, 18551, 1309969, 1225132, 1309957 }) holy = not shadow and not disc and knows_any({ 14913, 14908, 14889, 27900, 18530, 15237, 27811, 14892, 27789, 14912 }) end local healer = disc or holy local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local casting = sn.UnitCastingInfo("player") or sn.UnitChannelInfo("player") local healing = false if casting ~= nil then for _, id in ipairs({ 2050, 2054, 2061, 402174 }) do if casting == sn.GetSpellName(id) then healing = true end end end local winning = attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") local line = healer and 60 or 50 local heal_want = hp <= line and not fight_ending and not in_form if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if winning then heal_want = false end end return heal_want and not healing]],
  },
  [8] = {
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
    ["player"] = {
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if fight_ending or sn.UnitClassification("target") == "worldboss" then return false end if melee >= 2 and hp <= 50 and not low_attacker then return true end return melee >= 1 and hp <= 25]],
  },
  [9] = {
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
    ["player"] = {
      ["combat"] = 1,
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 50,
      },
    },
    ["target"] = {},
    ["lua"] = [[local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return melee >= 1 and not fight_ending]],
  },
  [10] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1277324,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_powerinfusion_shadow]],
      ["name"] = [[Dark Sacrifice]],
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return mana <= 20 and hp >= 70 and not fight_ending]],
  },
  [11] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 15487,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_impphaseshift]],
      ["name"] = [[Silence]],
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
        ["max"] = 20,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return mana >= 15 and kick_due()]],
  },
  [12] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6346,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_excorcism]],
      ["name"] = [[Fear Ward]],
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[if sn.HasBuff("player", 6346) or not sn.UnitExists("target") then return false end local cast = sn.UnitCastingInfo("target") or sn.UnitChannelInfo("target") if not cast or sn.UnitCastingTarget("target", "player") ~= true then return false end local s = string.lower(cast) for _, w in ipairs({ "fear", "scream", "terrify", "howl", "horror", "panic" }) do if string.find(s, w, 1, true) then return true end end return false]],
  },
  [13] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1277331,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_chastise]],
      ["name"] = [[Chastise]],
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
        ["max"] = 20,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true if not has_target or thp > 25 or on_us or sn.UnitCreatureType("target") ~= "Humanoid" then return false end if sn.IsUnitStunned("target") == true or sn.IsUnitRooted("target") == true then return false end local speed = sn.UnitSpeed("target") return (speed or 0) > 0 and sn.IsFacing("target", "player") == false]],
  },
  [14] = {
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
      ["combat"] = 1,
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 70,
      },
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local shadow = knows_any({ 15473, 15286, 15487, 15407, 15257, 15259, 1225139, 1309950, 1310076, 1326159 }) local disc = not shadow and knows_any({ 402174, 10060, 402000, 425280, 431622 }) local holy = not shadow and not disc and knows_any({ 20711, 401859, 1328569, 14901, 14898, 1317006, 14909 }) if not shadow and not disc and not holy then shadow = knows_any({ 15270, 15268, 15275, 15260, 15392, 15273, 17322, 15318 }) disc = not shadow and knows_any({ 14524, 14523, 14748, 14531, 14751, 14521, 14747, 14520, 14750, 18551, 1309969, 1225132, 1309957 }) holy = not shadow and not disc and knows_any({ 14913, 14908, 14889, 27900, 18530, 15237, 27811, 14892, 27789, 14912 }) end local healer = disc or holy local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local winning = attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") local line = healer and 60 or 50 local heal_want = hp <= line and not fight_ending and not in_form if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if winning then heal_want = false end end if in_form or fight_ending or winning or attackers == 0 then return false end return not sn.HasBuff("player", 139, { player = true }) and mana >= 15]],
  },
  [15] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2061,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_flashheal]],
      ["name"] = [[Flash Heal]],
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local shadow = knows_any({ 15473, 15286, 15487, 15407, 15257, 15259, 1225139, 1309950, 1310076, 1326159 }) local disc = not shadow and knows_any({ 402174, 10060, 402000, 425280, 431622 }) local holy = not shadow and not disc and knows_any({ 20711, 401859, 1328569, 14901, 14898, 1317006, 14909 }) if not shadow and not disc and not holy then shadow = knows_any({ 15270, 15268, 15275, 15260, 15392, 15273, 17322, 15318 }) disc = not shadow and knows_any({ 14524, 14523, 14748, 14531, 14751, 14521, 14747, 14520, 14750, 18551, 1309969, 1225132, 1309957 }) holy = not shadow and not disc and knows_any({ 14913, 14908, 14889, 27900, 18530, 15237, 27811, 14892, 27789, 14912 }) end local healer = disc or holy local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local shielded = sn.HasBuff("player", 17) local can_shield = not shielded and not sn.HasDebuff("player", 6788) local casting = sn.UnitCastingInfo("player") or sn.UnitChannelInfo("player") local healing = false if casting ~= nil then for _, id in ipairs({ 2050, 2054, 2061, 402174 }) do if casting == sn.GetSpellName(id) then healing = true end end end local winning = attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") local line = healer and 60 or 50 local heal_want = hp <= line and not fight_ending and not in_form if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if winning then heal_want = false end end return heal_want and not healing and (hp <= 35 or (melee >= 1 and not shielded))]],
  },
  [16] = {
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local shadow = knows_any({ 15473, 15286, 15487, 15407, 15257, 15259, 1225139, 1309950, 1310076, 1326159 }) local disc = not shadow and knows_any({ 402174, 10060, 402000, 425280, 431622 }) local holy = not shadow and not disc and knows_any({ 20711, 401859, 1328569, 14901, 14898, 1317006, 14909 }) if not shadow and not disc and not holy then shadow = knows_any({ 15270, 15268, 15275, 15260, 15392, 15273, 17322, 15318 }) disc = not shadow and knows_any({ 14524, 14523, 14748, 14531, 14751, 14521, 14747, 14520, 14750, 18551, 1309969, 1225132, 1309957 }) holy = not shadow and not disc and knows_any({ 14913, 14908, 14889, 27900, 18530, 15237, 27811, 14892, 27789, 14912 }) end local healer = disc or holy local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local shielded = sn.HasBuff("player", 17) local can_shield = not shielded and not sn.HasDebuff("player", 6788) local casting = sn.UnitCastingInfo("player") or sn.UnitChannelInfo("player") local healing = false if casting ~= nil then for _, id in ipairs({ 2050, 2054, 2061, 402174 }) do if casting == sn.GetSpellName(id) then healing = true end end end local winning = attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") local line = healer and 60 or 50 local heal_want = hp <= line and not fight_ending and not in_form if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if winning then heal_want = false end end if not heal_want or healing then return false end return not (sn.IsSpellKnown(2061) == true and (hp <= 35 or (melee >= 1 and not shielded)))]],
  },
  [17] = {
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local shadow = knows_any({ 15473, 15286, 15487, 15407, 15257, 15259, 1225139, 1309950, 1310076, 1326159 }) local disc = not shadow and knows_any({ 402174, 10060, 402000, 425280, 431622 }) local holy = not shadow and not disc and knows_any({ 20711, 401859, 1328569, 14901, 14898, 1317006, 14909 }) if not shadow and not disc and not holy then shadow = knows_any({ 15270, 15268, 15275, 15260, 15392, 15273, 17322, 15318 }) disc = not shadow and knows_any({ 14524, 14523, 14748, 14531, 14751, 14521, 14747, 14520, 14750, 18551, 1309969, 1225132, 1309957 }) holy = not shadow and not disc and knows_any({ 14913, 14908, 14889, 27900, 18530, 15237, 27811, 14892, 27789, 14912 }) end local healer = disc or holy local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local casting = sn.UnitCastingInfo("player") or sn.UnitChannelInfo("player") local healing = false if casting ~= nil then for _, id in ipairs({ 2050, 2054, 2061, 402174 }) do if casting == sn.GetSpellName(id) then healing = true end end end local winning = attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") local line = healer and 60 or 50 local heal_want = hp <= line and not fight_ending and not in_form if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if winning then heal_want = false end end return heal_want and not healing and sn.IsSpellKnown(2054) ~= true]],
  },
  [18] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 401859,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_prayerofmendingtga]],
      ["name"] = [[Prayer of Mending]],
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
      ["combat"] = 1,
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 90,
      },
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 if in_form or fight_ending or attackers == 0 or mana < 30 then return false end if sn.HasBuff("player", 401859) then return false end return attackers >= 2 or ttd >= 6]],
  },
  [19] = {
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
  [20] = {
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
  [21] = {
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
  [22] = {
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
    ["player"] = {
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local shadow = knows_any({ 15473, 15286, 15487, 15407, 15257, 15259, 1225139, 1309950, 1310076, 1326159 }) local disc = not shadow and knows_any({ 402174, 10060, 402000, 425280, 431622 }) local holy = not shadow and not disc and knows_any({ 20711, 401859, 1328569, 14901, 14898, 1317006, 14909 }) if not shadow and not disc and not holy then shadow = knows_any({ 15270, 15268, 15275, 15260, 15392, 15273, 17322, 15318 }) disc = not shadow and knows_any({ 14524, 14523, 14748, 14531, 14751, 14521, 14747, 14520, 14750, 18551, 1309969, 1225132, 1309957 }) holy = not shadow and not disc and knows_any({ 14913, 14908, 14889, 27900, 18530, 15237, 27811, 14892, 27789, 14912 }) end local healer = disc or holy local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local winning = attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") local line = healer and 60 or 50 local heal_want = hp <= line and not fight_ending and not in_form if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if winning then heal_want = false end end return not in_form and not heal_want and mana >= 30]],
  },
  [23] = {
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
    ["player"] = {
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return not sn.HasBuff("player", 588) and mana >= 30 and melee <= 1]],
  },
  [24] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 10060,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_powerinfusion]],
      ["name"] = [[Power Infusion]],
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" if not has_target or ttd < 4 * 2 or sn.HasBuff("player", 10060) then return false end return matters and mana >= 30]],
  },
  [25] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20554,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/racial_troll_berserk]],
      ["name"] = [[Berserking]],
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return has_target and ttd >= 4 * 2 and (matters or ttd >= 20)]],
  },
  [26] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 9035,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_fingerofdeath]],
      ["name"] = [[Hex of Weakness]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return in_melee and on_us and matters and ttd >= 8 and mana >= 30 and not sn.HasDebuff("target", 9035)]],
  },
  [27] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1309595,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_demonicfortitude]],
      ["name"] = [[Shadow Word: Death]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true if not has_target or hp < 45 then return false end local mine, tmax = sn.UnitHealthMax("player") or 0, sn.UnitHealthMax("target") or 0 if mine <= 0 or tmax <= 100 then return false end local th = sn.UnitHealth("target") or 0 return th > 0 and th <= mine * 15 / 100]],
  },
  [28] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 14914,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_searinglight]],
      ["name"] = [[Holy Fire]],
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
        ["max"] = 30,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local shadow = knows_any({ 15473, 15286, 15487, 15407, 15257, 15259, 1225139, 1309950, 1310076, 1326159 }) local disc = not shadow and knows_any({ 402174, 10060, 402000, 425280, 431622 }) local holy = not shadow and not disc and knows_any({ 20711, 401859, 1328569, 14901, 14898, 1317006, 14909 }) if not shadow and not disc and not holy then shadow = knows_any({ 15270, 15268, 15275, 15260, 15392, 15273, 17322, 15318 }) disc = not shadow and knows_any({ 14524, 14523, 14748, 14531, 14751, 14521, 14747, 14520, 14750, 18551, 1309969, 1225132, 1309957 }) holy = not shadow and not disc and knows_any({ 14913, 14908, 14889, 27900, 18530, 15237, 27811, 14892, 27789, 14912 }) end local healer = disc or holy local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 if not has_target or on_us or attackers > 0 or thp < 90 or shadow or in_form then return false end if sn.HasDebuff("target", 14914, { player = true }) then return false end return mana >= 15 and not sn.IsMoving()]],
  },
  [29] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8092,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_unholyfrenzy]],
      ["name"] = [[Mind Blast]],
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
        ["max"] = 30,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local shadow = knows_any({ 15473, 15286, 15487, 15407, 15257, 15259, 1225139, 1309950, 1310076, 1326159 }) local disc = not shadow and knows_any({ 402174, 10060, 402000, 425280, 431622 }) local holy = not shadow and not disc and knows_any({ 20711, 401859, 1328569, 14901, 14898, 1317006, 14909 }) if not shadow and not disc and not holy then shadow = knows_any({ 15270, 15268, 15275, 15260, 15392, 15273, 17322, 15318 }) disc = not shadow and knows_any({ 14524, 14523, 14748, 14531, 14751, 14521, 14747, 14520, 14750, 18551, 1309969, 1225132, 1309957 }) holy = not shadow and not disc and knows_any({ 14913, 14908, 14889, 27900, 18530, 15237, 27811, 14892, 27789, 14912 }) end local healer = disc or holy local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 if not has_target or on_us or attackers > 0 or thp < 90 then return false end if not shadow and not in_form and sn.IsSpellKnown(14914) == true then return false end return mana >= 15]],
  },
  [30] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 589,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_shadowwordpain]],
      ["name"] = [[Shadow Word: Pain]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true if not has_target or ttd < 8 then return false end return not sn.HasDebuff("target", 589, { player = true }) and mana >= 15]],
  },
  [31] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 15286,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_unsummonbuilding]],
      ["name"] = [[Vampiric Embrace]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true if not has_target or ttd < 10 then return false end return not sn.HasDebuff("target", 15286, { player = true }) and mana >= 15]],
  },
  [32] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2944,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_devouringplague]],
      ["name"] = [[Devouring Plague]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" if not has_target or ttd < 12 or sn.HasDebuff("target", 2944, { player = true }) then return false end if matters or in_form or sn.IsSpellKnown(1309950) == true then return mana >= 30 end return mana >= 60]],
  },
  [33] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 10797,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_arcane_starfire]],
      ["name"] = [[Starshards]],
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
        ["max"] = 30,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true return has_target and ttd >= 6 and mana >= 15 and not sn.IsMoving()]],
  },
  [34] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 402174,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_penance]],
      ["name"] = [[Penance]],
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
        ["max"] = 30,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local wand = sn.HasWandEquipped() == true and sn.IsSpellKnown(5019) == true local spend_line = 15 if wand then spend_line = in_form and 25 or 50 end local spend = mana >= spend_line return has_target and spend and ttd >= 2 and hp > 60]],
  },
  [35] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 14751,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_windwalkon]],
      ["name"] = [[Inner Focus]],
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local wand = sn.HasWandEquipped() == true and sn.IsSpellKnown(5019) == true local spend_line = 15 if wand then spend_line = in_form and 25 or 50 end local spend = mana >= spend_line local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" if not has_target or not spend or sn.HasBuff("player", 14751) or ttd < 4 * 2 then return false end return matters and sn.IsCastable(8092, "target") == true]],
  },
  [36] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8092,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_unholyfrenzy]],
      ["name"] = [[Mind Blast]],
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
        ["max"] = 30,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local wand = sn.HasWandEquipped() == true and sn.IsSpellKnown(5019) == true local spend_line = 15 if wand then spend_line = in_form and 25 or 50 end local spend = mana >= spend_line return has_target and spend and ttd >= 2]],
  },
  [37] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 14914,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_searinglight]],
      ["name"] = [[Holy Fire]],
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
        ["max"] = 30,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local shadow = knows_any({ 15473, 15286, 15487, 15407, 15257, 15259, 1225139, 1309950, 1310076, 1326159 }) local disc = not shadow and knows_any({ 402174, 10060, 402000, 425280, 431622 }) local holy = not shadow and not disc and knows_any({ 20711, 401859, 1328569, 14901, 14898, 1317006, 14909 }) if not shadow and not disc and not holy then shadow = knows_any({ 15270, 15268, 15275, 15260, 15392, 15273, 17322, 15318 }) disc = not shadow and knows_any({ 14524, 14523, 14748, 14531, 14751, 14521, 14747, 14520, 14750, 18551, 1309969, 1225132, 1309957 }) holy = not shadow and not disc and knows_any({ 14913, 14908, 14889, 27900, 18530, 15237, 27811, 14892, 27789, 14912 }) end local healer = disc or holy local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local wand = sn.HasWandEquipped() == true and sn.IsSpellKnown(5019) == true local spend_line = 15 if wand then spend_line = in_form and 25 or 50 end local spend = mana >= spend_line if not holy or in_form or not has_target or ttd < 8 or sn.IsMoving() then return false end return spend and not sn.HasDebuff("target", 14914, { player = true })]],
  },
  [38] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 15237,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_holynova]],
      ["name"] = [[Holy Nova]],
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 if in_form or mana < 30 then return false end local n = 0 for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.IsWithinDistance("player", u, 10) == true and sn.GetTimeToDie(u) >= 4 then n = n + 1 end end return n >= 3]],
  },
  [39] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 15407,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_siphonmana]],
      ["name"] = [[Mind Flay]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local function locked(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) > 1.5 end local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local wand = sn.HasWandEquipped() == true and sn.IsSpellKnown(5019) == true local spend_line = 15 if wand then spend_line = in_form and 25 or 50 end local spend = mana >= spend_line return has_target and spend and ttd >= 1 and not locked(15407)]],
  },
  [40] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 585,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_holysmite]],
      ["name"] = [[Smite]],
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
        ["max"] = 30,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local function locked(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) > 1.5 end local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local wand = sn.HasWandEquipped() == true and sn.IsSpellKnown(5019) == true local spend_line = 15 if wand then spend_line = in_form and 25 or 50 end local spend = mana >= spend_line if not has_target or in_form or ttd < 2 or locked(585) then return false end if sn.IsSpellKnown(15407) == true and not locked(15407) then return false end return spend]],
  },
  [41] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5019,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_shootwand]],
      ["name"] = [[Shoot]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local in_form = sn.HasBuff("player", 15473) or (sn.GetShapeshiftForm() or 0) ~= 0 local wand = sn.HasWandEquipped() == true and sn.IsSpellKnown(5019) == true local spend_line = 15 if wand then spend_line = in_form and 25 or 50 end local spend = mana >= spend_line return wand and not sn.IsCurrentSpell(5019)]],
  },

}