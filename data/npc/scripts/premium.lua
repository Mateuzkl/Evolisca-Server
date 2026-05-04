local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)
local talkState, talkDays = {}, {}

function onCreatureAppear(cid)		npcHandler:onCreatureAppear(cid)		end
function onCreatureDisappear(cid)	npcHandler:onCreatureDisappear(cid)		end
function onCreatureSay(cid, type, msg)	npcHandler:onCreatureSay(cid, type, msg)	end
function onThink()			npcHandler:onThink()				end
function onPlayerEndTrade(cid)		npcHandler:onPlayerEndTrade(cid)		end
function onPlayerCloseChannel(cid)	npcHandler:onPlayerCloseChannel(cid)		end

function creatureSayCallback(cid, class, msg)
	if(not npcHandler:isFocused(cid)) then
		return false
	end

	local talkUser = NPCHANDLER_CONVBEHAVIOR == CONVERSATION_DEFAULT and 0 or cid
	if(talkState[talkUser] == nil) then
		talkState[talkUser] = 0
	end

	if(msgcontains(msg, 'premium benefits') and talkState[talkUser] == 0) then
		selfSay('Access to premium hunting grounds, Five additional slots in the autoloot system, 25% extra experience gain with green stamina and A 20% bonus to loot drop rates with green stamina, aswell as use premium checkpoints.', cid)
	elseif(msgcontains(msg, 'premium')) then --selling a premium
		selfSay('One day of premium will cost you 2000000 gold and an 2 star coins. Tell me how much days of premium time you would like to purchase.', cid)
		talkState[talkUser] = 1	
	elseif(tonumber(msg) and talkState[talkUser] == 1) then --premium
		local days = tonumber(msg)
		local days_now = getPlayerPremiumDays(cid)
		if(days_now + days > 365) then
			if(days_now >= 365) then
				selfSay('Sorry, you have already bought 365 days of premium time, I can\'t sell you more.', cid)
				talkState[talkUser] = 0
				talkDays[talkUser] = 0
				return true
			else
				local can_sell = 365 - days_now
				if(can_sell > 0 and can_sell <= 365) then
					selfSay('Sorry, I can sell you only '..can_sell..' days of premium time. Do you agree?', cid)
					talkState[talkUser] = 6
					talkDays[talkUser] = tonumber(can_sell)
				else
					print('premium.lua - unwanted behavior: '..can_sell)
				end
			end
		else			
			if(days and days > 0) then
				if(days > 365) then
					selfSay('So much? I can\'t sell you more than 365 days.', cid)
					days = 365
				end

				local price = days * 2000000
				local coins = days * 2
				selfSay(days..' days of premium time will cost you '..price..' of gold and '..coins..' star coin'..(days > 1 and "s" or "")..'. Do you agree?' , cid)
				talkState[talkUser] = 6
				talkDays[talkUser] = days
			end
		end		
	elseif(talkState[talkUser] == 6) then --yes I want premium.
		if(msgcontains(msg, "yes")) then
			local days = tonumber(talkDays[talkUser])
			if(days and days > 0) then
				local money = days * 2000000
				local coins = days * 2
				if(getPlayerItemCount(cid, 40407) >= coins and doPay(cid, money) and doPlayerRemoveItem(cid, 40407, coins)) then
					doPlayerAddPremiumDays(cid, days)
					selfSay('Congratulations! '..days..' days of premium time were added to your account.', cid)
					doSendMagicEffect(getThingPosition(cid), CONST_ME_FIREWORK_RED)
					doGratz(cid)
				else
					if(getPlayerItemCount(cid, 40407) >= coins) then
						selfSay('Do you have enough gold?' , cid)
					else
						selfSay('You missing something?' , cid)
					end
				end
			end
		else
			selfSay('Ok then.', cid)			
		end

		talkState[talkUser] = 0
		talkDays[talkUser] = 0
		return true
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
