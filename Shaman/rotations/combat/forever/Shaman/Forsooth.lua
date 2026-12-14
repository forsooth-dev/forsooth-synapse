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
    ["lua"] = [[return not sn.IsAutoAttacking()]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 16188,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_ravenform]],
      ["name"] = [[Nature's Swiftness]],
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
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return not fight_ending and not sn.HasBuff("player", 16188) and sn.IsCastable(331) == true]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 331,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_magicimmunity]],
      ["name"] = [[Healing Wave]],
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
    ["lua"] = [[return sn.HasBuff("player", 16188)]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20549,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_warstomp]],
      ["name"] = [[War Stomp]],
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
      ["combat"] = 1,
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 40,
      },
    },
    ["target"] = {},
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if melee == 0 or fight_ending or sn.UnitClassification("target") == "worldboss" then return false end return sn.IsCastable(8004) == true or sn.IsCastable(331) == true]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5730,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_stoneclawtotem]],
      ["name"] = [[Stoneclaw Totem]],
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
        ["value"] = 60,
      },
    },
    ["target"] = {},
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return melee >= 2 and not fight_ending and not low_attacker]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 16190,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_summonwaterelemental]],
      ["name"] = [[Mana Tide Totem]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return mana <= 25 and (attackers >= 2 or ttd >= 20)]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8042,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_earthshock]],
      ["name"] = [[Earth Shock]],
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
    ["lua"] = [[local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return kick_due()]],
  },
  [8] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8056,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_frostshock]],
      ["name"] = [[Frost Shock]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true if not has_target or thp > 25 or on_us or sn.UnitClassification("target") == "worldboss" then return false end if sn.IsUnitStunned("target") == true or sn.IsUnitRooted("target") == true then return false end local speed = sn.UnitSpeed("target") return (speed or 0) > 0 and sn.IsFacing("target", "player") == false]],
  },
  [9] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1239242,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_riptide]],
      ["name"] = [[Riptide]],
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
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return not fight_ending and not sn.HasBuff("player", 1239242)]],
  },
  [10] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8004,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_healingwavelesser]],
      ["name"] = [[Lesser Healing Wave]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(331) or casting == sn.GetSpellName(8004)) local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end return heal_want and not healing and (melee >= 1 or sn.IsSpellKnown(331) ~= true)]],
  },
  [11] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 331,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_magicimmunity]],
      ["name"] = [[Healing Wave]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(331) or casting == sn.GetSpellName(8004)) local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end return heal_want and not healing and (melee == 0 or sn.IsSpellKnown(8004) ~= true)]],
  },
  [12] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 526,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_nullifypoison]],
      ["name"] = [[Cure Poison]],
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
    ["lua"] = [[if sn.GetTimeToDie("player") < 3 then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local kind = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if kind == "Poison" then return true end end return false]],
  },
  [13] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2870,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_removedisease]],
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
    ["lua"] = [[if sn.GetTimeToDie("player") < 3 then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local kind = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if kind == "Disease" then return true end end return false]],
  },
  [14] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return not sn.HasBuff("player", 408510) and mana >= 15]],
  },
  [15] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 if sn.IsSpellKnown(408510) == true then return false end return not sn.HasBuff("player", 324) and mana >= 15]],
  },
  [16] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster local slot = sn.GetEnchantableWeaponSlot() return slot == 16 and melee_build and mana >= 30]],
  },
  [17] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster local slot = sn.GetEnchantableWeaponSlot() if slot == nil then return false end return (caster or slot == 17) and mana >= 30]],
  },
  [18] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster local slot = sn.GetEnchantableWeaponSlot() if slot == nil then return false end local better if caster or slot == 17 then better = sn.IsSpellKnown(8024) == true else better = sn.IsSpellKnown(8232) == true end return not better and mana >= 30]],
  },
  [19] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 425336,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_bloodlust]],
      ["name"] = [[Rage of the Farseer]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return in_melee and (matters or ttd >= 20)]],
  },
  [20] = {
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return has_target and ttd >= 4 * 2 and (matters or ttd >= 20)]],
  },
  [21] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20572,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/racial_orc_berserkerstrength]],
      ["name"] = [[Blood Fury]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return in_melee and ttd >= 4 * 2 and (matters or ttd >= 20)]],
  },
  [22] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 16166,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_wispheal]],
      ["name"] = [[Lightning Mastery]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return has_target and mana >= 15 and (matters or ttd >= 20)]],
  },
  [23] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8190,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_selfdestruct]],
      ["name"] = [[Magma Totem]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local now = GetTime() local function totem_age(slot) local have, _, start = sn.GetTotemInfo(slot) if not have then return nil end return now - (start or now) end local fire_age, earth_age, water_age = totem_age(1), totem_age(2), totem_age(3) local function stale(age) return age == nil or age > 30 end local in_magma = 0 for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.IsAlive(u) and sn.IsWithinDistance("player", u, 8) == true then in_magma = in_magma + 1 end end return in_magma >= 3 and stale(fire_age) and mana >= 15 and not fight_ending]],
  },
  [24] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 3599,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_searingtotem]],
      ["name"] = [[Searing Totem]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local now = GetTime() local function totem_age(slot) local have, _, start = sn.GetTotemInfo(slot) if not have then return nil end return now - (start or now) end local fire_age, earth_age, water_age = totem_age(1), totem_age(2), totem_age(3) local function stale(age) return age == nil or age > 30 end if not has_target or thp < 75 or ttd < 10 or not stale(fire_age) then return false end if sn.IsWithinDistance("player", "target", 20) ~= true then return false end if caster then return mana >= 30 end return matters and mana >= 30]],
  },
  [25] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8071,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_stoneskintotem]],
      ["name"] = [[Stoneskin Totem]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster local now = GetTime() local function totem_age(slot) local have, _, start = sn.GetTotemInfo(slot) if not have then return nil end return now - (start or now) end local fire_age, earth_age, water_age = totem_age(1), totem_age(2), totem_age(3) local function stale(age) return age == nil or age > 30 end return melee_build and melee >= 3 and stale(earth_age) and mana >= 15 and not fight_ending]],
  },
  [26] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8075,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_earthbindtotem]],
      ["name"] = [[Strength of Earth Totem]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local now = GetTime() local function totem_age(slot) local have, _, start = sn.GetTotemInfo(slot) if not have then return nil end return now - (start or now) end local fire_age, earth_age, water_age = totem_age(1), totem_age(2), totem_age(3) local function stale(age) return age == nil or age > 30 end if not melee_build or not in_melee or melee >= 3 then return false end return matters and thp >= 75 and stale(earth_age) and mana >= 30]],
  },
  [27] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 370,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_purge]],
      ["name"] = [[Purge]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" if not matters or mana < 30 or ttd < 4 * 2 then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitBuff("target", i) if not name then return false end local kind = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if kind == "Magic" then return true end end return false]],
  },
  [28] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 403,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_lightning]],
      ["name"] = [[Lightning Bolt]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local mw = sn.GetBuffInfo("player", 408505) local mw_stacks = (mw and mw.count) or 0 return mw_stacks >= 5 and ttd >= 1]],
  },
  [29] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 17364,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_sealofmight]],
      ["name"] = [[Stormstrike]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true return mana >= 15 and ttd >= 1]],
  },
  [30] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8050,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_flameshock]],
      ["name"] = [[Flame Shock]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster if sn.HasDebuff("target", 8050) or thp < 50 or ttd < 10 then return false end if caster or sn.IsSpellKnown(1223030) == true then return mana >= 15 end return mana >= 30]],
  },
  [31] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 421,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_chainlightning]],
      ["name"] = [[Chain Lightning]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster if not caster or ttd < 4 then return false end if sn.HasBuff("player", 16166) then return true end local n = sn.GetNumEnemiesNearUnit("target") return mana >= 30 and n ~= nil and (n[10] or 0) >= 2]],
  },
  [32] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 408507,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_shaman_lavalash]],
      ["name"] = [[Lava Lash]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true return mana >= 15 and ttd >= 1]],
  },
  [33] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8042,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_earthshock]],
      ["name"] = [[Earth Shock]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster if caster then if mana < 15 then return false end return in_melee or thp <= 20 or ttd <= 3 end if ttd < 4 then return false end if sn.IsSpellKnown(1223030) == true then return mana >= 15 end return mana >= 30]],
  },
  [34] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 408341,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_sealoffire]],
      ["name"] = [[Fire Nova]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local now = GetTime() local function totem_age(slot) local have, _, start = sn.GetTotemInfo(slot) if not have then return nil end return now - (start or now) end local fire_age, earth_age, water_age = totem_age(1), totem_age(2), totem_age(3) local function stale(age) return age == nil or age > 30 end return fire_age ~= nil and fire_age <= 45 and near >= 2 and mana >= 30 and not fight_ending]],
  },
  [35] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 403,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_lightning]],
      ["name"] = [[Lightning Bolt]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local resto = knows_any({ 408510, 1239242, 16190, 1325256, 16188 }) local ele = not resto and knows_any({ 16166, 16120, 1222988, 16089 }) local enh = not resto and not ele and knows_any({ 17364, 16255, 415140, 17485, 16266, 16256, 16268, 30812, 16262, 1223030, 1223031, 408498, 425336 }) if not resto and not ele and not enh then ele = knows_any({ 16039, 16035, 16038, 16164, 16040, 16086, 29062 }) resto = not ele and knows_any({ 16179, 16181, 16182, 16176, 16178, 16173, 16187, 16194, 1223033 }) end local caster = ele or resto local melee_build = not caster if ttd < 1 then return false end if caster then return mana >= 15 or not on_us end if on_us or sn.IsWithinDistance("player", "target", 8) == true then return false end return mana >= 30]],
  },

}