return {
  [1] = {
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
  [2] = {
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
  [3] = {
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
  [4] = {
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
  [5] = {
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
  [6] = {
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
  [7] = {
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
  [8] = {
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
  [9] = {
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
  [10] = {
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
    ["player"] = {},
    ["target"] = {},
    ["lua"] = [[if sn.HasBuff("player", 1044) then return false end if sn.IsUnitRooted("player") == true then return true end local _, run = sn.UnitSpeed("player") return run ~= nil and run > 0 and run < 4.2]],
  },
  [11] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 853,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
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
        ["max"] = 5,
        ["min"] = 0,
      },
      ["los"] = 1,
    },
  },

}