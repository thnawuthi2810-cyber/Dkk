-- WORM-SEGAGA 4.3 | DKK EXCLUSIVE 💀
local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()
local Window = OrionLib:MakeWindow({Name = "Dkk SYSTEM v4.3", HidePremium = true, SaveConfig = false, IntroText = "HELLO JAMES..."})
local P, C, R, Aim, Speed = game:GetService("Players").LocalPlayer, workspace.CurrentCamera, game:GetService("RunService"), true, 100
local Tab = Window:MakeTab({Name = "Hacker Menu", Icon = "rbxassetid://4483345998"})
Tab:AddToggle({Name = "100% LOCK-HEAD", Default = true, Callback = function(v) Aim = v end})
Tab:AddSlider({Name = "SPEED", Min = 16, Max = 500, Default = 100, Callback = function(v) Speed = v end})
R.RenderStepped:Connect(function()
    if P.Character and P.Character:FindFirstChild("Humanoid") then P.Character.Humanoid.WalkSpeed = Speed end
    if Aim then
        local t, d = nil, 2000
        for _, v in pairs(game:GetService("Players"):GetPlayers()) do
            if v ~= P and v.Character and v.Character:FindFirstChild("Head") and v.Character.Humanoid.Health > 0 then
                local p, o = C:WorldToScreenPoint(v.Character.Head.Position)
                if o then
                    local m = (Vector2.new(p.X, p.Y) - Vector2.new(C.ViewportSize.X/2, C.ViewportSize.Y/2)).Magnitude
                    if m < d then d, t = m, v end
                end
            end
        end
        if t then C.CFrame = CFrame.new(C.CFrame.Position, t.Character.Head.Position) end
    end
end)
OrionLib:Init()
