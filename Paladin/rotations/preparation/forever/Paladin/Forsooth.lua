return {
  [1] = {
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
  [2] = {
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
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 19740,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_fistofjustice]],
      ["name"] = [[Blessing of Might]],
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
    ["lua"] = [[return sn.UnitBuffExpiration("player", 19740) < 60 and not sn.HasBuff("player", 25782)]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 20217,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_magic_magearmor]],
      ["name"] = [[Blessing of Kings]],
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
    ["lua"] = [[if sn.IsRotationSpell(19740) then return false end return sn.UnitBuffExpiration("player", 20217) < 60 and not sn.HasBuff("player", 25898)]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 19742,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_sealofwisdom]],
      ["name"] = [[Blessing of Wisdom]],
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
    ["lua"] = [[if sn.IsRotationSpell(19740) or sn.IsRotationSpell(20217) then return false end return sn.UnitBuffExpiration("player", 19742) < 60 and not sn.HasBuff("player", 25894)]],
  },
  [6] = {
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
  [7] = {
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
  [8] = {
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

}