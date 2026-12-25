-- HYPER HUB V2 | Roblox Studio LocalScript prototype
-- Put in StarterPlayer > StarterPlayerScripts in a game you own.
local Players = game:GetService('Players')
local TweenService = game:GetService('TweenService')
local UserInputService = game:GetService('UserInputService')
local player = Players.LocalPlayer
local gui = Instance.new('ScreenGui')
gui.Name = 'HyperHubV2'
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild('PlayerGui')
local function new(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end
local purple = Color3.fromRGB(148,83,255)
local bg = Color3.fromRGB(17,17,25)
local panel = Color3.fromRGB(28,28,40)
local white = Color3.fromRGB(240,238,255)
local frame = new('Frame',{Size=UDim2.fromOffset(520,340),Position=UDim2.new(.5,-260,.5,-170),BackgroundColor3=bg,BorderSizePixel=0,Active=true},gui)
new('UICorner',{CornerRadius=UDim.new(0,14)},frame)
new('UIStroke',{Color=purple,Thickness=1.5,Transparency=.25},frame)
local header = new('Frame',{Size=UDim2.new(1,0,0,48),BackgroundTransparency=1,Active=true},frame)
new('TextLabel',{Size=UDim2.new(1,-110,1,0),Position=UDim2.fromOffset(18,0),BackgroundTransparency=1,Text='✦ HYPER HUB  V2',Font=Enum.Font.GothamBold,TextSize=19,TextColor3=purple,TextXAlignment=Enum.TextXAlignment.Left},header)
local minimize = new('TextButton',{Size=UDim2.fromOffset(34,30),Position=UDim2.new(1,-79,0,9),Text='−',TextSize=22,TextColor3=white,BackgroundColor3=panel,BorderSizePixel=0},header)
local close = new('TextButton',{Size=UDim2.fromOffset(34,30),Position=UDim2.new(1,-41,0,9),Text='×',TextSize=22,TextColor3=white,BackgroundColor3=panel,BorderSizePixel=0},header)
for _,b in ipairs({minimize,close}) do new('UICorner',{CornerRadius=UDim.new(0,8)},b) end
local body = new('Frame',{Position=UDim2.fromOffset(10,50),Size=UDim2.new(1,-20,1,-60),BackgroundTransparency=1},frame)
local sidebar = new('Frame',{Size=UDim2.fromOffset(128,280),BackgroundColor3=panel,BorderSizePixel=0},body)
new('UICorner',{CornerRadius=UDim.new(0,10)},sidebar)
local content = new('Frame',{Position=UDim2.fromOffset(140,0),Size=UDim2.new(1,-140,1,0),BackgroundColor3=panel,BorderSizePixel=0},body)
new('UICorner',{CornerRadius=UDim.new(0,10)},content)
local pages = {}
local tabs = {'Combat','Visuals','Movement','Settings'}
local tabButtons = {}
for i,name in ipairs(tabs) do
    local b = new('TextButton',{Position=UDim2.fromOffset(9,10+(i-1)*48),Size=UDim2.fromOffset(110,38),BackgroundColor3=bg,Text=name,TextColor3=white,TextSize=14,Font=Enum.Font.GothamMedium,BorderSizePixel=0},sidebar)
    new('UICorner',{CornerRadius=UDim.new(0,8)},b)
    tabButtons[name]=b
    local page = new('ScrollingFrame',{Size=UDim2.new(1,-16,1,-16),Position=UDim2.fromOffset(8,8),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=UDim2.fromOffset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,Visible=false},content)
    new('UIListLayout',{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},page)
    pages[name]=page
end
local function show(name)
    for n,p in pairs(pages) do
        p.Visible = (n==name)
        TweenService:Create(tabButtons[n],TweenInfo.new(.16),{BackgroundColor3=(n==name and purple or bg)}):Play()
    end
end
for name,b in pairs(tabButtons) do b.MouseButton1Click:Connect(function() show(name) end) end
local toggles = {}
local function toggle(tab,label,callback)
    local row = new('TextButton',{Size=UDim2.new(1,-6,0,43),BackgroundColor3=bg,Text='',BorderSizePixel=0},pages[tab])
    new('UICorner',{CornerRadius=UDim.new(0,8)},row)
    new('TextLabel',{Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-92,1,0),BackgroundTransparency=1,Text=label,Font=Enum.Font.GothamMedium,TextSize=13,TextColor3=white,TextXAlignment=Enum.TextXAlignment.Left},row)
    local badge = new('TextLabel',{Position=UDim2.new(1,-75,.5,-13),Size=UDim2.fromOffset(64,26),BackgroundColor3=Color3.fromRGB(64,64,77),Text='OFF',Font=Enum.Font.GothamBold,TextSize=12,TextColor3=white},row)
    new('UICorner',{CornerRadius=UDim.new(0,7)},badge)
    local on=false
    local function set(value)
        on=value
        badge.Text=on and 'ON' or 'OFF'
        TweenService:Create(badge,TweenInfo.new(.18),{BackgroundColor3=on and purple or Color3.fromRGB(64,64,77)}):Play()
        if callback then callback(on) end
    end
    row.MouseButton1Click:Connect(function() set(not on) end)
    toggles[label]=set
end
local function info(tab,text)
    local label=new('TextLabel',{Size=UDim2.new(1,-6,0,40),BackgroundTransparency=1,Text=text,TextWrapped=true,TextColor3=Color3.fromRGB(170,167,190),Font=Enum.Font.Gotham,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left},pages[tab])
end
info('Combat','UI demo only. Combat switches do not target players.')
for _,label in ipairs({'Aimbot (demo)','Silent Aim (demo)','No Recoil (demo)'}) do toggle('Combat',label) end
info('Visuals','Preview switches only; no player tracking.')
for _,label in ipairs({'Player ESP (demo)','Boxes (demo)','Tracers (demo)'}) do toggle('Visuals',label) end
local speedOn=false
local function applySpeed()
    local character=player.Character
    local hum=character and character:FindFirstChildOfClass('Humanoid')
    if hum then hum.WalkSpeed=speedOn and 32 or 16 end
end
toggle('Movement','Speed x2 (Studio)',function(on) speedOn=on;applySpeed() end)
player.CharacterAdded:Connect(function(character)
    character:WaitForChild('Humanoid')
    applySpeed()
end)
for _,label in ipairs({'Fly (demo)','Infinite Jump (demo)'}) do toggle('Movement',label) end
info('Settings','HYPER HUB V2 • Local Studio prototype. Settings reset when play session ends.')
local reset = new('TextButton',{Size=UDim2.new(1,-6,0,43),Text='Reset All Toggles',Font=Enum.Font.GothamBold,TextSize=13,TextColor3=white,BackgroundColor3=purple},pages.Settings)
new('UICorner',{CornerRadius=UDim.new(0,8)},reset)
reset.MouseButton1Click:Connect(function() for _,set in pairs(toggles) do set(false) end end)
local minimized=false
minimize.MouseButton1Click:Connect(function()
    minimized=not minimized
    body.Visible=not minimized
    frame.Size=minimized and UDim2.fromOffset(520,48) or UDim2.fromOffset(520,340)
end)
close.MouseButton1Click:Connect(function() speedOn=false;applySpeed();gui:Destroy() end)
local dragging=false
local dragStart,startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
        dragging=true;dragStart=input.Position;startPos=frame.Position
        input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
        local delta=input.Position-dragStart
        frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
    end
end)
show('Combat')
