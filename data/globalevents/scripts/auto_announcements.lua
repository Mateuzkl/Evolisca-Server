local messages = {
	--"Enjoy 50% extra premium points if you donate today till next server save.\nCheck https://oxygenot.online/donate to know how to donate.",
	"Join our Discord:\n--> https://discord.com/invite/Y52aMdpM5A"
}

local i = 0
function onThink(interval, lastExecution)
	local message = messages[(i % #messages) + 1]
    doBroadcastMessage("" .. message .. "", MESSAGE_EVENT_ORANGE)
    i = i + 1
    return true
end
