-- تحميل مكتبة Redz
local redzlib = loadstring(game:HttpGet("https://raw.githubusercontent.com/minhdepzai-v/LibraryRobloc/refs/heads/main/RedzLibrary.lua"))()

-- 1. كود التعريف فوق الرأس (يظهر فور تشغيل السكربت)
local function AddZiadTag()
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local head = char:WaitForChild("Head")
    
    local billboard = Instance.new("BillboardGui", head)
    billboard.Name = "ZiadTag"
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 300, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    
    local textLabel = Instance.new("TextLabel", billboard)
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = "سكربت المطور زياد 🌙 الأساسي"
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
    textLabel.TextStrokeTransparency = 0
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextScaled = true
end
AddZiadTag()

-- 2. كود التحديث التلقائي للبايو في ماب البيوت
task.spawn(function()
    while true do
        task.wait(2)
        local player = game.Players.LocalPlayer
        local gui = player:FindFirstChild("PlayerGui")
        if gui then
            for _, obj in pairs(gui:GetDescendants()) do
                if obj:IsA("TextBox") and obj.PlaceholderText == "Info/Bio" then
                    obj.Text = "لو طلعت لك وقلت لك انا المطور زياد 🌙 صدقه يا صحبي 🤝😂"
                end
            end
        end
    end
end)

-- إنشاء النافذة الأساسية
local Window = redzlib:MakeWindow({
  Title = "ZIADHUB🌙↑",
  SubTitle = "المطور زياد 🌙",
  SaveFolder = "ZIADHUB_Config"
})

-- 3. تبويب تعاون الكساندر
local CollabTab = Window:MakeTab({"تعاون الكساندر", "star"})
CollabTab:AddButton({
    Name = "تعاون مع المطور الكساندر",
    Callback = function() loadstring(game:HttpGet(("https://github.com/MethodV2/Spider/raw/refs/heads/main/SpiderX-Hub.lua")))() end
})

-- 4. تبويب الطيران
local FlyTab = Window:MakeTab({"الطيران", "plane"})
FlyTab:AddSection({"أدوات الطيران الخاصة بالمطور زياد 🌙"})

FlyTab:AddButton({
    Name = "طيران السياره صناعتي ZiadHUB🌙",
    Callback = function() 
        loadstring(game:HttpGet("https://gist.githubusercontent.com/guangmikkusu-prog/e2ac327219c81a6513e2e42581992cf4/raw/b257538e8e9cdb23a13821165cc98e8a12e52f26/vfly"))() 
    end
})

FlyTab:AddButton({
    Name = "طيران عادي صانعتي المطور زياد 🌙",
    Callback = function() 
        loadstring(game:HttpGet("https://gist.githubusercontent.com/guangmikkusu-prog/49af9c9e66914f910a4a403127aa8c89/raw/3c06a3d91d95ff3a96fa1fdbc0342d37651c0279/sfly"))() 
    end
})

-- 5. تبويب نسخ السكنات
local SkinTab = Window:MakeTab({"نسخ سكنات", "rbxassetid://4483345998"})
SkinTab:AddButton({
    Name = "نسخ سكنات مع التعاون مع سجاد",
    Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/ajgue/Jo-Script-/refs/heads/main/copy%20skin.lua.txt"))() end
})

-- 6. تبويب رقصات
local DanceTab = Window:MakeTab({"رقصات", "rbxassetid://4483345998"})
DanceTab:AddButton({
    Name = "سكربت رقصات",
    Callback = function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Gaze-emotes-updated-by-Rubo-213871"))() end
})

Window:SelectTab(CollabTab)
