return {
  [1] = {
    ["spell"] = {
      ["enabled"] = true,
      ["id"] = 1784,
      ["target"] = {
        ["id"] = 1,
        ["name"] = [[Player]],
      },
      ["texture"] = [[Interface/Icons/ability_stealth]],
      ["name"] = [[Stealth]],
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
    ["lua"] = [[local level = sn.UnitLevel("player") or 60 local has_target = sn.UnitExists("target") and sn.IsAlive("target") and sn.IsAttackable("target") local thp = has_target and (sn.GetHealth("target") or 100) or 0 local ttd = has_target and sn.GetTimeToDie("target") or 0 local in_melee = has_target and sn.IsWithinDistance("player", "target", 5) == true local on_us = has_target and sn.UnitIsUnit("targettarget", "player") == true local behind = has_target and sn.IsBehind("player", "target") == true local function knows_any(ids) for _, id in ipairs(ids) do if sn.IsSpellKnown(id) == true then return true end end return false end local sub = knows_any({ 16511, 14278, 14183, 14185, 1316709, 1329286, 1329285, 1310721, 14082, 14079, 1310728, 1329282 }) local assa = not sub and knows_any({ 399956, 1310707, 1329328, 14186, 14179, 14113 }) local combat = not sub and not assa and knows_any({ 14251, 13877, 13750, 1310711, 1329284, 1329265, 30919, 18427, 13960, 13706, 13709, 1290312, 13715, 13705 }) if not sub and not assa and not combat then combat = knows_any({ 13732, 14162, 13713, 13712, 13742, 13754, 13743, 13741 }) assa = not combat and knows_any({ 14144, 14138, 14156, 14165, 14128, 14158, 14177, 1310708, 1310697, 14174, 16513 }) sub = not combat and not assa and knows_any({ 14057, 13958, 13983, 13975, 13976, 14171, 13981, 14076 }) end local dagger = knows_any({ 399956, 1310707, 1224716, 1310710, 14079 }) local seal_fate = sn.IsSpellKnown(14186) == true local mutilate_known = sn.IsSpellKnown(399956) == true local finish_cp = ((assa and (seal_fate or mutilate_known)) or (sub and seal_fate)) and 4 or 5 if not has_target or on_us or sn.IsStealthed() == true or sn.InCombat("player") == true then return false end if sn.PlayerHasDoT() == true then return false end if not (sn.IsSpellKnown(703) == true or sn.IsSpellKnown(1833) == true or (dagger and sn.IsSpellKnown(8676) == true)) then return false end local yd = math.min(30, 15 + 2 * math.max(0, (sn.UnitLevel("target") or 0) - level)) return sn.IsWithinDistance("player", "target", yd) == true]],
  },

}