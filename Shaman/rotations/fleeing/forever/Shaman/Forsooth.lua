return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2645,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_spiritwolf]],
      ["name"] = [[Ghost Wolf]],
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
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low if attackers == 0 then return false end if sn.HasBuff("player", 2645) or sn.GetShapeshiftForm() ~= 0 then return false end for _, id in ipairs({ 6405, 1214179 }) do if sn.HasBuff("player", id) then return false end end return (sn.GetSpellCastingTime(2645) or 1) <= 0]],
  },
  [2] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 2484,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_strengthofearthtotem02]],
      ["name"] = [[Earthbind Totem]],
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
    ["lua"] = [[local attackers, melee, active, near, elite, low_attacker, all_low = 0, 0, 0, 0, false, false, true for _, u in ipairs(sn.GetObjects("Targeting Player") or {}) do if sn.UnitExists(u) and sn.IsAlive(u) then attackers = attackers + 1 if sn.IsUnitStunned(u) ~= true then active = active + 1 if sn.IsWithinDistance("player", u, 5) == true then melee = melee + 1 end end if sn.IsWithinDistance("player", u, 10) == true then near = near + 1 end local c = sn.UnitClassification(u) if c == "elite" or c == "rareelite" or c == "worldboss" then elite = true end local p = sn.GetHealth(u) or 100 if p <= 20 then low_attacker = true end if p > 25 then all_low = false end end end local fight_ending = attackers > 0 and all_low local now = GetTime() local function totem_age(slot) local have, _, start = sn.GetTotemInfo(slot) if not have then return nil end return now - (start or now) end local fire_age, earth_age, water_age = totem_age(1), totem_age(2), totem_age(3) local function stale(age) return age == nil or age > 30 end if near == 0 then return false end local have, name = sn.GetTotemInfo(2) return not (have and type(name) == "string" and string.find(name, "Earthbind", 1, true) and (earth_age or 99) < 12)]],
  },
  [3] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 8056,
      ["target"] = {
        ["id"] = 3,
        ["name"] = [[Multi]],
      },
      ["texture"] = [[Interface/Icons/spell_frost_frostshock]],
      ["name"] = [[Frost Shock]],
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
      ["los"] = 1,
    },
  },
  [4] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1239242,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/spell_nature_riptide]],
      ["name"] = [[Riptide]],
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
        ["value"] = 70,
      },
    },
    ["target"] = {},
    ["lua"] = [[return not sn.HasBuff("player", 1239242)]],
  },

}