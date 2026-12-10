local P,L,R,T,S=game:GetService("Players"),game:GetService("Lighting"),game:GetService("RunService"),game:GetService("TweenService"),game:GetService("Stats");
local LP=P.LocalPlayer;
local G=LP:WaitForChild("PlayerGui");
if G:FindFirstChild("SPDA") then G.SPDA:Destroy(); end;
local SG=Instance.new("ScreenGui",G);
SG.Name,SG.ResetOnSpawn="SPDA",false;
local function img(id) return "rbxassetid://"..tostring(id); end;
local function mk(c,p,pr) local o=Instance.new(c,p); for k,v in pairs(pr) do o[k]=v; end; return o; end;
local OB=mk("ImageButton",SG,{Size=UDim2.new(0,52,0,52),Position=UDim2.new(0.04,0,0.2,0),BackgroundColor3=Color3.fromRGB(20,22,18),BackgroundTransparency=0.3,Image=img(128654993444444),Active=true,Draggable=true});
mk("UICorner",OB,{CornerRadius=UDim.new(0,8)});
mk("UIStroke",OB,{Color=Color3.fromRGB(160,120,40)});
local Main=mk("ImageLabel",SG,{Size=UDim2.new(0,500,0,0),Position=UDim2.new(0.5,-250,0.40,-160),BackgroundTransparency=1,Image=img(136320315149226),ClipsDescendants=true,Visible=false});
local CBtn=mk("TextButton",Main,{Size=UDim2.new(0.06,0,0.14,0),Position=UDim2.new(0.87,0,0.24,0),BackgroundTransparency=1,Text=""});
local Scr=mk("Frame",Main,{Size=UDim2.new(0.715,0,0.77,0),Position=UDim2.new(0.115,0,0.115,0),BackgroundColor3=Color3.fromRGB(14,16,13),BorderSizePixel=0,ClipsDescendants=true});
mk("ImageLabel",Scr,{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Image=img(130420525018922),ScaleType=Enum.ScaleType.Crop});
mk("Frame",Scr,{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(10,12,9),BackgroundTransparency=0.35,BorderSizePixel=0});
local Area=mk("Frame",Scr,{Size=UDim2.new(1,-8,1,-30),Position=UDim2.new(0,4,0,4),BackgroundTransparency=1});
local Pages,Names={},{"Журнал","Контакты","Данные","Справка"};
for _,n in ipairs(Names) do
	local f=mk("Frame",Area,{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(16,18,15),BackgroundTransparency=0.25,Visible=(n=="Журнал")});
	mk("UIStroke",f,{Color=Color3.fromRGB(70,75,65)});
	Pages[n]=f;
end;
mk("TextLabel",Pages["Журнал"],{Size=UDim2.new(1,-12,0,20),Position=UDim2.new(0,6,0,4),BackgroundTransparency=1,TextColor3=Color3.fromRGB(235,165,45),Font=Enum.Font.Code,TextSize=13,Text="ЖУРНАЛ // ЧП НА КОРДОНЕ",TextXAlignment=Enum.TextXAlignment.Left});
mk("TextLabel",Pages["Журнал"],{Size=UDim2.new(1,-12,1,-28),Position=UDim2.new(0,6,0,26),BackgroundTransparency=1,TextColor3=Color3.fromRGB(215,220,205),Font=Enum.Font.Code,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Text="Один сталкер отказался включать буст FPS и пошёл в замес на ультрах.\n\nИтог: процессор нагрелся сильнее «Жарки», телефон взорвался в руках — по лицу еле опознали. Зайди в «Данные» и включи картофель."});
local Stalkers={
	{"Твой папа","107119146145520","Мастер | Ебаные мутанты\nПодозрительно похож на свинью, хрюкает в чат."},
	{"Толян Дурной","117148826132273","Новичок | Одиночка\nКидал болты в электру руками. Светится в темноте."},
	{"Вова Вист","100428088229179","Опытный | Бандиты\nЖалуется, что куртка стала как серый пластилин."},
	{"Серёга Штырь","91922575702123","Ветеран | Долг\nУверен, что лаги — это происки контролёров."},
	{"Лёха Косой","122823259986243","Новичок | Одиночка\nКупил обрез, а патроны взял от ПМ. Думает."},
	{"Димон Батон","123593777663908","Опытный | Свобода\nНе включил картофель. Ходит с бинтами на лице."}
};
local LF=mk("ScrollingFrame",Pages["Контакты"],{Size=UDim2.new(0.45,0,1,-8),Position=UDim2.new(0,4,0,4),BackgroundColor3=Color3.fromRGB(14,16,13),BackgroundTransparency=0.2,ScrollBarThickness=3,CanvasSize=UDim2.new(0,0,0,#Stalkers*31)});
local Card=mk("Frame",Pages["Контакты"],{Size=UDim2.new(0.52,0,1,-8),Position=UDim2.new(0.47,0,0,4),BackgroundColor3=Color3.fromRGB(14,16,13),BackgroundTransparency=0.2});
local Av=mk("ImageLabel",Card,{Size=UDim2.new(0,60,0,60),Position=UDim2.new(0,6,0,6),BackgroundColor3=Color3.fromRGB(25,28,22),ScaleType=Enum.ScaleType.Crop});
mk("UIStroke",Av,{Color=Color3.fromRGB(90,95,80)});
local Bio=mk("TextLabel",Card,{Size=UDim2.new(1,-12,1,-72),Position=UDim2.new(0,6,0,68),BackgroundTransparency=1,TextColor3=Color3.fromRGB(215,220,205),Font=Enum.Font.Code,TextSize=11,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top});
local function Show(s) Av.Image,Bio.Text=img(s[2]),s[1].."\n"..s[3]; end;
for i,s in ipairs(Stalkers) do
	if i==1 then Show(s); end;
	local b=mk("TextButton",LF,{Size=UDim2.new(1,-6,0,27),Position=UDim2.new(0,3,0,(i-1)*30+2),BackgroundColor3=Color3.fromRGB(25,28,22),TextColor3=Color3.fromRGB(230,175,50),Font=Enum.Font.Code,TextSize=12,Text=" > "..s[1],TextXAlignment=Enum.TextXAlignment.Left});
	b.MouseButton1Click:Connect(function() Show(s); end);
end;
local DStat=mk("TextLabel",Pages["Данные"],{Size=UDim2.new(1,-12,0,20),Position=UDim2.new(0,6,0,4),BackgroundTransparency=1,TextColor3=Color3.fromRGB(130,240,110),Font=Enum.Font.Code,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left});
local function AddBtn(txt,y,fn)
	local b=mk("TextButton",Pages["Данные"],{Size=UDim2.new(1,-12,0,32),Position=UDim2.new(0,6,0,y),BackgroundColor3=Color3.fromRGB(24,27,22),TextColor3=Color3.fromRGB(220,220,205),Font=Enum.Font.Code,TextSize=11,Text=" [ВЫКЛ] "..txt,TextXAlignment=Enum.TextXAlignment.Left});
	mk("UIStroke",b,{Color=Color3.fromRGB(65,70,60)});
	local on=false;
	b.MouseButton1Click:Connect(function()
		on=not on;
		b.Text,b.TextColor3=(on and " [ВКЛ]  " or " [ВЫКЛ] ")..txt,on and Color3.fromRGB(120,255,110) or Color3.fromRGB(220,220,205);
		fn(on);
	end);
end;
local pDone=false;
AddBtn("Картофельная графика (серые формы без цветов)",26,function(on)
	if not on or pDone then return; end;
	pDone=true;
	local g=Color3.fromRGB(135,138,135);
	local function pot(o)
		if o:IsA("BasePart") then o.Material,o.Color,o.CastShadow,o.Reflectance=Enum.Material.SmoothPlastic,g,false,0;
		elseif o:IsA("MeshPart") then o.TextureID,o.Material,o.Color,o.CastShadow="",Enum.Material.SmoothPlastic,g,false;
		elseif o:IsA("SpecialMesh") then o.TextureId="";
		elseif o:IsA("Decal") or o:IsA("Texture") then o.Transparency=1;
		elseif o:IsA("Shirt") or o:IsA("Pants") or o:IsA("ShirtGraphic") then o:Destroy();
		elseif o:IsA("BodyColors") then o.HeadColor3,o.TorsoColor3,o.LeftArmColor3,o.RightArmColor3,o.LeftLegColor3,o.RightLegColor3=g,g,g,g,g,g;
		elseif o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") then o.Enabled=false; end;
	end;
	for _,v in ipairs(workspace:GetDescendants()) do pot(v); end;
	workspace.DescendantAdded:Connect(function(v) task.wait(); pot(v); end);
end);
AddBtn("Отключить тени, туман и блики Зоны",64,function(on)
	L.GlobalShadows=not on;
	if on then L.FogEnd=9e9; for _,e in ipairs(L:GetChildren()) do if e:IsA("PostEffect") then e.Enabled=false; end; end; end;
end);
AddBtn("Упростить воду и убрать лишние эффекты",102,function(on)
	local t=workspace:FindFirstChildOfClass("Terrain");
	if t then t.WaterWaveSize,t.WaterReflectance=on and 0 or 0.15,on and 0 or 1; end;
end);
mk("TextLabel",Pages["Справка"],{Size=UDim2.new(1,-12,1,-12),Position=UDim2.new(0,6,0,6),BackgroundTransparency=1,TextColor3=Color3.fromRGB(215,220,200),Font=Enum.Font.Code,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Text="СПРАВКА КПК:\n\n1. Картофельный режим смывает цвета в серый пластик, оставляя формы.\n2. Радиация процессора: 3.6 рентген.\n3. Красная кнопка справа сворачивает КПК."});
local Bot=mk("Frame",Scr,{Size=UDim2.new(1,-8,0,22),Position=UDim2.new(0,4,1,-24),BackgroundColor3=Color3.fromRGB(18,20,16)});
mk("UIStroke",Bot,{Color=Color3.fromRGB(80,85,70)});
local Tabs={};
for i,n in ipairs(Names) do
	local tb=mk("TextButton",Bot,{Size=UDim2.new(0,60,1,0),Position=UDim2.new(0,(i-1)*61+2,0,0),BackgroundTransparency=1,Text=n,Font=Enum.Font.Code,TextSize=11,TextColor3=(n=="Журнал") and Color3.fromRGB(240,180,50) or Color3.fromRGB(150,155,140)});
	tb.MouseButton1Click:Connect(function()
		for k,p in pairs(Pages) do p.Visible=(k==n); end;
		for k,b in pairs(Tabs) do b.TextColor3=(k==n) and Color3.fromRGB(240,180,50) or Color3.fromRGB(150,155,140); end;
	end);
	Tabs[n]=tb;
end;
local Clk=mk("TextLabel",Bot,{Size=UDim2.new(0,92,1,0),Position=UDim2.new(1,-95,0,0),BackgroundTransparency=1,TextColor3=Color3.fromRGB(200,205,190),Font=Enum.Font.Code,TextSize=10,TextXAlignment=Enum.TextXAlignment.Right});
local fr,lt=0,tick();
R.RenderStepped:Connect(function()
	fr=fr+1;
	if tick()-lt>=0.5 then
		local fps=math.floor(fr/(tick()-lt));
		fr,lt,Clk.Text=0,tick(),os.date("%H:%M %d/%m/%Y");
		DStat.Text=string.format("FPS: %d | Пинг: %d мс | %s",fps,math.floor(S.Network.ServerStatsItem["Data Ping"]:GetValue()),LP.Name);
	end;
end);
local open,anim=false,TweenInfo.new(0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out);
local function SetPDA(st)
	open=st;
	if open then
		Main.Visible=true;
		T:Create(Main,anim,{Size=UDim2.new(0,500,0,320)}):Play();
	else
		T:Create(Main,anim,{Size=UDim2.new(0,500,0,0)}):Play();
		task.delay(0.25,function() if not open then Main.Visible=false; end; end);
	end;
end;
OB.MouseButton1Click:Connect(function() SetPDA(not open); end);
CBtn.MouseButton1Click:Connect(function() SetPDA(false); end);
print("SPDA запущен!");
