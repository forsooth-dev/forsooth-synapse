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
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 498,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_restoration]],
      ["name"] = [[Divine Protection]],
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
      ["debuff"] = {
        ["absent"] = {
          ["id"] = 25771,
        },
      },
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 25,
      },
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local immune_left = math.max(sn.UnitBuffExpiration("player", 498), sn.UnitBuffExpiration("player", 5573), sn.UnitBuffExpiration("player", 642), sn.UnitBuffExpiration("player", 1020)) local immune = immune_left > 0 or sn.HasBuff("player", 498) or sn.HasBuff("player", 5573) or sn.HasBuff("player", 642) or sn.HasBuff("player", 1020) local bop = sn.HasBuff("player", 1022) local forbearance = sn.HasDebuff("player", 25771) local _, shield_cd = sn.GetSpellCooldown(642) local shield_ready = sn.IsSpellKnown(642) == true and (shield_cd or 0) <= 1.5 and not forbearance local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(635) or casting == sn.GetSpellName(19750)) local cheap = hp <= 35 and attackers == 1 and not immune and not fight_ending and sn.UnitIsUnit("targettarget", "player") == true and sn.IsWithinDistance("player", "target", 5) == true and sn.UnitClassification("target") ~= "worldboss" and sn.IsCastable(853, "target") == true and sn.IsCastable(635) == true if level >= 10 or active == 0 or healing then return false end return not (hp > 15 and cheap)]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1311015,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_paladin_shieldofthetemplar]],
      ["name"] = [[Templar's Bulwark]],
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
      ["debuff"] = {
        ["absent"] = {
          ["id"] = 25771,
        },
      },
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local dying = hp < 15 or (hp < 50 and sn.GetTimeToDie("player") < 3) return dying]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 642,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_divineintervention]],
      ["name"] = [[Divine Shield]],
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
      ["debuff"] = {
        ["absent"] = {
          ["id"] = 25771,
        },
      },
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 35,
      },
    },
    ["target"] = {},
    ["lua"] = [[local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(635) or casting == sn.GetSpellName(19750)) return active >= 2 and not low_attacker and not fight_ending and not healing]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 498,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_restoration]],
      ["name"] = [[Divine Protection]],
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
      ["debuff"] = {
        ["absent"] = {
          ["id"] = 25771,
        },
      },
      ["health"] = {
        ["operator"] = [[<]],
        ["value"] = 35,
      },
    },
    ["target"] = {},
    ["lua"] = [[local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local immune_left = math.max(sn.UnitBuffExpiration("player", 498), sn.UnitBuffExpiration("player", 5573), sn.UnitBuffExpiration("player", 642), sn.UnitBuffExpiration("player", 1020)) local immune = immune_left > 0 or sn.HasBuff("player", 498) or sn.HasBuff("player", 5573) or sn.HasBuff("player", 642) or sn.HasBuff("player", 1020) local bop = sn.HasBuff("player", 1022) local forbearance = sn.HasDebuff("player", 25771) local _, shield_cd = sn.GetSpellCooldown(642) local shield_ready = sn.IsSpellKnown(642) == true and (shield_cd or 0) <= 1.5 and not forbearance local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(635) or casting == sn.GetSpellName(19750)) return active >= 2 and not low_attacker and not fight_ending and not healing and not shield_ready]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 642,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_divineintervention]],
      ["name"] = [[Divine Shield]],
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
      ["debuff"] = {
        ["absent"] = {
          ["id"] = 25771,
        },
      },
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local dying = hp < 15 or (hp < 50 and sn.GetTimeToDie("player") < 3) local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(635) or casting == sn.GetSpellName(19750)) return dying and active > 0 and not healing]],
  },
  [8] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 498,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_restoration]],
      ["name"] = [[Divine Protection]],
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
      ["debuff"] = {
        ["absent"] = {
          ["id"] = 25771,
        },
      },
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local immune_left = math.max(sn.UnitBuffExpiration("player", 498), sn.UnitBuffExpiration("player", 5573), sn.UnitBuffExpiration("player", 642), sn.UnitBuffExpiration("player", 1020)) local immune = immune_left > 0 or sn.HasBuff("player", 498) or sn.HasBuff("player", 5573) or sn.HasBuff("player", 642) or sn.HasBuff("player", 1020) local bop = sn.HasBuff("player", 1022) local forbearance = sn.HasDebuff("player", 25771) local _, shield_cd = sn.GetSpellCooldown(642) local shield_ready = sn.IsSpellKnown(642) == true and (shield_cd or 0) <= 1.5 and not forbearance local dying = hp < 15 or (hp < 50 and sn.GetTimeToDie("player") < 3) local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(635) or casting == sn.GetSpellName(19750)) return dying and active > 0 and not healing and not shield_ready]],
  },
  [9] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1022,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_sealofprotection]],
      ["name"] = [[Blessing of Protection]],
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
      ["debuff"] = {
        ["absent"] = {
          ["id"] = 25771,
        },
      },
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local dying = hp < 15 or (hp < 50 and sn.GetTimeToDie("player") < 3) local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(635) or casting == sn.GetSpellName(19750)) return dying and melee >= 1 and not healing and sn.IsCastable(642) ~= true and sn.IsCastable(498) ~= true]],
  },
  [10] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 633,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_layonhands]],
      ["name"] = [[Lay on Hands]],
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
        ["value"] = 15,
      },
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local immune_left = math.max(sn.UnitBuffExpiration("player", 498), sn.UnitBuffExpiration("player", 5573), sn.UnitBuffExpiration("player", 642), sn.UnitBuffExpiration("player", 1020)) local immune = immune_left > 0 or sn.HasBuff("player", 498) or sn.HasBuff("player", 5573) or sn.HasBuff("player", 642) or sn.HasBuff("player", 1020) local bop = sn.HasBuff("player", 1022) local forbearance = sn.HasDebuff("player", 25771) local _, shield_cd = sn.GetSpellCooldown(642) local shield_ready = sn.IsSpellKnown(642) == true and (shield_cd or 0) <= 1.5 and not forbearance local casting = sn.UnitCastingInfo("player") local healing = casting ~= nil and (casting == sn.GetSpellName(635) or casting == sn.GetSpellName(19750)) local cheap = hp <= 35 and attackers == 1 and not immune and not fight_ending and sn.UnitIsUnit("targettarget", "player") == true and sn.IsWithinDistance("player", "target", 5) == true and sn.UnitClassification("target") ~= "worldboss" and sn.IsCastable(853, "target") == true and sn.IsCastable(635) == true if immune or healing then return false end if hp <= 8 then return true end if cheap or active == 0 then return false end if forbearance then return not (sn.HasBuff("player", 1311015) or bop) end return not (sn.IsCastable(642) == true or sn.IsCastable(498) == true or sn.IsCastable(1311015) == true or (melee >= 1 and sn.IsCastable(1022) == true))]],
  },
  [11] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 853,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_sealofmight]],
      ["name"] = [[Hammer of Justice]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local immune_left = math.max(sn.UnitBuffExpiration("player", 498), sn.UnitBuffExpiration("player", 5573), sn.UnitBuffExpiration("player", 642), sn.UnitBuffExpiration("player", 1020)) local immune = immune_left > 0 or sn.HasBuff("player", 498) or sn.HasBuff("player", 5573) or sn.HasBuff("player", 642) or sn.HasBuff("player", 1020) local bop = sn.HasBuff("player", 1022) local forbearance = sn.HasDebuff("player", 25771) local _, shield_cd = sn.GetSpellCooldown(642) local shield_ready = sn.IsSpellKnown(642) == true and (shield_cd or 0) <= 1.5 and not forbearance local cheap = hp <= 35 and attackers == 1 and not immune and not fight_ending and sn.UnitIsUnit("targettarget", "player") == true and sn.IsWithinDistance("player", "target", 5) == true and sn.UnitClassification("target") ~= "worldboss" and sn.IsCastable(853, "target") == true and sn.IsCastable(635) == true return cheap]],
  },
  [12] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20216,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_heal]],
      ["name"] = [[Divine Favor]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local immune_left = math.max(sn.UnitBuffExpiration("player", 498), sn.UnitBuffExpiration("player", 5573), sn.UnitBuffExpiration("player", 642), sn.UnitBuffExpiration("player", 1020)) local immune = immune_left > 0 or sn.HasBuff("player", 498) or sn.HasBuff("player", 5573) or sn.HasBuff("player", 642) or sn.HasBuff("player", 1020) local bop = sn.HasBuff("player", 1022) local forbearance = sn.HasDebuff("player", 25771) local _, shield_cd = sn.GetSpellCooldown(642) local shield_ready = sn.IsSpellKnown(642) == true and (shield_cd or 0) <= 1.5 and not forbearance return hp <= 35 and not fight_ending and not sn.HasBuff("player", 20216) and (immune or melee == 0) and sn.IsCastable(635) == true]],
  },
  [13] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1310897,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/inv_misc_horn_03]],
      ["name"] = [[Voice of Truth]],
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
    ["lua"] = [[if not sn.UnitExists("target") then return false end local cast = sn.UnitCastingInfo("target") or sn.UnitChannelInfo("target") if not cast then return false end if sn.UnitCastingTarget("target", "player") ~= true and sn.IsWithinDistance("player", "target", 10) ~= true then return false end local s, silence = string.lower(cast), false for _, w in ipairs({ "silence", "counterspell", "spell lock", "pacif", "interrupt" }) do if string.find(s, w, 1, true) then silence = true break end end return silence and sn.IsCastable(853, "target") ~= true]],
  },
  [14] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 20066,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_prayerofhealing]],
      ["name"] = [[Repentance]],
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
      ["health"] = {
        ["operator"] = [[>]],
        ["value"] = 25,
      },
      ["los"] = 1,
    },
    ["lua"] = [[local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return attackers >= 2 and not fight_ending]],
  },
  [15] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 2878,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_turnundead]],
      ["name"] = [[Turn Undead]],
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
      ["health"] = {
        ["operator"] = [[>]],
        ["value"] = 25,
      },
      ["los"] = 1,
    },
    ["lua"] = [[local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return attackers >= 2 and not fight_ending and sn.IsCastable(20066) ~= true]],
  },
  [16] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 853,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_sealofmight]],
      ["name"] = [[Hammer of Justice]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 55 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end local at_me = sn.UnitCastingTarget("target", "player") == true for _, w in ipairs({ "polymorph", "fear", "sleep", "hex", "charm", "seduction", "hibernate", "terror", "scream", "silence", "domination", "mind control", "roots", "banish", "shackle", "net" }) do if string.find(s, w, 1, true) then return at_me end end return at_me and hp <= 50]],
  },
  [17] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 853,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_sealofmight]],
      ["name"] = [[Hammer of Justice]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true if not has_target or thp > 25 or sn.UnitClassification("target") == "worldboss" then return false end if sn.IsUnitStunned("target") == true or sn.HasDebuff("target", 20184) then return false end if sn.UnitIsUnit("targettarget", "player") == true then return false end local speed = sn.UnitSpeed("target") return (speed or 0) > 0 and sn.IsFacing("target", "player") == false]],
  },
  [18] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1311606,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_searinglight]],
      ["name"] = [[Holy Shock]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local immune_left = math.max(sn.UnitBuffExpiration("player", 498), sn.UnitBuffExpiration("player", 5573), sn.UnitBuffExpiration("player", 642), sn.UnitBuffExpiration("player", 1020)) local immune = immune_left > 0 or sn.HasBuff("player", 498) or sn.HasBuff("player", 5573) or sn.HasBuff("player", 642) or sn.HasBuff("player", 1020) local bop = sn.HasBuff("player", 1022) local forbearance = sn.HasDebuff("player", 25771) local _, shield_cd = sn.GetSpellCooldown(642) local shield_ready = sn.IsSpellKnown(642) == true and (shield_cd or 0) <= 1.5 and not forbearance local floor = (immune or bop) and 90 or 50 local heal_want = hp <= floor if heal_want and not immune and not bop and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end return heal_want]],
  },
  [19] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 635,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_holybolt]],
      ["name"] = [[Holy Light]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local immune_left = math.max(sn.UnitBuffExpiration("player", 498), sn.UnitBuffExpiration("player", 5573), sn.UnitBuffExpiration("player", 642), sn.UnitBuffExpiration("player", 1020)) local immune = immune_left > 0 or sn.HasBuff("player", 498) or sn.HasBuff("player", 5573) or sn.HasBuff("player", 642) or sn.HasBuff("player", 1020) local bop = sn.HasBuff("player", 1022) local forbearance = sn.HasDebuff("player", 25771) local _, shield_cd = sn.GetSpellCooldown(642) local shield_ready = sn.IsSpellKnown(642) == true and (shield_cd or 0) <= 1.5 and not forbearance local floor = (immune or bop) and 90 or 50 local heal_want = hp <= floor if heal_want and not immune and not bop and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function blocked(cast_sec) if bop then return false end if immune_left > 0 and immune_left >= cast_sec - 1 then return false end if melee >= 2 and hp > 35 then return true end if melee >= 2 and not forbearance and (sn.IsCastable(642) == true or sn.IsCastable(498) == true or (hp <= 15 and sn.IsCastable(1022) == true)) then return true end if active >= 2 and hp <= 35 and not low_attacker and not forbearance and (sn.IsCastable(642) == true or sn.IsCastable(498) == true) then return true end if melee >= 2 and hp <= 15 and sn.IsCastable(633) == true then return true end if fight_ending then return true end if melee == 1 and hp > 35 then return true end return false end return heal_want and not blocked(sn.GetSpellCastingTime(635) or 2.5)]],
  },
  [20] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19750,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_flashheal]],
      ["name"] = [[Flash of Light]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local immune_left = math.max(sn.UnitBuffExpiration("player", 498), sn.UnitBuffExpiration("player", 5573), sn.UnitBuffExpiration("player", 642), sn.UnitBuffExpiration("player", 1020)) local immune = immune_left > 0 or sn.HasBuff("player", 498) or sn.HasBuff("player", 5573) or sn.HasBuff("player", 642) or sn.HasBuff("player", 1020) local bop = sn.HasBuff("player", 1022) local forbearance = sn.HasDebuff("player", 25771) local _, shield_cd = sn.GetSpellCooldown(642) local shield_ready = sn.IsSpellKnown(642) == true and (shield_cd or 0) <= 1.5 and not forbearance local floor = (immune or bop) and 90 or 50 local heal_want = hp <= floor if heal_want and not immune and not bop and hp > 15 then if melee >= 2 and low_attacker then heal_want = false end if attackers == 1 and sn.UnitIsUnit("targettarget", "player") == true and sn.GetTimeToDie("target") * 1.5 < sn.GetTimeToDie("player") then heal_want = false end end local function blocked(cast_sec) if bop then return false end if immune_left > 0 and immune_left >= cast_sec - 1 then return false end if melee >= 2 and hp > 35 then return true end if melee >= 2 and not forbearance and (sn.IsCastable(642) == true or sn.IsCastable(498) == true or (hp <= 15 and sn.IsCastable(1022) == true)) then return true end if active >= 2 and hp <= 35 and not low_attacker and not forbearance and (sn.IsCastable(642) == true or sn.IsCastable(498) == true) then return true end if melee >= 2 and hp <= 15 and sn.IsCastable(633) == true then return true end if fight_ending then return true end if melee == 1 and hp > 35 then return true end return false end return heal_want and not blocked(sn.GetSpellCastingTime(19750) or 1.5)]],
  },
  [21] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 4987,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_renew]],
      ["name"] = [[Cleanse]],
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
    ["lua"] = [[if sn.GetTimeToDie("player") < 3 then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local kind = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if kind == "Magic" or kind == "Poison" or kind == "Disease" then return true end end return false]],
  },
  [22] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1152,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_purify]],
      ["name"] = [[Purify]],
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
    ["lua"] = [[if sn.IsSpellKnown(4987) or sn.GetTimeToDie("player") < 3 then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local kind = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if kind == "Poison" or kind == "Disease" then return true end end return false]],
  },
  [23] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 7294,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_auraoflight]],
      ["name"] = [[Retribution Aura]],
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
          ["id"] = 7294,
        },
      },
    },
    ["target"] = {},
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local devo_hold = sn.InCombat("player") == true and (sn.HasBuff("player", 465) or (hp < 60 and not fight_ending)) return not (devo_hold and sn.IsRotationSpell(465))]],
  },
  [24] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 465,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_devotionaura]],
      ["name"] = [[Devotion Aura]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local devo_hold = sn.InCombat("player") == true and (sn.HasBuff("player", 465) or (hp < 60 and not fight_ending)) if sn.HasBuff("player", 465) then return false end return not sn.IsSpellKnown(7294) or devo_hold]],
  },
  [25] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 21082,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_holysmite]],
      ["name"] = [[Seal of the Crusader]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local _, judge_cd = sn.GetSpellCooldown(20271) local judge_ready = sn.IsSpellKnown(20271) and (judge_cd or 0) <= 0 local tclass = has_target and sn.UnitClassification("target") or "normal" local crusader = has_target and (tclass == "elite" or tclass == "rareelite" or tclass == "worldboss") and thp >= 50 and not sn.HasDebuff("target", 21183) local crusader_next = crusader and sn.IsSpellKnown(21082) and judge_ready return crusader_next and in_judge and not sn.HasBuff("player", 21082)]],
  },
  [26] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20375,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_warrior_innerrage]],
      ["name"] = [[Seal of Command]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local shockadin = sn.IsSpellKnown(1311606) or sn.IsSpellKnown(20473) local command_known = sn.IsSpellKnown(20375) local _, judge_cd = sn.GetSpellCooldown(20271) local judge_ready = sn.IsSpellKnown(20271) and (judge_cd or 0) <= 0 local tclass = has_target and sn.UnitClassification("target") or "normal" local crusader = has_target and (tclass == "elite" or tclass == "rareelite" or tclass == "worldboss") and thp >= 50 and not sn.HasDebuff("target", 21183) local crusader_next = crusader and sn.IsSpellKnown(21082) and judge_ready local fresh = 30 - 4 local swap_hold = crusader_next or (crusader and sn.UnitBuffExpiration("player", 21082) > fresh) or (sn.UnitBuffExpiration("player", 20164) > fresh and not sn.HasDebuff("target", 20184)) or (sn.UnitBuffExpiration("player", 20165) > fresh and not sn.HasDebuff("target", 20185)) or (sn.UnitBuffExpiration("player", 20166) > fresh and not sn.HasDebuff("target", 20186)) local uw = sn.GetBuffInfo("player", 1311703) local uw_stacks = uw and uw.count or 0 local uw_spending = uw_stacks > 0 and sn.UnitBuffExpiration("player", 21084) > 30 - 4.5 return has_target and command_known and not shockadin and not swap_hold and not uw_spending and sn.UnitBuffExpiration("player", 20375) < 2]],
  },
  [27] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 21084,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_thunderbolt]],
      ["name"] = [[Seal of Righteousness]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local shockadin = sn.IsSpellKnown(1311606) or sn.IsSpellKnown(20473) local command_known = sn.IsSpellKnown(20375) local _, judge_cd = sn.GetSpellCooldown(20271) local judge_ready = sn.IsSpellKnown(20271) and (judge_cd or 0) <= 0 local tclass = has_target and sn.UnitClassification("target") or "normal" local crusader = has_target and (tclass == "elite" or tclass == "rareelite" or tclass == "worldboss") and thp >= 50 and not sn.HasDebuff("target", 21183) local crusader_next = crusader and sn.IsSpellKnown(21082) and judge_ready local fresh = 30 - 4 local swap_hold = crusader_next or (crusader and sn.UnitBuffExpiration("player", 21082) > fresh) or (sn.UnitBuffExpiration("player", 20164) > fresh and not sn.HasDebuff("target", 20184)) or (sn.UnitBuffExpiration("player", 20165) > fresh and not sn.HasDebuff("target", 20185)) or (sn.UnitBuffExpiration("player", 20166) > fresh and not sn.HasDebuff("target", 20186)) return has_target and (shockadin or not command_known) and not swap_hold and sn.UnitBuffExpiration("player", 21084) < 2]],
  },
  [28] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1044,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_sealofvalor]],
      ["name"] = [[Blessing of Freedom]],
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
    ["lua"] = [[if sn.HasBuff("player", 1044) then return false end if sn.IsUnitRooted("player") == true then return true end local _, run = sn.UnitSpeed("player") local slowed = run ~= nil and run > 0 and run < 4.2 if not slowed then for _, name in ipairs({ "Dazed", "Hamstring", "Wing Clip", "Crippling Poison", "Frost Shock", "Frostbolt", "Chilled", "Piercing Howl", "Concussive Shot", "Cone of Cold", "Slow" }) do if sn.HasDebuff("player", name) then slowed = true break end end end return slowed and sn.UnitExists("target") and sn.IsWithinDistance("player", "target", 5) ~= true]],
  },
  [29] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20164,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_sealofwrath]],
      ["name"] = [[Seal of Justice]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local shockadin = sn.IsSpellKnown(1311606) or sn.IsSpellKnown(20473) local command_known = sn.IsSpellKnown(20375) local _, judge_cd = sn.GetSpellCooldown(20271) local judge_ready = sn.IsSpellKnown(20271) and (judge_cd or 0) <= 0 local mana_now, mana_max = sn.UnitPower("player", 0), sn.UnitPowerMax("player", 0) local back = command_known and "Seal of Command" or "Seal of Righteousness" local function swap_ok(seal, floor) if sn.HasBuff("player", seal) or mana_max <= 0 then return true end local cost = sn.GetSpellCost(seal) + sn.GetSpellCost("Judgement") + sn.GetSpellCost(back) return (mana_now - cost) / mana_max * 100 >= floor end local justice = level >= 10 and has_target and sn.IsSpellKnown(20164) and thp <= 35 and sn.UnitClassification("target") ~= "worldboss" and sn.UnitCreatureType("target") == "Humanoid" and ttd >= 3 and not sn.HasDebuff("target", 20184) and swap_ok("Seal of Justice", 15) return justice and in_judge and judge_ready and not sn.HasBuff("player", 20164)]],
  },
  [30] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20271,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_righteousfury]],
      ["name"] = [[Judgement]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local shockadin = sn.IsSpellKnown(1311606) or sn.IsSpellKnown(20473) local command_known = sn.IsSpellKnown(20375) local mana_now, mana_max = sn.UnitPower("player", 0), sn.UnitPowerMax("player", 0) local back = command_known and "Seal of Command" or "Seal of Righteousness" local function swap_ok(seal, floor) if sn.HasBuff("player", seal) or mana_max <= 0 then return true end local cost = sn.GetSpellCost(seal) + sn.GetSpellCost("Judgement") + sn.GetSpellCost(back) return (mana_now - cost) / mana_max * 100 >= floor end local justice = level >= 10 and has_target and sn.IsSpellKnown(20164) and thp <= 35 and sn.UnitClassification("target") ~= "worldboss" and sn.UnitCreatureType("target") == "Humanoid" and ttd >= 3 and not sn.HasDebuff("target", 20184) and swap_ok("Seal of Justice", 15) return justice and sn.HasBuff("player", 20164)]],
  },
  [31] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20925,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_blessingofprotection]],
      ["name"] = [[Holy Shield]],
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
          ["id"] = 20925,
        },
      },
      ["combat"] = 1,
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if melee == 0 or sn.HasBuff("player", 1328551) then return false end if sn.IsSpellKnown(1328544) and sn.IsCastable(679, "target") == true then return false end if active >= 2 then return mana >= 15 end return mana >= 30]],
  },
  [32] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20165,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_healingaura]],
      ["name"] = [[Seal of Light]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local shockadin = sn.IsSpellKnown(1311606) or sn.IsSpellKnown(20473) local command_known = sn.IsSpellKnown(20375) local _, judge_cd = sn.GetSpellCooldown(20271) local judge_ready = sn.IsSpellKnown(20271) and (judge_cd or 0) <= 0 local mana_now, mana_max = sn.UnitPower("player", 0), sn.UnitPowerMax("player", 0) local back = command_known and "Seal of Command" or "Seal of Righteousness" local function swap_ok(seal, floor) if sn.HasBuff("player", seal) or mana_max <= 0 then return true end local cost = sn.GetSpellCost(seal) + sn.GetSpellCost("Judgement") + sn.GetSpellCost(back) return (mana_now - cost) / mana_max * 100 >= floor end if level < 10 or not has_target or not in_judge or not judge_ready then return false end if sn.IsRotationSpell(20166) and mana < hp then return false end local c = sn.UnitClassification("target") if c == "elite" or c == "rareelite" or c == "worldboss" then return false end if thp < 60 or ttd < 15 then return false end if sn.HasDebuff("target", 20185) or sn.HasDebuff("target", 20186) then return false end return not sn.HasBuff("player", 20165) and swap_ok("Seal of Light", 60)]],
  },
  [33] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20271,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_righteousfury]],
      ["name"] = [[Judgement]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[return sn.HasBuff("player", 20165) and not sn.HasDebuff("target", 20185)]],
  },
  [34] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20166,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_righteousnessaura]],
      ["name"] = [[Seal of Wisdom]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local shockadin = sn.IsSpellKnown(1311606) or sn.IsSpellKnown(20473) local command_known = sn.IsSpellKnown(20375) local _, judge_cd = sn.GetSpellCooldown(20271) local judge_ready = sn.IsSpellKnown(20271) and (judge_cd or 0) <= 0 local mana_now, mana_max = sn.UnitPower("player", 0), sn.UnitPowerMax("player", 0) local back = command_known and "Seal of Command" or "Seal of Righteousness" local function swap_ok(seal, floor) if sn.HasBuff("player", seal) or mana_max <= 0 then return true end local cost = sn.GetSpellCost(seal) + sn.GetSpellCost("Judgement") + sn.GetSpellCost(back) return (mana_now - cost) / mana_max * 100 >= floor end if level < 10 or not has_target or not in_judge or not judge_ready then return false end if sn.IsRotationSpell(20165) and mana >= hp then return false end local c = sn.UnitClassification("target") if c == "elite" or c == "rareelite" or c == "worldboss" then return false end if thp < 60 or ttd < 15 then return false end if sn.HasDebuff("target", 20185) or sn.HasDebuff("target", 20186) then return false end return not sn.HasBuff("player", 20166) and swap_ok("Seal of Wisdom", 15)]],
  },
  [35] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20271,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_righteousfury]],
      ["name"] = [[Judgement]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[return sn.HasBuff("player", 20166) and not sn.HasDebuff("target", 20186)]],
  },
  [36] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20271,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_righteousfury]],
      ["name"] = [[Judgement]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local _, judge_cd = sn.GetSpellCooldown(20271) local judge_ready = sn.IsSpellKnown(20271) and (judge_cd or 0) <= 0 local tclass = has_target and sn.UnitClassification("target") or "normal" local crusader = has_target and (tclass == "elite" or tclass == "rareelite" or tclass == "worldboss") and thp >= 50 and not sn.HasDebuff("target", 21183) local crusader_next = crusader and sn.IsSpellKnown(21082) and judge_ready return crusader and sn.HasBuff("player", 21082)]],
  },
  [37] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20271,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_righteousfury]],
      ["name"] = [[Judgement]],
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
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true if sn.HasBuff("player", 1311649) then return false end if level < 10 then return true end if ttd < 4 then return false end if sn.IsUnitStunned("target") == true and sn.HasBuff("player", 20375) then return true end return mana >= 30]],
  },
  [38] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1310994,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_paladin_judgementred]],
      ["name"] = [[Swift Judgement]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true if not in_judge or ttd < 4 then return false end local _, cd = sn.GetSpellCooldown(20271) if (cd or 0) <= 1.5 then return false end for _, seal in ipairs({ 20375, 21084, 21082, 20164, 20165, 20166 }) do if sn.HasBuff("player", seal) then return true end end return false]],
  },
  [39] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 26573,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_innerfire]],
      ["name"] = [[Consecration]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local shockadin = sn.IsSpellKnown(1311606) or sn.IsSpellKnown(20473) local command_known = sn.IsSpellKnown(20375) if sn.IsMoving() or (sn.UnitExists("target") and sn.IsUnitFleeing("target") == true) then return false end local staying, arriving, lasting = 0, false, false for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.IsWithinDistance("player", u, 8) == true then local speed = sn.UnitSpeed(u) if (speed or 0) > 0 and sn.IsWithinDistance("player", u, 5) ~= true then arriving = true end if (sn.GetHealth(u) or 0) > 25 and sn.IsUnitFleeing(u) ~= true then staying = staying + 1 if sn.GetTimeToDie(u) >= 4 then lasting = true end end end end if arriving or not lasting then return false end if shockadin and staying >= 1 then return mana >= 30 end if staying >= 3 then return mana >= 30 end if staying == 2 then return mana >= 60 end return false]],
  },
  [40] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 24275,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_thunderclap]],
      ["name"] = [[Hammer of Wrath]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local shockadin = sn.IsSpellKnown(1311606) or sn.IsSpellKnown(20473) local command_known = sn.IsSpellKnown(20375) local tclass_w = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass_w == "elite" or tclass_w == "rareelite" or tclass_w == "worldboss" local worth = (matters and mana >= 30) or mana >= 90 if shockadin or thp > 20 or not worth then return false end return (sn.GetSpellCastingTime(24275) or 1) == 0 or not sn.IsMoving()]],
  },
  [41] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 407632,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_paladin_hammeroftherighteous]],
      ["name"] = [[Hammer of the Righteous]],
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
    ["lua"] = [[local n = sn.GetNumEnemiesNearUnit("player") return n ~= nil and (n[5] or 0) >= 2]],
  },
  [42] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 679,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/classicon_paladin]],
      ["name"] = [[Holy Strike]],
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
  },
  [43] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 407632,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_paladin_hammeroftherighteous]],
      ["name"] = [[Hammer of the Righteous]],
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
  },
  [44] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 20216,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_heal]],
      ["name"] = [[Divine Favor]],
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
        ["value"] = 65,
      },
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local shockadin = sn.IsSpellKnown(1311606) or sn.IsSpellKnown(20473) local command_known = sn.IsSpellKnown(20375) if not shockadin or mana < 30 or sn.HasBuff("player", 20216) then return false end return has_target and sn.IsWithinDistance("player", "target", 20) == true and sn.IsCastable(1311606, "target") == true]],
  },
  [45] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1311606,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_searinglight]],
      ["name"] = [[Holy Shock]],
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
        ["operator"] = [[>]],
        ["value"] = 65,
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local shockadin = sn.IsSpellKnown(1311606) or sn.IsSpellKnown(20473) local command_known = sn.IsSpellKnown(20375) return shockadin and mana >= 30]],
  },
  [46] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 24275,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_thunderclap]],
      ["name"] = [[Hammer of Wrath]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local shockadin = sn.IsSpellKnown(1311606) or sn.IsSpellKnown(20473) local command_known = sn.IsSpellKnown(20375) local tclass_w = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass_w == "elite" or tclass_w == "rareelite" or tclass_w == "worldboss" local worth = (matters and mana >= 30) or mana >= 90 if not shockadin or thp > 20 or not worth then return false end return (sn.GetSpellCastingTime(24275) or 1) == 0 or not sn.IsMoving()]],
  },
  [47] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 21084,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_thunderbolt]],
      ["name"] = [[Seal of Righteousness]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local uw = sn.GetBuffInfo("player", 1311703) local uw_stacks = uw and uw.count or 0 local uw_spending = uw_stacks > 0 and sn.UnitBuffExpiration("player", 21084) > 30 - 4.5 return in_melee and sn.HasBuff("player", 20375) and uw_stacks >= 3 and mana >= 60]],
  },
  [48] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 879,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_excorcism_02]],
      ["name"] = [[Exorcism]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local in_judge = has_target and sn.IsWithinDistance("player", "target", 10) == true local attackers, melee, active, elite, low_attacker, all_low = 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local stunned = sn.IsUnitStunned(u) == true if not stunned then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass_w = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass_w == "elite" or tclass_w == "rareelite" or tclass_w == "worldboss" local worth = (matters and mana >= 30) or mana >= 90 local kind = sn.UnitCreatureType("target") return (kind == "Undead" or kind == "Demon") and ttd >= 4 and worth]],
  },
  [49] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2812,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_excorcism]],
      ["name"] = [[Holy Wrath]],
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
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 if sn.IsMoving() or mana < 30 then return false end local n = 0 for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.IsWithinDistance("player", u, 20) == true then local kind = sn.UnitCreatureType(u) if (kind == "Undead" or kind == "Demon") and sn.GetTimeToDie(u) >= 4 then n = n + 1 end end end return n >= 2]],
  },

}