-- CONFIGURAÇÕES
local HOLD_TIME = 6      -- tempo segurando o prompt
local DELAY = 1          -- delay entre interações

while true do
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("ProximityPrompt") then
            pcall(function()
                fireproximityprompt(v, HOLD_TIME)
            end)
            task.wait(DELAY)
        end
    end
    task.wait(DELAY)
end
