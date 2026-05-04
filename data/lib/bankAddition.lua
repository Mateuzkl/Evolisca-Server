local starCoinItemId = 40407
function getPlayerStarBalance(cid)
local starBalance = getPlayerStorageValue(cid, PlayerStorageKeys.starBalance)
	return starBalance
end

function onLoginClean(cid)
	if getPlayerStorageValue(cid, PlayerStorageKeys.starBalance) < 0 then
		doPlayerSetStorageValue(cid, PlayerStorageKeys.starBalance, 0)
	end
end
function addPlayerStarToBalance(cid, value)
	doPlayerSetStorageValue(cid, PlayerStorageKeys.starBalance, getPlayerStarBalance(cid) + value)
end

function removePlayerStarFromBalance(cid, value)
	balance = getPlayerStarBalance(cid)
	doPlayerSetStorageValue(cid, PlayerStorageKeys.starBalance, balance - value)
	return true
end

function withdrawStar(cid, value)
	if not isPlayer(cid) then
		return false
	end
	local balance = getPlayerStarBalance(cid)
	if balance - value < 0 then
		return false
	end
	if isPlayer(cid) then
		  local iWeight = getItemInfo(starCoinItemId).weight * math.max(1, value)
		  local freeCap = getPlayerFreeCap(cid)
		  --print(iWeight, freeCap)
		  if iWeight >= freeCap then
			doPlayerPopupFYI(cid, "You don't have enough capacity to buy this item")
		  return false
		  end
	end
	if doPlayerAddItem(cid, starCoinItemId, value) == 0 then
			doPlayerPopupFYI(cid, "Please make sure you have enough space and try withdrawing again.")
			return false
	end
	removePlayerStarFromBalance(cid, value)
	return true
end


function withdrawStarEx(cid, value)
	if not isPlayer(cid) then
		return false
	end
	local balance = getPlayerStarBalance(cid)
	if balance - value < 0 then
		return false
	end
	removePlayerStarFromBalance(cid, value)
	return true
end

function depositStar(cid, value)
	 if not isPlayer(cid) then
		return false
	 end
	local totalInv = getPlayerStarInventory(cid)
	if totalInv < value then 
		return false
	end
	if doPlayerRemoveItem(cid, starCoinItemId, value) then
		addPlayerStarToBalance(cid, value)
	end
	return true
end


function getPlayerStarInventory(cid)
	return getPlayerItemCount(cid, starCoinItemId)
end

function doPlayerTransferStarTo(cid, name, amount)
	local balance = getPlayerStarBalance(cid)
	if(amount > balance) then
		return false
	end

	local tid = getPlayerByName(name)
	if(tid ~= nil) then
		addPlayerStarToBalance(tid, amount)
	removePlayerStarFromBalance(cid, amount)
	else
		return false
	end
	return true
end

 function doPayStar(cid, ammount)
    local amountFromBank = 0
    local starInv = getPlayerStarInventory(cid)
    if starInv + getPlayerStarBalance(cid) >= ammount then
        if doPlayerRemoveItem(cid, 40407, starInv) then
            amountFromBank = ammount - starInv
            if withdrawStarEx(cid, amountFromBank) then
                return true
            end
        end
    end
    return false
end

 function canPayStar(cid, amount)
    if getPlayerStarInventory(cid) + getPlayerStarBalance(cid) >= amount then
        return true
    end
end