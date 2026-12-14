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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 if sn.IsAutoAttacking() or sn.IsStealthed() == true then return false end return not (sn.HasBuff("player", 11327) == true and hp < 60)]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1856,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_vanish]],
      ["name"] = [[Vanish]],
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
        ["value"] = 20,
      },
    },
    ["target"] = {},
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local attackers, melee, near, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local winning = attackers == 1 and on_us and ttd * 1.5 < sn.GetTimeToDie("player") if attackers == 0 or fight_ending or winning or sn.PlayerHasDoT() == true or sn.IsStealthed() == true then return false end return attackers >= 2 or elite or sn.GetTimeToDie("player") < ttd]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 14185,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_antishadow]],
      ["name"] = [[Preparation]],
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
        ["value"] = 20,
      },
    },
    ["target"] = {},
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local attackers, melee, near, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local winning = attackers == 1 and on_us and ttd * 1.5 < sn.GetTimeToDie("player") if attackers == 0 or fight_ending or winning or sn.PlayerHasDoT() == true or sn.IsStealthed() == true then return false end if not (attackers >= 2 or elite or sn.GetTimeToDie("player") < ttd) then return false end local _, left = sn.GetSpellCooldown(1856) return sn.IsSpellKnown(1856) == true and (left or 0) > 10]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5277,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_shadowward]],
      ["name"] = [[Evasion]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local attackers, melee, near, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local winning = attackers == 1 and on_us and ttd * 1.5 < sn.GetTimeToDie("player") if melee == 0 or fight_ending or sn.HasBuff("player", 5277) or sn.IsStealthed() == true then return false end if melee >= 2 then return hp <= 80 end if elite then return hp <= 65 end return hp <= 45 and not winning]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 408,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_kidneyshot]],
      ["name"] = [[Kidney Shot]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local attackers, melee, near, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local winning = attackers == 1 and on_us and ttd * 1.5 < sn.GetTimeToDie("player") if hp > 40 or cp < 2 or winning or fight_ending or sn.IsStealthed() == true then return false end if not on_us or sn.IsUnitStunned("target") == true or sn.UnitClassification("target") == "worldboss" then return false end return ttd > 3]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1766,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_kick]],
      ["name"] = [[Kick]],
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
    ["lua"] = [[local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return sn.IsStealthed() ~= true and kick_due()]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1776,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_gouge]],
      ["name"] = [[Gouge]],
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
    ["lua"] = [[local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end if sn.IsStealthed() == true or (sn.IsSpellKnown(1766) == true and sn.IsSpellOffCD(1766) == true) then return false end return sn.IsFacing("target", "player") == true and kick_due()]],
  },
  [8] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 408,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_kidneyshot]],
      ["name"] = [[Kidney Shot]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end if cp < 1 or sn.IsStealthed() == true then return false end if sn.IsSpellKnown(1766) == true and sn.IsSpellOffCD(1766) == true then return false end if sn.IsSpellKnown(1776) == true and sn.IsSpellOffCD(1776) == true and sn.IsFacing("target", "player") == true then return false end return kick_due()]],
  },
  [9] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 408,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_kidneyshot]],
      ["name"] = [[Kidney Shot]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true if not has_target or cp < 1 or thp > 25 or on_us or sn.UnitClassification("target") == "worldboss" then return false end if sn.IsUnitStunned("target") == true then return false end return (sn.UnitSpeed("target") or 0) > 0 and sn.IsFacing("target", "player") == false]],
  },
  [10] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 2764,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_throw]],
      ["name"] = [[Throw]],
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
      ["los"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true if not has_target or in_melee or thp > 25 or on_us or sn.UnitClassification("target") == "worldboss" then return false end return (sn.UnitSpeed("target") or 0) > 0 and sn.IsFacing("target", "player") == false and sn.IsSpellUsable(2764) == true]],
  },
  [11] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 14183,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_possession]],
      ["name"] = [[Premeditation]],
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
      ["los"] = 1,
    },
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true return sn.IsStealthed() == true and cp == 0 and has_target and ttd >= 4]],
  },
  [12] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1833,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_cheapshot]],
      ["name"] = [[Cheap Shot]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil return open_with == "cheap"]],
  },
  [13] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 703,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_garrote]],
      ["name"] = [[Garrote]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil return open_with == "garrote"]],
  },
  [14] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8676,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_ambush]],
      ["name"] = [[Ambush]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil return open_with == "ambush"]],
  },
  [15] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1784,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_stealth]],
      ["name"] = [[Stealth]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 if not has_target or on_us or sn.IsStealthed() == true or sn.InCombat("player") == true then return false end if sn.PlayerHasDoT() == true then return false end if not (sn.IsSpellKnown(703) == true or sn.IsSpellKnown(1833) == true or (dagger and sn.IsSpellKnown(8676) == true)) then return false end local yd = math.min(30, 15 + 2 * math.max(0, (sn.UnitLevel("target") or 0) - level)) return sn.IsWithinDistance("player", "target", yd) == true]],
  },
  [16] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 14251,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_challange]],
      ["name"] = [[Riposte]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true return sn.IsStealthed() ~= true and has_target and ttd >= 1 and sn.IsSpellUsable(14251) == true]],
  },
  [17] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 13877,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_punishingblow]],
      ["name"] = [[Blade Flurry]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local attackers, melee, near, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil if busy or not in_melee or fight_ending or sn.HasBuff("player", 13877) then return false end if near >= 2 then return sn.GetFightRemains() >= 8 end return t_elite and ttd >= 20]],
  },
  [18] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 13750,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_shadowworddominate]],
      ["name"] = [[Adrenaline Rush]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local attackers, melee, near, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or t_elite local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil if busy or not in_melee or fight_ending or energy > 50 then return false end return matters or ttd >= 20]],
  },
  [19] = {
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local attackers, melee, near, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or t_elite local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil return not busy and in_melee and ttd >= 4 * 2 and (matters or ttd >= 20)]],
  },
  [20] = {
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local attackers, melee, near, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or t_elite local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil return not busy and in_melee and ttd >= 4 * 2 and (matters or ttd >= 20)]],
  },
  [21] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 14177,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_ice_lament]],
      ["name"] = [[Cold Blood]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil local t_normal = has_target and sn.UnitClassification("target") == "normal" and (sn.UnitLevel("target") or 0) <= (sn.UnitLevel("player") or 60) + 1 local execute = has_target and cp >= 2 and (ttd <= 3 or (t_normal and cp * 6 >= thp)) local snd_left = sn.UnitBuffExpiration("player", 5171) local snd_up = sn.HasBuff("player", 5171) == true local snd_cp = math.max(cp, 2) local snd_life = #(sn.GetObjects("Targeting Player") or {}) >= 2 and sn.GetFightRemains() or ttd local snd_worth = snd_life >= 9 + 3 * (math.min(snd_cp, 5) - 1) + -4 local snd_fine = snd_up or sn.IsSpellKnown(5171) ~= true or not snd_worth if busy or not in_melee or cp < finish_cp or ttd < 8 or sn.HasBuff("player", 14177) then return false end return snd_fine and energy >= sn.GetSpellCost(2098)]],
  },
  [22] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5171,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_slicedice]],
      ["name"] = [[Slice and Dice]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil local t_normal = has_target and sn.UnitClassification("target") == "normal" and (sn.UnitLevel("target") or 0) <= (sn.UnitLevel("player") or 60) + 1 local execute = has_target and cp >= 2 and (ttd <= 3 or (t_normal and cp * 6 >= thp)) local snd_left = sn.UnitBuffExpiration("player", 5171) local snd_up = sn.HasBuff("player", 5171) == true local snd_cp = math.max(cp, 2) local snd_life = #(sn.GetObjects("Targeting Player") or {}) >= 2 and sn.GetFightRemains() or ttd local snd_worth = snd_life >= 9 + 3 * (math.min(snd_cp, 5) - 1) + -4 local snd_fine = snd_up or sn.IsSpellKnown(5171) ~= true or not snd_worth if busy or not has_target or cp < 2 or execute then return false end if snd_up and (snd_left <= 0 or snd_left > 2) then return false end return snd_worth]],
  },
  [23] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1316709,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_criticalstrike]],
      ["name"] = [[Death Mark]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil local t_normal = has_target and sn.UnitClassification("target") == "normal" and (sn.UnitLevel("target") or 0) <= (sn.UnitLevel("player") or 60) + 1 local execute = has_target and cp >= 2 and (ttd <= 3 or (t_normal and cp * 6 >= thp)) local snd_left = sn.UnitBuffExpiration("player", 5171) local snd_up = sn.HasBuff("player", 5171) == true local snd_cp = math.max(cp, 2) local snd_life = #(sn.GetObjects("Targeting Player") or {}) >= 2 and sn.GetFightRemains() or ttd local snd_worth = snd_life >= 9 + 3 * (math.min(snd_cp, 5) - 1) + -4 local snd_fine = snd_up or sn.IsSpellKnown(5171) ~= true or not snd_worth if busy or cp < 4 or execute or not snd_fine or ttd < 10 then return false end if sn.HasDebuff("target", 1316709, { player = true }) then return false end if cp >= 5 then return true end return sn.UnitDebuffExpiration("target", 703, { player = true }) >= 4 or sn.UnitDebuffExpiration("target", 1943, { player = true }) >= 4]],
  },
  [24] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1943,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_rupture]],
      ["name"] = [[Rupture]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil local t_normal = has_target and sn.UnitClassification("target") == "normal" and (sn.UnitLevel("target") or 0) <= (sn.UnitLevel("player") or 60) + 1 local execute = has_target and cp >= 2 and (ttd <= 3 or (t_normal and cp * 6 >= thp)) local snd_left = sn.UnitBuffExpiration("player", 5171) local snd_up = sn.HasBuff("player", 5171) == true local snd_cp = math.max(cp, 2) local snd_life = #(sn.GetObjects("Targeting Player") or {}) >= 2 and sn.GetFightRemains() or ttd local snd_worth = snd_life >= 9 + 3 * (math.min(snd_cp, 5) - 1) + -4 local snd_fine = snd_up or sn.IsSpellKnown(5171) ~= true or not snd_worth if busy or execute or not snd_fine or not bleed_ok then return false end local splatter = sn.IsSpellKnown(1329256) == true local need if sub and sn.IsSpellKnown(16511) == true then need = 3 elseif assa and splatter then need = finish_cp else return false end if cp < need then return false end local dur = 6 + 2 * cp + (splatter and 6 or 0) if ttd < math.max(20, dur) then return false end if not sn.HasDebuff("target", 1943, { player = true }) then return true end local left = sn.UnitDebuffExpiration("target", 1943, { player = true }) return left > 0 and left <= 1]],
  },
  [25] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8647,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_riposte]],
      ["name"] = [[Expose Armor]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil local t_normal = has_target and sn.UnitClassification("target") == "normal" and (sn.UnitLevel("target") or 0) <= (sn.UnitLevel("player") or 60) + 1 local execute = has_target and cp >= 2 and (ttd <= 3 or (t_normal and cp * 6 >= thp)) local snd_left = sn.UnitBuffExpiration("player", 5171) local snd_up = sn.HasBuff("player", 5171) == true local snd_cp = math.max(cp, 2) local snd_life = #(sn.GetObjects("Targeting Player") or {}) >= 2 and sn.GetFightRemains() or ttd local snd_worth = snd_life >= 9 + 3 * (math.min(snd_cp, 5) - 1) + -4 local snd_fine = snd_up or sn.IsSpellKnown(5171) ~= true or not snd_worth if busy or cp < 5 or not snd_up or not t_elite or ttd < 25 then return false end return not sn.HasDebuff("target", 8647)]],
  },
  [26] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2098,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_eviscerate]],
      ["name"] = [[Eviscerate]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil local t_normal = has_target and sn.UnitClassification("target") == "normal" and (sn.UnitLevel("target") or 0) <= (sn.UnitLevel("player") or 60) + 1 local execute = has_target and cp >= 2 and (ttd <= 3 or (t_normal and cp * 6 >= thp)) local snd_left = sn.UnitBuffExpiration("player", 5171) local snd_up = sn.HasBuff("player", 5171) == true local snd_cp = math.max(cp, 2) local snd_life = #(sn.GetObjects("Targeting Player") or {}) >= 2 and sn.GetFightRemains() or ttd local snd_worth = snd_life >= 9 + 3 * (math.min(snd_cp, 5) - 1) + -4 local snd_fine = snd_up or sn.IsSpellKnown(5171) ~= true or not snd_worth if busy or not has_target then return false end return execute or cp >= finish_cp]],
  },
  [27] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1329283,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_theblackarrow]],
      ["name"] = [[Shank]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil if busy or not has_target or ttd < 1 then return false end if cp > 3 and sn.IsSpellKnown(1329286) == true then return false end return energy_max - energy >= 15]],
  },
  [28] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 14278,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_curse]],
      ["name"] = [[Ghostly Strike]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil return not busy and has_target and cp < 5 and not ghostly and ttd >= 6]],
  },
  [29] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 399956,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_shadowstrikes]],
      ["name"] = [[Mutilate]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil return not busy and has_target and cp <= 3 and ttd >= 1 and dagger and sn.IsSpellUsable(399956) == true]],
  },
  [30] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 16511,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_lifedrain]],
      ["name"] = [[Hemorrhage]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil return not busy and has_target and cp < 5 and ttd >= 1]],
  },
  [31] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 53,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_backstab]],
      ["name"] = [[Backstab]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil if busy or not has_target or cp >= 5 or ttd < 1 or not behind or not dagger then return false end if sn.IsSpellKnown(16511) == true then return false end if cp <= 3 and sn.IsSpellUsable(399956) == true then return false end return sn.IsSpellUsable(53) == true]],
  },
  [32] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1752,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_ritualofsacrifice]],
      ["name"] = [[Sinister Strike]],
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
    ["lua"] = [[local _, energy, energy_max = sn.GetEnergy("player") energy = tonumber(energy) or 100 energy_max = tonumber(energy_max) or 100 local cp = sn.GetCombopoints() or 0 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 local tclass = has_target and sn.UnitClassification("target") or "normal" local t_elite = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local stealthed = sn.IsStealthed() == true local ghostly = sn.HasBuff("player", 1329326) == true local hold = sn.HasBuff("player", 11327) == true and hp < 60 local ctype = has_target and sn.UnitCreatureType("target") or nil local bleed_ok = has_target and ctype ~= "Elemental" and ctype ~= "Mechanical" local open_with = nil if (stealthed or ghostly) and has_target and cp < 5 and not hold then local cs_ok = stealthed and sn.IsSpellKnown(1833) == true local gar_ok = sn.IsSpellKnown(703) == true and (behind or sn.IsSpellKnown(14082) == true) and ttd >= 12 and bleed_ok and not sn.HasDebuff("target", 703, { player = true }) local amb_ok = sn.IsSpellKnown(8676) == true and behind and dagger and sn.IsSpellUsable(8676) == true local big = t_elite or #(sn.GetObjects("Targeting Player") or {}) >= 2 or (sn.UnitLevel("target") or 0) >= (sn.UnitLevel("player") or 60) + 2 if big and cs_ok then open_with = "cheap" elseif sub then open_with = (gar_ok and "garrote") or (amb_ok and "ambush") or (cs_ok and "cheap") or nil elseif assa then open_with = (amb_ok and "ambush") or (cs_ok and "cheap") or (gar_ok and "garrote") or nil else open_with = (cs_ok and "cheap") or (gar_ok and "garrote") or (amb_ok and "ambush") or nil end end local busy = hold or open_with ~= nil if busy or not has_target or cp >= 5 or ttd < 1 then return false end if sn.IsSpellKnown(16511) == true then return false end if dagger and cp <= 3 and sn.IsSpellUsable(399956) == true then return false end if dagger and behind and cp <= 3 and sn.IsSpellUsable(53) == true then return false end return true]],
  },

}