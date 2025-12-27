-- ================================================
-- 🎮 GAMEPASS RAID TOOL - MOBILE FIXED EDITION
-- 💰 يعمل على: loadstring(game:HttpGet(""))()
-- ⚡ بدون استخدام MarketplaceService
-- ================================================

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local plr = Players.LocalPlayer

print("⚔️ تحميل أداة غزو Gamepasses للهاتف...")

-- 🔧 إعدادات الهاتف
local MOBILE_CONFIG = {
    Version = "GRT_Mobile_Fixed",
    SessionID = "MOB_" .. math.random(10000, 99999),
    MaxTime = 90, -- 1.5 دقيقة للهاتف
    UseDirectScan = true
}

-- 📊 النتائج
local MOBILE_RESULTS = {
    foundIds = {},
    scanResults = {},
    attempts = 0
}

-- 🔍 مسح مباشر بدون MarketplaceService
local function MOBILE_SCAN_GAMEPASSES()
    local foundItems = {}
    
    print("🔍 بدء المسح للهاتف...")
    
    -- البحث المباشر عن Gamepass IDs
    local scanLocations = {
        ReplicatedStorage,
        workspace,
        plr:FindFirstChild("PlayerGui") or plr.PlayerGui,
        game:GetService("Lighting")
    }
    
    for _, location in pairs(scanLocations) do
        pcall(function()
            for _, obj in pairs(location:GetDescendants()) do
                MOBILE_RESULTS.attempts = MOBILE_RESULTS.attempts + 1
                
                -- طريقة بسيطة للبحث عن أرقام كبيرة
                local possibleId = nil
                
                -- 1. من الاسم
                local nameMatch = obj.Name:match("%d%d%d%d%d%d%d+") -- 7+ أرقام
                if nameMatch then
                    possibleId = tonumber(nameMatch)
                end
                
                -- 2. من StringValue
                if not possibleId and obj:IsA("StringValue") then
                    local valMatch = obj.Value:match("%d%d%d%d%d%d%d+")
                    if valMatch then
                        possibleId = tonumber(valMatch)
                    end
                end
                
                -- 3. من IntValue/NumberValue
                if not possibleId and (obj:IsA("IntValue") or obj:IsA("NumberValue")) then
                    if obj.Value > 100000 then
                        possibleId = obj.Value
                    end
                end
                
                if possibleId and possibleId >= 100000 then
                    -- تخمين إذا كان Gamepass من الاسم
                    local objName = obj.Name:lower()
                    local isLikelyGamepass = false
                    local estimatedType = "Unknown"
                    
                    if objName:find("gamepass") or objName:find("pass") or 
                       objName:find("product") or objName:find("purchase") then
                        isLikelyGamepass = true
                        estimatedType = "Gamepass"
                    elseif objName:find("fruit") or objName:find("devil") then
                        isLikelyGamepass = true
                        estimatedType = "Devil Fruit"
                    elseif objName:find("sword") or objName:find("weapon") or objName:find("gun") then
                        isLikelyGamepass = true
                        estimatedType = "Weapon"
                    end
                    
                    if isLikelyGamepass then
                        table.insert(foundItems, {
                            id = possibleId,
                            name = obj.Name,
                            type = estimatedType,
                            location = obj:GetFullName(),
                            className = obj.ClassName
                        })
                        
                        table.insert(MOBILE_RESULTS.foundIds, possibleId)
                    end
                end
                
                -- إيقاف مؤقت للهاتف
                if MOBILE_RESULTS.attempts % 100 == 0 then
                    task.wait(0.01)
                end
            end
        end)
    end
    
    return foundItems
end

-- ⚔️ هجوم بسيط للهاتف
local function MOBILE_ATTACK()
    local attackResults = {}
    
    -- البحث عن Remotes فقط (الطريقة الآمنة للهاتف)
    for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
        if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") then
            local name = remote.Name:lower()
            
            if name:find("gamepass") or name:find("buy") or name:find("purchase") then
                table.insert(attackResults, {
                    type = "SUSPICIOUS_REMOTE",
                    name = remote.Name,
                    class = remote.ClassName
                })
                
                -- إرسال طلب تجريبي
                pcall(function()
                    if remote:IsA("RemoteEvent") then
                        remote:FireServer({test = true})
                    elseif remote:IsA("RemoteFunction") then
                        remote:InvokeServer({test = true})
                    end
                    
                    table.insert(MOBILE_RESULTS.scanResults, {
                        remote = remote.Name,
                        sent = true
                    })
                end)
            end
        end
    end
    
    return attackResults
end

-- 🎨 واجهة بسيطة للهاتف
local function CREATE_MOBILE_RAID_UI()
    -- تنظيف القديم
    if plr.PlayerGui:FindFirstChild("MobileRaidUI") then
        plr.PlayerGui.MobileRaidUI:Destroy()
    end
    
    local gui = Instance.new("ScreenGui")
    gui.Name = "MobileRaidUI"
    gui.ResetOnSpawn = false
    gui.Parent = plr.PlayerGui
    
    -- 🎨 الإطار الرئيسي (نصف الشاشة)
    local main = Instance.new("Frame")
    main.Size = UDim2.new(1, 0, 0.55, 0)
    main.Position = UDim2.new(0, 0, 0.22, 0)
    main.BackgroundColor3 = Color3.fromRGB(25, 20, 35)
    main.BorderSizePixel = 3
    main.BorderColor3 = Color3.fromRGB(255, 100, 100)
    main.Active = true
    main.Draggable = true
    main.Parent = gui
    
    -- العنوان
    local title = Instance.new("TextLabel")
    title.Text = "📱 MOBILE GAMEPASS RAID"
    title.Size = UDim2.new(1, 0, 0.15, 0)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 16
    title.Parent = main
    
    -- زر البدء
    local scanBtn = Instance.new("TextButton")
    scanBtn.Name = "ScanButton"
    scanBtn.Text = "🔍 بدء المسح السريع"
    scanBtn.Size = UDim2.new(0.9, 0, 0.18, 0)
    scanBtn.Position = UDim2.new(0.05, 0, 0.16, 0)
    scanBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
    scanBtn.TextColor3 = Color3.new(1, 1, 1)
    scanBtn.Font = Enum.Font.GothamBold
    scanBtn.TextSize = 15
    scanBtn.Parent = main
    
    -- زر الهجوم
    local attackBtn = Instance.new("TextButton")
    attackBtn.Name = "AttackButton"
    attackBtn.Text = "⚔️ هجوم Remotes"
    attackBtn.Size = UDim2.new(0.9, 0, 0.18, 0)
    attackBtn.Position = UDim2.new(0.05, 0, 0.36, 0)
    attackBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 50)
    attackBtn.TextColor3 = Color3.new(1, 1, 1)
    attackBtn.Font = Enum.Font.GothamBold
    attackBtn.TextSize = 15
    attackBtn.Parent = main
    
    -- النتائج
    local resultsFrame = Instance.new("ScrollingFrame")
    resultsFrame.Size = UDim2.new(0.9, 0, 0.45, 0)
    resultsFrame.Position = UDim2.new(0.05, 0, 0.56, 0)
    resultsFrame.BackgroundColor3 = Color3.fromRGB(35, 30, 45)
    resultsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    resultsFrame.ScrollBarThickness = 8
    resultsFrame.Visible = false
    resultsFrame.Parent = main
    
    -- الحالة
    local status = Instance.new("TextLabel")
    status.Text = "📱 جاهز للمسح"
    status.Size = UDim2.new(0.9, 0, 0.1, 0)
    status.Position = UDim2.new(0.05, 0, 0.45, 0)
    status.BackgroundColor3 = Color3.fromRGB(50, 45, 60)
    status.TextColor3 = Color3.new(1, 1, 1)
    status.Font = Enum.Font.Gotham
    status.TextSize = 12
    status.Parent = main
    
    -- زر الإغلاق
    local closeBtn = Instance.new("TextButton")
    closeBtn.Text = "✕"
    closeBtn.Size = UDim2.new(0.1, 0, 0.15, 0)
    closeBtn.Position = UDim2.new(0.88, 0, 0, 0)
    closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 12
    closeBtn.Parent = main
    
    -- ===== الوظائف =====
    
    local function UPDATE_STATUS(text, color)
        status.Text = text
        if color then
            status.BackgroundColor3 = color
        end
    end
    
    local function DISPLAY_RESULTS(items)
        resultsFrame:ClearAllChildren()
        resultsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
        resultsFrame.Visible = true
        
        if #items == 0 then
            local empty = Instance.new("TextLabel")
            empty.Text = "❌ لم يتم العثور على Gamepasses"
            empty.Size = UDim2.new(0.9, 0, 0, 60)
            empty.Position = UDim2.new(0.05, 0, 0, 10)
            empty.BackgroundColor3 = Color3.fromRGB(60, 40, 40)
            empty.TextColor3 = Color3.new(1, 1, 1)
            empty.Font = Enum.Font.GothamBold
            empty.TextSize = 14
            empty.Parent = resultsFrame
            
            resultsFrame.CanvasSize = UDim2.new(0, 0, 0, 80)
            return
        end
        
        local yOffset = 10
        
        for _, item in pairs(items) do
            local itemFrame = Instance.new("Frame")
            itemFrame.Size = UDim2.new(0.9, 0, 0, 80)
            itemFrame.Position = UDim2.new(0.05, 0, 0, yOffset)
            
            if item.type == "Gamepass" then
                itemFrame.BackgroundColor3 = Color3.fromRGB(40, 60, 40)
                itemFrame.BorderColor3 = Color3.fromRGB(0, 200, 0)
            else
                itemFrame.BackgroundColor3 = Color3.fromRGB(60, 50, 40)
                itemFrame.BorderColor3 = Color3.fromRGB(200, 150, 0)
            end
            
            itemFrame.BorderSizePixel = 2
            
            local label = Instance.new("TextLabel")
            label.Text = string.format(
                "🎯 %s\n📊 النوع: %s\n🔢 ID: %d\n📍 %s",
                item.name,
                item.type,
                item.id,
                item.location
            )
            label.Size = UDim2.new(0.9, 0, 0.9, 0)
            label.Position = UDim2.new(0.05, 0, 0.05, 0)
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.new(1, 1, 1)
            label.Font = Enum.Font.Gotham
            label.TextSize = 10
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.TextYAlignment = Enum.TextYAlignment.Top
            label.TextWrapped = true
            label.Parent = itemFrame
            
            itemFrame.Parent = resultsFrame
            yOffset = yOffset + 85
        end
        
        -- الإحصائيات
        local statsFrame = Instance.new("Frame")
        statsFrame.Size = UDim2.new(0.9, 0, 0, 60)
        statsFrame.Position = UDim2.new(0.05, 0, 0, yOffset)
        statsFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
        statsFrame.BorderSizePixel = 2
        statsFrame.BorderColor3 = Color3.fromRGB(100, 100, 255)
        
        local statsLabel = Instance.new("TextLabel")
        statsLabel.Text = string.format(
            "📊 الإحصائيات:\n🔍 عمليات مسح: %d\n🎯 عناصر وجدت: %d",
            MOBILE_RESULTS.attempts,
            #items
        )
        statsLabel.Size = UDim2.new(0.9, 0, 0.9, 0)
        statsLabel.Position = UDim2.new(0.05, 0, 0.05, 0)
        statsLabel.BackgroundTransparency = 1
        statsLabel.TextColor3 = Color3.new(1, 1, 1)
        statsLabel.Font = Enum.Font.Gotham
        statsLabel.TextSize = 11
        statsLabel.Parent = statsFrame
        
        statsFrame.Parent = resultsFrame
        yOffset = yOffset + 65
        
        resultsFrame.CanvasSize = UDim2.new(0, 0, 0, yOffset + 10)
    end
    
    -- زر المسح
    scanBtn.MouseButton1Click:Connect(function()
        scanBtn.Text = "⏳ جاري المسح..."
        scanBtn.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
        UPDATE_STATUS("🔍 يمسح اللعبة...", Color3.fromRGB(255, 150, 0))
        
        task.spawn(function()
            local foundItems = MOBILE_SCAN_GAMEPASSES()
            
            DISPLAY_RESULTS(foundItems)
            UPDATE_STATUS("✅ تم العثور على " .. #foundItems .. " عنصر", Color3.fromRGB(0, 150, 0))
            
            scanBtn.Text = "🔄 إعادة المسح"
            scanBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 100)
            
            -- طباعة النتائج
            print("\n📋 نتائج المسح:")
            for _, item in pairs(foundItems) do
                print(string.format("🎯 %s (ID: %d) - %s", item.name, item.id, item.type))
            end
        end)
    end)
    
    -- زر الهجوم
    attackBtn.MouseButton1Click:Connect(function()
        attackBtn.Text = "⚡ جاري الهجوم..."
        attackBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
        UPDATE_STATUS("⚔️ يهاجم Remotes...", Color3.fromRGB(255, 100, 0))
        
        task.spawn(function()
            local attackResults = MOBILE_ATTACK()
            
            UPDATE_STATUS("✅ أرسل " .. #attackResults .. " هجوم", Color3.fromRGB(0, 150, 0))
            
            attackBtn.Text = "⚔️ هجوم Remotes"
            attackBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 50)
            
            print("\n⚔️ نتائج الهجوم:")
            for _, result in pairs(attackResults) do
                print("🎯 " .. result.name .. " - " .. result.class)
            end
        end)
    end)
    
    -- زر الإغلاق
    closeBtn.MouseButton1Click:Connect(function()
        gui:Destroy()
    end)
    
    return gui
end

-- 🚀 التشغيل
task.spawn(function()
    task.wait(2)
    
    CREATE_MOBILE_RAID_UI()
    
    local notify = Instance.new("TextLabel")
    notify.Text = "📱 Mobile Raid جاهز"
    notify.Size = UDim2.new(0.7, 0, 0.05, 0)
    notify.Position = UDim2.new(0.15, 0, 0.1, 0)
    notify.BackgroundColor3 = Color3.fromRGB(200, 100, 100)
    notify.TextColor3 = Color3.new(1, 1, 1)
    notify.Font = Enum.Font.GothamBold
    notify.TextSize = 14
    notify.Parent = plr.PlayerGui
    
    task.wait(3)
    notify:Destroy()
end)

print("\n" .. string.rep("📱", 40))
print("🎮 GAMEPASS RAID - MOBILE EDITION")
print("⚡ يعمل على: loadstring(game:HttpGet())()")
print("🎯 يبحث عن Gamepass IDs مباشرة")
print(string.rep("📱", 40))

return {
    QuickScan = MOBILE_SCAN_GAMEPASSES,
    QuickAttack = MOBILE_ATTACK,
    GetResults = function()
        return {
            ids = MOBILE_RESULTS.foundIds,
            attempts = MOBILE_RESULTS.attempts
        }
    end
}
