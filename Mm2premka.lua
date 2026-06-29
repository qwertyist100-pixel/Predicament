--[[
    MM2 | By Fantom | ВСЕ КНОПКИ ПРОПИСАНЫ
--]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- 100 ключей
local keys = {}
for i = 1, 100 do
    keys[#keys + 1] = "FANTOM-MM2-" .. string.format("%03d", i)
end

-- KEY GUI
local keyGui = Instance.new("ScreenGui")
keyGui.Parent = game.CoreGui

local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0, 280, 0, 170)
keyFrame.Position = UDim2.new(0.5, -140, 0.5, -85)
keyFrame.BackgroundColor3 = Color3.fromRGB(15, 5, 5)
keyFrame.BorderSizePixel = 0
keyFrame.Parent = keyGui
Instance.new("UICorner", keyFrame).CornerRadius = UDim.new(0, 10)
Instance.new("UIStroke", keyFrame).Color = Color3.fromRGB(255, 0, 0)
keyFrame.UIStroke.Thickness = 2

local keyTitle = Instance.new("TextLabel")
keyTitle.Size = UDim2.new(1, 0, 0, 35)
keyTitle.BackgroundColor3 = Color3.fromRGB(25, 5, 5)
keyTitle.Text = "KEY | By Fantom"
keyTitle.TextColor3 = Color3.fromRGB(255, 50, 50)
keyTitle.Font = Enum.Font.GothamBold
keyTitle.TextSize = 13
keyTitle.BorderSizePixel = 0
keyTitle.Parent = keyFrame

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, -30, 0, 35)
keyBox.Position = UDim2.new(0, 15, 0, 45)
keyBox.PlaceholderText = "Введи ключ..."
keyBox.Text = ""
keyBox.BackgroundColor3 = Color3.fromRGB(25, 8, 8)
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 13
keyBox.BorderSizePixel = 0
keyBox.Parent = keyFrame
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", keyBox).Color = Color3.fromRGB(200, 0, 0)
keyBox.UIStroke.Thickness = 1

local keyStatus = Instance.new("TextLabel")
keyStatus.Size = UDim2.new(1, 0, 0, 18)
keyStatus.Position = UDim2.new(0, 0, 0, 85)
keyStatus.Text = ""
keyStatus.TextColor3 = Color3.fromRGB(255, 150, 150)
keyStatus.BackgroundTransparency = 1
keyStatus.Font = Enum.Font.Gotham
keyStatus.TextSize = 10
keyStatus.Parent = keyFrame

local keyBtn = Instance.new("TextButton")
keyBtn.Size = UDim2.new(1, -30, 0, 35)
keyBtn.Position = UDim2.new(0, 15, 0, 108)
keyBtn.Text = "АКТИВИРОВАТЬ"
keyBtn.BackgroundColor3 = Color3.fromRGB(180, 10, 10)
keyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBtn.Font = Enum.Font.GothamBold
keyBtn.TextSize = 13
keyBtn.BorderSizePixel = 0
keyBtn.Parent = keyFrame
Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", keyBtn).Color = Color3.fromRGB(255, 60, 60)
keyBtn.UIStroke.Thickness = 1

-- АКТИВАЦИЯ
keyBtn.MouseButton1Click:Connect(function()
    local ok = false
    for _, k in ipairs(keys) do
        if keyBox.Text == k then ok = true break end
    end
    if ok then
        keyStatus.Text = "Верно!"
        keyStatus.TextColor3 = Color3.fromRGB(0, 255, 0)
        wait(0.3)
        keyGui:Destroy()
        
        -- ========== ЧИТ ==========
        local sg = Instance.new("ScreenGui")
        sg.Parent = game.CoreGui

        -- КНОПКА ОТКРЫТЬ (круглая)
        local openBtn = Instance.new("TextButton")
        openBtn.Size = UDim2.new(0, 55, 0, 55)
        openBtn.Position = UDim2.new(0, 10, 0, 300)
        openBtn.Text = "🔪"
        openBtn.TextSize = 26
        openBtn.BackgroundColor3 = Color3.fromRGB(20, 5, 5)
        openBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
        openBtn.BorderSizePixel = 0
        openBtn.ZIndex = 100
        openBtn.Visible = false
        openBtn.Parent = sg
        Instance.new("UICorner", openBtn).CornerRadius = UDim.new(1, 0)
        Instance.new("UIStroke", openBtn).Color = Color3.fromRGB(255, 0, 0)
        openBtn.UIStroke.Thickness = 2.5

        -- Drag для кнопки
        local d1, s1, p1 = false, nil, nil
        openBtn.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
                d1 = true; s1 = i.Position; p1 = openBtn.Position
            end
        end)
        openBtn.InputEnded:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
                d1 = false
            end
        end)
        openBtn.InputChanged:Connect(function(i)
            if d1 and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
                local delta = i.Position - s1
                openBtn.Position = UDim2.new(p1.X.Scale, p1.X.Offset + delta.X, p1.Y.Scale, p1.Y.Offset + delta.Y)
            end
        end)

        -- МЕНЮ
        local menu = Instance.new("Frame")
        menu.Size = UDim2.new(0, 300, 0, 360)
        menu.Position = UDim2.new(0.5, -150, 0.5, -180)
        menu.BackgroundColor3 = Color3.fromRGB(15, 5, 5)
        menu.BorderSizePixel = 0
        menu.Visible = true
        menu.ZIndex = 50
        menu.Parent = sg
        Instance.new("UICorner", menu).CornerRadius = UDim.new(0, 12)
        Instance.new("UIStroke", menu).Color = Color3.fromRGB(200, 0, 0)
        menu.UIStroke.Thickness = 3

        -- Drag меню
        local d2, s2, p2 = false, nil, nil
        menu.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
                d2 = true; s2 = i.Position; p2 = menu.Position
            end
        end)
        menu.InputEnded:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
                d2 = false
            end
        end)
        menu.InputChanged:Connect(function(i)
            if d2 and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
                local delta = i.Position - s2
                menu.Position = UDim2.new(p2.X.Scale, p2.X.Offset + delta.X, p2.Y.Scale, p2.Y.Offset + delta.Y)
            end
        end)

        -- ШАПКА
        local hdr = Instance.new("Frame")
        hdr.Size = UDim2.new(1, 0, 0, 40)
        hdr.BackgroundColor3 = Color3.fromRGB(25, 5, 5)
        hdr.BorderSizePixel = 0
        hdr.Parent = menu
        Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 12)

        local ttl = Instance.new("TextLabel")
        ttl.Size = UDim2.new(1, 0, 1, 0)
        ttl.Text = "MM2 | By Fantom"
        ttl.TextColor3 = Color3.fromRGB(255, 50, 50)
        ttl.Font = Enum.Font.GothamBold
        ttl.TextSize = 15
        ttl.BackgroundTransparency = 1
        ttl.Parent = hdr

        local line = Instance.new("Frame")
        line.Size = UDim2.new(1, 0, 0, 2)
        line.Position = UDim2.new(0, 0, 0, 40)
        line.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        line.BorderSizePixel = 0
        line.Parent = menu

        -- ESP ЗАГОЛОВОК
        local espHead = Instance.new("TextLabel")
        espHead.Size = UDim2.new(1, -20, 0, 20)
        espHead.Position = UDim2.new(0, 10, 0, 48)
        espHead.Text = "ESP"
        espHead.TextColor3 = Color3.fromRGB(255, 150, 150)
        espHead.Font = Enum.Font.GothamBold
        espHead.TextSize = 12
        espHead.TextXAlignment = Enum.TextXAlignment.Left
        espHead.BackgroundTransparency = 1
        espHead.Parent = menu

        -- ESP ДАННЫЕ
        local ESP = {m = true, s = true, i = true, su = true}

        -- КНОПКА 1: Murderer
        local btn1 = Instance.new("TextButton")
        btn1.Size = UDim2.new(1, -20, 0, 32)
        btn1.Position = UDim2.new(0, 10, 0, 73)
        btn1.Text = "Murderer (красный)"
        btn1.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
        btn1.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn1.Font = Enum.Font.GothamBold
        btn1.TextSize = 12
        btn1.BorderSizePixel = 0
        btn1.Parent = menu
        Instance.new("UICorner", btn1).CornerRadius = UDim.new(0, 8)
        local st1 = Instance.new("UIStroke", btn1)
        st1.Color = Color3.fromRGB(0, 255, 0)
        st1.Thickness = 1.5
        btn1.MouseButton1Click:Connect(function()
            ESP.m = not ESP.m
            if ESP.m then st1.Color = Color3.fromRGB(0, 255, 0); btn1.TextColor3 = Color3.fromRGB(255, 255, 255)
            else st1.Color = Color3.fromRGB(180, 0, 0); btn1.TextColor3 = Color3.fromRGB(255, 100, 100) end
        end)

        -- КНОПКА 2: Sheriff
        local btn2 = Instance.new("TextButton")
        btn2.Size = UDim2.new(1, -20, 0, 32)
        btn2.Position = UDim2.new(0, 10, 0, 110)
        btn2.Text = "Sheriff (синий)"
        btn2.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
        btn2.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn2.Font = Enum.Font.GothamBold
        btn2.TextSize = 12
        btn2.BorderSizePixel = 0
        btn2.Parent = menu
        Instance.new("UICorner", btn2).CornerRadius = UDim.new(0, 8)
        local st2 = Instance.new("UIStroke", btn2)
        st2.Color = Color3.fromRGB(0, 255, 0)
        st2.Thickness = 1.5
        btn2.MouseButton1Click:Connect(function()
            ESP.s = not ESP.s
            if ESP.s then st2.Color = Color3.fromRGB(0, 255, 0); btn2.TextColor3 = Color3.fromRGB(255, 255, 255)
            else st2.Color = Color3.fromRGB(180, 0, 0); btn2.TextColor3 = Color3.fromRGB(255, 100, 100) end
        end)

        -- КНОПКА 3: Innocent
        local btn3 = Instance.new("TextButton")
        btn3.Size = UDim2.new(1, -20, 0, 32)
        btn3.Position = UDim2.new(0, 10, 0, 147)
        btn3.Text = "Innocent (зелёный)"
        btn3.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
        btn3.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn3.Font = Enum.Font.GothamBold
        btn3.TextSize = 12
        btn3.BorderSizePixel = 0
        btn3.Parent = menu
        Instance.new("UICorner", btn3).CornerRadius = UDim.new(0, 8)
        local st3 = Instance.new("UIStroke", btn3)
        st3.Color = Color3.fromRGB(0, 255, 0)
        st3.Thickness = 1.5
        btn3.MouseButton1Click:Connect(function()
            ESP.i = not ESP.i
            if ESP.i then st3.Color = Color3.fromRGB(0, 255, 0); btn3.TextColor3 = Color3.fromRGB(255, 255, 255)
            else st3.Color = Color3.fromRGB(180, 0, 0); btn3.TextColor3 = Color3.fromRGB(255, 100, 100) end
        end)

        -- КНОПКА 4: Suspicious
        local btn4 = Instance.new("TextButton")
        btn4.Size = UDim2.new(1, -20, 0, 32)
        btn4.Position = UDim2.new(0, 10, 0, 184)
        btn4.Text = "Suspicious (оранж)"
        btn4.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
        btn4.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn4.Font = Enum.Font.GothamBold
        btn4.TextSize = 12
        btn4.BorderSizePixel = 0
        btn4.Parent = menu
        Instance.new("UICorner", btn4).CornerRadius = UDim.new(0, 8)
        local st4 = Instance.new("UIStroke", btn4)
        st4.Color = Color3.fromRGB(0, 255, 0)
        st4.Thickness = 1.5
        btn4.MouseButton1Click:Connect(function()
            ESP.su = not ESP.su
            if ESP.su then st4.Color = Color3.fromRGB(0, 255, 0); btn4.TextColor3 = Color3.fromRGB(255, 255, 255)
            else st4.Color = Color3.fromRGB(180, 0, 0); btn4.TextColor3 = Color3.fromRGB(255, 100, 100) end
        end)

        -- AIMBOT ЗАГОЛОВОК
        local aimHead = Instance.new("TextLabel")
        aimHead.Size = UDim2.new(1, -20, 0, 20)
        aimHead.Position = UDim2.new(0, 10, 0, 224)
        aimHead.Text = "AIMBOT"
        aimHead.TextColor3 = Color3.fromRGB(255, 150, 150)
        aimHead.Font = Enum.Font.GothamBold
        aimHead.TextSize = 12
        aimHead.TextXAlignment = Enum.TextXAlignment.Left
        aimHead.BackgroundTransparency = 1
        aimHead.Parent = menu

        -- AIMBOT КНОПКА
        local aimOn = false
        local aimBtn = Instance.new("TextButton")
        aimBtn.Size = UDim2.new(1, -20, 0, 38)
        aimBtn.Position = UDim2.new(0, 10, 0, 247)
        aimBtn.Text = "Aimbot: ВЫКЛ"
        aimBtn.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
        aimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        aimBtn.Font = Enum.Font.GothamBold
        aimBtn.TextSize = 13
        aimBtn.BorderSizePixel = 0
        aimBtn.Parent = menu
        Instance.new("UICorner", aimBtn).CornerRadius = UDim.new(0, 8)
        local aimSt = Instance.new("UIStroke", aimBtn)
        aimSt.Color = Color3.fromRGB(180, 0, 0)
        aimSt.Thickness = 1.5
        aimBtn.MouseButton1Click:Connect(function()
            aimOn = not aimOn
            if aimOn then
                aimBtn.Text = "Aimbot: ВКЛ"
                aimBtn.TextColor3 = Color3.fromRGB(0, 255, 0)
                aimSt.Color = Color3.fromRGB(0, 255, 0)
            else
                aimBtn.Text = "Aimbot: ВЫКЛ"
                aimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                aimSt.Color = Color3.fromRGB(180, 0, 0)
            end
        end)

        -- КНОПКА СКРЫТЬ
        local hideBtn = Instance.new("TextButton")
        hideBtn.Size = UDim2.new(1, -20, 0, 35)
        hideBtn.Position = UDim2.new(0, 10, 0, 293)
        hideBtn.Text = "СКРЫТЬ МЕНЮ"
        hideBtn.BackgroundColor3 = Color3.fromRGB(200, 10, 10)
        hideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        hideBtn.Font = Enum.Font.GothamBold
        hideBtn.TextSize = 12
        hideBtn.BorderSizePixel = 0
        hideBtn.Parent = menu
        Instance.new("UICorner", hideBtn).CornerRadius = UDim.new(0, 8)
        Instance.new("UIStroke", hideBtn).Color = Color3.fromRGB(255, 50, 50)
        hideBtn.UIStroke.Thickness = 1.5

        hideBtn.MouseButton1Click:Connect(function()
            menu.Visible = false
            openBtn.Visible = true
        end)

        openBtn.MouseButton1Click:Connect(function()
            menu.Visible = true
            openBtn.Visible = false
        end)

        -- ===== ESP ЛОГИКА =====
        local function getRole(plr)
            local char = plr.Character
            if not char then return "Unknown" end
            for _, t in ipairs(char:GetChildren()) do
                if t:IsA("Tool") then
                    local n = t.Name:lower()
                    if n:find("knife") or n:find("godly") or n:find("ancient") or n:find("legendary") or n:find("seer") or n:find("fang") or n:find("blade") or n:find("bone") or n:find("saw") or n:find("edge") then return "Murderer" end
                    if n:find("gun") or n:find("sheriff") or n:find("pistol") or n:find("luger") or n:find("revolver") then return "Sheriff" end
                end
            end
            local bp = plr:FindFirstChild("Backpack")
            if bp then
                for _, t in ipairs(bp:GetChildren()) do
                    if t:IsA("Tool") then
                        local n = t.Name:lower()
                        if n:find("knife") or n:find("godly") or n:find("ancient") or n:find("legendary") or n:find("seer") or n:find("fang") or n:find("blade") then return "Murderer" end
                        if n:find("gun") or n:find("sheriff") or n:find("pistol") or n:find("luger") then return "Sheriff" end
                    end
                end
            end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum and hum.WalkSpeed >= 19 then return "PossibleMurderer" end
            return "Innocent"
        end

        local highlights = {}
        RunService.Heartbeat:Connect(function()
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr == LocalPlayer then continue end
                local char = plr.Character
                if not char or not char:FindFirstChild("HumanoidRootPart") then
                    if highlights[plr] then pcall(function() highlights[plr]:Destroy() end); highlights[plr] = nil end
                    continue
                end
                if not highlights[plr] then
                    local h = Instance.new("Highlight")
                    h.Adornee = char; h.FillTransparency = 0.5; h.OutlineTransparency = 0; h.Parent = char
                    highlights[plr] = h
                end
                local role = getRole(plr)
                local h = highlights[plr]
                if h then
                    if role == "Murderer" then
                        h.FillColor = Color3.fromRGB(255, 0, 0); h.OutlineColor = Color3.fromRGB(255, 50, 50); h.Enabled = ESP.m
                    elseif role == "Sheriff" then
                        h.FillColor = Color3.fromRGB(0, 80, 255); h.OutlineColor = Color3.fromRGB(50, 120, 255); h.Enabled = ESP.s
                    elseif role == "PossibleMurderer" then
                        h.FillColor = Color3.fromRGB(255, 140, 0); h.OutlineColor = Color3.fromRGB(255, 180, 50); h.Enabled = ESP.su
                    else
                        h.FillColor = Color3.fromRGB(0, 200, 0); h.OutlineColor = Color3.fromRGB(50, 255, 50); h.Enabled = ESP.i
                    end
                end
            end
        end)

        -- AIMBOT
        RunService.RenderStepped:Connect(function()
            if not aimOn then return end
            local closest, closestDist = nil, 300
            local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr == LocalPlayer then continue end
                local char = plr.Character
                if char and char:FindFirstChild("Head") then
                    local role = getRole(plr)
                    if role == "Murderer" or role == "PossibleMurderer" then
                        local pos, onScreen = Camera:WorldToViewportPoint(char.Head.Position)
                        if onScreen then
                            local dist = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                            if dist < closestDist then closestDist = dist; closest = char.Head end
                        end
                    end
                end
            end
            if closest then
                local pos = Camera:WorldToViewportPoint(closest.Position)
                local delta = Vector2.new(pos.X, pos.Y) - center
                mousemoverel(delta.X * 0.3, delta.Y * 0.3)
            end
        end)

        Players.PlayerRemoving:Connect(function(plr)
            if highlights[plr] then pcall(function() highlights[plr]:Destroy() end); highlights[plr] = nil end
        end)

    else
        keyStatus.Text = "Неверный ключ!"
        keyStatus.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end)
