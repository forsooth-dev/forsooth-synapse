return {
  [1] = {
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
  [2] = {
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
    ["lua"] = [[local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if sn.IsPetDead() ~= true or sn.IsPetUnavailable() == true or sn.IsSpellKnown(415370) == true then return false end return true]],
  },
  [3] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 local attackers, melee, active, near, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local pet_out = sn.HasPet() == true and sn.UnitExists("pet") and not sn.UnitIsDeadOrGhost("pet") local pet_hp = pet_out and (sn.GetHealth("pet") or 100) or 0 local on_pet = pet_out and has_target and sn.UnitIsUnit("targettarget", "pet") == true local pet_fighting = pet_out and sn.InCombat("pet") == true if not pet_out or pet_hp > 70 or sn.HasBuff("pet", 136) then return false end if not (true) then return false end return sn.IsWithinDistance("player", "pet", 20) == true]],
  },
  [4] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local bm = knows_any({ 19574 }) local mm = not bm and knows_any({ 1310687 }) local sv = not bm and not mm and knows_any({ 1310533 }) if not (bm or mm or sv) then bm = knows_any({ 19577, 19590, 19578, 19621, 1293241, 19598, 19572 }) sv = not bm and knows_any({ 440529, 1310532, 1310496, 1317257, 19168, 19376, 1310627, 19306 }) mm = not bm and not sv and knows_any({ 1223987, 19461, 19503, 19507, 1299346, 19485 }) end if not (bm or mm or sv) then bm = knows_any({ 19552, 19583, 1223755, 19549, 24443, 19559, 19596, 19616 }) sv = not bm and knows_any({ 24293, 19295, 19184, 19159, 19255, 19228, 19239, 19290, 19263 }) mm = not bm and not sv and knows_any({ 19498, 19407, 19426, 1310661, 19416, 1223984, 415405, 19454, 415370 }) end local melee_build = sv local want if melee_build and sn.IsSpellKnown(13161) == true then want = 13161 elseif sn.IsSpellKnown(13165) == true then want = 13165 elseif sn.IsSpellKnown(13163) == true then want = 13163 end local running = sn.HasBuff("player", 5118) or sn.HasBuff("player", 13159) return want == 13161 and not sn.HasBuff("player", 13161) and true]],
  },
  [5] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local bm = knows_any({ 19574 }) local mm = not bm and knows_any({ 1310687 }) local sv = not bm and not mm and knows_any({ 1310533 }) if not (bm or mm or sv) then bm = knows_any({ 19577, 19590, 19578, 19621, 1293241, 19598, 19572 }) sv = not bm and knows_any({ 440529, 1310532, 1310496, 1317257, 19168, 19376, 1310627, 19306 }) mm = not bm and not sv and knows_any({ 1223987, 19461, 19503, 19507, 1299346, 19485 }) end if not (bm or mm or sv) then bm = knows_any({ 19552, 19583, 1223755, 19549, 24443, 19559, 19596, 19616 }) sv = not bm and knows_any({ 24293, 19295, 19184, 19159, 19255, 19228, 19239, 19290, 19263 }) mm = not bm and not sv and knows_any({ 19498, 19407, 19426, 1310661, 19416, 1223984, 415405, 19454, 415370 }) end local melee_build = sv local want if melee_build and sn.IsSpellKnown(13161) == true then want = 13161 elseif sn.IsSpellKnown(13165) == true then want = 13165 elseif sn.IsSpellKnown(13163) == true then want = 13163 end local running = sn.HasBuff("player", 5118) or sn.HasBuff("player", 13159) return want == 13165 and not sn.HasBuff("player", 13165) and true]],
  },
  [6] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local bm = knows_any({ 19574 }) local mm = not bm and knows_any({ 1310687 }) local sv = not bm and not mm and knows_any({ 1310533 }) if not (bm or mm or sv) then bm = knows_any({ 19577, 19590, 19578, 19621, 1293241, 19598, 19572 }) sv = not bm and knows_any({ 440529, 1310532, 1310496, 1317257, 19168, 19376, 1310627, 19306 }) mm = not bm and not sv and knows_any({ 1223987, 19461, 19503, 19507, 1299346, 19485 }) end if not (bm or mm or sv) then bm = knows_any({ 19552, 19583, 1223755, 19549, 24443, 19559, 19596, 19616 }) sv = not bm and knows_any({ 24293, 19295, 19184, 19159, 19255, 19228, 19239, 19290, 19263 }) mm = not bm and not sv and knows_any({ 19498, 19407, 19426, 1310661, 19416, 1223984, 415405, 19454, 415370 }) end local melee_build = sv local want if melee_build and sn.IsSpellKnown(13161) == true then want = 13161 elseif sn.IsSpellKnown(13165) == true then want = 13165 elseif sn.IsSpellKnown(13163) == true then want = 13163 end local running = sn.HasBuff("player", 5118) or sn.HasBuff("player", 13159) return want == 13163 and not sn.HasBuff("player", 13163) and true]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1299346,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_trueshot]],
      ["name"] = [[Trueshot Aura]],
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
    ["lua"] = [[return not sn.HasBuff("player", 1299346)]],
  },
  [8] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local tspeed = has_target and (sn.UnitSpeed("target") or 0) or 0 return has_target and not sn.HasDebuff("target", 1130) and mana >= 30]],
  },

}