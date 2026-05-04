function onUse(cid, item, fromPosition, itemEx, toPosition)
    -- Retrieve the craft attributes or set them to 0 if not present
    local craft_attributes = {
        magic_level = getItemAttribute(itemEx.uid, "craftmagic") or 0,
        melee = getItemAttribute(itemEx.uid, "craftmelee") or 0,
        distance = getItemAttribute(itemEx.uid, "craftDistance") or 0,
        health_regen = getItemAttribute(itemEx.uid, "crafthealth") or 0,
        health_tick = getItemAttribute(itemEx.uid, "crafthpticks") or 0,
        mana_regen = getItemAttribute(itemEx.uid, "craftmana") or 0,
        mana_tick = getItemAttribute(itemEx.uid, "craftmanaticks") or 0
    }

    -- Function to reset attributes and return items to the player
    local function resetAttribute(attributeName, currentValue, totalValue, itemId, craftAttribute)
        if totalValue > 0 then
            -- Adjust the attribute value (subtract totalValue from currentValue)
            local newValue = currentValue - totalValue
            if newValue < 0 then newValue = 0 end -- Prevent negative values

            -- Update the item's attribute with the new value
            doItemSetAttribute(itemEx.uid, attributeName, newValue)

            -- Print the update or removal status
            if newValue == 0 then
                print("Removed attribute " .. attributeName .. " from item because value reached 0")
            else
                print("Updated " .. attributeName .. " to " .. newValue)
            end

            -- Reset the craft attribute to 0
            doItemSetAttribute(itemEx.uid, craftAttribute, 0)
            print("Reset craft attribute " .. craftAttribute .. " to 0")

            -- Calculate how many stones to add back to the player
            local stonesToAdd = totalValue / (attributeName == "healthgain" and 20 or (attributeName == "managain" and 30 or 1))

            -- Add the corresponding stone back to the player
            if stonesToAdd > 0 then
                doPlayerAddItem(cid, itemId, stonesToAdd)
                 local craft = getItemAttribute(itemEx.uid, "craft") or 0
                 doTransformItem(itemEx.uid, 2530, 1) -- copper shield as a temp item
    doTransformItem(itemEx.uid, itemEx.itemid, 1)
                doItemSetAttribute(itemEx.uid, "craft", craft - stonesToAdd)
                print("Added " .. stonesToAdd .. " stones of " .. attributeName .. " back to player")
            end
        end
    end

    -- Reset each attribute based on the craft values
    local magic_level = getItemAttribute(itemEx.uid, "magiclevel") or 0
    resetAttribute("magiclevel", magic_level, craft_attributes.magic_level * 1, 41373, "craftmagic")

    local melee_skills = getItemAttribute(itemEx.uid, "skillsword") or 0
    resetAttribute("skillsword", melee_skills, craft_attributes.melee * 1, 41374, "craftmelee")

    local distance_skills = getItemAttribute(itemEx.uid, "skilldist") or 0
    resetAttribute("skilldist", distance_skills, craft_attributes.distance * 1, 41375, "craftDistance")

    local health_gain = getItemAttribute(itemEx.uid, "healthgain") or 0
    resetAttribute("healthgain", health_gain, craft_attributes.health_regen * 20, 41379, "crafthealth") -- Use multiplier 20 for health

    local health_tick = getItemAttribute(itemEx.uid, "healthticks") or 0
    resetAttribute("healthticks", health_tick, craft_attributes.health_tick * 1000, 41379, "crafthpticks") -- Use multiplier 20 for health

    local mana_gain = getItemAttribute(itemEx.uid, "managain") or 0
    resetAttribute("managain", mana_gain, craft_attributes.mana_regen * 30, 41380, "craftmana") -- Use multiplier 30 for mana
    return true
end
