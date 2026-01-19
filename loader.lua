local player = game.Players.LocalPlayer
local backpack = player:WaitForChild("Backpack")

local KEYWORD = "brainrot"

local function count()
    local total = 0
    for _, v in ipairs(backpack:GetChildren()) do
        if v:IsA("Tool") and string.find(v.Name:lower(), KEYWORD) then
            total += 1
        end
    end
    warn("[RENZ HUB] Brainrot:", total)
end

backpack.ChildAdded:Connect(count)
backpack.ChildRemoved:Connect(count)

count()
