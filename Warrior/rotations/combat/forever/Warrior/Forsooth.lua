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
      ["id"] = 2457,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_offensivestance]],
      ["name"] = [[Battle Stance]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local prot = sn.IsSpellKnown(23922) == true local arms = not prot and sn.IsSpellKnown(12294) == true local fury = not prot and not arms and sn.IsSpellKnown(23881) == true if not prot and not arms and not fury then prot = knows_any({ 16538, 29787, 12809, 1310317, 12975, 1310316 }) fury = not prot and knows_any({ 12319, 1310315, 12328 }) arms = not prot and not fury and knows_any({ 12292, 1290261, 12862, 1289682, 12296, 1310222 }) if not prot and not fury and not arms then arms = knows_any({ 12282, 16462, 12286, 12285, 12295, 12290, 12289, 12163, 16493, 12834 }) prot = not arms and knows_any({ 12301, 12298, 12962, 12297, 12797, 12287, 12313, 12792, 12308, 12311, 12312 }) fury = not arms and not prot and knows_any({ 12320, 12323, 16487, 1323963, 23584, 12317, 20502, 20504, 1323967, 12321, 1323964, 12322, 20500, 1329554 }) end end if not prot and not fury then arms = true end local matters = elite or attackers >= 2 or elite_target or (has_target and (sn.UnitLevel("target") or 0) >= level + 2) local home = 1 if prot and sn.IsSpellKnown(71) == true and (sn.IsSpellKnown(6572) == true or matters or hp <= 60) then home = 2 end if fury and sn.IsSpellKnown(2458) == true and (sn.IsSpellKnown(1680) == true or sn.IsSpellKnown(23881) == true) then home = 3 end local idle = attackers == 0 and not on_us local _, charge_cd = sn.GetSpellCooldown(100) local charge_ready = sn.IsSpellKnown(100) == true and (charge_cd or 0) <= 1.5 local vanguard = sn.IsSpellKnown(1310317) == true local want = home if idle and charge_ready and not in_melee and not (vanguard and home == 2) then want = 1 end local _, ret_cd = sn.GetSpellCooldown(20230) local ret_want = melee >= 3 and hp <= 60 and not fight_ending and sn.IsSpellKnown(20230) == true and (ret_cd or 0) <= 1.5 if ret_want then want = 1 end local keep = 0 if sn.IsSpellKnown(1310185) == true then keep = 10 end if sn.IsSpellKnown(12295) == true then keep = keep + 3 end local swap_ok = idle or ret_want or rage - keep <= 15 return want == 1 and stance ~= 1 and swap_ok]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 71,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_defensivestance]],
      ["name"] = [[Defensive Stance]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local prot = sn.IsSpellKnown(23922) == true local arms = not prot and sn.IsSpellKnown(12294) == true local fury = not prot and not arms and sn.IsSpellKnown(23881) == true if not prot and not arms and not fury then prot = knows_any({ 16538, 29787, 12809, 1310317, 12975, 1310316 }) fury = not prot and knows_any({ 12319, 1310315, 12328 }) arms = not prot and not fury and knows_any({ 12292, 1290261, 12862, 1289682, 12296, 1310222 }) if not prot and not fury and not arms then arms = knows_any({ 12282, 16462, 12286, 12285, 12295, 12290, 12289, 12163, 16493, 12834 }) prot = not arms and knows_any({ 12301, 12298, 12962, 12297, 12797, 12287, 12313, 12792, 12308, 12311, 12312 }) fury = not arms and not prot and knows_any({ 12320, 12323, 16487, 1323963, 23584, 12317, 20502, 20504, 1323967, 12321, 1323964, 12322, 20500, 1329554 }) end end if not prot and not fury then arms = true end local matters = elite or attackers >= 2 or elite_target or (has_target and (sn.UnitLevel("target") or 0) >= level + 2) local home = 1 if prot and sn.IsSpellKnown(71) == true and (sn.IsSpellKnown(6572) == true or matters or hp <= 60) then home = 2 end if fury and sn.IsSpellKnown(2458) == true and (sn.IsSpellKnown(1680) == true or sn.IsSpellKnown(23881) == true) then home = 3 end local idle = attackers == 0 and not on_us local _, charge_cd = sn.GetSpellCooldown(100) local charge_ready = sn.IsSpellKnown(100) == true and (charge_cd or 0) <= 1.5 local vanguard = sn.IsSpellKnown(1310317) == true local want = home if idle and charge_ready and not in_melee and not (vanguard and home == 2) then want = 1 end local _, ret_cd = sn.GetSpellCooldown(20230) local ret_want = melee >= 3 and hp <= 60 and not fight_ending and sn.IsSpellKnown(20230) == true and (ret_cd or 0) <= 1.5 if ret_want then want = 1 end local keep = 0 if sn.IsSpellKnown(1310185) == true then keep = 10 end if sn.IsSpellKnown(12295) == true then keep = keep + 3 end local swap_ok = idle or ret_want or rage - keep <= 15 return want == 2 and stance ~= 2 and swap_ok]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2458,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_racial_avatar]],
      ["name"] = [[Berserker Stance]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local prot = sn.IsSpellKnown(23922) == true local arms = not prot and sn.IsSpellKnown(12294) == true local fury = not prot and not arms and sn.IsSpellKnown(23881) == true if not prot and not arms and not fury then prot = knows_any({ 16538, 29787, 12809, 1310317, 12975, 1310316 }) fury = not prot and knows_any({ 12319, 1310315, 12328 }) arms = not prot and not fury and knows_any({ 12292, 1290261, 12862, 1289682, 12296, 1310222 }) if not prot and not fury and not arms then arms = knows_any({ 12282, 16462, 12286, 12285, 12295, 12290, 12289, 12163, 16493, 12834 }) prot = not arms and knows_any({ 12301, 12298, 12962, 12297, 12797, 12287, 12313, 12792, 12308, 12311, 12312 }) fury = not arms and not prot and knows_any({ 12320, 12323, 16487, 1323963, 23584, 12317, 20502, 20504, 1323967, 12321, 1323964, 12322, 20500, 1329554 }) end end if not prot and not fury then arms = true end local matters = elite or attackers >= 2 or elite_target or (has_target and (sn.UnitLevel("target") or 0) >= level + 2) local home = 1 if prot and sn.IsSpellKnown(71) == true and (sn.IsSpellKnown(6572) == true or matters or hp <= 60) then home = 2 end if fury and sn.IsSpellKnown(2458) == true and (sn.IsSpellKnown(1680) == true or sn.IsSpellKnown(23881) == true) then home = 3 end local idle = attackers == 0 and not on_us local _, charge_cd = sn.GetSpellCooldown(100) local charge_ready = sn.IsSpellKnown(100) == true and (charge_cd or 0) <= 1.5 local vanguard = sn.IsSpellKnown(1310317) == true local want = home if idle and charge_ready and not in_melee and not (vanguard and home == 2) then want = 1 end local _, ret_cd = sn.GetSpellCooldown(20230) local ret_want = melee >= 3 and hp <= 60 and not fight_ending and sn.IsSpellKnown(20230) == true and (ret_cd or 0) <= 1.5 if ret_want then want = 1 end local keep = 0 if sn.IsSpellKnown(1310185) == true then keep = 10 end if sn.IsSpellKnown(12295) == true then keep = keep + 3 end local swap_ok = idle or ret_want or rage - keep <= 15 return want == 3 and stance ~= 3 and swap_ok]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 100,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_charge]],
      ["name"] = [[Charge]],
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
        ["max"] = 25,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local stance = sn.GetStance() or 1 if sn.IsWithinDistance("player", "target", 8) == true then return false end return stance == 1 or (stance == 2 and sn.IsSpellKnown(1310317) == true)]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20252,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_sprint]],
      ["name"] = [[Intercept]],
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
        ["max"] = 25,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local stance = sn.GetStance() or 1 return stance == 3 and sn.IsWithinDistance("player", "target", 8) ~= true]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1259718,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_charm]],
      ["name"] = [[Will to Survive]],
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
    ["lua"] = [[if sn.IsUnitStunned("player") ~= true then return false end local now = GetTime() for i = 1, 40 do local name, _, _, _, _, duration, expiration = sn.UnitDebuff("player", i) if not name then return false end if (duration or 0) > 2 and (expiration or 0) - now >= 0.5 then return true end end return false]],
  },
  [8] = {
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local dying = hp < 20 or (hp < 50 and sn.GetTimeToDie("player") < 3) return dying and active > 0]],
  },
  [9] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 871,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_shieldwall]],
      ["name"] = [[Shield Wall]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local stance = sn.GetStance() or 1 local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local dying = hp < 20 or (hp < 50 and sn.GetTimeToDie("player") < 3) if not dying or active == 0 or stance ~= 2 or sn.HasBuff("player", 12976) then return false end return sn.IsCastable(12975) ~= true]],
  },
  [10] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20230,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_challange]],
      ["name"] = [[Retaliation]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local prot = sn.IsSpellKnown(23922) == true local arms = not prot and sn.IsSpellKnown(12294) == true local fury = not prot and not arms and sn.IsSpellKnown(23881) == true if not prot and not arms and not fury then prot = knows_any({ 16538, 29787, 12809, 1310317, 12975, 1310316 }) fury = not prot and knows_any({ 12319, 1310315, 12328 }) arms = not prot and not fury and knows_any({ 12292, 1290261, 12862, 1289682, 12296, 1310222 }) if not prot and not fury and not arms then arms = knows_any({ 12282, 16462, 12286, 12285, 12295, 12290, 12289, 12163, 16493, 12834 }) prot = not arms and knows_any({ 12301, 12298, 12962, 12297, 12797, 12287, 12313, 12792, 12308, 12311, 12312 }) fury = not arms and not prot and knows_any({ 12320, 12323, 16487, 1323963, 23584, 12317, 20502, 20504, 1323967, 12321, 1323964, 12322, 20500, 1329554 }) end end if not prot and not fury then arms = true end local matters = elite or attackers >= 2 or elite_target or (has_target and (sn.UnitLevel("target") or 0) >= level + 2) local home = 1 if prot and sn.IsSpellKnown(71) == true and (sn.IsSpellKnown(6572) == true or matters or hp <= 60) then home = 2 end if fury and sn.IsSpellKnown(2458) == true and (sn.IsSpellKnown(1680) == true or sn.IsSpellKnown(23881) == true) then home = 3 end local idle = attackers == 0 and not on_us local _, charge_cd = sn.GetSpellCooldown(100) local charge_ready = sn.IsSpellKnown(100) == true and (charge_cd or 0) <= 1.5 local vanguard = sn.IsSpellKnown(1310317) == true local want = home if idle and charge_ready and not in_melee and not (vanguard and home == 2) then want = 1 end local _, ret_cd = sn.GetSpellCooldown(20230) local ret_want = melee >= 3 and hp <= 60 and not fight_ending and sn.IsSpellKnown(20230) == true and (ret_cd or 0) <= 1.5 if ret_want then want = 1 end local keep = 0 if sn.IsSpellKnown(1310185) == true then keep = 10 end if sn.IsSpellKnown(12295) == true then keep = keep + 3 end local swap_ok = idle or ret_want or rage - keep <= 15 return ret_want and stance == 1]],
  },
  [11] = {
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
    ["player"] = {
      ["combat"] = 1,
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 30,
      },
    },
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
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local fight_n, all_n = sn.GetNumEnemiesNearUnit("player", true) local adds = 0 if fight_n and all_n then adds = math.max(0, (all_n[25] or 0) - (fight_n[25] or 0)) end if melee < 2 or fight_ending or adds > 0 then return false end return not (melee >= 3 and sn.IsCastable(20230) == true)]],
  },
  [12] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20594,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_unholystrength]],
      ["name"] = [[Stoneform]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if hp <= 40 and melee >= 1 and not fight_ending then return true end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local kind = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if kind == "Poison" or kind == "Disease" then return true end end return false]],
  },
  [13] = {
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
        ["value"] = 50,
      },
    },
    ["target"] = {},
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return melee >= 2 and not fight_ending and not low_attacker]],
  },
  [14] = {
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
  [15] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 18499,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_ancestralguardian]],
      ["name"] = [[Berserker Rage]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local matters = elite or attackers >= 2 or elite_target or (has_target and (sn.UnitLevel("target") or 0) >= level + 2) if stance ~= 3 or sn.HasBuff("player", 18499) then return false end if has_target then local cast = sn.UnitCastingInfo("target") or sn.UnitChannelInfo("target") if cast and (sn.UnitCastingTarget("target", "player") == true or sn.IsWithinDistance("player", "target", 10) == true) then local s = string.lower(cast) for _, w in ipairs({ "fear", "terrify", "horrif", "scream", "howl", "panic", "cower" }) do if string.find(s, w, 1, true) then return true end end end end return sn.IsSpellKnown(20500) == true and in_melee and rage < 40 and matters]],
  },
  [16] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 72,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_shieldbash]],
      ["name"] = [[Shield Bash]],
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
    ["lua"] = [[local stance = sn.GetStance() or 1 local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return stance ~= 3 and kick_due()]],
  },
  [17] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6552,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/inv_gauntlets_04]],
      ["name"] = [[Pummel]],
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
    ["lua"] = [[local stance = sn.GetStance() or 1 local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return stance == 3 and kick_due()]],
  },
  [18] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 12809,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_thunderbolt]],
      ["name"] = [[Concussion Blow]],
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
    ["lua"] = [[local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return kick_due() and sn.IsCastable(72, "target") ~= true and sn.IsCastable(6552, "target") ~= true]],
  },
  [19] = {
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
    ["player"] = {},
    ["target"] = {
      ["alive"] = 1,
      ["attackable"] = 1,
      ["distance"] = {
        ["max"] = 8,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return kick_due() and sn.IsCastable(72, "target") ~= true and sn.IsCastable(6552, "target") ~= true and sn.IsCastable(12809, "target") ~= true]],
  },
  [20] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1715,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" if stance == 2 or not has_target or thp > 25 or on_us or tclass == "worldboss" then return false end if sn.IsUnitStunned("target") == true or sn.IsUnitRooted("target") == true or sn.HasDebuff("target", 1715) then return false end local speed = sn.UnitSpeed("target") return (speed or 0) > 0 and sn.IsFacing("target", "player") == false]],
  },
  [21] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1715,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" if stance == 2 or not has_target or thp > 30 or tclass == "worldboss" then return false end if sn.UnitCreatureType("target") ~= "Humanoid" or sn.HasDebuff("target", 1715) or ttd < 3 then return false end local fight_n, all_n = sn.GetNumEnemiesNearUnit("target", true) return fight_n ~= nil and all_n ~= nil and (all_n[25] or 0) > (fight_n[25] or 0)]],
  },
  [22] = {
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
      ["combat"] = 1,
      ["health"] = {
        ["operator"] = [[>]],
        ["value"] = 40,
      },
    },
    ["target"] = {},
    ["lua"] = [[local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return rage < 25 and (attackers > 0 or in_melee) and not fight_ending]],
  },
  [23] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2565,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_defend]],
      ["name"] = [[Shield Block]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function cost(id, d) local v = sn.GetSpellCost(id) if type(v) ~= "number" or v <= 0 or v > 100 then return d end return v end local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, cd = sn.GetSpellCooldown(id) return (cd or 0) <= 1.5 end if stance ~= 2 or melee == 0 or fight_ending or sn.HasBuff("player", 2565) then return false end if ready(6572) and sn.IsSpellUsable(6572) == true and rage < cost(6572, 5) + cost(2565, 10) then return false end if sn.IsSpellKnown(12298) == true then return true end return melee >= 2 or elite or hp <= 60]],
  },
  [24] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 12328,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_deathpact]],
      ["name"] = [[Death Wish]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local matters = elite or attackers >= 2 or elite_target or (has_target and (sn.UnitLevel("target") or 0) >= level + 2) return in_melee and ttd >= 4 * 2 and (matters or ttd >= 30)]],
  },
  [25] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1719,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_criticalstrike]],
      ["name"] = [[Recklessness]],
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
        ["operator"] = [[>]],
        ["value"] = 50,
      },
    },
    ["target"] = {},
    ["lua"] = [[local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return stance == 3 and in_melee and elite_target and ttd >= 30]],
  },
  [26] = {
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local matters = elite or attackers >= 2 or elite_target or (has_target and (sn.UnitLevel("target") or 0) >= level + 2) return in_melee and ttd >= 4 * 2 and (matters or ttd >= 30)]],
  },
  [27] = {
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local matters = elite or attackers >= 2 or elite_target or (has_target and (sn.UnitLevel("target") or 0) >= level + 2) return in_melee and ttd >= 4 * 2 and (matters or ttd >= 30)]],
  },
  [28] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 12292,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_slicedice]],
      ["name"] = [[Sweeping Strikes]],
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
    ["lua"] = [[local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return stance ~= 2 and melee >= 2 and ttd >= 4 * 1.5 and not fight_ending]],
  },
  [29] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 402927,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_devastate]],
      ["name"] = [[Victory Rush]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 if not sn.HasBuff("player", 402975) then return false end return hp <= 90 or sn.UnitBuffExpiration("player", 402975) <= 4 or rage < 15]],
  },
  [30] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5308,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/inv_sword_48]],
      ["name"] = [[Execute]],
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
    ["lua"] = [[local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return stance ~= 2 and thp <= 20 and ttd >= 1.5]],
  },
  [31] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 7384,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_meleedamage]],
      ["name"] = [[Overpower]],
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
    ["lua"] = [[local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return stance == 1 and ttd >= 1 and sn.IsSpellUsable(7384) == true]],
  },
  [32] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6572,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_revenge]],
      ["name"] = [[Revenge]],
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
    ["lua"] = [[local stance = sn.GetStance() or 1 return stance == 2 and sn.IsSpellUsable(6572) == true]],
  },
  [33] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 23922,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/inv_shield_05]],
      ["name"] = [[Shield Slam]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return ttd >= 1]],
  },
  [34] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 12294,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_savageblow]],
      ["name"] = [[Mortal Strike]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return ttd >= 1]],
  },
  [35] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 23881,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_bloodlust]],
      ["name"] = [[Bloodthirst]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return ttd >= 1]],
  },
  [36] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1680,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_whirlwind]],
      ["name"] = [[Whirlwind]],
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
    ["lua"] = [[local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return stance == 3 and in_melee and ttd >= 1]],
  },
  [37] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6343,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_thunderclap]],
      ["name"] = [[Thunder Clap]],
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
    ["lua"] = [[local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if stance == 3 or fight_ending then return false end if near >= 4 then return true end if near >= 2 then for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.IsAlive(u) and sn.IsWithinDistance("player", u, 8) == true and not sn.HasDebuff(u, 6343) then return true end end return false end return elite_target and in_melee and on_us and not sn.HasDebuff("target", 6343) and ttd >= 4 * 2]],
  },
  [38] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1160,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_warcry]],
      ["name"] = [[Demoralizing Shout]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if fight_ending or not (melee >= 2 or (elite and in_melee)) then return false end if has_target and sn.UnitDebuffExpiration("target", 1160) > 3 then return false end local fight_n, all_n = sn.GetNumEnemiesNearUnit("player", true) return not (fight_n and all_n and (all_n[10] or 0) > (fight_n[10] or 0))]],
  },
  [39] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6673,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_battleshout]],
      ["name"] = [[Battle Shout]],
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
    ["lua"] = [[local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function cost(id, d) local v = sn.GetSpellCost(id) if type(v) ~= "number" or v <= 0 or v > 100 then return d end return v end local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, cd = sn.GetSpellCooldown(id) return (cd or 0) <= 1.5 end local ctype = has_target and sn.UnitCreatureType("target") or nil local rend_due = in_melee and stance ~= 3 and sn.IsSpellKnown(772) == true and not sn.HasDebuff("target", 772) and ttd >= 9 and thp >= 40 and ctype ~= "Elemental" and ctype ~= "Mechanical" local reserve = 0 if in_melee then if ready(12294) then reserve = reserve + cost(12294, 30) end if ready(23881) then reserve = reserve + cost(23881, 30) end if ready(23922) then reserve = reserve + cost(23922, 20) end if stance == 3 and ready(1680) then reserve = reserve + cost(1680, 25) end if stance == 1 and ready(7384) and sn.IsSpellUsable(7384) == true then reserve = reserve + cost(7384, 5) end if stance == 2 and ready(6572) and sn.IsSpellUsable(6572) == true then reserve = reserve + cost(6572, 5) end end if stance == 2 and melee > 0 and ready(2565) and not sn.HasBuff("player", 2565) then reserve = reserve + cost(2565, 10) end local shout_due = sn.IsSpellKnown(6673) == true and sn.UnitBuffExpiration("player", 6673) < 3 local sunder_due = elite_target and in_melee and sn.IsSpellKnown(7386) == true and sn.UnitDebuffExpiration("target", 7386) < 10 local fillers = (rend_due and cost(772, 10) or 0) + (shout_due and cost(6673, 10) or 0) + (sunder_due and cost(7386, 15) or 0) local execute_phase = has_target and thp <= 20 and stance ~= 2 and sn.IsSpellKnown(5308) == true return shout_due and not fight_ending and rage >= cost(6673, 10) + reserve]],
  },
  [40] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 772,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_gouge]],
      ["name"] = [[Rend]],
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
      ["debuff"] = {
        ["absent"] = {
          ["id"] = 772,
        },
      },
      ["distance"] = {
        ["max"] = 5,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function cost(id, d) local v = sn.GetSpellCost(id) if type(v) ~= "number" or v <= 0 or v > 100 then return d end return v end local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, cd = sn.GetSpellCooldown(id) return (cd or 0) <= 1.5 end local ctype = has_target and sn.UnitCreatureType("target") or nil local rend_due = in_melee and stance ~= 3 and sn.IsSpellKnown(772) == true and not sn.HasDebuff("target", 772) and ttd >= 9 and thp >= 40 and ctype ~= "Elemental" and ctype ~= "Mechanical" local reserve = 0 if in_melee then if ready(12294) then reserve = reserve + cost(12294, 30) end if ready(23881) then reserve = reserve + cost(23881, 30) end if ready(23922) then reserve = reserve + cost(23922, 20) end if stance == 3 and ready(1680) then reserve = reserve + cost(1680, 25) end if stance == 1 and ready(7384) and sn.IsSpellUsable(7384) == true then reserve = reserve + cost(7384, 5) end if stance == 2 and ready(6572) and sn.IsSpellUsable(6572) == true then reserve = reserve + cost(6572, 5) end end if stance == 2 and melee > 0 and ready(2565) and not sn.HasBuff("player", 2565) then reserve = reserve + cost(2565, 10) end local shout_due = sn.IsSpellKnown(6673) == true and sn.UnitBuffExpiration("player", 6673) < 3 local sunder_due = elite_target and in_melee and sn.IsSpellKnown(7386) == true and sn.UnitDebuffExpiration("target", 7386) < 10 local fillers = (rend_due and cost(772, 10) or 0) + (shout_due and cost(6673, 10) or 0) + (sunder_due and cost(7386, 15) or 0) local execute_phase = has_target and thp <= 20 and stance ~= 2 and sn.IsSpellKnown(5308) == true return rend_due and not execute_phase and rage >= cost(772, 10) + reserve]],
  },
  [41] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1240193,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_decisivestrike]],
      ["name"] = [[Slam]],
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
        ["max"] = 5,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function cost(id, d) local v = sn.GetSpellCost(id) if type(v) ~= "number" or v <= 0 or v > 100 then return d end return v end local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, cd = sn.GetSpellCooldown(id) return (cd or 0) <= 1.5 end local ctype = has_target and sn.UnitCreatureType("target") or nil local rend_due = in_melee and stance ~= 3 and sn.IsSpellKnown(772) == true and not sn.HasDebuff("target", 772) and ttd >= 9 and thp >= 40 and ctype ~= "Elemental" and ctype ~= "Mechanical" local reserve = 0 if in_melee then if ready(12294) then reserve = reserve + cost(12294, 30) end if ready(23881) then reserve = reserve + cost(23881, 30) end if ready(23922) then reserve = reserve + cost(23922, 20) end if stance == 3 and ready(1680) then reserve = reserve + cost(1680, 25) end if stance == 1 and ready(7384) and sn.IsSpellUsable(7384) == true then reserve = reserve + cost(7384, 5) end if stance == 2 and ready(6572) and sn.IsSpellUsable(6572) == true then reserve = reserve + cost(6572, 5) end end if stance == 2 and melee > 0 and ready(2565) and not sn.HasBuff("player", 2565) then reserve = reserve + cost(2565, 10) end local shout_due = sn.IsSpellKnown(6673) == true and sn.UnitBuffExpiration("player", 6673) < 3 local sunder_due = elite_target and in_melee and sn.IsSpellKnown(7386) == true and sn.UnitDebuffExpiration("target", 7386) < 10 local fillers = (rend_due and cost(772, 10) or 0) + (shout_due and cost(6673, 10) or 0) + (sunder_due and cost(7386, 15) or 0) local execute_phase = has_target and thp <= 20 and stance ~= 2 and sn.IsSpellKnown(5308) == true if sn.IsSpellKnown(12862) ~= true or sn.IsMoving() or execute_phase or ttd < 4 then return false end return rage >= cost(1240193, 15) + reserve]],
  },
  [42] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1310222,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/inv_spear_04]],
      ["name"] = [[Spearing Strike]],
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
    ["lua"] = [[local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function cost(id, d) local v = sn.GetSpellCost(id) if type(v) ~= "number" or v <= 0 or v > 100 then return d end return v end local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, cd = sn.GetSpellCooldown(id) return (cd or 0) <= 1.5 end local ctype = has_target and sn.UnitCreatureType("target") or nil local rend_due = in_melee and stance ~= 3 and sn.IsSpellKnown(772) == true and not sn.HasDebuff("target", 772) and ttd >= 9 and thp >= 40 and ctype ~= "Elemental" and ctype ~= "Mechanical" local reserve = 0 if in_melee then if ready(12294) then reserve = reserve + cost(12294, 30) end if ready(23881) then reserve = reserve + cost(23881, 30) end if ready(23922) then reserve = reserve + cost(23922, 20) end if stance == 3 and ready(1680) then reserve = reserve + cost(1680, 25) end if stance == 1 and ready(7384) and sn.IsSpellUsable(7384) == true then reserve = reserve + cost(7384, 5) end if stance == 2 and ready(6572) and sn.IsSpellUsable(6572) == true then reserve = reserve + cost(6572, 5) end end if stance == 2 and melee > 0 and ready(2565) and not sn.HasBuff("player", 2565) then reserve = reserve + cost(2565, 10) end local shout_due = sn.IsSpellKnown(6673) == true and sn.UnitBuffExpiration("player", 6673) < 3 local sunder_due = elite_target and in_melee and sn.IsSpellKnown(7386) == true and sn.UnitDebuffExpiration("target", 7386) < 10 local fillers = (rend_due and cost(772, 10) or 0) + (shout_due and cost(6673, 10) or 0) + (sunder_due and cost(7386, 15) or 0) local execute_phase = has_target and thp <= 20 and stance ~= 2 and sn.IsSpellKnown(5308) == true if stance ~= 1 or execute_phase then return false end local kind = sn.UnitCreatureType("target") if kind == "Giant" or kind == "Dragonkin" then return rage >= cost(1310222, 15) + reserve end return rage >= 60]],
  },
  [43] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 7386,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_sunder]],
      ["name"] = [[Sunder Armor]],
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
    ["lua"] = [[local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function cost(id, d) local v = sn.GetSpellCost(id) if type(v) ~= "number" or v <= 0 or v > 100 then return d end return v end local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, cd = sn.GetSpellCooldown(id) return (cd or 0) <= 1.5 end local ctype = has_target and sn.UnitCreatureType("target") or nil local rend_due = in_melee and stance ~= 3 and sn.IsSpellKnown(772) == true and not sn.HasDebuff("target", 772) and ttd >= 9 and thp >= 40 and ctype ~= "Elemental" and ctype ~= "Mechanical" local reserve = 0 if in_melee then if ready(12294) then reserve = reserve + cost(12294, 30) end if ready(23881) then reserve = reserve + cost(23881, 30) end if ready(23922) then reserve = reserve + cost(23922, 20) end if stance == 3 and ready(1680) then reserve = reserve + cost(1680, 25) end if stance == 1 and ready(7384) and sn.IsSpellUsable(7384) == true then reserve = reserve + cost(7384, 5) end if stance == 2 and ready(6572) and sn.IsSpellUsable(6572) == true then reserve = reserve + cost(6572, 5) end end if stance == 2 and melee > 0 and ready(2565) and not sn.HasBuff("player", 2565) then reserve = reserve + cost(2565, 10) end local shout_due = sn.IsSpellKnown(6673) == true and sn.UnitBuffExpiration("player", 6673) < 3 local sunder_due = elite_target and in_melee and sn.IsSpellKnown(7386) == true and sn.UnitDebuffExpiration("target", 7386) < 10 local fillers = (rend_due and cost(772, 10) or 0) + (shout_due and cost(6673, 10) or 0) + (sunder_due and cost(7386, 15) or 0) local execute_phase = has_target and thp <= 20 and stance ~= 2 and sn.IsSpellKnown(5308) == true if not elite_target or ttd < 4 or execute_phase then return false end if rage < cost(7386, 15) + reserve then return false end if not sn.HasDebuff("target", 7386) or sn.UnitDebuffExpiration("target", 7386) < 10 then return true end local d = sn.GetDebuffInfo("target", 7386) return (d and d.count or 5) < 5]],
  },
  [44] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 676,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_disarm]],
      ["name"] = [[Disarm]],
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
    ["lua"] = [[local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function cost(id, d) local v = sn.GetSpellCost(id) if type(v) ~= "number" or v <= 0 or v > 100 then return d end return v end local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, cd = sn.GetSpellCooldown(id) return (cd or 0) <= 1.5 end local ctype = has_target and sn.UnitCreatureType("target") or nil local rend_due = in_melee and stance ~= 3 and sn.IsSpellKnown(772) == true and not sn.HasDebuff("target", 772) and ttd >= 9 and thp >= 40 and ctype ~= "Elemental" and ctype ~= "Mechanical" local reserve = 0 if in_melee then if ready(12294) then reserve = reserve + cost(12294, 30) end if ready(23881) then reserve = reserve + cost(23881, 30) end if ready(23922) then reserve = reserve + cost(23922, 20) end if stance == 3 and ready(1680) then reserve = reserve + cost(1680, 25) end if stance == 1 and ready(7384) and sn.IsSpellUsable(7384) == true then reserve = reserve + cost(7384, 5) end if stance == 2 and ready(6572) and sn.IsSpellUsable(6572) == true then reserve = reserve + cost(6572, 5) end end if stance == 2 and melee > 0 and ready(2565) and not sn.HasBuff("player", 2565) then reserve = reserve + cost(2565, 10) end local shout_due = sn.IsSpellKnown(6673) == true and sn.UnitBuffExpiration("player", 6673) < 3 local sunder_due = elite_target and in_melee and sn.IsSpellKnown(7386) == true and sn.UnitDebuffExpiration("target", 7386) < 10 local fillers = (rend_due and cost(772, 10) or 0) + (shout_due and cost(6673, 10) or 0) + (sunder_due and cost(7386, 15) or 0) local execute_phase = has_target and thp <= 20 and stance ~= 2 and sn.IsSpellKnown(5308) == true if stance ~= 2 or not elite_target or ttd < 15 then return false end if sn.UnitCreatureType("target") ~= "Humanoid" or sn.HasDebuff("target", 676) then return false end return rage >= cost(676, 20) + reserve]],
  },
  [45] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 845,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_cleave]],
      ["name"] = [[Cleave]],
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
    ["lua"] = [[local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function cost(id, d) local v = sn.GetSpellCost(id) if type(v) ~= "number" or v <= 0 or v > 100 then return d end return v end local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, cd = sn.GetSpellCooldown(id) return (cd or 0) <= 1.5 end local ctype = has_target and sn.UnitCreatureType("target") or nil local rend_due = in_melee and stance ~= 3 and sn.IsSpellKnown(772) == true and not sn.HasDebuff("target", 772) and ttd >= 9 and thp >= 40 and ctype ~= "Elemental" and ctype ~= "Mechanical" local reserve = 0 if in_melee then if ready(12294) then reserve = reserve + cost(12294, 30) end if ready(23881) then reserve = reserve + cost(23881, 30) end if ready(23922) then reserve = reserve + cost(23922, 20) end if stance == 3 and ready(1680) then reserve = reserve + cost(1680, 25) end if stance == 1 and ready(7384) and sn.IsSpellUsable(7384) == true then reserve = reserve + cost(7384, 5) end if stance == 2 and ready(6572) and sn.IsSpellUsable(6572) == true then reserve = reserve + cost(6572, 5) end end if stance == 2 and melee > 0 and ready(2565) and not sn.HasBuff("player", 2565) then reserve = reserve + cost(2565, 10) end local shout_due = sn.IsSpellKnown(6673) == true and sn.UnitBuffExpiration("player", 6673) < 3 local sunder_due = elite_target and in_melee and sn.IsSpellKnown(7386) == true and sn.UnitDebuffExpiration("target", 7386) < 10 local fillers = (rend_due and cost(772, 10) or 0) + (shout_due and cost(6673, 10) or 0) + (sunder_due and cost(7386, 15) or 0) local execute_phase = has_target and thp <= 20 and stance ~= 2 and sn.IsSpellKnown(5308) == true if melee < 2 or sn.IsCurrentSpell(845) or sn.IsCurrentSpell(78) then return false end if execute_phase then return rage >= 70 end return rage >= cost(845, 20) + reserve + fillers or rage >= 70]],
  },
  [46] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 78,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_ambush]],
      ["name"] = [[Heroic Strike]],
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
    ["lua"] = [[local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 local stance = sn.GetStance() or 1 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tclass = has_target and sn.UnitClassification("target") or "normal" local elite_target = tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 8) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function cost(id, d) local v = sn.GetSpellCost(id) if type(v) ~= "number" or v <= 0 or v > 100 then return d end return v end local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, cd = sn.GetSpellCooldown(id) return (cd or 0) <= 1.5 end local ctype = has_target and sn.UnitCreatureType("target") or nil local rend_due = in_melee and stance ~= 3 and sn.IsSpellKnown(772) == true and not sn.HasDebuff("target", 772) and ttd >= 9 and thp >= 40 and ctype ~= "Elemental" and ctype ~= "Mechanical" local reserve = 0 if in_melee then if ready(12294) then reserve = reserve + cost(12294, 30) end if ready(23881) then reserve = reserve + cost(23881, 30) end if ready(23922) then reserve = reserve + cost(23922, 20) end if stance == 3 and ready(1680) then reserve = reserve + cost(1680, 25) end if stance == 1 and ready(7384) and sn.IsSpellUsable(7384) == true then reserve = reserve + cost(7384, 5) end if stance == 2 and ready(6572) and sn.IsSpellUsable(6572) == true then reserve = reserve + cost(6572, 5) end end if stance == 2 and melee > 0 and ready(2565) and not sn.HasBuff("player", 2565) then reserve = reserve + cost(2565, 10) end local shout_due = sn.IsSpellKnown(6673) == true and sn.UnitBuffExpiration("player", 6673) < 3 local sunder_due = elite_target and in_melee and sn.IsSpellKnown(7386) == true and sn.UnitDebuffExpiration("target", 7386) < 10 local fillers = (rend_due and cost(772, 10) or 0) + (shout_due and cost(6673, 10) or 0) + (sunder_due and cost(7386, 15) or 0) local execute_phase = has_target and thp <= 20 and stance ~= 2 and sn.IsSpellKnown(5308) == true if sn.IsCurrentSpell(78) or sn.IsCurrentSpell(845) then return false end if melee >= 2 and sn.IsSpellKnown(845) == true then return false end if execute_phase then return rage >= 70 end return rage >= cost(78, 15) + reserve + fillers or rage >= 70]],
  },

}