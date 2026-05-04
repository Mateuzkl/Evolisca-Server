function isGoldenAccount(cid)
	local goldenaccount_storage = getAccountStorageValue(getPlayerAccountId(cid), 678666)
	if goldenaccount_storage and goldenaccount_storage > os.time() then
		return true
	end
	return false
end

function doSetGoldenAccount(cid, amount)
	local currentExpiration = getAccountStorageValue(getPlayerAccountId(cid), 678666) > os.time() and getAccountStorageValue(getPlayerAccountId(cid), 678666) or os.time()
	local additionalDays = math.min(amount, 360) -- Cap the maximum days to 360
	local newExpiration = currentExpiration + (additionalDays * 24 * 60 * 60)
	setAccountStorageValue(getPlayerAccountId(cid), 678666, newExpiration)
	return true
end

function getGoldenAccountLength(cid)
	local goldenaccount_storage = getAccountStorageValue(getPlayerAccountId(cid), 678666)
	if goldenaccount_storage and goldenaccount_storage > os.time() then
		return goldenaccount_storage - os.time()
	end
	return 0
end