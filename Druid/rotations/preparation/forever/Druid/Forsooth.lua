return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1126,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_regeneration]],
      ["name"] = [[Mark of the Wild]],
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
    ["target"] = {},
    ["lua"] = [[if sn.IsStealthed() == true then return false end return not sn.HasBuff("player", 1126) and not sn.HasBuff("player", 21849)]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 467,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_thorns]],
      ["name"] = [[Thorns]],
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
    ["lua"] = [[return sn.IsStealthed() ~= true and not sn.HasBuff("player", 467)]],
  },
  [3] = {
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if sn.IsStealthed() == true or sn.GetTimeToDie("player") < 3 then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local k = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if k == "Curse" then return true end end return false]],
  },
  [4] = {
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if sn.IsStealthed() == true or sn.GetTimeToDie("player") < 3 then return false end if sn.HasBuff("player", 2893) then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local k = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if k == "Poison" then return true end end return false]],
  },
  [5] = {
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
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if sn.IsStealthed() == true or sn.GetTimeToDie("player") < 3 then return false end if sn.IsSpellKnown(2893) == true then return false end for i = 1, 40 do local name, _, _, a, b = sn.UnitDebuff("player", i) if not name then return false end local k = (type(a) == "string" and a) or (type(b) == "string" and b) or nil if k == "Poison" then return true end end return false]],
  },
  [6] = {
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
    ["player"] = {},
    ["target"] = {},
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster return melee_build and not cat and sn.IsSpellKnown(768) == true]],
  },
  [7] = {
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
    ["player"] = {},
    ["target"] = {},
    ["lua"] = [[local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil local function score(ids) local n = 0 for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then n = n + 1 end end return n end local resto_n = score({ 17069, 17063, 17111, 17074, 17104, 24968, 17118, 18135, 17106, 17050, 1309631 }) + 10 * score({ 18562, 17116, 408120, 1328621 }) local bal_n = score({ 16814, 16821, 16850, 1223083, 17245, 5570, 16880, 16845, 16896, 16909 }) + 10 * score({ 24858, 408248 }) local feral_n = score({ 16934, 16947, 16940, 16929, 17002, 16942, 16966, 16998, 16972, 16958, 1238122, 407995, 17007, 1322605, 1328613, 1223246, 17056, 17003, 16833 }) local resto = resto_n > 0 and resto_n > bal_n and resto_n > feral_n local balance = not resto and bal_n > 0 and bal_n > feral_n local caster = resto or balance local melee_build = not caster return balance and not moonkin]],
  },
  [8] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 5215,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_ambush]],
      ["name"] = [[Prowl]],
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
    ["lua"] = [[local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local bear = sn.HasBuff("player", 5487) or sn.HasBuff("player", 9634) local cat = sn.HasBuff("player", 768) local moonkin = sn.HasBuff("player", 24858) local travel = sn.HasBuff("player", 783) or sn.HasBuff("player", 1066) local caster_form = not (bear or cat or moonkin or travel) local bear_id = sn.IsSpellKnown(9634) == true and 9634 or 5487 local back_id = (cat and 768) or (bear and bear_id) or (moonkin and 24858) or nil if not cat or sn.IsStealthed() == true or not has_target or on_us then return false end if sn.IsWithinDistance("player", "target", 30) ~= true then return false end if sn.IsSpellKnown(6785) == true or sn.IsSpellKnown(9005) == true then return true end return sn.IsFacing("target", "player") == false]],
  },

}