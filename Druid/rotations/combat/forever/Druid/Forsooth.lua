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
    ["lua"] = [[return not sn.IsAutoAttacking() and sn.IsStealthed() ~= true]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 22842,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_bullrush]],
      ["name"] = [[Frenzied Regeneration]],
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
    ["lua"] = [[local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil return bear and rage >= 20 and not sn.HasBuff("player", 22842)]],
  },
  [3] = {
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
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function can_heal(id) if travel or sn.IsSpellKnown(id) ~= true then return false end if caster_form then return afford(id) end if moonkin then return afford(id, back_id) end if bear and sn.HasBuff("player", 22842) and hp >= 20 then return false end return (melee == 0 or hp <= 35) and afford(id, back_id) end local post_rejuv = caster_form and return_id ~= nil and hp < 70 and not sn.HasBuff("player", 774) and sn.IsSpellKnown(774) == true and afford(774, return_id) local heal_hold = caster_form and return_id ~= nil and (post_rejuv or (heal_want and (can_heal(8936) or can_heal(5185)))) if active == 0 or fight_ending then return false end if hp < 40 then return true end if melee >= 2 and hp < 60 then return true end return heal_want and melee >= 1 and (can_heal(8936) or can_heal(5185))]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 17116,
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function can_heal(id) if travel or sn.IsSpellKnown(id) ~= true then return false end if caster_form then return afford(id) end if moonkin then return afford(id, back_id) end if bear and sn.HasBuff("player", 22842) and hp >= 20 then return false end return (melee == 0 or hp <= 35) and afford(id, back_id) end local post_rejuv = caster_form and return_id ~= nil and hp < 70 and not sn.HasBuff("player", 774) and sn.IsSpellKnown(774) == true and afford(774, return_id) local heal_hold = caster_form and return_id ~= nil and (post_rejuv or (heal_want and (can_heal(8936) or can_heal(5185)))) return active > 0 and not fight_ending and not sn.HasBuff("player", 17116) and can_heal(5185)]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5185,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_healingtouch]],
      ["name"] = [[Healing Touch]],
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
    ["lua"] = [[return sn.HasBuff("player", 17116)]],
  },
  [6] = {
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function can_heal(id) if travel or sn.IsSpellKnown(id) ~= true then return false end if caster_form then return afford(id) end if moonkin then return afford(id, back_id) end if bear and sn.HasBuff("player", 22842) and hp >= 20 then return false end return (melee == 0 or hp <= 35) and afford(id, back_id) end local post_rejuv = caster_form and return_id ~= nil and hp < 70 and not sn.HasBuff("player", 774) and sn.IsSpellKnown(774) == true and afford(774, return_id) local heal_hold = caster_form and return_id ~= nil and (post_rejuv or (heal_want and (can_heal(8936) or can_heal(5185)))) if melee == 0 or not heal_want or sn.UnitClassification("target") == "worldboss" then return false end return can_heal(8936) or can_heal(5185)]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 29166,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_lightning]],
      ["name"] = [[Innervate]],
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
          ["id"] = 29166,
        },
      },
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if mana > 25 or not (caster_form or moonkin) then return false end return attackers >= 2 or sn.GetFightRemains() >= 20]],
  },
  [8] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5211,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_bash]],
      ["name"] = [[Bash]],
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return bear and kick_due()]],
  },
  [9] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1238122,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_pet_bear]],
      ["name"] = [[Feral Charge]],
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return bear and sn.IsWithinDistance("player", "target", 8) ~= true and kick_due()]],
  },
  [10] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 18562,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/inv_relics_idolofrejuvenation]],
      ["name"] = [[Swiftmend]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function can_heal(id) if travel or sn.IsSpellKnown(id) ~= true then return false end if caster_form then return afford(id) end if moonkin then return afford(id, back_id) end if bear and sn.HasBuff("player", 22842) and hp >= 20 then return false end return (melee == 0 or hp <= 35) and afford(id, back_id) end local post_rejuv = caster_form and return_id ~= nil and hp < 70 and not sn.HasBuff("player", 774) and sn.IsSpellKnown(774) == true and afford(774, return_id) local heal_hold = caster_form and return_id ~= nil and (post_rejuv or (heal_want and (can_heal(8936) or can_heal(5185)))) local line = resto and 60 or 50 if hp > line or fight_ending then return false end if not (sn.HasBuff("player", 774) or sn.HasBuff("player", 8936)) then return false end return can_heal(18562)]],
  },
  [11] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8936,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_resistnature]],
      ["name"] = [[Regrowth]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(5185) or casting == sn.GetSpellName(8936)) local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function can_heal(id) if travel or sn.IsSpellKnown(id) ~= true then return false end if caster_form then return afford(id) end if moonkin then return afford(id, back_id) end if bear and sn.HasBuff("player", 22842) and hp >= 20 then return false end return (melee == 0 or hp <= 35) and afford(id, back_id) end local post_rejuv = caster_form and return_id ~= nil and hp < 70 and not sn.HasBuff("player", 774) and sn.IsSpellKnown(774) == true and afford(774, return_id) local heal_hold = caster_form and return_id ~= nil and (post_rejuv or (heal_want and (can_heal(8936) or can_heal(5185)))) return heal_want and not healing and not sn.HasBuff("player", 8936) and can_heal(8936)]],
  },
  [12] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5185,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_healingtouch]],
      ["name"] = [[Healing Touch]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(5185) or casting == sn.GetSpellName(8936)) local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function can_heal(id) if travel or sn.IsSpellKnown(id) ~= true then return false end if caster_form then return afford(id) end if moonkin then return afford(id, back_id) end if bear and sn.HasBuff("player", 22842) and hp >= 20 then return false end return (melee == 0 or hp <= 35) and afford(id, back_id) end local post_rejuv = caster_form and return_id ~= nil and hp < 70 and not sn.HasBuff("player", 774) and sn.IsSpellKnown(774) == true and afford(774, return_id) local heal_hold = caster_form and return_id ~= nil and (post_rejuv or (heal_want and (can_heal(8936) or can_heal(5185)))) if not heal_want or healing then return false end if sn.IsSpellKnown(8936) == true and not sn.HasBuff("player", 8936) then return false end return can_heal(5185)]],
  },
  [13] = {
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
      ["buff"] = {
        ["absent"] = {
          ["id"] = 774,
        },
      },
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(5185) or casting == sn.GetSpellName(8936)) local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function can_heal(id) if travel or sn.IsSpellKnown(id) ~= true then return false end if caster_form then return afford(id) end if moonkin then return afford(id, back_id) end if bear and sn.HasBuff("player", 22842) and hp >= 20 then return false end return (melee == 0 or hp <= 35) and afford(id, back_id) end local post_rejuv = caster_form and return_id ~= nil and hp < 70 and not sn.HasBuff("player", 774) and sn.IsSpellKnown(774) == true and afford(774, return_id) local heal_hold = caster_form and return_id ~= nil and (post_rejuv or (heal_want and (can_heal(8936) or can_heal(5185)))) if healing or fight_ending or attackers == 0 then return false end if post_rejuv then return true end if caster and caster_form then local line2 = resto and 85 or 70 if hp <= line2 and mana >= 30 then return true end end return heal_want and can_heal(774)]],
  },
  [14] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2782,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_removecurse]],
      ["name"] = [[Remove Curse]],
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if sn.IsStealthed() == true or sn.GetTimeToDie("player") < 3 then return false end if not (caster_form or moonkin) then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local k = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if k == "Curse" then return true end end return false]],
  },
  [15] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2893,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_nullifypoison_02]],
      ["name"] = [[Abolish Poison]],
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if sn.IsStealthed() == true or sn.GetTimeToDie("player") < 3 then return false end if not (caster_form or moonkin) then return false end if sn.HasBuff("player", 2893) then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local k = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if k == "Poison" then return true end end return false]],
  },
  [16] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8946,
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if sn.IsStealthed() == true or sn.GetTimeToDie("player") < 3 then return false end if not (caster_form or moonkin) then return false end if sn.IsSpellKnown(2893) == true then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local k = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if k == "Poison" then return true end end return false]],
  },
  [17] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 9634,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_racial_bearform]],
      ["name"] = [[Dire Bear Form]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function can_heal(id) if travel or sn.IsSpellKnown(id) ~= true then return false end if caster_form then return afford(id) end if moonkin then return afford(id, back_id) end if bear and sn.HasBuff("player", 22842) and hp >= 20 then return false end return (melee == 0 or hp <= 35) and afford(id, back_id) end local post_rejuv = caster_form and return_id ~= nil and hp < 70 and not sn.HasBuff("player", 774) and sn.IsSpellKnown(774) == true and afford(774, return_id) local heal_hold = caster_form and return_id ~= nil and (post_rejuv or (heal_want and (can_heal(8936) or can_heal(5185)))) return want == "bear" and not bear and not heal_hold]],
  },
  [18] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5487,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_racial_bearform]],
      ["name"] = [[Bear Form]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function can_heal(id) if travel or sn.IsSpellKnown(id) ~= true then return false end if caster_form then return afford(id) end if moonkin then return afford(id, back_id) end if bear and sn.HasBuff("player", 22842) and hp >= 20 then return false end return (melee == 0 or hp <= 35) and afford(id, back_id) end local post_rejuv = caster_form and return_id ~= nil and hp < 70 and not sn.HasBuff("player", 774) and sn.IsSpellKnown(774) == true and afford(774, return_id) local heal_hold = caster_form and return_id ~= nil and (post_rejuv or (heal_want and (can_heal(8936) or can_heal(5185)))) return want == "bear" and not bear and not heal_hold and sn.IsSpellKnown(9634) ~= true]],
  },
  [19] = {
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
    ["player"] = {
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function can_heal(id) if travel or sn.IsSpellKnown(id) ~= true then return false end if caster_form then return afford(id) end if moonkin then return afford(id, back_id) end if bear and sn.HasBuff("player", 22842) and hp >= 20 then return false end return (melee == 0 or hp <= 35) and afford(id, back_id) end local post_rejuv = caster_form and return_id ~= nil and hp < 70 and not sn.HasBuff("player", 774) and sn.IsSpellKnown(774) == true and afford(774, return_id) local heal_hold = caster_form and return_id ~= nil and (post_rejuv or (heal_want and (can_heal(8936) or can_heal(5185)))) return want == "cat" and not cat and not heal_hold]],
  },
  [20] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 24858,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_forceofnature]],
      ["name"] = [[Moonkin Form]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local line = resto and 60 or 50 local heal_want = hp <= line and not fight_ending if heal_want and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function can_heal(id) if travel or sn.IsSpellKnown(id) ~= true then return false end if caster_form then return afford(id) end if moonkin then return afford(id, back_id) end if bear and sn.HasBuff("player", 22842) and hp >= 20 then return false end return (melee == 0 or hp <= 35) and afford(id, back_id) end local post_rejuv = caster_form and return_id ~= nil and hp < 70 and not sn.HasBuff("player", 774) and sn.IsSpellKnown(774) == true and afford(774, return_id) local heal_hold = caster_form and return_id ~= nil and (post_rejuv or (heal_want and (can_heal(8936) or can_heal(5185)))) return want == "moonkin" and not moonkin and not heal_hold and mana >= 15]],
  },
  [21] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5229,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_enrage]],
      ["name"] = [[Enrage]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if not bear or rage >= 15 then return false end return (in_melee or attackers > 0) and has_target and ttd >= 4]],
  },
  [22] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 407995,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_mangle2]],
      ["name"] = [[Primal Bite]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil return bear and ttd >= 1]],
  },
  [23] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 99,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_demoralizingroar]],
      ["name"] = [[Demoralizing Roar]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" if not bear or not matters or not has_target or ttd < 8 then return false end if sn.IsWithinDistance("player", "target", 10) ~= true then return false end return not sn.HasDebuff("target", 99)]],
  },
  [24] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 779,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/inv_misc_monsterclaw_03]],
      ["name"] = [[Swipe]],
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if not bear then return false end local n = sn.GetNumEnemiesNearUnit("player") return n ~= nil and (n[8] or 0) >= 2]],
  },
  [25] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1328617,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_lacerate]],
      ["name"] = [[Lacerate]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if not bear or ttd < 8 then return false end if sn.IsSpellKnown(1328617) ~= true and sn.IsSpellKnown(1328616) ~= true then return false end if not sn.HasDebuff("target", 1328617) then return true end if sn.UnitDebuffExpiration("target", 1328617) < 4.5 then return true end local d = sn.GetDebuffInfo("target", 1328617) return d ~= nil and (d.count or 1) < 5]],
  },
  [26] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6807,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_maul]],
      ["name"] = [[Maul]],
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
    ["lua"] = [[local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if not bear or sn.IsCurrentSpell(6807) then return false end local n = sn.GetNumEnemiesNearUnit("player") local floor = (n ~= nil and (n[8] or 0) >= 2) and 40 or 20 return rage >= floor]],
  },
  [27] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1238122,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_pet_bear]],
      ["name"] = [[Feral Charge]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil return bear and has_target and ttd >= 4 and sn.IsWithinDistance("player", "target", 8) ~= true]],
  },
  [28] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 9005,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_supriseattack]],
      ["name"] = [[Pounce]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local behind = sn.UnitExists("target") and sn.IsBehind("player", "target") == true local opener_hold = sn.IsStealthed() == true and behind and (sn.IsSpellKnown(6785) == true or sn.IsSpellKnown(9005) == true) if sn.IsStealthed() ~= true or not behind then return false end local c = sn.UnitClassification("target") if c == "elite" or c == "rareelite" or c == "worldboss" then return false end return hp < 70 or sn.UnitCastingInfo("target") ~= nil]],
  },
  [29] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6785,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_ravage]],
      ["name"] = [[Ravage]],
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
    ["lua"] = [[local behind = sn.UnitExists("target") and sn.IsBehind("player", "target") == true local opener_hold = sn.IsStealthed() == true and behind and (sn.IsSpellKnown(6785) == true or sn.IsSpellKnown(9005) == true) return sn.IsStealthed() == true and behind]],
  },
  [30] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 414924,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_druid_feralchargecat]],
      ["name"] = [[Feral Charge (Cat)]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if not cat or sn.IsStealthed() == true or not has_target or ttd < 4 then return false end return sn.IsSpellKnown(1238122) == true and sn.IsWithinDistance("player", "target", 8) ~= true]],
  },
  [31] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5221,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_vampiricaura]],
      ["name"] = [[Shred]],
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
    ["lua"] = [[local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local behind = sn.UnitExists("target") and sn.IsBehind("player", "target") == true local opener_hold = sn.IsStealthed() == true and behind and (sn.IsSpellKnown(6785) == true or sn.IsSpellKnown(9005) == true) return cat and not opener_hold and behind and combo < 5 and sn.HasBuff("player", 16870)]],
  },
  [32] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1082,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_rake]],
      ["name"] = [[Claw]],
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
    ["lua"] = [[local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local behind = sn.UnitExists("target") and sn.IsBehind("player", "target") == true local opener_hold = sn.IsStealthed() == true and behind and (sn.IsSpellKnown(6785) == true or sn.IsSpellKnown(9005) == true) return cat and not opener_hold and not behind and combo < 5 and sn.HasBuff("player", 16870)]],
  },
  [33] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1079,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_ghoulfrenzy]],
      ["name"] = [[Rip]],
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
    ["lua"] = [[local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local behind = sn.UnitExists("target") and sn.IsBehind("player", "target") == true local opener_hold = sn.IsStealthed() == true and behind and (sn.IsSpellKnown(6785) == true or sn.IsSpellKnown(9005) == true) if not cat or opener_hold or sn.HasDebuff("target", 1079, { player = true }) then return false end local need = sn.IsSpellKnown(1328618) == true and 10 or 6 if ttd < need then return false end if combo >= 5 then return true end return combo >= 5 - 1 and ttd < need + 5]],
  },
  [34] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1328618,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_ferociousbite]],
      ["name"] = [[Ferocious Bite]],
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
    ["lua"] = [[local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local behind = sn.UnitExists("target") and sn.IsBehind("player", "target") == true local opener_hold = sn.IsStealthed() == true and behind and (sn.IsSpellKnown(6785) == true or sn.IsSpellKnown(9005) == true) if not cat or opener_hold then return false end return combo >= 5 or (combo >= 5 - 1 and ttd < 6)]],
  },
  [35] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1322605,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_wispsplode]],
      ["name"] = [[Shifting Power]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" if not cat or sn.IsStealthed() == true or not in_melee or energy >= 50 then return false end if sn.HasBuff("player", 16870) or ttd < 4 then return false end if not (matters or mana >= 90) then return false end return afford(1322605, 768, 5185)]],
  },
  [36] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1822,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_disembowel]],
      ["name"] = [[Rake]],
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
    ["lua"] = [[local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local behind = sn.UnitExists("target") and sn.IsBehind("player", "target") == true local opener_hold = sn.IsStealthed() == true and behind and (sn.IsSpellKnown(6785) == true or sn.IsSpellKnown(9005) == true) if not cat or opener_hold or combo >= 5 or ttd < 6 then return false end return not sn.HasDebuff("target", 1822, { player = true })]],
  },
  [37] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 770,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_faeriefire]],
      ["name"] = [[Faerie Fire]],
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
    ["lua"] = [[local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if not (cat or bear) or sn.IsStealthed() == true or not has_target then return false end if sn.HasDebuff("target", 770) then return false end if not in_melee and not on_us then return true end if ttd < 6 then return false end if bear then return true end return energy < (sn.GetSpellCost(1082) or 40)]],
  },
  [38] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5221,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_vampiricaura]],
      ["name"] = [[Shred]],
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
    ["lua"] = [[local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local behind = sn.UnitExists("target") and sn.IsBehind("player", "target") == true local opener_hold = sn.IsStealthed() == true and behind and (sn.IsSpellKnown(6785) == true or sn.IsSpellKnown(9005) == true) if not cat or opener_hold or not behind or sn.IsSpellKnown(16966) ~= true then return false end return combo < 5 or sn.IsSpellKnown(1328618) ~= true]],
  },
  [39] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1082,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_rake]],
      ["name"] = [[Claw]],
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
    ["lua"] = [[local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local behind = sn.UnitExists("target") and sn.IsBehind("player", "target") == true local opener_hold = sn.IsStealthed() == true and behind and (sn.IsSpellKnown(6785) == true or sn.IsSpellKnown(9005) == true) if not cat or opener_hold then return false end if behind and sn.IsSpellKnown(16966) == true and sn.IsSpellKnown(5221) == true then return false end return combo < 5 or sn.IsSpellKnown(1328618) ~= true]],
  },
  [40] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 339,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_stranglevines]],
      ["name"] = [[Entangling Roots]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin if not caster_dmg or not has_target or not on_us or in_melee then return false end if melee_build and bear_known then return false end if sn.IsWithinDistance("player", "target", 10) == true then return false end if sn.IsUnitRooted("target") == true or sn.HasDebuff("target", 339) or tclass == "worldboss" then return false end if thp < 50 or ttd < 8 or mana < 30 then return false end return (sn.UnitSpeed("target") or 0) > 0]],
  },
  [41] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 339,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_stranglevines]],
      ["name"] = [[Entangling Roots]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if not caster_form or not has_target or thp > 25 or on_us then return false end if sn.UnitClassification("target") == "worldboss" or sn.IsUnitRooted("target") == true then return false end return (sn.UnitSpeed("target") or 0) > 0 and sn.IsFacing("target", "player") == false]],
  },
  [42] = {
    ["spell"] = {
      ["enabled"] = false,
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
    ["player"] = {
      ["buff"] = {
        ["absent"] = {
          ["id"] = 16689,
        },
      },
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return attackers >= 2 and near >= 1 and mana >= 30 and not fight_ending]],
  },
  [43] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5570,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_insectswarm]],
      ["name"] = [[Insect Swarm]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin if not caster_dmg or not has_target or ttd < 8 then return false end if not on_us and thp >= 100 then return false end if sn.HasDebuff("target", 5570, { player = true }) then return false end return mana >= 15]],
  },
  [44] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8921,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_starfall]],
      ["name"] = [[Moonfire]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local function spend_ok(id) if melee_build and bear_known then return afford(id, bear_id, 5185) end return mana >= 15 or not on_us end if not caster_dmg or not has_target then return false end if thp <= 15 and ttd <= 3 then return spend_ok(8921) end if sn.HasDebuff("target", 8921, { player = true }) then return false end if sn.IsMoving() == true then return spend_ok(8921) end if ttd < 8 or (not on_us and thp >= 100) then return false end return spend_ok(8921)]],
  },
  [45] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2912,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_arcane_starfire]],
      ["name"] = [[Starfire]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin if not balance or not caster_dmg or not has_target or ttd < 4 + 1 then return false end if in_melee and not sn.HasBuff("player", 22812) then return false end if sn.HasBuff("player", 16870) then return true end local ec = sn.GetBuffInfo("player", 408255) if ec and (ec.count or 0) >= 2 then return mana >= 15 end if on_us or thp < 90 or sn.IsWithinDistance("player", "target", 15) == true then return false end return mana >= 30]],
  },
  [46] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5176,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_abolishmagic]],
      ["name"] = [[Wrath]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local rage = sn.UnitPower("player", 1) or 0 local energy = sn.UnitPower("player", 3) or 0 local combo = sn.GetCombopoints() or 0 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, elite_close, low_attacker, all_low = 0, 0, 0, 0, false, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true if (sn.UnitLevel(u) or 0) >= level - 2 then elite_close = true end end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local mana_now = sn.UnitPower("player", 0) or 0 local function afford(...) local c = 0 for _, id in ipairs({ ... }) do c = c + (sn.GetSpellCost(id) or 0) end return c <= mana_now end local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster local bear_known = sn.IsSpellKnown(5487) == true or sn.IsSpellKnown(9634) == true local cat_known = sn.IsSpellKnown(768) == true local want = "caster" if melee_build then local losing = has_target and hp < 65 and sn.GetTimeToDie("player") < ttd local danger = attackers > 0 and (elite_close or losing or hp <= (bear and 60 or 40) or melee >= 3 or (melee >= 2 and hp < 65) or (bear and attackers >= 2 and hp < 80)) if cat_known and not (bear_known and danger) then want = "cat" if bear and (rage >= 35 or sn.HasBuff("player", 22842)) then want = "bear" end elseif bear_known then want = "bear" if not cat_known and not bear and melee == 0 and not in_melee then want = "caster" end end if want == "cat" and not cat and not afford(768) then want = "bear" end if want == "bear" and not bear and not (bear_known and afford(bear_id)) then want = "caster" end elseif balance and sn.IsSpellKnown(24858) == true then want = "moonkin" if not moonkin and not afford(24858) then want = "caster" end end local return_id = back_id if not return_id then if want == "cat" then return_id = 768 elseif want == "bear" then return_id = bear_id elseif want == "moonkin" then return_id = 24858 end end local caster_dmg = (caster_form and want == "caster") or moonkin local function spend_ok(id) if melee_build and bear_known then return afford(id, bear_id, 5185) end return mana >= 15 or not on_us end if not caster_dmg or not has_target or ttd < 1 then return false end return spend_ok(5176)]],
  },

}