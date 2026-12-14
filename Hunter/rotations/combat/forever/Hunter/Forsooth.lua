return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 75,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_whirlwind]],
      ["name"] = [[Auto Shot]],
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
        ["max"] = 41,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local pet_leads = pet_fighting and has_target and not on_us and not on_pet and thp >= 99 and sn.UnitIsPlayer("target") ~= true if not has_target or in_melee or pet_leads then return false end return sn.IsCurrentSpell(75) ~= true]],
  },
  [2] = {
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 return in_melee and not sn.IsAutoAttacking()]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5384,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_feigndeath]],
      ["name"] = [[Feign Death]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true if attackers == 0 or fight_ending then return false end if attackers == 1 and on_us and ttd * 1.5 < sn.GetTimeToDie("player") then return false end if hp <= 25 then return true end return hp <= 40 and active >= 2 and pet_out]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19263,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_whirlwind]],
      ["name"] = [[Deterrence]],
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
    ["lua"] = [[local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return melee >= 1 and not fight_ending and not sn.HasBuff("player", 5384)]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19503,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_golemstormbolt]],
      ["name"] = [[Scatter Shot]],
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
        ["value"] = 40,
      },
    },
    ["target"] = {
      ["alive"] = 1,
      ["attackable"] = 1,
      ["distance"] = {
        ["max"] = 15,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true if not on_us or pet_out or ttd < 4 or sn.UnitClassification("target") == "worldboss" then return false end return sn.IsUnitStunned("target") ~= true]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 883,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_beastcall]],
      ["name"] = [[Call Pet]],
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
    ["lua"] = [[if sn.HasPet() == true or sn.IsPetDead() == true or sn.IsPetUnavailable() == true then return false end return sn.IsSpellKnown(415370) ~= true]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 982,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_beastsoothe]],
      ["name"] = [[Revive Pet]],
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
    ["lua"] = [[local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if sn.IsPetDead() ~= true or sn.IsPetUnavailable() == true or sn.IsSpellKnown(415370) == true then return false end return attackers == 0]],
  },
  [8] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 136,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_mendpet]],
      ["name"] = [[Mend Pet]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true if not pet_out or pet_hp > 40 or sn.HasBuff("pet", 136) then return false end if not (melee == 0 and mana >= 15 and hp > 40 and not fight_ending) then return false end return sn.IsWithinDistance("player", "pet", 20) == true]],
  },
  [9] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19577,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_devour]],
      ["name"] = [[Intimidation]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true return on_us and pet_fighting and ttd >= 4]],
  },
  [10] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2649,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_physical_taunt]],
      ["name"] = [[Growl]],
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
      ["pet"] = true,
    },
    ["player"] = {},
    ["target"] = {
      ["alive"] = 1,
      ["attackable"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true return on_us and pet_fighting and ttd >= 4]],
  },
  [11] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 781,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_feint]],
      ["name"] = [[Disengage]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true return on_us and in_melee and pet_fighting and mana >= 15 and ttd >= 4]],
  },
  [12] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19577,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_devour]],
      ["name"] = [[Intimidation]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return pet_fighting and kick_due()]],
  },
  [13] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19503,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_golemstormbolt]],
      ["name"] = [[Scatter Shot]],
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
        ["max"] = 15,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return kick_due()]],
  },
  [14] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 13161,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_mount_pinktiger]],
      ["name"] = [[Aspect of the Beast]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local bm = knows_any({ 19574 }) local mm = not bm and knows_any({ 1310687 }) local sv = not bm and not mm and knows_any({ 1310533 }) if not (bm or mm or sv) then bm = knows_any({ 19577, 19590, 19578, 19621, 1293241, 19598, 19572 }) sv = not bm and knows_any({ 440529, 1310532, 1310496, 1317257, 19168, 19376, 1310627, 19306 }) mm = not bm and not sv and knows_any({ 1223987, 19461, 19503, 19507, 1299346, 19485 }) end if not (bm or mm or sv) then bm = knows_any({ 19552, 19583, 1223755, 19549, 24443, 19559, 19596, 19616 }) sv = not bm and knows_any({ 24293, 19295, 19184, 19159, 19255, 19228, 19239, 19290, 19263 }) mm = not bm and not sv and knows_any({ 19498, 19407, 19426, 1310661, 19416, 1223984, 415405, 19454, 415370 }) end local melee_build = sv local want if melee_build and sn.IsSpellKnown(13161) == true then want = 13161 elseif sn.IsSpellKnown(13165) == true then want = 13165 elseif sn.IsSpellKnown(13163) == true then want = 13163 end local running = sn.HasBuff("player", 5118) or sn.HasBuff("player", 13159) return want == 13161 and not sn.HasBuff("player", 13161) and (mana >= 15 or running)]],
  },
  [15] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 13165,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_ravenform]],
      ["name"] = [[Aspect of the Hawk]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local bm = knows_any({ 19574 }) local mm = not bm and knows_any({ 1310687 }) local sv = not bm and not mm and knows_any({ 1310533 }) if not (bm or mm or sv) then bm = knows_any({ 19577, 19590, 19578, 19621, 1293241, 19598, 19572 }) sv = not bm and knows_any({ 440529, 1310532, 1310496, 1317257, 19168, 19376, 1310627, 19306 }) mm = not bm and not sv and knows_any({ 1223987, 19461, 19503, 19507, 1299346, 19485 }) end if not (bm or mm or sv) then bm = knows_any({ 19552, 19583, 1223755, 19549, 24443, 19559, 19596, 19616 }) sv = not bm and knows_any({ 24293, 19295, 19184, 19159, 19255, 19228, 19239, 19290, 19263 }) mm = not bm and not sv and knows_any({ 19498, 19407, 19426, 1310661, 19416, 1223984, 415405, 19454, 415370 }) end local melee_build = sv local want if melee_build and sn.IsSpellKnown(13161) == true then want = 13161 elseif sn.IsSpellKnown(13165) == true then want = 13165 elseif sn.IsSpellKnown(13163) == true then want = 13163 end local running = sn.HasBuff("player", 5118) or sn.HasBuff("player", 13159) return want == 13165 and not sn.HasBuff("player", 13165) and (mana >= 15 or running)]],
  },
  [16] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 13163,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_aspectofthemonkey]],
      ["name"] = [[Aspect of the Monkey]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local bm = knows_any({ 19574 }) local mm = not bm and knows_any({ 1310687 }) local sv = not bm and not mm and knows_any({ 1310533 }) if not (bm or mm or sv) then bm = knows_any({ 19577, 19590, 19578, 19621, 1293241, 19598, 19572 }) sv = not bm and knows_any({ 440529, 1310532, 1310496, 1317257, 19168, 19376, 1310627, 19306 }) mm = not bm and not sv and knows_any({ 1223987, 19461, 19503, 19507, 1299346, 19485 }) end if not (bm or mm or sv) then bm = knows_any({ 19552, 19583, 1223755, 19549, 24443, 19559, 19596, 19616 }) sv = not bm and knows_any({ 24293, 19295, 19184, 19159, 19255, 19228, 19239, 19290, 19263 }) mm = not bm and not sv and knows_any({ 19498, 19407, 19426, 1310661, 19416, 1223984, 415405, 19454, 415370 }) end local melee_build = sv local want if melee_build and sn.IsSpellKnown(13161) == true then want = 13161 elseif sn.IsSpellKnown(13165) == true then want = 13165 elseif sn.IsSpellKnown(13163) == true then want = 13163 end local running = sn.HasBuff("player", 5118) or sn.HasBuff("player", 13159) return want == 13163 and not sn.HasBuff("player", 13163) and (mana >= 15 or running)]],
  },
  [17] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19574,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_druid_ferociousbite]],
      ["name"] = [[Bestial Wrath]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local pet_leads = pet_fighting and has_target and not on_us and not on_pet and thp >= 99 and sn.UnitIsPlayer("target") ~= true local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" or hp < 50 if not pet_fighting or pet_leads or not has_target or ttd < 4 * 2 then return false end return matters or ttd >= 20]],
  },
  [18] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 3045,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_runningshot]],
      ["name"] = [[Rapid Fire]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local pet_leads = pet_fighting and has_target and not on_us and not on_pet and thp >= 99 and sn.UnitIsPlayer("target") ~= true local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" or hp < 50 if not has_target or pet_leads or ttd < 4 * 2 or mana < 15 then return false end return matters or ttd >= 20]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local pet_leads = pet_fighting and has_target and not on_us and not on_pet and thp >= 99 and sn.UnitIsPlayer("target") ~= true local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" or hp < 50 return has_target and not pet_leads and ttd >= 4 * 2 and (matters or ttd >= 20)]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local pet_leads = pet_fighting and has_target and not on_us and not on_pet and thp >= 99 and sn.UnitIsPlayer("target") ~= true local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" or hp < 50 return has_target and not pet_leads and ttd >= 4 * 2 and (matters or ttd >= 20)]],
  },
  [21] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1130,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_snipershot]],
      ["name"] = [[Hunter's Mark]],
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
        ["max"] = 100,
        ["min"] = 0,
      },
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local bm = knows_any({ 19574 }) local mm = not bm and knows_any({ 1310687 }) local sv = not bm and not mm and knows_any({ 1310533 }) if not (bm or mm or sv) then bm = knows_any({ 19577, 19590, 19578, 19621, 1293241, 19598, 19572 }) sv = not bm and knows_any({ 440529, 1310532, 1310496, 1317257, 19168, 19376, 1310627, 19306 }) mm = not bm and not sv and knows_any({ 1223987, 19461, 19503, 19507, 1299346, 19485 }) end if not (bm or mm or sv) then bm = knows_any({ 19552, 19583, 1223755, 19549, 24443, 19559, 19596, 19616 }) sv = not bm and knows_any({ 24293, 19295, 19184, 19159, 19255, 19228, 19239, 19290, 19263 }) mm = not bm and not sv and knows_any({ 19498, 19407, 19426, 1310661, 19416, 1223984, 415405, 19454, 415370 }) end local melee_build = sv local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" or hp < 50 if not has_target or sn.HasDebuff("target", 1130) or mana < 15 or ttd < 4 then return false end return sv or matters or ttd >= 8]],
  },
  [22] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5116,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_stun]],
      ["name"] = [[Concussive Shot]],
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
        ["max"] = 41,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 if not has_target or thp > 25 or on_us or in_melee or sn.UnitClassification("target") == "worldboss" then return false end if sn.IsUnitStunned("target") == true or sn.IsUnitRooted("target") == true then return false end return tspeed > 0 and sn.IsFacing("target", "player") == false]],
  },
  [23] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5116,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_stun]],
      ["name"] = [[Concussive Shot]],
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
        ["max"] = 41,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 if not on_us or sn.IsWithinDistance("player", "target", 10) == true then return false end if sn.HasDebuff("target", 5116) or mana < 30 or ttd < 4 then return false end return tspeed > 0 and sn.IsFacing("target", "player") ~= false]],
  },
  [24] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19306,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_challange]],
      ["name"] = [[Counterattack]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return sn.IsSpellUsable(19306) == true and mana >= 15]],
  },
  [25] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1495,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_swiftstrike]],
      ["name"] = [[Mongoose Bite]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 return sn.IsSpellUsable(1495) == true and mana >= 15 and ttd >= 1]],
  },
  [26] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1317257,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_pet_tallstrider]],
      ["name"] = [[Strider Kick]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 return mana >= 15 and ttd >= 1]],
  },
  [27] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2973,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_meleedamage]],
      ["name"] = [[Raptor Strike]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 return sn.IsCurrentSpell(2973) ~= true and mana >= 15 and ttd >= 1]],
  },
  [28] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 13813,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_selfdestruct]],
      ["name"] = [[Explosive Trap]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function ready(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) <= 1.5 end return near >= 2 and melee >= 1 and mana >= 30 and ready(13795) and not fight_ending]],
  },
  [29] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 13795,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_flameshock]],
      ["name"] = [[Immolation Trap]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function ready(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) <= 1.5 end if not in_melee or ttd < 10 or thp < 50 or mana < 30 then return false end if near >= 2 and sn.IsSpellKnown(13813) == true then return false end return ready(13813)]],
  },
  [30] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 24118,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_gouge]],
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
      ["debuff"] = {
        ["absent"] = {
          ["id"] = 24118,
        },
      },
      ["distance"] = {
        ["max"] = 5,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local bm = knows_any({ 19574 }) local mm = not bm and knows_any({ 1310687 }) local sv = not bm and not mm and knows_any({ 1310533 }) if not (bm or mm or sv) then bm = knows_any({ 19577, 19590, 19578, 19621, 1293241, 19598, 19572 }) sv = not bm and knows_any({ 440529, 1310532, 1310496, 1317257, 19168, 19376, 1310627, 19306 }) mm = not bm and not sv and knows_any({ 1223987, 19461, 19503, 19507, 1299346, 19485 }) end if not (bm or mm or sv) then bm = knows_any({ 19552, 19583, 1223755, 19549, 24443, 19559, 19596, 19616 }) sv = not bm and knows_any({ 24293, 19295, 19184, 19159, 19255, 19228, 19239, 19290, 19263 }) mm = not bm and not sv and knows_any({ 19498, 19407, 19426, 1310661, 19416, 1223984, 415405, 19454, 415370 }) end local melee_build = sv if not (melee_build or not pet_out) or sn.HasDebuff("target", 24118, { player = true }) then return false end if thp < 50 or ttd < 12 then return false end if sn.IsSpellKnown(440529) == true then return mana >= 15 end return mana >= 30]],
  },
  [31] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2974,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_rogue_trip]],
      ["name"] = [[Wing Clip]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local bm = knows_any({ 19574 }) local mm = not bm and knows_any({ 1310687 }) local sv = not bm and not mm and knows_any({ 1310533 }) if not (bm or mm or sv) then bm = knows_any({ 19577, 19590, 19578, 19621, 1293241, 19598, 19572 }) sv = not bm and knows_any({ 440529, 1310532, 1310496, 1317257, 19168, 19376, 1310627, 19306 }) mm = not bm and not sv and knows_any({ 1223987, 19461, 19503, 19507, 1299346, 19485 }) end if not (bm or mm or sv) then bm = knows_any({ 19552, 19583, 1223755, 19549, 24443, 19559, 19596, 19616 }) sv = not bm and knows_any({ 24293, 19295, 19184, 19159, 19255, 19228, 19239, 19290, 19263 }) mm = not bm and not sv and knows_any({ 19498, 19407, 19426, 1310661, 19416, 1223984, 415405, 19454, 415370 }) end local melee_build = sv if melee_build or pet_out or not on_us or sn.HasDebuff("target", 2974) or sn.IsUnitRooted("target") == true then return false end return mana >= 30 and ttd >= 4 * 2]],
  },
  [32] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1978,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_quickshot]],
      ["name"] = [[Serpent Sting]],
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
          ["id"] = 1978,
        },
      },
      ["distance"] = {
        ["max"] = 41,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local pet_leads = pet_fighting and has_target and not on_us and not on_pet and thp >= 99 and sn.UnitIsPlayer("target") ~= true if in_melee or pet_leads or thp < 50 or ttd < 10 then return false end if sn.HasDebuff("target", 1978, { player = true }) then return false end if sn.IsSpellKnown(1223987) == true then return mana >= 15 end return mana >= 30]],
  },
  [33] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2643,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_upgrademoonglaive]],
      ["name"] = [[Multi-Shot]],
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
        ["max"] = 41,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local pet_leads = pet_fighting and has_target and not on_us and not on_pet and thp >= 99 and sn.UnitIsPlayer("target") ~= true local function ready(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) <= 1.5 end if in_melee or pet_leads or mana < 30 or ttd < 1 or not ready(19434) then return false end local n = sn.GetNumEnemiesNearUnit("target") return n ~= nil and (n[10] or 0) >= 2]],
  },
  [34] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1310687,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/hunter_pvp_snipershot]],
      ["name"] = [[Sniper Shot]],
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
        ["max"] = 55,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local pet_leads = pet_fighting and has_target and not on_us and not on_pet and thp >= 99 and sn.UnitIsPlayer("target") ~= true if in_melee or pet_leads or on_us or mana < 30 then return false end return ttd >= 8]],
  },
  [35] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19434,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/inv_spear_07]],
      ["name"] = [[Aimed Shot]],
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
        ["max"] = 41,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local pet_leads = pet_fighting and has_target and not on_us and not on_pet and thp >= 99 and sn.UnitIsPlayer("target") ~= true local function ready(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) <= 1.5 end if in_melee or pet_leads or mana < 30 or ttd < 4 or not ready(2643) then return false end return not (on_us and tspeed > 0 and sn.IsWithinDistance("player", "target", 20) == true)]],
  },
  [36] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1293241,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_hunter_animalhandler]],
      ["name"] = [[Summon Hawk]],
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
        ["max"] = 41,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local pet_leads = pet_fighting and has_target and not on_us and not on_pet and thp >= 99 and sn.UnitIsPlayer("target") ~= true local function ready(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) <= 1.5 end return not pet_leads and mana >= 30 and ttd >= 6 and ready(3044)]],
  },
  [37] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 3044,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_impalingbolt]],
      ["name"] = [[Arcane Shot]],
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
        ["max"] = 41,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true local pet_leads = pet_fighting and has_target and not on_us and not on_pet and thp >= 99 and sn.UnitIsPlayer("target") ~= true local function ready(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) <= 1.5 end if in_melee or pet_leads or mana < 30 or ttd < 1 or not ready(1293241) then return false end if sn.IsSpellKnown(1293241) == true then return ttd < 6 end return true]],
  },

}