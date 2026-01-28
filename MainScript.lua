-- =========================
-- KILL AURA - NPC DISTÂNCIA
-- =========================

-- CONFIG
local DISTANCIA = 15
local DANO = 30
local INTERVALO = 0.25

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

player.CharacterAdded:Connect(function(char)
    character = char
end)

-- Pega NPCs
local function getNPCs()
    local npcs = {}
    for _, v in pairs(workspace:GetChildren()) do
        if v:IsA("Model")
        and v:FindFirstChild("Humanoid")
        and v:FindFirstChild("HumanoidRootPart")
        and not Players:GetPlayerFromCharacter(v) then
            table.insert(npcs, v)
        end
    end
    return npcs
end

-- LOOP KILL AURA
task.spawn(function()
    while task.wait(INTERVALO) do
        if not character or not character:FindFirstChild("HumanoidRootPart") then
            continue
        end

        for _, npc in pairs(getNPCs()) do
            local humanoid = npc:FindFirstChild("Humanoid")
            local hrp = npc:FindFirstChild("HumanoidRootPart")

            if humanoid and hrp and humanoid.Health > 0 then
                local dist = (hrp.Position - character.HumanoidRootPart.Position).Magnitude
                if dist <= DISTANCIA then
                    humanoid:TakeDamage(DANO)
                end
            end
        end
    end
end)
