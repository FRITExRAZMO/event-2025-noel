local p = game:GetService("Players").LocalPlayer
local r = game:GetService("ReplicatedStorage"):FindFirstChild("ChristmasEvent(2025)").Events.ChristmasRemoteEvent
local w = game:GetService("Workspace"):FindFirstChild("ChristmasEvent(2025)").Houses

local fail = 0

while true do
    local args = {[1] = {["Action"] = "GrabGift"}}
    r:FireServer(unpack(args))
    
    wait(0.4)
    
    local gui = p:WaitForChild("PlayerGui"):FindFirstChild("ChristmasEvent(2025)")
    if gui then
        local frame = gui:FindFirstChild("MainFrame")
        if frame then
            local num = frame:FindFirstChild("HouseNum")
            if num and num.ContentText ~= "" then
                local houseName = num.ContentText
                houseName = houseName:gsub(" ", ""):gsub("#", "")
                
                local house = w:FindFirstChild(houseName)
                if house then
                    local chimney = house:FindFirstChild("Chimney")
                    if chimney then
                        local char = p.Character
                        if char then
                            local root = char:FindFirstChild("HumanoidRootPart")
                            if root then
                                root.CFrame = CFrame.new(chimney.Position)
                                wait(1.5)
                                local args2 = {[1] = {["Action"] = "DeliveredGift"}}
                                r:FireServer(unpack(args2))
                                fail = 0
                            end
                        end
                    end
                else
                end
            else
                fail = fail + 1
                if fail >= 3 then
                    break
                end
            end
        end
    end
    
    wait(0.3)
end
