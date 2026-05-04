function onDeath(cid, corpse, deathList)
local specs = getSpectators(thingPos(cid), 32, 32)
  for _, pid in ipairs(specs) do
    if(isPlayer(pid)) then
      doTeleportThing(pid, {x=942, y=1264, z=6}, true)
    doPlayerSendTextMessage(pid, 21, "Congratulations on completing the quest! Don't forget to take your reward and enjoy the fruits of your labor!.")
  end
  end
  return true
end
