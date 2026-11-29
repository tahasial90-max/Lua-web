--[[
PHANTIX — Nebula Luxe | GUI ONLY
Visual-only rebuild based on PHANTIX_Nebula_Luxe_FINAL.lua v0.4.0.
Keeps the Nebula background, PHANTIX title, colors, window and menu tabs.
Removes the riddle engine, database, AI/Cloudflare, listeners, game actions,
remote calls, executor APIs and external loaders.
Designed as a Roblox LocalScript. Does not modify GitHub.
]]
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local GUI_NAME = "PHANTIX_Nebula_Luxe_GUI_ONLY"
local W, H, MIN_H = 360, 520, 56
local FONT_SCALE = 1.15
local GALAXY = "rbxassetid://90923178598005"
local TITLE_LOGO = "rbxassetid://135042165329357"

local T = {
    Bg = Color3.fromRGB(7,6,25), BgEnd = Color3.fromRGB(4,22,39),
    Mid = Color3.fromRGB(22,9,53), Panel = Color3.fromRGB(22,20,58),
    Card = Color3.fromRGB(34,29,82), Purple = Color3.fromRGB(168,85,247),
    PurpleLight = Color3.fromRGB(202,145,255), PurpleDim = Color3.fromRGB(112,65,210),
    Green = Color3.fromRGB(0,225,158), Cyan = Color3.fromRGB(42,211,255),
    Magenta = Color3.fromRGB(239,72,190), Text = Color3.fromRGB(249,247,255),
    Dim = Color3.fromRGB(180,190,220)
}
local function make(className, props, parent)
    local obj = Instance.new(className)
    for k,v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end
local function round(obj, radius)
    make("UICorner",{CornerRadius=UDim.new(0,radius or 8)},obj)
end
local function stroke(obj,color,thickness,transparency)
    return make("UIStroke",{Color=color,Thickness=thickness or 1,
        Transparency=transparency or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},obj)
end
local function text(parent,value,size,color,font)
    return make("TextLabel",{BackgroundTransparency=1,Text=value,
        TextSize=math.floor(size*FONT_SCALE+0.5),TextColor3=color or T.Text,
        Font=font or Enum.Font.GothamMedium,TextXAlignment=Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Center},parent)
end
local function onClick(button,fn) button.Activated:Connect(fn) end

local old = playerGui:FindFirstChild(GUI_NAME)
if old then old:Destroy() end

local gui = make("ScreenGui",{Name=GUI_NAME,ResetOnSpawn=false,
    IgnoreGuiInset=true,DisplayOrder=50,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},playerGui)
local root = make("Frame",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1)},gui)
local uiScale = make("UIScale",{Scale=1},root)
local function resize()
    local cam=workspace.CurrentCamera
    if not cam then return end
    local h=cam.ViewportSize.Y
    uiScale.Scale=UserInputService.TouchEnabled and math.clamp(h/1000,.62,.88)
        or math.clamp(h/800,.70,1.05)
end
resize()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(resize)
end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(resize)

local window=make("Frame",{Name="Window",Size=UDim2.fromOffset(W,H),
    Position=UDim2.new(1,-(W+24),0,60),BackgroundColor3=T.Bg,
    BorderSizePixel=0,Active=true,ClipsDescendants=true,ZIndex=2},root)
round(window,18)
local edge=stroke(window,T.Cyan,2,.04)
make("UIGradient",{Color=ColorSequence.new({
    ColorSequenceKeypoint.new(0,T.Cyan),ColorSequenceKeypoint.new(.34,T.PurpleLight),
    ColorSequenceKeypoint.new(.68,T.Magenta),ColorSequenceKeypoint.new(1,T.Green)})},edge)

local bg=make("Frame",{Name="BgGradient",Size=UDim2.fromScale(1,1),
    BackgroundColor3=T.Bg,BorderSizePixel=0,ZIndex=2},window)
round(bg,18)
make("UIGradient",{Rotation=135,Color=ColorSequence.new({
    ColorSequenceKeypoint.new(0,T.Mid),ColorSequenceKeypoint.new(.45,T.Bg),
    ColorSequenceKeypoint.new(1,T.BgEnd)})},bg)

local galaxy=make("ImageLabel",{Name="GalaxyImage",Size=UDim2.fromScale(1,1),
    BackgroundTransparency=1,Image=GALAXY,ImageTransparency=.10,
    ScaleType=Enum.ScaleType.Crop,ZIndex=3},window)
round(galaxy,18)

local function nebula(name,size,pos,color,alpha,rotation)
    local f=make("Frame",{Name=name,Size=size,Position=pos,BackgroundColor3=color,
        BackgroundTransparency=alpha,BorderSizePixel=0,ZIndex=4},window)
    round(f,200)
    make("UIGradient",{Rotation=rotation,Transparency=NumberSequence.new({
        NumberSequenceKeypoint.new(0,.55),NumberSequenceKeypoint.new(.5,.86),
        NumberSequenceKeypoint.new(1,1)})},f)
end
nebula("NebulaPurple",UDim2.new(.9,0,.7,0),UDim2.new(-.25,0,-.15,0),T.Purple,.82,90)
nebula("NebulaEmerald",UDim2.new(.8,0,.55,0),UDim2.new(.45,0,.6,0),T.Green,.88,90)
nebula("NebulaCyan",UDim2.new(.72,0,.48,0),UDim2.new(.42,0,-.08,0),T.Cyan,.86,35)
nebula("NebulaMagenta",UDim2.new(.7,0,.42,0),UDim2.new(-.16,0,.62,0),T.Magenta,.88,125)

local overlay=make("Frame",{Name="ReadabilityOverlay",Size=UDim2.fromScale(1,1),
    BackgroundColor3=T.Bg,BackgroundTransparency=.70,BorderSizePixel=0,ZIndex=5},window)
round(overlay,18)

local header=make("Frame",{Name="Header",Size=UDim2.new(1,0,0,MIN_H),
    BackgroundTransparency=1,Active=true,ZIndex=10},window)
local dot=make("Frame",{Size=UDim2.fromOffset(6,6),Position=UDim2.fromOffset(16,20),
    BackgroundColor3=T.Green,BorderSizePixel=0,ZIndex=11},header)
round(dot,3)

local fallback=text(header,"PHANTIX",16,T.Text,Enum.Font.FredokaOne)
fallback.Name="BrandText"
fallback.Position=UDim2.fromOffset(26,10)
fallback.Size=UDim2.new(1,-142,0,22)
fallback.ZIndex=11
make("UIGradient",{Color=ColorSequence.new({
    ColorSequenceKeypoint.new(0,Color3.fromRGB(245,255,250)),
    ColorSequenceKeypoint.new(.48,T.Green),ColorSequenceKeypoint.new(1,T.PurpleLight)})},fallback)
stroke(fallback,T.Cyan,.65,.28)

local subtitle=text(header,"Nebula Luxe  •  GUI Edition",9,T.Dim)
subtitle.Position=UDim2.fromOffset(26,32)
subtitle.Size=UDim2.new(1,-142,0,14)
subtitle.ZIndex=11
local logo=make("ImageLabel",{Name="BrandLogo",Position=UDim2.fromOffset(24,2),
    Size=UDim2.fromOffset(140,38),BackgroundTransparency=1,Image=TITLE_LOGO,
    ScaleType=Enum.ScaleType.Fit,ZIndex=13},header)
task.defer(function() if logo.IsLoaded then fallback.Visible=false end end)
logo:GetPropertyChangedSignal("IsLoaded"):Connect(function()
    if logo.IsLoaded then fallback.Visible=false end
end)

local function headerButton(caption,x)
    local b=make("TextButton",{Size=UDim2.fromOffset(32,32),
        Position=UDim2.new(1,x,0,12),BackgroundColor3=T.Card,
        BackgroundTransparency=.2,BorderSizePixel=0,AutoButtonColor=false,
        Text=caption,TextSize=16,TextColor3=T.Text,Font=Enum.Font.GothamBold,
        ZIndex=14},header)
    round(b,6); stroke(b,T.PurpleLight,1,.4)
    return b
end
local minBtn=headerButton("–",-78)
local closeBtn=headerButton("×",-42)
make("Frame",{Size=UDim2.new(1,-32,0,1),Position=UDim2.new(0,16,0,MIN_H-1),
    BackgroundColor3=T.PurpleLight,BackgroundTransparency=.55,
    BorderSizePixel=0,ZIndex=10},window)

local content=make("Frame",{Name="Content",Size=UDim2.new(1,0,1,-MIN_H),
    Position=UDim2.fromOffset(0,MIN_H),BackgroundTransparency=1,ZIndex=6},window)
local body=make("Frame",{Name="Body",Size=UDim2.new(1,-24,1,-16),
    Position=UDim2.fromOffset(12,8),BackgroundTransparency=1,ZIndex=6},content)
local tabBar=make("Frame",{Name="TabBar",Size=UDim2.new(1,0,0,32),
    BackgroundColor3=T.Panel,BackgroundTransparency=.2,BorderSizePixel=0,ZIndex=6},body)
round(tabBar,10); stroke(tabBar,T.Cyan,1.25,.22)

local names={"Dashboard","Settings","Console"}
local pages,buttons={},{}
for i,name in ipairs(names) do
    local b=make("TextButton",{Name=name.."Tab",Size=UDim2.new(1/3,-4,1,-4),
        Position=UDim2.new((i-1)/3,2,0,2),BackgroundColor3=T.Card,
        BackgroundTransparency=.35,BorderSizePixel=0,AutoButtonColor=false,
        Text=name,TextSize=11,TextColor3=T.Text,Font=Enum.Font.GothamBold,ZIndex=7},tabBar)
    round(b,7); buttons[name]=b
    local page=make("Frame",{Name=name,Size=UDim2.new(1,0,1,-42),
        Position=UDim2.fromOffset(0,42),BackgroundTransparency=1,
        Visible=i==1,ZIndex=6},body)
    pages[name]=page
    local card=make("Frame",{Name="PlaceholderCard",Size=UDim2.new(1,0,0,92),
        Position=UDim2.fromOffset(0,4),BackgroundColor3=T.Card,
        BackgroundTransparency=.22,BorderSizePixel=0,ZIndex=7},page)
    round(card,12); stroke(card,T.PurpleLight,1,.48)
    local heading=text(card,name=="Dashboard" and "PHANTIX  •  NEBULA LUXE"
        or name=="Settings" and "INTERFACE SETTINGS" or "CONSOLE",
        12,T.PurpleLight,Enum.Font.GothamBlack)
    heading.Position=UDim2.fromOffset(14,10)
    heading.Size=UDim2.new(1,-28,0,22); heading.ZIndex=8
    local desc=text(card,name=="Dashboard" and "GUI-only edition. Original features removed."
        or name=="Settings" and "Visual options can be added here later."
        or "No game events or background tasks are running.",9,T.Dim)
    desc.Position=UDim2.fromOffset(14,38)
    desc.Size=UDim2.new(1,-28,0,36); desc.TextWrapped=true; desc.ZIndex=8
end

local function selectTab(selected)
    for name,page in pairs(pages) do
        local active=name==selected
        page.Visible=active
        TweenService:Create(buttons[name],TweenInfo.new(.14),{
            BackgroundColor3=active and T.PurpleDim or T.Card,
            BackgroundTransparency=active and .08 or .35}):Play()
    end
end
for name,b in pairs(buttons) do
    b.Activated:Connect(function() selectTab(name) end)
end
selectTab("Dashboard")

-- Drag from header only; tapping the body will not move the window.
local dragging,dragStart,startPos=false,nil,nil
header.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1
        or input.UserInputType==Enum.UserInputType.Touch then
        dragging=true; dragStart=input.Position; startPos=window.Position
        input.Changed:Connect(function()
            if input.UserInputState==Enum.UserInputState.End then dragging=false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement
        or input.UserInputType==Enum.UserInputType.Touch) then
        local d=input.Position-dragStart
        window.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,
            startPos.Y.Scale,startPos.Y.Offset+d.Y)
    end
end)

local minimized=false
local oldSize=UDim2.fromOffset(W,H)
minBtn.Activated:Connect(function()
    minimized=not minimized
    if minimized then
        oldSize=window.Size; content.Visible=false; minBtn.Text="+"
        TweenService:Create(window,TweenInfo.new(.2,Enum.EasingStyle.Quint),
            {Size=UDim2.fromOffset(W,MIN_H)}):Play()
    else
        content.Visible=true; minBtn.Text="–"
        TweenService:Create(window,TweenInfo.new(.2,Enum.EasingStyle.Quint),
            {Size=oldSize}):Play()
    end
end)
closeBtn.Activated:Connect(function() gui:Destroy() end)

-- Opening animation
local finalPosition=window.Position
window.Position=finalPosition+UDim2.fromOffset(0,12)
window.BackgroundTransparency=.25
TweenService:Create(window,TweenInfo.new(.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
    {Position=finalPosition,BackgroundTransparency=0}):Play()
