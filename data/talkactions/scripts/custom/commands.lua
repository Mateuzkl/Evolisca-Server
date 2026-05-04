local commands = {
{words = "!joinevent", descr = "Join active event."},
{words = "!dungtime", descr = "Check the remaining time on your dungeon timer."},
{words = "!changesex", descr = "Change your sex. (male or female), cost: 2 premium days."},
{words = "!report", descr = "Report not urgent bugs, leave feedback, give suggestions."},
{words = "!taskboss", descr = "Open bosses task window."},
{words = "!magicwall", descr = "Open magicwall list."},
{words = "!nonpvp", descr = "open/close pvp mode for your character."},
{words = "!bless", descr = "Add blessing to your char."},
{words = "!spells", descr = "Check your recent spells."},
{words = "!magiceffect", descr = "Enable or disable ingame magic effects."},
{words = "!distanceeffect", descr = "Enable or disable ingame distance effects."},
{words = "!spelltext", descr = "Enable or disable ingame spells text."},
{words = "!bg", descr = "send a message to all guild members who is online."},
{words = "!go", descr = "change outfit of all your guild members to be like you."},
{words = "!!showdamage", descr = "Switch damage displaying mode."},
{words = "!percents", descr = "Switch damage percents displaying mode."},
{words = "!autoloot", descr = "Check commands for Auto Loot system."},
{words = "!frags", descr = "Show you how many frags do you have."},
{words = "!war", descr = "invite another guild to war or accept war from another guild."},
{words = "!online", descr = "Show online players."}
}

function onSay(cid, words, param, channel)
	if(exhaustion.check(cid, 17011)) then
		doPlayerSendCancel(cid, 'Sorry, you can\'t use talkactions so fast.')
		return doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
	end
	exhaustion.set(cid, 17011, 2)
	
	local str = ""
	for i, talk in ipairs(commands) do
		local line = ""
		if(i ~= 1) then
			line = "\n"
		end
		str = str .. line .. talk.words .. ""..(talk.descr ~= "" and " - "..talk.descr.."" or "")
	end

	doShowTextDialog(cid, 7726, str)
	return doSendMagicEffect(thingPos(cid), CONST_ME_MAGIC_GREEN)
end
