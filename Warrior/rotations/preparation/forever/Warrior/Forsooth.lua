return {
  [1] = {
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
  [2] = {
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
  [3] = {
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
  [4] = {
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
    ["player"] = {},
    ["target"] = {},
    ["lua"] = [[local _, rage = sn.GetRage("player") rage = rage or sn.UnitPower("player", 1) or 0 return rage >= 10 and sn.UnitBuffExpiration("player", 6673) < 30]],
  },

}