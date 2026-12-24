-- LocalScript: local ui = require(path.to.skin).BuildGui(playerGui)
-- ui:addControl("Farm", {type="section", label="Harvest"})
-- ui:addControl("Farm", {type="toggle", label="Auto collect", onChange=print})
-- Range values are {low, high}. Keybinds store KeyCode names, not gameplay actions.
local Panel = {}
local Input = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Run = game:GetService("RunService")
local rgb, px, dim = Color3.fromRGB, UDim2.fromOffset, UDim2.new
local regular, bold = Enum.Font.Gotham, Enum.Font.GothamBold
local W, H, SIDE, TOP = 936, 620, 192, 88
local BW, BH = W-SIDE, H-TOP-38
local names = {"Ember", "Blood", "Ash"}
local palettes = {
	Ember = {rgb(255,143,69), rgb(24,22,23), rgb(35,31,31)},
	Blood = {rgb(255,77,101), rgb(24,19,23), rgb(36,27,32)},
	Ash = {rgb(228,180,142), rgb(22,23,26), rgb(34,35,39)},
}
local pages = {
	{"Farm","Choose what to gather and how to collect it."},
	{"Combat","Configure targeting and combat behavior."},
	{"Player","Adjust movement and character preferences."},
	{"Build","Manage construction and placement tools."},
	{"Traits","Review traits and selection preferences."},
	{"Gear","Configure equipment and loadouts."},
	{"Teleport","Choose destinations and travel preferences."},
	{"ESP","Customize highlights and visibility."},
}
-- Each stroke is a polyline on a 20-unit grid.
local paths = {
	Farm={{4,18,16,18},{10,18,10,10,8,6,5,5,2,5,3,9,6,11,10,11},{10,13,11,7,14,4,18,3,18,7,15,11,10,13}},
	Combat={{10,3,13,3.7,16.3,7,17,10,16.3,13,13,16.3,10,17,7,16.3,3.7,13,3,10,3.7,7,7,3.7,10,3},{10,1,10,6},{10,14,10,19},{1,10,6,10},{14,10,19,10}},
	Player={{10,2,12,2.6,13.5,4.5,13.5,7,12,9,10,9.5,8,9,6.5,7,6.5,4.5,8,2.6,10,2},{3,18,3.5,15,6,12.5,10,12,14,12.5,16.5,15,17,18}},
	Build={{2,6,10,1.5,18,6,18,14,10,18.5,2,14,2,6,10,10.5,18,6},{10,10.5,10,18.5},{6,4,14,8}},
	Traits={{8,4,10,9,15,11,10,13,8,18,6,13,1,11,6,9,8,4},{15,1,15,7},{12,4,18,4}},
	Gear={{3,3,7,2,10,5,13,2,17,3,18,8,15,9,15,18,5,18,5,9,2,8,3,3},{7,2,7,6,10,9,13,6,13,2}},
	Teleport={{2,9,18,2,11,18,9,11,2,9},{9,11,18,2}},
	ESP={{1,10,4,6,7,4.5,10,4,13,4.5,16,6,19,10,16,14,13,15.5,10,16,7,15.5,4,14,1,10},
		{10,7,12,8,13,10,12,12,10,13,8,12,7,10,8,8,10,7}},
	search={{8,2,12,3,14,7,13,11,10,14,6,14,2,10,2,6,5,3,8,2},{12,12,18,18}},
	style={{2,5,6,5},{10,5,18,5},{8,3,8,7},{2,14,12,14},{16,14,18,14},{14,12,14,16}},
	close={{4,4,16,16},{4,16,16,4}}, minus={{4,10,16,10}},
	plus={{4,10,16,10},{10,4,10,16}}, down={{4,7,10,13,16,7}},
	check={{3,10,8,15,17,5}}, log={{2,5,7,10,2,15},{10,15,18,15}},
	keys={{1,4,19,4,19,16,1,16,1,4},{5,8,6,8},{10,8,11,8},{15,8,16,8},{6,12,14,12}},
	crest={{10,0,18,9,10,20,2,9,10,0},{0,4,10,15,20,4},{10,5,10,10}},
}
local function make(kind,parent,props)
	local o = Instance.new(kind)
	for k,v in pairs(props) do o[k]=v end
	o.Parent=parent
	return o
end
local function tween(o,props,t)
	local a=TweenService:Create(o,TweenInfo.new(t or .17,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),props)
	a:Play()
	return a
end
local function round(o,r)
	return make("UICorner",o,{CornerRadius=UDim.new(0,r)})
end
local function frame(parent,x,y,w,h,r,kind)
	local o=make(kind or "Frame",parent,{Position=px(x,y),Size=px(w,h),BackgroundTransparency=1,BorderSizePixel=0})
	if r then round(o,r) end
	return o
end
local function fire(fn,...)
	if type(fn)~="function" then return end
	local ok,err=pcall(fn,...)
	if not ok then warn("[Cinder] "..tostring(err)) end
end
local function pointer(i)
	return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch
end
-- Absolute bounds already include UIScale. Intersect with the scrolling viewport too.
local function inside(o,p,view)
	local a,b=o.AbsolutePosition,o.AbsoluteSize
	return (not view or inside(view,p)) and p.X>=a.X and p.Y>=a.Y and p.X<a.X+b.X and p.Y<a.Y+b.Y
end
local function numeric(v,fallback)
	local n=tonumber(v)
	if n and n==n and math.abs(n)<math.huge then return n end
	return fallback
end

function Panel.BuildGui(parent)
	local api,all,order,connections,logs={},{},{},{},{}
	local current,opened,capture,drag,drawerMode
	local minimized,dead=false,false
	local theme="Ember"
	local drawerSwatches
	local colors={}
	local bindings=setmetatable({},{__mode="k"})
	local function palette()
		local p=palettes[theme]
		local a,b,c=p[1],p[2],p[3]
		colors={accent=a,base=b,card=c,side=b:Lerp(Color3.new(),.22),field=b:Lerp(Color3.new(),.35),
			line=c:Lerp(rgb(210,212,223),.13),muted=rgb(167,165,172),text=rgb(244,241,238),
			tint=c:Lerp(a,.14),hover=c:Lerp(a,.08),off=c:Lerp(rgb(200,200,210),.23),ink=rgb(24,19,19)}
	end
	palette()
	local function paint(o,key,prop,animate)
		prop=prop or "BackgroundColor3"
		bindings[o]=bindings[o] or {}
		bindings[o][prop]=key
		if animate then tween(o,{[prop]=colors[key]}) else o[prop]=colors[key] end
	end
	local function box(p,x,y,w,h,r,key)
		local o=frame(p,x,y,w,h,r)
		o.BackgroundTransparency=0
		paint(o,key)
		return o
	end
	local function border(o,key)
		local s=make("UIStroke",o,{Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
		paint(s,key or "line","Color")
		return s
	end
	local function label(p,x,y,w,h,str,size,key,font,align)
		local o=frame(p,x,y,w,h,nil,"TextLabel")
		o.Text=tostring(str or "")
		o.TextSize=size or 13
		o.Font=font or regular
		o.TextTruncate=Enum.TextTruncate.AtEnd
		o.TextXAlignment=align or Enum.TextXAlignment.Left
		paint(o,key or "text","TextColor3")
		return o
	end
	local center,right=Enum.TextXAlignment.Center,Enum.TextXAlignment.Right
	local function icon(p,id,x,y,size,key)
		local g=frame(p,x,y,size,size)
		for _,path in ipairs(paths[id] or paths.Traits) do
			for i=1,#path-2,2 do
				local a,b,c,d=path[i],path[i+1],path[i+2],path[i+3]
				local line=box(g,0,0,math.sqrt((c-a)^2+(d-b)^2)*size/20+1.4,math.max(1.6,size*.09),2,key)
				line.AnchorPoint=Vector2.new(.5,.5)
				line.Position=px((a+c)*size/40,(b+d)*size/40)
				line.Rotation=math.deg(math.atan2(d-b,c-a))
			end
		end
		return g
	end
	local function hit(p,x,y,w,h,fn)
		local b=frame(p,x,y,w,h,7,"TextButton")
		b.Text=""
		b.AutoButtonColor=false
		b.ZIndex=5
		paint(b,"accent")
		local function fade(t) tween(b,{BackgroundTransparency=t},.12) end
		b.MouseEnter:Connect(function() fade(.93) end)
		b.MouseLeave:Connect(function() fade(1) end)
		b.InputBegan:Connect(function(i) if pointer(i) then fade(.82) end end)
		b.InputEnded:Connect(function(i) if pointer(i) then fade(1) end end)
		if fn then b.Activated:Connect(fn) end
		return b
	end
	local function listen(signal,fn)
		table.insert(connections,signal:Connect(fn))
	end
	local gui=make("ScreenGui",parent,{Name="CinderPanel",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=15})
	local root=frame(gui,0,0,0,0)
	root.Size=dim(1,0,1,0)
	-- Only the content scales. The anchor and drag deltas stay in screen pixels.
	local anchor=frame(root,0,0,0,0)
	anchor.Position=dim(.5,0,.5,0)
	local win=box(anchor,0,0,W,H,16,"base")
	win.AnchorPoint=Vector2.new(.5,.5)
	win.ClipsDescendants=true
	border(win)
	local scale=make("UIScale",win,{Scale=1})
	local side=box(win,0,0,SIDE,H,0,"side")
	box(side,SIDE-1,0,1,H,0,"line")
	icon(side,"crest",20,24,35,"accent")
	label(side,66,23,122,36,"CINDER",20,"text",bold)
	box(side,18,81,156,1,0,"line")
	box(side,18,464,156,1,0,"line")
	local header=frame(win,SIDE,0,BW,TOP)
	local title=label(header,24,11,330,36,"",27,"text",bold)
	local subtitle=label(header,25,48,334,22,"",13,"muted")
	local searchBox=box(header,366,25,218,36,10,"field")
	local focusLine=border(searchBox)
	icon(searchBox,"search",11,10,16,"muted")
	local search=frame(searchBox,36,0,172,36,nil,"TextBox")
	search.Text=""
	search.PlaceholderText="Search settings"
	search.ClearTextOnFocus=false
	search.Font=regular
	search.TextSize=13
	search.TextXAlignment=Enum.TextXAlignment.Left
	paint(search,"text","TextColor3")
	paint(search,"muted","PlaceholderColor3")
	search.Focused:Connect(function() paint(focusLine,"accent","Color",true) end)
	search.FocusLost:Connect(function() paint(focusLine,"line","Color",true) end)
	box(header,0,TOP-1,BW,1,0,"line")
	local footer=box(win,SIDE,H-38,BW,38,0,"side")
	box(footer,0,0,BW,1,0,"line")
	box(footer,24,16,7,7,4,"accent")
	local status=label(footer,40,0,230,38,"Ready",12,"text",bold)
	local stats=label(footer,272,0,BW-296,38,"",12,"muted",regular,right)
	local function scroll(p,x,y,w,h)
		local s=frame(p,x,y,w,h,nil,"ScrollingFrame")
		s.CanvasSize=px(0,0)
		s.AutomaticCanvasSize=Enum.AutomaticSize.Y
		s.ScrollingDirection=Enum.ScrollingDirection.Y
		s.ScrollBarThickness=3
		paint(s,"off","ScrollBarImageColor3")
		make("UIListLayout",s,{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8)})
		return s
	end
	local nav=scroll(side,14,94,168,358)
	nav.UIListLayout.Padding=UDim.new(0,5) -- Eight 40px tabs plus seven gaps.
	local body=frame(win,SIDE,TOP,BW,BH)
	body.ClipsDescendants=true
	local veil=box(body,0,0,BW,BH,0,"base")
	veil.ZIndex=8
	veil.BackgroundTransparency=1
	local shade=frame(body,0,0,BW,BH,nil,"TextButton")
	shade.Text=""
	shade.AutoButtonColor=false
	shade.BackgroundColor3=rgb(0,0,0)
	shade.BackgroundTransparency=.48
	shade.ZIndex=10
	shade.Visible=false
	local drawer=box(body,BW,0,364,BH,0,"side")
	drawer.Active=true
	drawer.ZIndex=11
	drawer.Visible=false
	border(drawer)
	local drawerTitle=label(drawer,20,12,270,36,"",18,"text",bold)
	local list=scroll(drawer,16,62,340,BH-76)
	local refreshDrawer,showDrawer,reflow,closeDrop,cancelCapture,setTheme
	local function dismiss()
		closeDrop()
		cancelCapture()
		showDrawer(nil)
	end
	local function tool(p,id,x,y,fn)
		local g=frame(p,x,y,32,32)
		local glyph=icon(g,id,7,7,18,"muted")
		hit(g,0,0,32,32,fn)
		return glyph
	end
	tool(drawer,"close",314,14,function() showDrawer(nil) end)
	shade.Activated:Connect(function() showDrawer(nil) end)
	for index,item in ipairs({{"keys","Keybinds"},{"log","Activity log"}}) do
		local y=476+(index-1)*41
		icon(side,item[1],26,y+10,17,"muted")
		label(side,56,y,112,37,item[2],13,"muted",bold)
		hit(side,14,y,164,37,function() showDrawer(item[2]) end)
	end
	box(side,18,564,156,1,0,"line")
	local themeName=label(side,48,571,98,40,theme,14,"text",bold)
	box(side,26,587,9,9,5,"accent")
	icon(side,"style",148,583,16,"muted")
	hit(side,14,571,164,40,function() showDrawer("Appearance") end)

	local function swatches(p,x,y)
		local rings={}
		for i,name in ipairs(names) do
			local chip=box(p,x+(i-1)*80,y,74,32,9,"card")
			rings[name]=border(chip)
			local dot=frame(chip,9,12,8,8,5)
			dot.BackgroundColor3=palettes[name][1]
			dot.BackgroundTransparency=0
			label(chip,22,0,51,32,name,12,"text",bold)
			hit(chip,0,0,74,32,function() setTheme(name) end)
		end
		return function()
			for name,s in pairs(rings) do paint(s,name==theme and "accent" or "line","Color",true) end
		end
	end
	refreshDrawer=function()
		if not drawerMode then return end
		for _,child in ipairs(list:GetChildren()) do
			if child:IsA("GuiObject") then child:Destroy() end
		end
		local count=0
		local function entry(text,value)
			count=count+1
			local card=box(list,0,0,330,42,9,"card")
			card.LayoutOrder=count
			local line=label(card,12,0,value and 196 or 306,42,text,12,"text")
			if value then
				label(card,210,0,108,42,value,12,"accent",bold,right)
			else
				line.TextWrapped=true
				line.TextTruncate=Enum.TextTruncate.None
				line.AutomaticSize=Enum.AutomaticSize.Y
				card.AutomaticSize=Enum.AutomaticSize.Y
			end
		end
		if drawerMode=="Appearance" then
			local card=box(list,0,0,330,88,10,"card")
			label(card,16,8,290,24,"COLOR THEME",11,"muted",bold)
			drawerSwatches=swatches(card,16,40)
			drawerSwatches()
		elseif drawerMode=="Activity log" then
			for i=#logs,1,-1 do entry(logs[i]) end
			if count==0 then entry("No activity yet.") end
		else
			for _,page in ipairs(order) do
				for _,row in ipairs(page.rows) do
					if row.kind=="keybind" then entry(page.name.."  /  "..row.name,row.value) end
				end
			end
			if count==0 then entry("No keybinds configured.") end
		end
	end
	showDrawer=function(mode)
		if mode then
			closeDrop()
			cancelCapture()
		end
		drawerMode=mode
		shade.Visible=mode~=nil
		drawer.Visible=mode~=nil
		if mode then
			drawerTitle.Text=mode
			list.CanvasPosition=Vector2.zero
			refreshDrawer()
			drawer.Position=px(BW,0)
			tween(drawer,{Position=px(BW-364,0)},.22)
		end
	end
	setTheme=function(name,initializing)
		if not palettes[name] or theme==name then return end
		theme=name
		themeName.Text=name
		palette()
		for o,props in pairs(bindings) do
			if o.Parent then
				local target={}
				for prop,key in pairs(props) do target[prop]=colors[key] end
				tween(o,target,.2)
			else bindings[o]=nil end
		end
		local callbacks={}
		for _,page in ipairs(order) do
			for _,row in ipairs(page.rows) do
				if row.kind=="theme" then
					row.value=name
					row.render()
					if row~=initializing and type(row.spec.onChange)=="function" then
						table.insert(callbacks,row.spec.onChange)
					end
				end
			end
		end
		if drawerMode=="Appearance" then drawerSwatches() end
		for _,fn in ipairs(callbacks) do fire(fn,name) end
	end
	local CW=BW-52
	local function resize(row,height,animate)
		if row.height==height then return end
		row.height=height
		local goal=px(CW,height)
		if row.motion then row.motion:Cancel() end
		if animate then row.motion=tween(row.node,{Size=goal},.19)
		else row.node.Size=goal end
	end
	reflow=function(page,animate)
		local query=string.lower(search.Text)
		local found=0
		for _,r in ipairs(page.rows) do
			if r.kind=="section" then
				r.content=0
				r.matches=0
			else
				local matched=query=="" or string.find(string.lower(r.name),query,1,true)~=nil
				r.node.Visible=matched
				if matched then found=found+1 end
				if r.group then
					local g=r.group
					if matched then
						g.matches=g.matches+1
						g.content=g.content+r.height+8
					end
				end
			end
		end
		for _,g in ipairs(page.rows) do
			if g.kind=="section" then
				g.node.Visible=query=="" or g.matches>0
				local expanded=query~="" or not g.collapsed
				resize(g,34+(expanded and g.content or 0),animate)
				tween(g.arrow,{Rotation=expanded and 0 or -90})
			end
		end
		page.empty.Visible=found==0 and (query~="" or #page.rows==0)
		page.empty.Text=query=="" and "No settings configured yet" or "No matching settings"
	end
	closeDrop=function()
		if opened then
			local r=opened
			opened=nil
			resize(r,64,true)
			tween(r.arrow,{Rotation=0})
			reflow(r.page,true)
		end
	end
	cancelCapture=function()
		if capture then
			local r=capture
			capture=nil
			r.render()
		end
	end
	local function setPage(id)
		local page=all[id]
		if not page then return false end
		dismiss()
		if current and current~=page then
			if current.slide then current.slide:Cancel() end
			page.view.Position=px(36,10)
			page.slide=tween(page.view,{Position=px(24,10)},.2)
			veil.BackgroundTransparency=.42
			tween(veil,{BackgroundTransparency=1},.18)
		end
		current=page
		title.Text=page.name
		subtitle.Text=page.subtitle
		for _,p in ipairs(order) do
			local active=p==page
			p.view.Visible=active
			p.bar.Visible=active
			tween(p.tab,{BackgroundTransparency=active and 0 or 1})
			paint(p.caption,active and "text" or "muted","TextColor3",true)
			for _,stroke in ipairs(p.glyph:GetChildren()) do paint(stroke,active and "accent" or "muted",nil,true) end
		end
		reflow(page,false)
		return true
	end
	local function addPage(id,spec)
		spec=spec or {}
		local p=all[id]
		if not p then
			p={rows={},name=tostring(id),subtitle="Customize your preferences."}
			all[id]=p
			table.insert(order,p)
			p.tab=box(nav,0,0,162,40,9,"tint")
			p.tab.LayoutOrder=#order
			p.tab.BackgroundTransparency=1
			p.bar=box(p.tab,0,10,3,20,2,"accent")
			p.bar.Visible=false
			p.caption=label(p.tab,45,0,112,40,"",14,"muted",bold)
			hit(p.tab,0,0,162,40,function() setPage(id) end)
			p.view=scroll(body,24,10,BW-34,BH-20)
			p.view.Visible=false
			p.empty=label(p.view,0,0,CW,100,"No settings configured yet",14,"muted",regular,center)
		end
		p.name=spec.label or p.name
		p.subtitle=spec.description or spec.subtitle or p.subtitle
		p.caption.Text=p.name
		if p.glyph then p.glyph:Destroy() end
		p.icon=spec.icon or p.icon or id
		p.glyph=icon(p.tab,p.icon,12,10,20,"muted")
		if not current or current==p then setPage(id) end
	end
	search:GetPropertyChangedSignal("Text"):Connect(function()
		closeDrop()
		cancelCapture()
		if current then
			current.view.CanvasPosition=Vector2.zero
			reflow(current,false)
		end
	end)
	local function pill(p,x,y,w,text)
		local base=box(p,x,y,w,32,10,"field")
		border(base)
		return base,label(base,8,0,w-16,32,text,13,"accent",bold,center)
	end
	local function action(node,w,spec)
		local x=CW-18-w
		local outer=box(node,x-8,5,w+16,54,16,"accent")
		local inner=box(node,x-4,9,w+8,46,13,"accent")
		outer.BackgroundTransparency=1
		inner.BackgroundTransparency=.93
		local face=frame(node,x,13,w,38,10)
		face.BackgroundTransparency=0
		face.BackgroundColor3=rgb(255,255,255)
		make("UIGradient",face,{Rotation=65,Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,rgb(255,199,120)),
			ColorSequenceKeypoint.new(.48,rgb(255,153,70)),
			ColorSequenceKeypoint.new(1,rgb(242,99,38))})})
		make("UIStroke",face,{Thickness=1,Color=rgb(255,218,158),Transparency=.55})
		local caption=label(face,10,0,w-20,38,"",14,"ink",bold,center)
		-- Keep the input surface stationary while the face depresses.
		local pad=frame(node,x-4,10,w+8,44,nil,"TextButton")
		pad.Text=""
		pad.AutoButtonColor=false
		local over,down=false,false
		local function update()
			tween(outer,{BackgroundTransparency=over and .91 or 1},.16)
			tween(inner,{BackgroundTransparency=down and .88 or over and .76 or .93},.14)
			tween(face,{Position=px(x,down and 15 or over and 12 or 13),
				BackgroundColor3=down and rgb(224,212,201) or rgb(255,255,255)},down and .07 or .14)
		end
		pad.MouseEnter:Connect(function() over=true update() end)
		pad.MouseLeave:Connect(function() over,down=false,false update() end)
		pad.InputBegan:Connect(function(i) if pointer(i) then down=true update() end end)
		pad.InputEnded:Connect(function(i) if pointer(i) then down=false update() end end)
		pad.Activated:Connect(function() fire(spec.onClick) end)
		return caption
	end
	local function startDrag(i,move,row)
		if drag or not pointer(i) then return end
		drag={input=i,move=move,row=row}
		if row then row.page.view.ScrollingEnabled=false end
		move(i.Position)
	end
	local function stopDrag()
		if drag and drag.row then drag.row.page.view.ScrollingEnabled=true end
		drag=nil
	end
	local function slider(r,range)
		local spec,node=r.spec,r.node
		local lo,hi=numeric(spec.min,0),numeric(spec.max,100)
		if hi<lo then lo,hi=hi,lo end
		local step=numeric(spec.step,range and .1 or 1)
		if step<=0 then step=1 end
		local digits=range and 1 or 0
		for _,n in ipairs({lo,hi,step}) do
			while digits<8 and math.abs(n*10^digits-math.round(n*10^digits))>1e-6 do digits=digits+1 end
		end
		local function fmt(v) return string.format("%."..digits.."f",v) end
		local function snap(v,default)
			local n=math.clamp(numeric(v,default),lo,hi)
			if n==hi then return hi end
			return math.clamp(lo+math.round((n-lo)/step)*step,lo,hi)
		end
		local function pos(n) return hi==lo and 0 or (n-lo)/(hi-lo) end
		local width=212
		local track=box(node,CW-width-24,43,width,5,3,"off")
		local fill=box(track,0,0,0,5,3,"accent")
		local read=label(node,CW-262,6,244,26,"",13,"accent",bold,right)
		local function knob()
			local n=box(track,0,0,14,14,7,"text")
			n.AnchorPoint=Vector2.new(.5,.5)
			border(n,"accent")
			return n
		end
		local first,last=knob(),range and knob()
		r.normalize=function(v)
			if not range then return snap(v,lo) end
			local a=type(v)=="table" and v or {}
			local l=snap(a[1] or a.minValue or a.min or a.low or spec.minValue,lo)
			local h=snap(a[2] or a.maxValue or a.max or a.high or spec.maxValue,hi)
			return {math.min(l,h),math.max(l,h)}
		end
		r.render=function()
			local v=r.value
			local a,b=range and pos(v[1]) or 0,pos(range and v[2] or v)
			fill.Position=dim(a,0,0,0)
			fill.Size=dim(b-a,0,1,0)
			first.Position=dim(range and a or b,0,.5,0)
			if range then last.Position=dim(b,0,.5,0) end
			read.Text=range and (fmt(v[1]).." ↔ "..fmt(v[2])) or fmt(v)
		end
		local pad=hit(node,CW-width-36,23,width+24,41)
		pad.InputBegan:Connect(function(i)
			local index
			startDrag(i,function(point)
				local f=math.clamp((point.X-track.AbsolutePosition.X)/math.max(track.AbsoluteSize.X,1),0,1)
				local n=snap(lo+f*(hi-lo),lo)
				if range then
					local l,h=r.value[1],r.value[2]
					if not index then
						local middle=(pos(l)+pos(h))/2
						index=(f<middle or middle==1) and 1 or 2
					end
					if index==1 then l=math.min(n,h) else h=math.max(n,l) end
					r.change({l,h})
				else r.change(n) end
			end,r)
		end)
	end

	local function dropdown(r)
		local node=r.node
		local base,selected=pill(node,CW-224,16,206,"")
		selected.TextXAlignment=Enum.TextXAlignment.Left
		selected.Position=px(13,0)
		selected.Size=px(159,32)
		r.arrow=icon(base,"down",178,9,14,"muted")
		local options=scroll(node,CW-224,64,206,0)
		local items={}
		for i,opt in ipairs(r.spec.options or {}) do
			local name,value=opt,opt
			if type(opt)=="table" then
				name=opt.label or opt[1]
				value=opt.value
				if value==nil then value=opt[2] end
				if value==nil then value=name end
			end
			local card=box(options,0,0,198,32,8,"field")
			card.LayoutOrder=i
			local caption=tostring(name or value)
			label(card,12,0,153,32,caption,12,"text")
			local tick=icon(card,"check",171,8,15,"accent")
			items[i]={name=caption,value=value,tick=tick}
			hit(card,0,0,198,32,function()
				closeDrop()
				r.change(value)
			end)
		end
		local height=math.max(0,math.min(#items,5)*40-8)
		options.Size=px(206,height)
		r.normalize=function(v)
			for _,item in ipairs(items) do if item.value==v then return v end end
			if r.value~=nil then return r.value end
			if items[1] then return items[1].value end
		end
		r.render=function()
			selected.Text="No options"
			for _,item in ipairs(items) do
				item.tick.Visible=item.value==r.value
				if item.tick.Visible then selected.Text=item.name end
			end
		end
		hit(base,-4,-6,214,44,function()
			if opened==r then closeDrop() return end
			if #items==0 then return end
			closeDrop()
			opened=r
			resize(r,76+height,true)
			tween(r.arrow,{Rotation=180})
			reflow(r.page,true)
			r.motion.Completed:Once(function(state)
				if state~=Enum.PlaybackState.Completed then return end
				-- Allow the section layout and automatic canvas to settle.
				Run.RenderStepped:Wait()
				if dead or opened~=r then return end
				local view=r.page.view
				local top=node.AbsolutePosition.Y-view.AbsolutePosition.Y
				local bottom=top+node.AbsoluteSize.Y-view.AbsoluteSize.Y
				local delta=top<0 and top or math.max(0,bottom)
				if delta~=0 then
					local y=math.max(0,view.CanvasPosition.Y+delta/scale.Scale)
					tween(view,{CanvasPosition=Vector2.new(0,y)})
				end
			end)
		end)
	end
	local function switch(r)
		local track=box(r.node,CW-66,19,48,26,13,"off")
		local glow=border(track,"accent")
		glow.Thickness=4
		local dot=box(track,4,4,18,18,10,"text")
		r.normalize=function(v) return v==true end
		r.render=function()
			paint(track,r.value and "accent" or "off",nil,true)
			tween(dot,{Position=px(r.value and 26 or 4,4)})
			tween(glow,{Transparency=r.value and .82 or 1})
		end
		hit(r.node,0,0,CW,64,function() r.change(not r.value) end)
	end
	local function section(r)
		local g=r.node
		r.content=0
		r.collapsed=false
		r.page.group=r
		local cap=label(g,2,0,CW-56,34,string.upper(r.name),12,"muted",bold)
		-- Measure in design units so resizing cannot shift the divider.
		local bounds=game:GetService("TextService"):GetTextSize(cap.Text,12,bold,Vector2.new(10000,34))
		local left=math.min(CW-40,bounds.X+16)
		box(g,left,17,CW-left-36,1,0,"line").BackgroundTransparency=.32
		r.arrow=icon(g,"down",CW-22,10,14,"muted")
		r.stack=frame(g,0,38,CW,0)
		r.stack.AutomaticSize=Enum.AutomaticSize.Y
		make("UIListLayout",r.stack,{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8)})
		r.normalize=function(v) return v~=false end
		r.render=function()
			r.collapsed=not r.value
			reflow(r.page,true)
		end
		hit(g,0,0,CW,34,function()
			closeDrop()
			if search.Text~="" then search.Text="" end
			r.change(not r.value)
		end)
	end
	local reserved={toggle=104,keybind=182,button=228,pill=224,dropdown=256}
	local types={toggle=true,slider=true,range=true,dropdown=true,pill=true,button=true,section=true,keybind=true,theme=true}
	local function addControl(id,spec)
		local page=assert(all[id],"Unknown page "..tostring(id))
		local kind=spec.type
		assert(types[kind],"Unknown control type "..tostring(kind))
		local r={page=page,spec=spec,kind=kind,name=tostring(spec.label or spec.id or kind)}
		if kind~="section" and not spec.noSection then r.group=page.group end
		local container=r.group and r.group.stack or page.view
		r.height=kind=="section" and 34 or 64
		r.node=frame(container,0,0,CW,r.height,10)
		r.node.ClipsDescendants=true
		table.insert(page.rows,r)
		r.node.LayoutOrder=#page.rows
		local function getValue()
			if kind=="range" then return {r.value[1],r.value[2]} end
			return r.value
		end
		r.change=function(v)
			if dead or r.removed then return end
			if kind=="theme" then setTheme(v) return end
			if r.normalize then v=r.normalize(v) end
			if kind=="range" then
				if r.value[1]==v[1] and r.value[2]==v[2] then return end
			elseif v==r.value then return end
			r.value=v
			r.render()
			if kind=="keybind" and drawerMode=="Keybinds" then refreshDrawer() end
			fire(spec.onChange,getValue())
			if kind=="toggle" then
				if v then fire(spec.onEnable) else fire(spec.onDisable) end
			end
		end
		local handle={id=spec.id,getValue=getValue}
		function handle:setValue(v) r.change(v) end
		local value=spec.value
		if value==nil then value=spec.default end
		if kind=="section" then
			section(r)
		else
			local node=r.node
			node.BackgroundTransparency=0
			paint(node,"card")
			border(node).Transparency=.48
			node.MouseEnter:Connect(function() paint(node,"hover",nil,true) end)
			node.MouseLeave:Connect(function() paint(node,"card",nil,true) end)
			local desc=spec.description or ""
			local width=CW-(reserved[kind] or 290)
			label(node,18,desc=="" and 20 or 9,width,24,r.name,15,"text",bold)
			if desc~="" then label(node,18,33,width,21,desc,13,"muted") end
			if kind=="toggle" then switch(r)
			elseif kind=="slider" or kind=="range" then slider(r,kind=="range")
			elseif kind=="dropdown" then dropdown(r)
			elseif kind=="theme" then
				r.render=swatches(node,CW-252,16)
				if palettes[value] then setTheme(value,r) end
				value=theme
			else
				local w=kind=="keybind" and 130 or 172
				local base,caption
				if kind=="button" then
					caption=action(node,w,spec)
					if value==nil then value="Run" end
				else
					base,caption=pill(node,CW-18-w,16,w,"")
				end
				if kind=="keybind" then
					r.normalize=function(v)
						if typeof(v)=="EnumItem" then return v.Name end
						return tostring(v or "Unbound")
					end
					r.captureTarget=hit(base,-4,-6,w+8,44,function()
						if capture==r then cancelCapture() return end
						cancelCapture()
						capture=r
						r.render()
					end)
				end
				r.render=function()
					if capture==r then caption.Text="Press a key"
					elseif r.value==nil then caption.Text="—"
					else caption.Text=tostring(r.value) end
				end
			end
		end
		if r.normalize then value=r.normalize(value) end
		r.value=value
		r.render()
		if kind~="section" then reflow(page,false) end
		if drawerMode=="Keybinds" then refreshDrawer() end
		return handle
	end
	local function clearPage(id)
		local p=all[id]
		if not p then return end
		if opened and opened.page==p then closeDrop() end
		if capture and capture.page==p then cancelCapture() end
		if drag and drag.row and drag.row.page==p then stopDrag() end
		for _,r in ipairs(p.rows) do
			r.removed=true
			if not r.group then r.node:Destroy() end
		end
		p.rows={}
		p.group=nil
		p.view.CanvasPosition=Vector2.zero
		reflow(p,false)
		if drawerMode=="Keybinds" then refreshDrawer() end
	end

	-- Keep the window center in viewport pixels, independent of its content scale.
	local offset=Vector2.zero
	local windowMotion,anchorMotion
	local userScale=math.clamp(tonumber(_G.RB_UI_SCALE) or 0.65,0.35,1.25)
	local function fit(animate)
		local size=root.AbsoluteSize
		if size.X<=0 or size.Y<=0 then return end
		local base=math.min(size.X/(W+24),size.Y/(H+24))
		local s=math.min(userScale,base)
		scale.Scale=s
		local dx=math.max(0,(size.X-W*s)/2)
		local dy=math.max(0,(size.Y-(minimized and TOP or H)*s)/2)
		offset=Vector2.new(math.clamp(offset.X,-dx,dx),math.clamp(offset.Y,-dy,dy))
		local position=dim(.5,offset.X,.5,offset.Y)
		local targetSize=px(W,minimized and TOP or H)
		if windowMotion then windowMotion:Cancel() end
		if anchorMotion then anchorMotion:Cancel() end
		if animate==true then
			anchorMotion=tween(anchor,{Position=position},.23)
			windowMotion=tween(win,{Size=targetSize},.23)
		else
			anchor.Position=position
			anchorMotion=nil
			win.Size=targetSize
			windowMotion=nil
		end
	end
	local function grab(i)
		if not pointer(i) then return end
		local origin,initial=i.Position,offset
		startDrag(i,function(pos)
			offset=initial+Vector2.new(pos.X-origin.X,pos.Y-origin.Y)
			fit()
		end)
	end
	local hdrag=frame(header,0,0,358,TOP)
	hdrag.Active=true
	hdrag.ZIndex=40
	hdrag.InputBegan:Connect(grab)
	local sdrag=frame(side,0,0,SIDE,TOP)
	sdrag.Active=true
	sdrag.ZIndex=40
	sdrag.InputBegan:Connect(grab)
	root:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	fit()
	local function zoomBtn(x,txt,delta)
		local b=make("TextButton",win,{Position=px(x,H-30),Size=px(24,24),BackgroundColor3=rgb(55,45,42),BorderSizePixel=0,Text=txt,TextSize=15,Font=bold,TextColor3=rgb(220,212,205),AutoButtonColor=false,ZIndex=50})
		round(b,6)
		b.Activated:Connect(function()
			local base=math.min(root.AbsoluteSize.X/(W+24),root.AbsoluteSize.Y/(H+24))
			userScale=math.clamp(userScale+delta,0.35,math.min(1.25,base))
			_G.RB_UI_SCALE=userScale
			fit(false)
		end)
		return b
	end
	zoomBtn(W-92,"\u{2212}",-0.1)
	zoomBtn(W-62,"+",0.1)
	-- bottom-right drag grip: resize the whole window (persists in _G.RB_UI_SCALE)
	local grip=box(win,W-32,H-30,26,24,6,"field")
	local gripLbl=make("TextLabel",grip,{Size=px(26,24),BackgroundTransparency=1,Text="\u{25E2}",TextSize=12,Font=Enum.Font.GothamBold,TextColor3=Color3.fromRGB(210,200,190),TextXAlignment=Enum.TextXAlignment.Center})
	grip.ZIndex=50
	local resizing, resizeStart, resizeBase=false,nil,nil
	grip.InputBegan:Connect(function(i)
		if pointer(i) then
			resizing=true
			resizeStart=i.Position
			resizeBase=userScale
		end
	end)
	listen(Input.InputChanged,function(i)
		if resizing and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
			local d=i.Position-resizeStart
			local base=math.min(root.AbsoluteSize.X/(W+24),root.AbsoluteSize.Y/(H+24))
			userScale=math.clamp(resizeBase+(d.X+d.Y)/1100,0.4,math.min(1.25,base))
			_G.RB_UI_SCALE=userScale
			fit(false)
		end
	end)
	listen(Input.InputEnded,function(i)
		if resizing then resizing=false end
	end)
	local function hide()
		dismiss()
		stopDrag()
		search:ReleaseFocus()
		gui.Enabled=false
	end
	local minGlyph
	local function toggleMinimize()
		dismiss()
		stopDrag()
		local shift=(H-TOP)*scale.Scale/2
		offset=offset+Vector2.new(0,minimized and shift or -shift)
		minimized=not minimized
		local p=minGlyph.Parent
		minGlyph:Destroy()
		minGlyph=icon(p,minimized and "plus" or "minus",7,7,18,"muted")
		fit(true)
	end
	minGlyph=tool(header,"minus",647,27,toggleMinimize)
	tool(header,"style",604,27,function()
		if minimized then toggleMinimize() end
		showDrawer(drawerMode~="Appearance" and "Appearance" or nil)
	end)
	search.Focused:Connect(function() if minimized then toggleMinimize() end end)
	tool(header,"close",690,27,function()
		if type(api.onClose)=="function" then fire(api.onClose) else hide() end
	end)
	listen(Input.InputBegan,function(i)
		if dead or not gui.Enabled then return end
		if pointer(i) then
			if opened and not inside(opened.node,i.Position,opened.page.view) then closeDrop() end
			if capture and not inside(capture.captureTarget,i.Position,capture.page.view) then cancelCapture() end
		elseif i.UserInputType==Enum.UserInputType.Keyboard and not Input:GetFocusedTextBox() then
			local key=i.KeyCode
			if key==Enum.KeyCode.Escape then
				dismiss()
			elseif capture and key~=Enum.KeyCode.Unknown then
				local row=capture
				cancelCapture()
				row.change(key==Enum.KeyCode.Backspace and "Unbound" or key.Name)
			end
		end
	end)
	listen(Input.InputChanged,function(i)
		if not drag then return end
		if i==drag.input or (drag.input.UserInputType==Enum.UserInputType.MouseButton1
			and i.UserInputType==Enum.UserInputType.MouseMovement) then
			drag.move(i.Position)
		end
	end)
	listen(Input.InputEnded,function(i)
		if drag and (drag.input==i or (i.UserInputType==Enum.UserInputType.MouseButton1
			and drag.input.UserInputType==i.UserInputType)) then stopDrag() end
	end)
	listen(Input.WindowFocusReleased,stopDrag)

	-- The decoration layer is inset and clipped separately from interactive content.
	local fx=frame(win,8,8,SIDE-16,TOP-16)
	fx.ClipsDescendants=true
	fx.ZIndex=3
	local halo=box(fx,0,0,118,TOP-16,0,"accent")
	halo.BackgroundTransparency=.93
	make("UIGradient",halo,{Transparency=NumberSequence.new({
		NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.25,.1),NumberSequenceKeypoint.new(1,1)})})
	local motes={}
	local rand=Random.new()
	for j=1,10 do
		local n=rand:NextInteger(1,3)
		motes[j]={dot=box(fx,0,0,n,n,2,"accent"),x=rand:NextNumber(4,53),
			phase=rand:NextNumber(),speed=rand:NextNumber(.09,.24)}
	end
	local elapsed=0
	listen(Run.RenderStepped,function(dt)
		if dead or not gui.Enabled then return end
		elapsed=elapsed+dt
		halo.BackgroundTransparency=.93+.025*math.sin(elapsed*1.7)
		for _,m in ipairs(motes) do
			local f=(elapsed*m.speed+m.phase)%1
			m.dot.Position=px(m.x+4*math.sin(f*6+m.phase),68-f*68)
			m.dot.BackgroundTransparency=1-.68*math.sin(f*math.pi)
		end
	end)
	local function cleanup()
		if dead then return end
		dead=true
		drag,opened,capture=nil,nil,nil
		for _,c in ipairs(connections) do c:Disconnect() end
		table.clear(connections)
		table.clear(bindings)
		table.clear(all)
		table.clear(order)
		table.clear(logs)
		current=nil
	end
	gui.Destroying:Connect(cleanup)
	for _,info in ipairs(pages) do addPage(info[1],{description=info[2]}) end
	-- Support both controller:method(...) and controller.method(...).
	local function expose(name,fn)
		api[name]=function(first,...)
			if dead then return end
			if first==api then return fn(...) end
			return fn(first,...)
		end
	end
	expose("addPage",addPage)
	expose("setPage",setPage)
	expose("addControl",addControl)
	expose("clearPage",clearPage)
	expose("setStatus",function(text) status.Text=tostring(text or "") end)
	expose("setStats",function(text) stats.Text=tostring(text or "") end)
	expose("setSearch",function(text) search.Text=tostring(text or "") end)
	expose("addLog",function(line)
		table.insert(logs,tostring(line))
		if #logs>150 then table.remove(logs,1) end
		if drawerMode=="Activity log" then refreshDrawer() end
	end)
	expose("show",function() gui.Enabled=true fit() end)
	expose("hide",hide)
	expose("destroy",function() cleanup() gui:Destroy() end)
	return api
end

return Panel
