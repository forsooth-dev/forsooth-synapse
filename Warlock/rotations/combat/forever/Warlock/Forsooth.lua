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
      ["id"] = 19244,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_mindrot]],
      ["name"] = [[Spell Lock]],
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
    ["target"] = {},
    ["lua"] = [[local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return sn.IsPetSummoned("Felhunter") == true and kick_due()]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 3716,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_gathershadows]],
      ["name"] = [[Torment]],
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
    ["target"] = {},
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true return sn.IsPetSummoned("Voidwalker") == true and on_us and ttd >= 2]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 7812,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_sacrificialshield]],
      ["name"] = [[Sacrifice]],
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
    ["player"] = {
      ["combat"] = 1,
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 30,
      },
    },
    ["target"] = {},
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return sn.IsPetSummoned("Voidwalker") == true and attackers >= 1 and not fight_ending]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6789,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_deathcoil]],
      ["name"] = [[Death Coil]],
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
        ["value"] = 40,
      },
    },
    ["target"] = {
      ["alive"] = 1,
      ["attackable"] = 1,
      ["debuff"] = {
        ["absent"] = {
          ["id"] = 6789,
        },
      },
      ["distance"] = {
        ["max"] = 30,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if not has_target or not on_us or fight_ending or ttd < 2 then return false end if sn.UnitClassification("target") == "worldboss" then return false end return in_melee or active >= 2]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5484,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_deathscream]],
      ["name"] = [[Howl of Terror]],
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
        ["value"] = 45,
      },
    },
    ["target"] = {},
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return near >= 2 and not fight_ending and not low_attacker]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5782,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_possession]],
      ["name"] = [[Fear]],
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
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 30,
      },
    },
    ["target"] = {
      ["alive"] = 1,
      ["attackable"] = 1,
      ["debuff"] = {
        ["absent"] = {
          ["id"] = 5782,
        },
      },
      ["distance"] = {
        ["max"] = 20,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if not has_target or not on_us or fight_ending or active > 1 or ttd < 4 then return false end if sn.UnitClassification("target") == "worldboss" or sn.IsUnitFleeing("target") == true then return false end if sn.HasDebuff("target", 5782) then return false end return true]],
  },
  [8] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 689,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_lifedrain02]],
      ["name"] = [[Drain Life]],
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
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 50,
      },
    },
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return has_target and ttd >= 3 and not fight_ending]],
  },
  [9] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 18708,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_removecurse]],
      ["name"] = [[Fel Domination]],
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true return not pet_out and not sn.HasBuff("player", 18708) and (want_ready or sn.IsSpellUsable(688) == true)]],
  },
  [10] = {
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true if not sn.HasBuff("player", 18708) then return false end return want == "Felguard" and want_id == 427733 and not have_want and want_ready]],
  },
  [11] = {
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true if not sn.HasBuff("player", 18708) then return false end return want == "Sayaad" and want_id == 712 and not have_want and want_ready]],
  },
  [12] = {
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true if not sn.HasBuff("player", 18708) then return false end return want == "Sayaad" and want_id == 713 and not have_want and want_ready]],
  },
  [13] = {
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true if not sn.HasBuff("player", 18708) then return false end return want == "Voidwalker" and want_id == 697 and not have_want and want_ready]],
  },
  [14] = {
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true if not sn.HasBuff("player", 18708) then return false end return want == "Felhunter" and want_id == 691 and not have_want and want_ready]],
  },
  [15] = {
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
    ["lua"] = [[local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function ticked(id) return sn.IsSpellKnown(id) == true and sn.IsRotationSpell(id) == true end local want, want_id = "Imp", 688 if ticked(691) then want, want_id = "Felhunter", 691 elseif demo and ticked(427733) then want, want_id = "Felguard", 427733 elseif (demo or destro) and ticked(712) then want, want_id = "Sayaad", 712 elseif (demo or destro) and ticked(713) then want, want_id = "Sayaad", 713 elseif sn.IsSpellKnown(697) == true then want, want_id = "Voidwalker", 697 end local have_want = pet_name == want or (want == "Sayaad" and (pet_name == "Succubus" or pet_name == "Incubus")) local want_ready = sn.IsSpellUsable(want_id) == true if not sn.HasBuff("player", 18708) then return false end return not pet_out and (want == "Imp" or not want_ready)]],
  },
  [16] = {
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
      ["combat"] = 1,
      ["health"] = {
        ["operator"] = [[>]],
        ["value"] = 60,
      },
    },
    ["target"] = {},
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true if not tank_pet or pet_hp <= 0 or pet_hp > 35 or not on_pet then return false end return ttd >= 4 and sn.IsWithinDistance("player", "pet", 20) == true]],
  },
  [17] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 return not sn.HasBuff("player", 706) and mana >= 30]],
  },
  [18] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 if sn.IsSpellKnown(706) == true then return false end return not sn.HasBuff("player", 687) and mana >= 30]],
  },
  [19] = {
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
    ["player"] = {
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return hp >= 50 and hp - mana >= 20 and mana < 80 and melee < 2]],
  },
  [20] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 686,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_shadowbolt]],
      ["name"] = [[Shadow Bolt]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true return sn.HasBuff("player", 17941) and ttd >= 1]],
  },
  [21] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 17877,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_scourgebuild]],
      ["name"] = [[Shadowburn]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true if not has_target or sn.UnitClassification("target") == "worldboss" then return false end return thp <= 15 or ttd <= 2]],
  },
  [22] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1120,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_haunting]],
      ["name"] = [[Drain Soul]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local no_shard = sn.IsSpellKnown(697) == true and sn.IsSpellUsable(697) ~= true local need_shard = no_shard or (sn.IsSpellKnown(6201) == true and sn.HasHealthstone() ~= true) if not has_target or not need_shard or hp < 40 or attackers > 1 then return false end if sn.UnitClassification("target") == "worldboss" then return false end return (thp <= 25 or ttd <= 6) and ttd >= 1]],
  },
  [23] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5740,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_rainoffire]],
      ["name"] = [[Rain of Fire]],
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
      ["health"] = {
        ["operator"] = [[>]],
        ["value"] = 50,
      },
    },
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if not has_target or melee > 0 or mana < 30 or ttd < 4 * 2 or fight_ending then return false end local n = sn.GetNumEnemiesNearUnit("target") return n ~= nil and (n[8] or 0) >= 3]],
  },
  [24] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1949,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_incinerate]],
      ["name"] = [[Hellfire]],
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
        ["operator"] = [[>]],
        ["value"] = 70,
      },
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if mana < 30 or fight_ending or low_attacker then return false end return near >= 3]],
  },
  [25] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 17962,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_fireball]],
      ["name"] = [[Conflagrate]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function dot_left(id) return sn.UnitDebuffExpiration("target", id, { player = true }) or 0 end local left = dot_left(348) if left <= 0 or not has_target then return false end return left <= 3 or ttd <= left or thp <= 30]],
  },
  [26] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5676,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_soulburn]],
      ["name"] = [[Searing Pain]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local function dot_left(id) return sn.UnitDebuffExpiration("target", id, { player = true }) or 0 end if not demo or sn.IsSpellKnown(1293695) ~= true or not pet_out or not on_pet then return false end if ttd < 4 or mana < 15 then return false end return dot_left(1293696) <= 2]],
  },
  [27] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 348,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_immolation]],
      ["name"] = [[Immolate]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local function dot_left(id) return sn.UnitDebuffExpiration("target", id, { player = true }) or 0 end if not destro or not has_target or ttd < 6 or mana < 15 then return false end return dot_left(348) <= 1.5]],
  },
  [28] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 980,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_curseofsargeras]],
      ["name"] = [[Bane of Agony]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local function dot_left(id) return sn.UnitDebuffExpiration("target", id, { player = true }) or 0 end if not has_target or dot_left(980) > 1.5 or mana < 15 then return false end if destro then return ttd >= 25 and mana >= 30 end return ttd >= 15]],
  },
  [29] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 172,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_abominationexplosion]],
      ["name"] = [[Corruption]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local function dot_left(id) return sn.UnitDebuffExpiration("target", id, { player = true }) or 0 end if not has_target or dot_left(172) > 1.5 or mana < 15 then return false end if destro and sn.IsSpellKnown(17810) ~= true then return false end return ttd >= 10]],
  },
  [30] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 18265,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_requiem]],
      ["name"] = [[Siphon Life]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function dot_left(id) return sn.UnitDebuffExpiration("target", id, { player = true }) or 0 end if not has_target or dot_left(18265) > 1.5 or mana < 15 then return false end return ttd >= 12]],
  },
  [31] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 348,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_immolation]],
      ["name"] = [[Immolate]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local lead_hold = not destro and tank_pet and has_target and not on_us and not on_pet and thp >= 95 and not sn.HasDebuff("target", 980, { player = true }) and not sn.HasDebuff("target", 172, { player = true }) and (sn.IsCastable(980, "target") == true or sn.IsCastable(172, "target") == true) local function dot_left(id) return sn.UnitDebuffExpiration("target", id, { player = true }) or 0 end if destro or not has_target or lead_hold or dot_left(348) > 1.5 then return false end if sn.IsSpellKnown(172) ~= true then return ttd >= 6 and mana >= 15 end return thp >= 50 and ttd >= 10 and mana >= 30]],
  },
  [32] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1311676,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/warlock_curse_shadow]],
      ["name"] = [[Curse of the Elements]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true and sn.IsUnitFleeing(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" if demo or level < 40 or not has_target or sn.HasDebuff("target", 1311676) then return false end if thp < 70 or mana < 30 then return false end return ttd >= 30 or (matters and ttd >= 15)]],
  },
  [33] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 18223,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_grimward]],
      ["name"] = [[Curse of Exhaustion]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true if not has_target or thp > 25 or on_us or sn.UnitClassification("target") == "worldboss" then return false end if sn.HasDebuff("target", 18223) or sn.IsUnitStunned("target") == true or sn.IsUnitFleeing("target") == true then return false end local speed = sn.UnitSpeed("target") return (speed or 0) > 0 and sn.IsFacing("target", "player") == false]],
  },
  [34] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6353,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_fireball02]],
      ["name"] = [[Soul Fire]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end if not demo and not destro then return false end if sn.UnitBuffExpiration("player", 440873) <= 0 then return false end return ttd >= (sn.GetSpellCastingTime(6353) or 4) + 1]],
  },
  [35] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1316697,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_deathknight_hemorrhagicfever]],
      ["name"] = [[Wrack]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local function dot_left(id) return sn.UnitDebuffExpiration("target", id, { player = true }) or 0 end if not aff or not has_target or hp < 65 or mana < 45 or ttd < 5 then return false end local n = 0 for _, id in ipairs({ 172, 980, 18265 }) do if dot_left(id) > 0 then n = n + 1 end end return n >= 2]],
  },
  [36] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 689,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_lifedrain02]],
      ["name"] = [[Drain Life]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end if not has_target or ttd < 3 then return false end if hp < 75 and mana > hp then return true end if destro or mana < 15 then return false end return demo or level >= 30]],
  },
  [37] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 412758,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_burnout]],
      ["name"] = [[Incinerate]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end return destro and has_target and mana >= 15 and ttd >= 2.5]],
  },
  [38] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 686,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_shadowbolt]],
      ["name"] = [[Shadow Bolt]],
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
    ["lua"] = [[local function locked(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) > 1.5 end local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local demo = knows_any({ 1293695, 18788, 19028, 23785, 425464, 18708 }) local destro = not demo and knows_any({ 17877, 17962, 17959, 1225228, 412751, 426316, 17927 }) local aff = not demo and not destro and knows_any({ 18265, 1316697, 17804, 18271, 18094, 18223, 427712, 1310949 }) if not demo and not destro and not aff then aff = knows_any({ 17810, 18174, 18182, 403511, 18288, 18827, 18218, 17783 }) destro = not aff and knows_any({ 17788, 17778, 18119, 18130, 17917, 18135, 17793, 17815, 17954 }) demo = not aff and not destro and knows_any({ 18769, 1225214, 18731, 18709, 18754, 18697, 18694, 18705, 440870, 1235316 }) end if not demo and not destro then aff = true end local pet_out = sn.HasPet() == true local pet_name = pet_out and sn.GetSummonedPet() or nil local pet_hp = (pet_out and sn.UnitExists("pet")) and (sn.GetHealth("pet") or 100) or 0 local tank_pet = pet_name == "Voidwalker" or pet_name == "Felguard" or pet_name == "Succubus" or pet_name == "Incubus" local on_pet = pet_out and sn.UnitExists("target") and sn.UnitIsUnit("targettarget", "pet") == true local lead_hold = not destro and tank_pet and has_target and not on_us and not on_pet and thp >= 95 and not sn.HasDebuff("target", 980, { player = true }) and not sn.HasDebuff("target", 172, { player = true }) and (sn.IsCastable(980, "target") == true or sn.IsCastable(172, "target") == true) if not has_target or ttd < 2.5 or mana < 15 or lead_hold or locked(686) then return false end local wand = sn.HasWandEquipped() == true if wand and thp <= 10 then return false end if destro then return sn.IsSpellKnown(412758) ~= true and sn.IsSpellKnown(1293812) ~= true end return not wand or mana >= 90]],
  },
  [39] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5676,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_soulburn]],
      ["name"] = [[Searing Pain]],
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
    ["lua"] = [[local function locked(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) > 1.5 end local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true return has_target and locked(686) and not locked(5676) and ttd >= 2.5 and mana >= 15]],
  },
  [40] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 348,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_immolation]],
      ["name"] = [[Immolate]],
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
    ["lua"] = [[local function locked(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) > 1.5 end local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true if not has_target or not locked(686) or locked(348) or sn.IsSpellKnown(5676) == true then return false end return ttd >= 2.5 and mana >= 15]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true return has_target and sn.HasWandEquipped() == true and sn.IsCurrentSpell(5019) ~= true]],
  },

}