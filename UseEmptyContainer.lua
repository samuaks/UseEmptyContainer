-- Create secure button for protected item usage
local secureButton = CreateFrame("Button", "UseEmptyContainerSecure", UIParent, "SecureActionButtonTemplate")
secureButton:RegisterForClicks("AnyUp")

-- Scan bags and configure button before click
secureButton:SetScript("PreClick", function()
    for bag = 0, 4 do
        for slot = 1, C_Container.GetContainerNumSlots(bag) do
            local itemInfo = C_Container.GetContainerItemInfo(bag, slot)
            if itemInfo and itemInfo.hyperlink then
                local itemName = C_Item.GetItemInfo(itemInfo.hyperlink)
                if itemName and itemName:match("Empty") and itemName:match("Container") then
                    secureButton:SetAttribute("type", "item")
                    secureButton:SetAttribute("bag", bag)
                    secureButton:SetAttribute("slot", slot)
                    return
                end
            end
        end
    end
    secureButton:SetAttribute("type", "")
end)