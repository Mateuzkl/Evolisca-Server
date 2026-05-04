function onAddItem(moveItem, tileItem, position, cid)
    local function removeItem()
        local removed_item = moveItem.uid
        print("Removing item with UID:", removed_item)
        if removed_item then
            doRemoveItem(removed_item)
        else
            print("Item not found or already removed")
        end
    end
    addEvent(moveItem.uid, 200)
    return true
end