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
    ["lua"] = [[if sn.IsAutoAttacking() or sn.HasWandEquipped() == true or sn.IsUnitFrozen("target") == true then return false end return sn.UnitExists("target") and sn.IsAlive("target") and sn.IsWithinDistance("player", "target", 5) == true]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 11958,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_frost]],
      ["name"] = [[Ice Block]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local dying = hp <= 15 or (hp <= 40 and sn.GetTimeToDie("player") < 3) return dying and attackers >= 1 and not fight_ending and not sn.HasBuff("player", 11958)]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 12472,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_wizardmark]],
      ["name"] = [[Cold Snap]],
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
    ["lua"] = [[local hp = sn.GetHealth("player") or 100 local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local dying = hp <= 15 or (hp <= 40 and sn.GetTimeToDie("player") < 3) local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, left = sn.GetSpellCooldown(id) return (left or 0) <= 1.5 end if attackers == 0 or fight_ending or sn.HasBuff("player", 11958) then return false end if dying and sn.IsSpellKnown(11958) == true and not ready(11958) then return true end return hp <= 40 and melee >= 1 and not ready(122) and not ready(11426) and not sn.HasBuff("player", 11426)]],
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 11426,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_ice_lament]],
      ["name"] = [[Ice Barrier]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if sn.HasBuff("player", 11426) or mana < 15 or fight_ending then return false end return attackers >= 1 or (has_target and ttd >= 25)]],
  },
  [5] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 543,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_firearmor]],
      ["name"] = [[Fire Ward]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local function incoming(words) for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then local cast = sn.UnitCastingInfo(u) or sn.UnitChannelInfo(u) if cast then local s = string.lower(cast) for _, w in ipairs(words) do if string.find(s, w, 1, true) then return true end end end end end return false end if sn.HasBuff("player", 543) or mana < 15 or (thp <= 20 and hp > 50) then return false end return incoming({ "fire", "flame", "scorch", "pyro", "immolat", "burn", "incinerat", "lava", "ember" })]],
  },
  [6] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 6143,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_frostward]],
      ["name"] = [[Frost Ward]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local function incoming(words) for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then local cast = sn.UnitCastingInfo(u) or sn.UnitChannelInfo(u) if cast then local s = string.lower(cast) for _, w in ipairs(words) do if string.find(s, w, 1, true) then return true end end end end end return false end if sn.HasBuff("player", 6143) or mana < 15 or (thp <= 20 and hp > 50) then return false end return incoming({ "frost", "ice", "icy", "chill", "blizzard" })]],
  },
  [7] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1463,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_shadow_detectlesserinvisibility]],
      ["name"] = [[Mana Shield]],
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
        ["value"] = 50,
      },
    },
    ["target"] = {},
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local caster = on_us and (sn.UnitCastingInfo("target") ~= nil or sn.UnitChannelInfo("target") ~= nil or (not near_target and not frozen and sn.InCombat("player") == true and (sn.UnitSpeed("target") or 0) == 0 and sn.IsUnitStunned("target") ~= true and sn.IsUnitRooted("target") ~= true)) local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, left = sn.GetSpellCooldown(id) return (left or 0) <= 1.5 end if melee - ((caster and in_melee) and 1 or 0) <= 0 or fight_ending or mana < 30 then return false end if sn.HasBuff("player", 1463) or sn.HasBuff("player", 11426) or ready(11426) then return false end return true]],
  },
  [8] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 122,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_frostnova]],
      ["name"] = [[Frost Nova]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local caster = on_us and (sn.UnitCastingInfo("target") ~= nil or sn.UnitChannelInfo("target") ~= nil or (not near_target and not frozen and sn.InCombat("player") == true and (sn.UnitSpeed("target") or 0) == 0 and sn.IsUnitStunned("target") ~= true and sn.IsUnitRooted("target") ~= true)) local sheep_near, sheep_out = false, false for _, list in ipairs({ "Targeting Player", "Hostile Units" }) do for _, u in ipairs(sn.GetObjects(list) or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.HasDebuff(u, 118) then sheep_out = true if sn.IsWithinDistance("player", u, 12) == true then sheep_near = true end end end end if melee_free == 0 or fight_ending or sheep_near then return false end if melee_free == 1 and caster and in_melee and sn.IsSpellKnown(11170) ~= true and sn.IsSpellKnown(1312002) ~= true then return false end if has_target and sn.UnitClassification("target") == "worldboss" then return false end return not (attackers == 1 and ttd < 2)]],
  },
  [9] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1953,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_arcane_blink]],
      ["name"] = [[Blink]],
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
        ["value"] = 60,
      },
    },
    ["target"] = {},
    ["lua"] = [[local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low return melee >= 1 and (sn.IsUnitRooted("player") == true or sn.IsUnitStunned("player") == true)]],
  },
  [10] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2139,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_iceshock]],
      ["name"] = [[Counterspell]],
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
    ["lua"] = [[local function kick_due() if sn.UnitIsInterruptible("target") ~= true or sn.UnitClassification("target") == "worldboss" then return false end local cast, _, _, _, start_ms, end_ms = sn.UnitCastingInfo("target") local channel = false if not cast then cast, _, _, _, start_ms, end_ms = sn.UnitChannelInfo("target") channel = cast ~= nil end if not cast or not start_ms or not end_ms or end_ms <= start_ms then return false end local elapsed, total = GetTime() - start_ms / 1000, (end_ms - start_ms) / 1000 if elapsed < 0.25 then return false end if not channel and elapsed / total < 50 / 100 and total - elapsed > 0.5 + 0.2 then return false end local s = string.lower(cast) for _, w in ipairs({ "heal", "mend", "renew", "rejuvenation", "regrowth", "flash of light", "holy light", "prayer" }) do if string.find(s, w, 1, true) then return true end end return sn.UnitCastingTarget("target", "player") == true end return kick_due()]],
  },
  [11] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 475,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_removecurse]],
      ["name"] = [[Remove Lesser Curse]],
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
    ["lua"] = [[if sn.GetTimeToDie("player") < 3 then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local kind = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if kind == "Curse" then return true end end return false]],
  },
  [12] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 12051,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_purge]],
      ["name"] = [[Evocation]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local caster = on_us and (sn.UnitCastingInfo("target") ~= nil or sn.UnitChannelInfo("target") ~= nil or (not near_target and not frozen and sn.InCombat("player") == true and (sn.UnitSpeed("target") or 0) == 0 and sn.IsUnitStunned("target") ~= true and sn.IsUnitRooted("target") ~= true)) if mana > 15 or melee > 0 or fight_ending or caster then return false end return attackers >= 2 or (has_target and ttd >= 8)]],
  },
  [13] = {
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return has_target and ttd >= 4 * 2 and (matters or ttd >= 20)]],
  },
  [14] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 12042,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_lightning]],
      ["name"] = [[Arcane Power]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return has_target and mana >= 30 and ttd >= 4 * 2 and (matters or ttd >= 20)]],
  },
  [15] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 11129,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_sealoffire]],
      ["name"] = [[Combustion]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return has_target and ttd >= 4 * 2 and (matters or ttd >= 20)]],
  },
  [16] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 425121,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_coldhearted]],
      ["name"] = [[Icy Veins]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" return has_target and ttd >= 4 * 2 and (matters or ttd >= 20)]],
  },
  [17] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 12043,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_enchantarmor]],
      ["name"] = [[Presence of Mind]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) if not has_target or pom or ttd < 6 or not (matters or ttd >= 20) then return false end if sn.IsCastable(11366) == true then return true end return ab >= 4 and sn.IsCastable(1326079) == true]],
  },
  [18] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 118,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_polymorph]],
      ["name"] = [[Polymorph]],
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
      ["health"] = {
        ["operator"] = [[>]],
        ["value"] = 80,
      },
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local sheep_near, sheep_out = false, false for _, list in ipairs({ "Targeting Player", "Hostile Units" }) do for _, u in ipairs(sn.GetObjects(list) or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.HasDebuff(u, 118) then sheep_out = true if sn.IsWithinDistance("player", u, 12) == true then sheep_near = true end end end end if not has_target or thp > 80 or ttd < 4 or attackers < 2 then return false end if sheep_out or fight_ending or mana < 15 then return false end local fresh = 0 for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.UnitIsUnit(u, "target") ~= true and (sn.GetHealth(u) or 100) > 80 then local kind = sn.UnitCreatureType(u) if (kind ~= "Humanoid" and kind ~= "Beast") or sn.UnitClassification(u) == "worldboss" or sn.UnitIsPlayer(u) then return false end fresh = fresh + 1 end end return fresh >= 1]],
  },
  [19] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1449,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_wispsplode]],
      ["name"] = [[Arcane Explosion]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local sheep_near, sheep_out = false, false for _, list in ipairs({ "Targeting Player", "Hostile Units" }) do for _, u in ipairs(sn.GetObjects(list) or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.HasDebuff(u, 118) then sheep_out = true if sn.IsWithinDistance("player", u, 12) == true then sheep_near = true end end end end return around >= 3 and mana >= 30 and not sheep_near and not fight_ending]],
  },
  [20] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 11113,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_holy_excorcism_02]],
      ["name"] = [[Blast Wave]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local sheep_near, sheep_out = false, false for _, list in ipairs({ "Targeting Player", "Hostile Units" }) do for _, u in ipairs(sn.GetObjects(list) or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.HasDebuff(u, 118) then sheep_out = true if sn.IsWithinDistance("player", u, 12) == true then sheep_near = true end end end end local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, left = sn.GetSpellCooldown(id) return (left or 0) <= 1.5 end if sheep_near or mana < 15 or fight_ending then return false end return around >= 2 or (melee_free >= 1 and not ready(122))]],
  },
  [21] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 10,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_icestorm]],
      ["name"] = [[Blizzard]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local sheep_near, sheep_out = false, false for _, list in ipairs({ "Targeting Player", "Hostile Units" }) do for _, u in ipairs(sn.GetObjects(list) or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.HasDebuff(u, 118) then sheep_out = true if sn.IsWithinDistance("player", u, 12) == true then sheep_near = true end end end end if sheep_near or mana < 30 or ttd < 4 * 2 then return false end local n = sn.GetNumEnemiesNearUnit("target") return n ~= nil and (n[8] or 0) >= 3]],
  },
  [22] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 2120,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_selfdestruct]],
      ["name"] = [[Flamestrike]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local sheep_near, sheep_out = false, false for _, list in ipairs({ "Targeting Player", "Hostile Units" }) do for _, u in ipairs(sn.GetObjects(list) or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.HasDebuff(u, 118) then sheep_out = true if sn.IsWithinDistance("player", u, 12) == true then sheep_near = true end end end end if sheep_near or mana < 30 or ttd < 4 * 2 then return false end local n = sn.GetNumEnemiesNearUnit("target") return n ~= nil and (n[8] or 0) >= 3]],
  },
  [23] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 11366,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_fireball02]],
      ["name"] = [[Pyroblast]],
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
        ["max"] = 35,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local spec = 0 for _, row in ipairs({ { 1, { 11426 } }, { 2, { 11129 } }, { 3, { 12042 } }, { 1, { 11180 } }, { 2, { 11124 } }, { 3, { 15058 } }, { 1, { 12472, 400647, 400669, 400670, 11190 } }, { 2, { 11113, 11115 } }, { 3, { 12043, 11232 } }, { 1, { 11958, 11170, 16757 } }, { 2, { 400624, 29074, 11095, 11094 } }, { 3, { 1326079, 18462, 11252, 11255 } }, { 1, { 1312002, 11160, 11185 } }, { 2, { 11366, 11083, 11108, 11078 } }, { 3, { 400574, 11247, 11242 } }, { 1, { 11207, 11071, 11165, 11175 } }, { 2, { 11119, 11100, 11103 } }, { 3, { 11213, 400588, 1326083, 11210, 29441 } }, { 1, { 11070, 11189, 29438 } }, { 2, { 18459, 11069 } }, { 3, { 6057, 11237, 28574 } } }) do for _, id in ipairs(row[2]) do if sn.IsSpellKnown(id) == true then spec = row[1] break end end if spec ~= 0 then break end end local frost, fire, arcane = spec == 1, spec == 2, spec == 3 local frost_style = spec == 0 or spec == 1 if not fire or not has_target or on_us or attackers > 0 or thp < 95 then return false end if sn.HasDebuff("target", 11366) then return false end return mana >= 30 and sn.IsWithinDistance("player", "target", 20) ~= true]],
  },
  [24] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 11366,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_fireball02]],
      ["name"] = [[Pyroblast]],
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
        ["max"] = 35,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) return heat >= 3 and ttd >= 1]],
  },
  [25] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 11366,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_fireball02]],
      ["name"] = [[Pyroblast]],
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
        ["max"] = 35,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) return pom and ttd >= 1]],
  },
  [26] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1326079,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_arcane_starfire]],
      ["name"] = [[Arcane Wrath]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) return pom and ttd >= 1 and sn.IsCastable(11366) ~= true]],
  },
  [27] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 120,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_glacier]],
      ["name"] = [[Cone of Cold]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) local sheep_near, sheep_out = false, false for _, list in ipairs({ "Targeting Player", "Hostile Units" }) do for _, u in ipairs(sn.GetObjects(list) or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.HasDebuff(u, 118) then sheep_out = true if sn.IsWithinDistance("player", u, 12) == true then sheep_near = true end end end end if not fof or around < 2 or mana < 15 then return false end return near_target and not sheep_near and sn.IsFacing("player", "target") ~= false]],
  },
  [28] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1312002,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_frostblast]],
      ["name"] = [[Ice Lance]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local spec = 0 for _, row in ipairs({ { 1, { 11426 } }, { 2, { 11129 } }, { 3, { 12042 } }, { 1, { 11180 } }, { 2, { 11124 } }, { 3, { 15058 } }, { 1, { 12472, 400647, 400669, 400670, 11190 } }, { 2, { 11113, 11115 } }, { 3, { 12043, 11232 } }, { 1, { 11958, 11170, 16757 } }, { 2, { 400624, 29074, 11095, 11094 } }, { 3, { 1326079, 18462, 11252, 11255 } }, { 1, { 1312002, 11160, 11185 } }, { 2, { 11366, 11083, 11108, 11078 } }, { 3, { 400574, 11247, 11242 } }, { 1, { 11207, 11071, 11165, 11175 } }, { 2, { 11119, 11100, 11103 } }, { 3, { 11213, 400588, 1326083, 11210, 29441 } }, { 1, { 11070, 11189, 29438 } }, { 2, { 18459, 11069 } }, { 3, { 6057, 11237, 28574 } } }) do for _, id in ipairs(row[2]) do if sn.IsSpellKnown(id) == true then spec = row[1] break end end if spec ~= 0 then break end end local frost, fire, arcane = spec == 1, spec == 2, spec == 3 local frost_style = spec == 0 or spec == 1 local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) local function age(a) if not a or not a.duration or not a.expiration or a.duration <= 0 then return math.huge end return a.duration - (a.expiration - GetTime()) end local bolt_first = false if frost and has_target and sn.IsMoving() ~= true and mana >= 15 and thp > 20 and ttd >= 3 then if frozen then bolt_first = math.min(age(sn.GetDebuffInfo("target", 122)), age(sn.GetDebuffInfo("target", 11071))) < 1.2 elseif fof then bolt_first = stacks(400670) >= 2 or age(sn.GetBuffInfo("player", 400670)) < 1.2 end end local tc = has_target and sn.UnitClassification("target") or "elite" local swing_finish = in_melee and thp <= 5 and sn.IsAutoAttacking() == true and (tc == "normal" or tc == "trivial" or tc == "minus") if not has_target or swing_finish or bolt_first then return false end if frozen or fof then return true end return mana >= 15 and (thp <= 20 or ttd <= 3)]],
  },
  [29] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2136,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_fireball]],
      ["name"] = [[Fire Blast]],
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
        ["max"] = 35,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local spec = 0 for _, row in ipairs({ { 1, { 11426 } }, { 2, { 11129 } }, { 3, { 12042 } }, { 1, { 11180 } }, { 2, { 11124 } }, { 3, { 15058 } }, { 1, { 12472, 400647, 400669, 400670, 11190 } }, { 2, { 11113, 11115 } }, { 3, { 12043, 11232 } }, { 1, { 11958, 11170, 16757 } }, { 2, { 400624, 29074, 11095, 11094 } }, { 3, { 1326079, 18462, 11252, 11255 } }, { 1, { 1312002, 11160, 11185 } }, { 2, { 11366, 11083, 11108, 11078 } }, { 3, { 400574, 11247, 11242 } }, { 1, { 11207, 11071, 11165, 11175 } }, { 2, { 11119, 11100, 11103 } }, { 3, { 11213, 400588, 1326083, 11210, 29441 } }, { 1, { 11070, 11189, 29438 } }, { 2, { 18459, 11069 } }, { 3, { 6057, 11237, 28574 } } }) do for _, id in ipairs(row[2]) do if sn.IsSpellKnown(id) == true then spec = row[1] break end end if spec ~= 0 then break end end local frost, fire, arcane = spec == 1, spec == 2, spec == 3 local frost_style = spec == 0 or spec == 1 local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) local function age(a) if not a or not a.duration or not a.expiration or a.duration <= 0 then return math.huge end return a.duration - (a.expiration - GetTime()) end local bolt_first = false if frost and has_target and sn.IsMoving() ~= true and mana >= 15 and thp > 20 and ttd >= 3 then if frozen then bolt_first = math.min(age(sn.GetDebuffInfo("target", 122)), age(sn.GetDebuffInfo("target", 11071))) < 1.2 elseif fof then bolt_first = stacks(400670) >= 2 or age(sn.GetBuffInfo("player", 400670)) < 1.2 end end if not has_target or not frozen or bolt_first then return false end if sn.IsSpellKnown(11170) ~= true or sn.IsCastable(1312002) == true then return false end local reach = sn.IsSpellKnown(11078) == true and 35 or 20 return sn.IsWithinDistance("player", "target", reach) == true]],
  },
  [30] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1326079,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_arcane_starfire]],
      ["name"] = [[Arcane Wrath]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) if ab == 0 or ttd < 4 then return false end if ab >= 4 or ab_left < 3.5 then return true end local now, max = sn.UnitPower("player", 0), sn.UnitPowerMax("player", 0) if max <= 0 then return false end return (now - sn.GetSpellCost(400574) - sn.GetSpellCost(1326079)) / max * 100 < 15]],
  },
  [31] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5143,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_starfall]],
      ["name"] = [[Arcane Missiles]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) return barrage and ttd >= 1]],
  },
  [32] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 120,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_glacier]],
      ["name"] = [[Cone of Cold]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local sheep_near, sheep_out = false, false for _, list in ipairs({ "Targeting Player", "Hostile Units" }) do for _, u in ipairs(sn.GetObjects(list) or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.HasDebuff(u, 118) then sheep_out = true if sn.IsWithinDistance("player", u, 12) == true then sheep_near = true end end end end if not near_target or sheep_near or sn.IsFacing("player", "target") == false then return false end if not sn.HasDebuff("target", 12579) then return false end local d = sn.GetDebuffInfo("target", 12579) return d ~= nil and (d.count or 1) >= 5]],
  },
  [33] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2948,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_soulburn]],
      ["name"] = [[Scorch]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local spec = 0 for _, row in ipairs({ { 1, { 11426 } }, { 2, { 11129 } }, { 3, { 12042 } }, { 1, { 11180 } }, { 2, { 11124 } }, { 3, { 15058 } }, { 1, { 12472, 400647, 400669, 400670, 11190 } }, { 2, { 11113, 11115 } }, { 3, { 12043, 11232 } }, { 1, { 11958, 11170, 16757 } }, { 2, { 400624, 29074, 11095, 11094 } }, { 3, { 1326079, 18462, 11252, 11255 } }, { 1, { 1312002, 11160, 11185 } }, { 2, { 11366, 11083, 11108, 11078 } }, { 3, { 400574, 11247, 11242 } }, { 1, { 11207, 11071, 11165, 11175 } }, { 2, { 11119, 11100, 11103 } }, { 3, { 11213, 400588, 1326083, 11210, 29441 } }, { 1, { 11070, 11189, 29438 } }, { 2, { 18459, 11069 } }, { 3, { 6057, 11237, 28574 } } }) do for _, id in ipairs(row[2]) do if sn.IsSpellKnown(id) == true then spec = row[1] break end end if spec ~= 0 then break end end local frost, fire, arcane = spec == 1, spec == 2, spec == 3 local frost_style = spec == 0 or spec == 1 local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" if not fire or sn.IsSpellKnown(11095) ~= true or not has_target or mana < 15 then return false end if not matters or ttd < 15 then return false end if not sn.HasDebuff("target", 22959) then return true end local d = sn.GetDebuffInfo("target", 22959) if d == nil or (d.count or 1) < 5 then return true end return sn.UnitDebuffExpiration("target", 22959) < 5]],
  },
  [34] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2136,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_fireball]],
      ["name"] = [[Fire Blast]],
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
        ["max"] = 35,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local spec = 0 for _, row in ipairs({ { 1, { 11426 } }, { 2, { 11129 } }, { 3, { 12042 } }, { 1, { 11180 } }, { 2, { 11124 } }, { 3, { 15058 } }, { 1, { 12472, 400647, 400669, 400670, 11190 } }, { 2, { 11113, 11115 } }, { 3, { 12043, 11232 } }, { 1, { 11958, 11170, 16757 } }, { 2, { 400624, 29074, 11095, 11094 } }, { 3, { 1326079, 18462, 11252, 11255 } }, { 1, { 1312002, 11160, 11185 } }, { 2, { 11366, 11083, 11108, 11078 } }, { 3, { 400574, 11247, 11242 } }, { 1, { 11207, 11071, 11165, 11175 } }, { 2, { 11119, 11100, 11103 } }, { 3, { 11213, 400588, 1326083, 11210, 29441 } }, { 1, { 11070, 11189, 29438 } }, { 2, { 18459, 11069 } }, { 3, { 6057, 11237, 28574 } } }) do for _, id in ipairs(row[2]) do if sn.IsSpellKnown(id) == true then spec = row[1] break end end if spec ~= 0 then break end end local frost, fire, arcane = spec == 1, spec == 2, spec == 3 local frost_style = spec == 0 or spec == 1 local caster = on_us and (sn.UnitCastingInfo("target") ~= nil or sn.UnitChannelInfo("target") ~= nil or (not near_target and not frozen and sn.InCombat("player") == true and (sn.UnitSpeed("target") or 0) == 0 and sn.IsUnitStunned("target") ~= true and sn.IsUnitRooted("target") ~= true)) local tc = has_target and sn.UnitClassification("target") or "elite" local swing_finish = in_melee and thp <= 5 and sn.IsAutoAttacking() == true and (tc == "normal" or tc == "trivial" or tc == "minus") if not has_target or swing_finish or sn.InCombat("player") ~= true then return false end local reach = sn.IsSpellKnown(11078) == true and 35 or 20 if sn.IsWithinDistance("player", "target", reach) ~= true then return false end if fire then return mana >= 15 end if (thp <= 20 or ttd <= 3) and mana >= 15 then return true end if on_us and (caster or hp <= 50) and mana >= 15 then return true end return mana >= 30 and (sn.IsMoving() == true or (in_melee and not frozen))]],
  },
  [35] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 400574,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_arcane_blast]],
      ["name"] = [[Arcane Blast]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) local caster = on_us and (sn.UnitCastingInfo("target") ~= nil or sn.UnitChannelInfo("target") ~= nil or (not near_target and not frozen and sn.InCombat("player") == true and (sn.UnitSpeed("target") or 0) == 0 and sn.IsUnitStunned("target") ~= true and sn.IsUnitRooted("target") ~= true)) local tc = has_target and sn.UnitClassification("target") or "elite" local swing_finish = in_melee and thp <= 5 and sn.IsAutoAttacking() == true and (tc == "normal" or tc == "trivial" or tc == "minus") local finish_line = sn.IsSpellKnown(6057) == true and 25 or 15 local kill_shot = thp <= 15 and (tclass == "normal" or tclass == "trivial" or tclass == "minus") local wand_now = has_target and sn.HasWandEquipped() == true and (mana < 15 or kill_shot or (thp <= finish_line and mana < 60 and not matters and not caster and hp > 50)) local shooting = sn.IsCurrentSpell(5019) == true if not has_target or ttd < 1.5 then return false end if clearcast then return true end if ab >= 4 or wand_now or swing_finish then return false end local now, max = sn.UnitPower("player", 0), sn.UnitPowerMax("player", 0) if max <= 0 then return false end return (now - sn.GetSpellCost(400574) - sn.GetSpellCost(1326079)) / max * 100 >= 15]],
  },
  [36] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 120,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_glacier]],
      ["name"] = [[Cone of Cold]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local sheep_near, sheep_out = false, false for _, list in ipairs({ "Targeting Player", "Hostile Units" }) do for _, u in ipairs(sn.GetObjects(list) or {}) do if sn.UnitExists(u) and sn.IsAlive(u) and sn.HasDebuff(u, 118) then sheep_out = true if sn.IsWithinDistance("player", u, 12) == true then sheep_near = true end end end end local function ready(id) if sn.IsSpellKnown(id) ~= true then return false end local _, left = sn.GetSpellCooldown(id) return (left or 0) <= 1.5 end if not near_target or sheep_near or sn.IsFacing("player", "target") == false then return false end if around >= 2 and mana >= 30 then return true end if mana < 15 then return false end return (melee_free >= 1 and not ready(122)) or thp <= 20]],
  },
  [37] = {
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local caster = on_us and (sn.UnitCastingInfo("target") ~= nil or sn.UnitChannelInfo("target") ~= nil or (not near_target and not frozen and sn.InCombat("player") == true and (sn.UnitSpeed("target") or 0) == 0 and sn.IsUnitStunned("target") ~= true and sn.IsUnitRooted("target") ~= true)) local finish_line = sn.IsSpellKnown(6057) == true and 25 or 15 local kill_shot = thp <= 15 and (tclass == "normal" or tclass == "trivial" or tclass == "minus") local wand_now = has_target and sn.HasWandEquipped() == true and (mana < 15 or kill_shot or (thp <= finish_line and mana < 60 and not matters and not caster and hp > 50)) local shooting = sn.IsCurrentSpell(5019) == true return wand_now and not shooting]],
  },
  [38] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 116,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_frostbolt02]],
      ["name"] = [[Frostbolt]],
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
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local spec = 0 for _, row in ipairs({ { 1, { 11426 } }, { 2, { 11129 } }, { 3, { 12042 } }, { 1, { 11180 } }, { 2, { 11124 } }, { 3, { 15058 } }, { 1, { 12472, 400647, 400669, 400670, 11190 } }, { 2, { 11113, 11115 } }, { 3, { 12043, 11232 } }, { 1, { 11958, 11170, 16757 } }, { 2, { 400624, 29074, 11095, 11094 } }, { 3, { 1326079, 18462, 11252, 11255 } }, { 1, { 1312002, 11160, 11185 } }, { 2, { 11366, 11083, 11108, 11078 } }, { 3, { 400574, 11247, 11242 } }, { 1, { 11207, 11071, 11165, 11175 } }, { 2, { 11119, 11100, 11103 } }, { 3, { 11213, 400588, 1326083, 11210, 29441 } }, { 1, { 11070, 11189, 29438 } }, { 2, { 18459, 11069 } }, { 3, { 6057, 11237, 28574 } } }) do for _, id in ipairs(row[2]) do if sn.IsSpellKnown(id) == true then spec = row[1] break end end if spec ~= 0 then break end end local frost, fire, arcane = spec == 1, spec == 2, spec == 3 local frost_style = spec == 0 or spec == 1 local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) local caster = on_us and (sn.UnitCastingInfo("target") ~= nil or sn.UnitChannelInfo("target") ~= nil or (not near_target and not frozen and sn.InCombat("player") == true and (sn.UnitSpeed("target") or 0) == 0 and sn.IsUnitStunned("target") ~= true and sn.IsUnitRooted("target") ~= true)) local function age(a) if not a or not a.duration or not a.expiration or a.duration <= 0 then return math.huge end return a.duration - (a.expiration - GetTime()) end local barrage_next = barrage and ttd >= 1 and sn.IsMoving() ~= true and sn.IsWithinDistance("player", "target", 30) == true and age(sn.GetBuffInfo("player", 400589)) <= 3 local tc = has_target and sn.UnitClassification("target") or "elite" local swing_finish = in_melee and thp <= 5 and sn.IsAutoAttacking() == true and (tc == "normal" or tc == "trivial" or tc == "minus") local function locked(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) > 1.5 end local finish_line = sn.IsSpellKnown(6057) == true and 25 or 15 local kill_shot = thp <= 15 and (tclass == "normal" or tclass == "trivial" or tclass == "minus") local wand_now = has_target and sn.HasWandEquipped() == true and (mana < 15 or kill_shot or (thp <= finish_line and mana < 60 and not matters and not caster and hp > 50)) local shooting = sn.IsCurrentSpell(5019) == true if wand_now or swing_finish or barrage_next or not has_target or ttd < 1 or locked(116) then return false end local go = not fire or locked(133) if go and kill_shot then print("WANDDBG frostbolt at " .. tostring(thp) .. "% wand=" .. tostring(sn.HasWandEquipped()) .. " cur=" .. tostring(shooting) .. " mana=" .. tostring(mana)) end return go]],
  },
  [39] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 133,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/spell_fire_flamebolt]],
      ["name"] = [[Fireball]],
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
        ["max"] = 35,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local spec = 0 for _, row in ipairs({ { 1, { 11426 } }, { 2, { 11129 } }, { 3, { 12042 } }, { 1, { 11180 } }, { 2, { 11124 } }, { 3, { 15058 } }, { 1, { 12472, 400647, 400669, 400670, 11190 } }, { 2, { 11113, 11115 } }, { 3, { 12043, 11232 } }, { 1, { 11958, 11170, 16757 } }, { 2, { 400624, 29074, 11095, 11094 } }, { 3, { 1326079, 18462, 11252, 11255 } }, { 1, { 1312002, 11160, 11185 } }, { 2, { 11366, 11083, 11108, 11078 } }, { 3, { 400574, 11247, 11242 } }, { 1, { 11207, 11071, 11165, 11175 } }, { 2, { 11119, 11100, 11103 } }, { 3, { 11213, 400588, 1326083, 11210, 29441 } }, { 1, { 11070, 11189, 29438 } }, { 2, { 18459, 11069 } }, { 3, { 6057, 11237, 28574 } } }) do for _, id in ipairs(row[2]) do if sn.IsSpellKnown(id) == true then spec = row[1] break end end if spec ~= 0 then break end end local frost, fire, arcane = spec == 1, spec == 2, spec == 3 local frost_style = spec == 0 or spec == 1 local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local function proc(id) return sn.UnitBuffExpiration("player", id) > 0 end local function stacks(id) if not proc(id) then return 0 end local b = sn.GetBuffInfo("player", id) return (b and b.count) or 1 end local fof = proc(400670) local barrage = proc(400589) local clearcast = proc(12536) local pom = sn.HasBuff("player", 12043) local heat = stacks(400625) local ab = stacks(400573) local ab_left = sn.UnitBuffExpiration("player", 400573) local caster = on_us and (sn.UnitCastingInfo("target") ~= nil or sn.UnitChannelInfo("target") ~= nil or (not near_target and not frozen and sn.InCombat("player") == true and (sn.UnitSpeed("target") or 0) == 0 and sn.IsUnitStunned("target") ~= true and sn.IsUnitRooted("target") ~= true)) local function age(a) if not a or not a.duration or not a.expiration or a.duration <= 0 then return math.huge end return a.duration - (a.expiration - GetTime()) end local barrage_next = barrage and ttd >= 1 and sn.IsMoving() ~= true and sn.IsWithinDistance("player", "target", 30) == true and age(sn.GetBuffInfo("player", 400589)) <= 3 local tc = has_target and sn.UnitClassification("target") or "elite" local swing_finish = in_melee and thp <= 5 and sn.IsAutoAttacking() == true and (tc == "normal" or tc == "trivial" or tc == "minus") local function locked(id) local _, left = sn.GetSpellCooldown(id) return (left or 0) > 1.5 end local finish_line = sn.IsSpellKnown(6057) == true and 25 or 15 local kill_shot = thp <= 15 and (tclass == "normal" or tclass == "trivial" or tclass == "minus") local wand_now = has_target and sn.HasWandEquipped() == true and (mana < 15 or kill_shot or (thp <= finish_line and mana < 60 and not matters and not caster and hp > 50)) local shooting = sn.IsCurrentSpell(5019) == true if wand_now or swing_finish or barrage_next or not has_target or ttd < 1 or locked(133) then return false end return fire or sn.IsSpellKnown(116) ~= true or locked(116)]],
  },
  [40] = {
    ["spell"] = {
      ["enabled"] = false,
      ["id"] = 401502,
      ["target"] = {
        ["id"] = 2,
        ["name"] = [[Target]],
      },
      ["texture"] = [[Interface/Icons/ability_mage_frostfirebolt]],
      ["name"] = [[Frostfire Bolt]],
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
        ["max"] = 35,
        ["min"] = 0,
      },
      ["facing"] = 1,
      ["los"] = 1,
    },
    ["lua"] = [[local mana = sn.GetMana("player") or 100 local hp = sn.GetHealth("player") or 100 local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local near_target = has_target and sn.IsWithinDistance("player", "target", 10) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local frozen = has_target and sn.IsUnitFrozen("target") == true local attackers, melee, melee_free, around, elite, all_low = 0, 0, 0, 0, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 local close = sn.IsWithinDistance("player", u, 5) == true if close and sn.IsUnitStunned(u) ~= true then melee = melee + 1 if sn.IsUnitFrozen(u) ~= true then melee_free = melee_free + 1 end end if sn.IsWithinDistance("player", u, 10) == true then around = around + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end if (sn.GetHealth(u) or 100) > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local spec = 0 for _, row in ipairs({ { 1, { 11426 } }, { 2, { 11129 } }, { 3, { 12042 } }, { 1, { 11180 } }, { 2, { 11124 } }, { 3, { 15058 } }, { 1, { 12472, 400647, 400669, 400670, 11190 } }, { 2, { 11113, 11115 } }, { 3, { 12043, 11232 } }, { 1, { 11958, 11170, 16757 } }, { 2, { 400624, 29074, 11095, 11094 } }, { 3, { 1326079, 18462, 11252, 11255 } }, { 1, { 1312002, 11160, 11185 } }, { 2, { 11366, 11083, 11108, 11078 } }, { 3, { 400574, 11247, 11242 } }, { 1, { 11207, 11071, 11165, 11175 } }, { 2, { 11119, 11100, 11103 } }, { 3, { 11213, 400588, 1326083, 11210, 29441 } }, { 1, { 11070, 11189, 29438 } }, { 2, { 18459, 11069 } }, { 3, { 6057, 11237, 28574 } } }) do for _, id in ipairs(row[2]) do if sn.IsSpellKnown(id) == true then spec = row[1] break end end if spec ~= 0 then break end end local frost, fire, arcane = spec == 1, spec == 2, spec == 3 local frost_style = spec == 0 or spec == 1 local tclass = sn.UnitExists("target") and sn.UnitClassification("target") or "normal" local matters = elite or attackers >= 2 or (sn.UnitLevel("target") or 0) >= level + 2 or tclass == "elite" or tclass == "rareelite" or tclass == "worldboss" local caster = on_us and (sn.UnitCastingInfo("target") ~= nil or sn.UnitChannelInfo("target") ~= nil or (not near_target and not frozen and sn.InCombat("player") == true and (sn.UnitSpeed("target") or 0) == 0 and sn.IsUnitStunned("target") ~= true and sn.IsUnitRooted("target") ~= true)) local tc = has_target and sn.UnitClassification("target") or "elite" local swing_finish = in_melee and thp <= 5 and sn.IsAutoAttacking() == true and (tc == "normal" or tc == "trivial" or tc == "minus") local finish_line = sn.IsSpellKnown(6057) == true and 25 or 15 local kill_shot = thp <= 15 and (tclass == "normal" or tclass == "trivial" or tclass == "minus") local wand_now = has_target and sn.HasWandEquipped() == true and (mana < 15 or kill_shot or (thp <= finish_line and mana < 60 and not matters and not caster and hp > 50)) local shooting = sn.IsCurrentSpell(5019) == true return fire and not wand_now and not swing_finish and has_target and ttd >= 1]],
  },

}