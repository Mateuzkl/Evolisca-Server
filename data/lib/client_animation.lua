function sendFade(cid, speed, delay, out_duration)
if isPlayer(cid) then
	doPlayerSendExtendedOpcode(72, json.encode({action = "fade", data = {speed = speed, delay = delay, out_duration = out_duration}}))
	return true
end
	return false
end