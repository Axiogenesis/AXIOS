local require=...;local a=type(cloneref)=='function'and cloneref or function(a)return a end local
b=type(getgenv)=='function'and getgenv()or _G b.uiLE=b.uiLE or{}local c=b.uiLE
if c.loading then return end c.loading=true local function clearDropdownRefs()c.
targetLimbDropdown=nil c.whitelistTeamsDropdown=nil c.blacklistTeamsDropdown=nil
c.whitelistPlayersDropdown=nil c.blacklistPlayersDropdown=nil c.npcDirsDropdown=
nil end local function destroyActiveUI()clearDropdownRefs()local d=c.activeUI c.
activeUI=nil c.uiLibrary=nil if d and d.Window then pcall(d.Window.Unload,d.
Window)end end local aa,ab=pcall(function()local d=a(game:GetService('Players'))
local e=a(game:GetService('UserInputService'))local f=a(game:GetService('Teams')
)local g=d.LocalPlayer local h if not g then h=d:GetPropertyChangedSignal(
'LocalPlayer'):Connect(function()g=d.LocalPlayer if g and h then h:Disconnect()h
=nil end end)end local i=require('core')local j=require('http')local k=require(
'icons')local l='https://sirius.menu/gen2'local m='(no teams found)'local n=
'(no players online)'local o='(workspace fallback)'local p={'axios',
'limb-extender','players','npcs','chams','esp','settings'}c.limbExtender=i local
q={}task.spawn(function()local r=k.Preload(p)for s,t in pairs(r)do q[s]=t end
end)local r local s=false local t task.spawn(function()r=j.Get(l)s=true end)if
not c.limbExtender then return end if type(c._cleanupScanners)=='function'then c
._cleanupScanners()c._cleanupScanners=nil end destroyActiveUI()if c.controller
then pcall(c.controller.Destroy,c.controller)c.controller=nil end local u=(
function()local u,v=pcall(e.GetPlatform,e)if u and v then return v==Enum.
Platform.Windows or v==Enum.Platform.OSX or v==Enum.Platform.Linux or v==Enum.
Platform.UWP end return not e.TouchEnabled or e.KeyboardEnabled end)()local v=c.
limbExtender.new(not u and{ESP=false}or nil)if not v then return end c.
controller=v local function isControllerRunning()if type(v.IsRunning)==
'function'then return v:IsRunning()end return v._running==true end
local function setLodFlag(w,x,y)v:Set(w,{[x]=y})end local function
safeRefreshDropdown(w,x,y)if not w then return end local z=(#x>0)and x or{y}
pcall(w.Refresh,w,z)end local function mergeSavedStringsIntoOptions(w,x,y,z)
local A={}local B={}local function addList(C)if type(C)~='table'then return end
for D=1,#C do local E=C[D]if type(E)=='string'and E~=''and E~=z and not B[E]then
B[E]=true A[#A+1]=E end end end addList(w)addList(x)addList(y)if#A==0 then A[1]=
z end return A end local function normalizeSingleSelection(w)if type(w)=='table'
then return w[1]end return w end local function normalizeMultiSelection(w,x)
local y={}if type(w)=='table'then for z=1,#w do local A=w[z]if type(A)=='string'
and A~=x then y[#y+1]=A end end elseif type(w)=='string'and w~=x then y[1]=w end
return y end local w={}local function getLowerCached(x)local y=w[x]if not y then
y=string.lower(x)w[x]=y end return y end local function ciComparator(x,y)return
getLowerCached(x)<getLowerCached(y)end local function createListScanner(x,y)
local z={list={},set={},queued=false}function z:RefreshNow()self.queued=false
table.sort(self.list,x)y(self.list,self.set)end function z:Schedule()if self.
queued then return end self.queued=true task.defer(function()self:RefreshNow()
end)end function z:Insert(A)if not A or self.set[A]then return false end self.
set[A]=true self.list[#self.list+1]=A return true end function z:Register(A)if
self:Insert(A)then self:Schedule()end end function z:Unregister(A)if not A or
not self.set[A]then return false end self.set[A]=nil local B=table.find(self.
list,A)if B then table.remove(self.list,B)self:Schedule()end return true end
function z:Clear()table.clear(self.list)table.clear(self.set)end return z end
local x={}local y local z={'Head','HumanoidRootPart','UpperTorso','LowerTorso',
'Torso','LeftUpperArm','LeftLowerArm','LeftHand','RightUpperArm','RightLowerArm'
,'RightHand','Left Arm','Right Arm','LeftUpperLeg','LeftLowerLeg','LeftFoot',
'RightUpperLeg','RightLowerLeg','RightFoot','Left Leg','Right Leg'}local A={}for
B=1,#z do A[B]=string.lower(z[B])end local function getLimbPriority(B)local C=x[
B]if C then return C end local D=getLowerCached(B)for E=1,#A do if string.find(D
,A[E],1,true)then x[B]=E return E end end x[B]=math.huge return math.huge end
local function limbComparator(B,C)local D=getLimbPriority(B)local E=
getLimbPriority(C)if D~=E then return D<E end return getLowerCached(B)<
getLowerCached(C)end local B=createListScanner(limbComparator,function(B,C)local
D=v:Get('TARGET_LIMB')if type(D)=='string'and D~=''and not C[D]then local E=
table.clone(B)table.insert(E,1,D)safeRefreshDropdown(c.targetLimbDropdown,E,D)
return end safeRefreshDropdown(c.targetLimbDropdown,B,D or'Head')end)
local function resolveValidLimbPath(C,D)local E=C.Parent if E==D then return C.
Name end local F=C.Name while E and E~=D do if E:IsA('Accoutrement')or E:IsA(
'Tool')then return nil end F=E.Name..'.'..F E=E.Parent end if E~=D then return
nil end return F end local C=v:NewConnectionManager()local function
scanCharacter(D)if D and D==y and D.Parent~=nil then return end C:Disconnect(
'CharDesc')y=D if not D then return end B:Clear()local E={D}local F={''}local G=
1 while G>0 do local H=E[G]local I=F[G]E[G]=nil F[G]=nil G=G-1 local J=H:
GetChildren()for K=1,#J do local L=J[K]if not L:IsA('Accoutrement')and not L:
IsA('Tool')then local M=L:IsA('BasePart')local N=M or L:IsA('Model')or L:IsA(
'Folder')if N then local O=I==''and L.Name or(I..'.'..L.Name)if M then B:Insert(
O)end G=G+1 E[G]=L F[G]=O end end end end B:RefreshNow()C:Connect(D.
DescendantAdded,function(H)if not D.Parent or not H:IsA('BasePart')then return
end if H.Parent==D and B.set[H.Name]then return end local I=
resolveValidLimbPath(H,D)if I then B:Register(I)end end,'CharDesc')end
local function initializeLimbScanning()C:Disconnect('CharAdded')C:Disconnect(
'CharDesc')y=nil local D=v.ReferenceCharacterChanged if typeof(D)==
'RBXScriptSignal'then C:Connect(D,scanCharacter,'CharAdded')local E=v:
GetReferenceCharacter()if E then scanCharacter(E)end elseif g then C:Connect(g.
CharacterAdded,scanCharacter,'CharAdded')if g.Character then scanCharacter(g.
Character)end end end local D=createListScanner(ciComparator,function(D)
safeRefreshDropdown(c.whitelistTeamsDropdown,D,m)safeRefreshDropdown(c.
blacklistTeamsDropdown,D,m)end)local function initializeTeamScanning()C:
Disconnect('TeamsAdded')C:Disconnect('TeamsRemoved')D:Clear()local E=f:
GetChildren()for F=1,#E do local G=E[F]if G.ClassName=='Team'then D:Insert(G.
Name)end end D:RefreshNow()C:Connect(f.ChildAdded,function(F)if F.ClassName==
'Team'then D:Register(F.Name)end end,'TeamsAdded')C:Connect(f.ChildRemoved,
function(F)if F.ClassName=='Team'then D:Unregister(F.Name)end end,'TeamsRemoved'
)end local E={}local F={}local G=createListScanner(ciComparator,function(G)
safeRefreshDropdown(c.whitelistPlayersDropdown,G,n)safeRefreshDropdown(c.
blacklistPlayersDropdown,G,n)end)local function insertPlayer(H)if not H or H.
ClassName~='Player'then return false end local I=H.Name if E[I]then return false
end E[I]=H.UserId F[H.UserId]=I return G:Insert(I)end local function
initializePlayerScanning()C:Disconnect('PlayerAdded')C:Disconnect(
'PlayerRemoving')G:Clear()table.clear(E)table.clear(F)local H=g local I=d:
GetPlayers()for J=1,#I do if I[J]~=H then insertPlayer(I[J])end end G:
RefreshNow()C:Connect(d.PlayerAdded,function(J)if J~=g and insertPlayer(J)then G
:Schedule()end end,'PlayerAdded')C:Connect(d.PlayerRemoving,function(J)if not J
or J.ClassName~='Player'then return end local K=J.Name if not E[K]then return
end E[K]=nil F[J.UserId]=nil G:Unregister(K)end,'PlayerRemoving')end c.
_cleanupScanners=function()if h and h.Connected then h:Disconnect()end h=nil C:
Destroy()y=nil end local function unloadAll()if type(c._cleanupScanners)==
'function'then c._cleanupScanners()c._cleanupScanners=nil end table.clear(w)
table.clear(x)destroyActiveUI()if c.controller then pcall(c.controller.Destroy,c
.controller)c.controller=nil end end local H={'ESMIRINGHOY',
'im filipino how could you tell','goddamn discrete structures','im ovulating',
'im a stupid skid','ching chang chong',"jenson's huang",'ts so overrated',
'yall this script is 3 years old'}local I={'default','cobalt','ember','amethyst'
,'frost','rose'}local J={'Bottom','Center','Mouse','Top'}local K={{label=
'Health',value='Health'},{label='Humanoid.Died',value='Died'}}local L={{label=
'Humanoid Only',value='Humanoid'},{label='Smart (No-Humanoid)',value='Smart'},{
label='All (Dirs Only)',value='All'}}local M={{label='None',value='none'},{label
='Different Team',value='different'},{label='Same Team',value='same'},{label=
'Whitelist',value='whitelist'},{label='Blacklist',value='blacklist'}}local N={{
label='Near',key='ESP_NEAR_FLAGS'},{label='Medium',key='ESP_MEDIUM_FLAGS'},{
label='Far',key='ESP_FAR_FLAGS'}}local O={{name='2D Box',field='Box'},{name=
'3D Box',field='Box3D'},{name='Tracer',field='Tracer'},{name='Skeleton',field=
'Skeleton'},{name='Health',field='Health'},{name='Label',field='Label'}}
local function notifyActiveUI(P,Q,R,S)local T=c.activeUI local U=T and T.Window
if not U or U.unloaded then return end if S and type(U.Toast)=='function'then
pcall(U.Toast,U,{title=P,subtitle=Q,icon=q.axios,duration=R or 3.5})elseif type(
U.Notify)=='function'then pcall(U.Notify,U,{title=P,content=Q,icon=q.axios,
duration=R or 4})end end local function buildLabeledDropdownOptions(P,Q,R)local
S=table.create(#P)local T={}local U=R for V=1,#P do local W=P[V]S[V]=W.label T[W
.label]=W.value if W.value==Q then U=W.label end end return S,T,U end
local function trimPatternInput(P)return type(P)=='string'and string.match(P,
'^%s*(.-)%s*$')or''end local function buildUI()if not t then while not s do task
.wait()end task.wait()t=r and j.Compile(r)or j.FetchFn(l)r=nil end local P=t if
not P then return end destroyActiveUI()b.RAYFIELD_SECURE=true task.wait()local Q
,R=pcall(P)if not(Q and R)then error('Failed to initialize Rayfield Gen2')end c.
uiLibrary=R local S=k.Preload(p,0)for T,U in pairs(S)do q[T]=U end task.wait()
local T=R:CreateWindow({name='AXIOS',subtitle=H[math.random(#H)],icon=q.axios,
showName='AXIOS',showIcon=q.axios,theme='default',sidebarLayout=true,
configuration={autoSave=true,autoLoad=true,fileName='Configuration',customFolder
='LimbExtenderConfigs'}})c.uiLibrary.Window=T c.activeUI={Window=T}local U=c.
activeUI local V=true local W local X local Y=0 local function
flushBootAndConfig()if c.activeUI~=U or v._destroyed then return end if Y>0 then
return end V=false if X then X()end if W~=nil then local Z=W W=nil v:Toggle(Z)
end end local Z=T.Load if type(Z)=='function'then T.Load=function(_,...)if _==T
then Y=Y+1 V=true local aa,ab=pcall(Z,_,...)Y=Y-1 task.defer(flushBootAndConfig)
if not aa then error(ab)end return ab end return Z(_,...)end end local aa=T.Show
if type(aa)=='function'then T.Show=function(ab,...)if ab==T and V then task.
defer(flushBootAndConfig)end return aa(ab,...)end end local function
setElementLocked(ab,_,ac)if not ab then return end if _ and type(ab.Lock)==
'function'then pcall(ab.Lock,ab,ac)elseif not _ and type(ab.Unlock)=='function'
then pcall(ab.Unlock,ab)end end local function createToggle(ab,ac,_,ad,ae,af)
local ag=v:Get(_)local ah=ag~=nil and(ag==true)or(ad==true)return ab:
CreateToggle({name=ac,description=af,flag=_,value=ah,callback=ae or function(ai)
v:Set(_,ai)end})end local function createSlider(ab,ac,ad,ae,af,ag,ah,ai,_)local
aj=v:Get(ad)local ak=aj~=nil and aj or(ah~=nil and ah or ae[1])return ab:
CreateSlider({name=ac,description=ai,flag=ad,value=ak,range=ae,increment=af,
suffix=ag or'',callback=_ or function(al)v:Set(ad,al)end})end local function
createColorPicker(ab,ac,ad,ae)return ab:CreateColorPicker({name=ac,description=
ae,flag=ad,color=v:Get(ad)or Color3.new(1,1,1),callback=function(af)v:Set(ad,af)
end})end local function createDropdown(ab,ac,ad,ae,af,ag,ah,ai,aj)local ak=ag
and function(ak)ah(normalizeMultiSelection(ak,ai))end or function(ak)ah(
normalizeSingleSelection(ak))end return ab:CreateDropdown({name=ac,description=
aj,flag=ad,options=ae,value=af,multiSelect=ag or false,callback=ak})end
local function createToggleRow(ab,ac)local ad=table.create(#ac)local ae=ab if
type(ab.CreateGroup)=='function'then local af,ag=pcall(ab.CreateGroup,ab,{
direction='row'})if af and ag and type(ag.CreateToggle)=='function'then ae=ag
end end for af=1,#ac do local ag=ac[af]ad[af]=createToggle(ae,ag.name,ag.flag,ag
.default,ag.callback,ag.description)end return ad end local function
createButtonRow(ab,ac)local ad=ab if type(ab.CreateGroup)=='function'then local
ae,af=pcall(ab.CreateGroup,ab,{direction='row'})if ae and af and type(af.
CreateButton)=='function'then ad=af end end for ae=1,#ac do ad:CreateButton(ac[
ae])end end local function createLodMatrix(ab)local ac,ad=pcall(ab.CreateGroup,
ab,{direction='row'})if not(ac and ad and type(ad.CreateGroup)=='function')then
return end for ae=1,#N do local af=N[ae]local ag=af.key local ah=v:Get(ag)local
ai=type(ah)=='table'local aj,ak=pcall(ad.CreateGroup,ad,{direction='column'})if
aj and ak and type(ak.CreateToggle)=='function'then ak:CreateSection({name=af.
label})for al=1,#O do local _=O[al]local am=_.field createToggle(ak,_.name,ag..
'_'..am,ai and ah[am]==true,function(an)setLodFlag(ag,am,an)end)end end end end
local ab={}local function yieldTab()task.wait()return c.activeUI==U and not v.
_destroyed end T:CreateSection({name='Extender'})ab.Hitbox=T:CreateTab({name=
'Hitbox',icon=q['limb-extender']})ab.Players=T:CreateTab({name='Players',icon=q.
players})ab.NPCs=T:CreateTab({name='NPCs',icon=q.npcs})ab.Hitbox:CreateSection({
name='Control'})local ac=createToggle(ab.Hitbox,'Modify Limbs','ModifyLimbs',
isControllerRunning(),function(ac)local ad=(ac==true)if V then W=ad return end v
:Toggle(ad)end)ab.Hitbox:CreateKeybind({name='Toggle Keybind',flag=
'ToggleKeybind',value=Enum.KeyCode.L,hold=false,callback=function()local ad=(V
and W~=nil)and W or isControllerRunning()local ae=not ad if V then W=ae end if
ac then if type(ac.Set)=='function'then ac:Set(ae)elseif type(ac.SetValue)==
'function'then ac:SetValue(ae)end end if not V and isControllerRunning()~=ae
then v:Toggle(ae)end end})ab.Hitbox:CreateSection({name='Limb'})local ad=v:Get(
'TARGET_LIMB')or'Head'local ae=#B.list>0 and table.clone(B.list)or{ad}if not B.
set[ad]and ae[1]~=ad then table.insert(ae,1,ad)end c.targetLimbDropdown=
createDropdown(ab.Hitbox,'Target Limb','TARGET_LIMB',ae,ad,false,function(af)if
type(af)=='string'and af~=''then v:Set('TARGET_LIMB',af)end end)createSlider(ab.
Hitbox,'Limb Size','LIMB_SIZE',{1,30},0.5,'',15)createSlider(ab.Hitbox,
'Limb Transparency','LIMB_TRANSPARENCY',{0,1},0.05,'',0.7)createToggle(ab.Hitbox
,'Limb CanTouch','LIMB_CAN_TOUCH',false)ab.Hitbox:CreateDivider({text='Scaling'}
)ab.Hitbox:CreateSection({name='Proximity Shrink'})local af,ag local function
syncShrinkLocks(ah)setElementLocked(af,not ah,'Enable Proximity Shrink')
setElementLocked(ag,not ah,'Enable Proximity Shrink')end createToggle(ab.Hitbox,
'Shrink Enabled','DYNAMIC_SCALE_ENABLED',true,function(ah)v:Set(
'DYNAMIC_SCALE_ENABLED',ah)syncShrinkLocks(ah==true)end,
[[Automatically scale down extended limbs when targets get close]])af=
createSlider(ab.Hitbox,'Shrink Range','DYNAMIC_SCALE_RANGE_MULT',{0.2,5},0.1,'x'
,1.5,'Multiplier on limb size controlling when shrink begins')ag=createSlider(ab
.Hitbox,'Update Rate','DYNAMIC_SCALE_UPDATE_RATE',{5,60},1,'Hz',8,
'How often proximity scaling recalculates per second')syncShrinkLocks(v:Get(
'DYNAMIC_SCALE_ENABLED')~=false)ab.Hitbox:CreateDivider({text='Targeting'})ab.
Hitbox:CreateSection({name='Target Rules'})local ah local function syncDeathLock
(ai)setElementLocked(ah,not ai,'Enable Ignore Dead Targets')end createToggleRow(
ab.Hitbox,{{name='ForceField Check',flag='FORCEFIELD_CHECK',default=false},{name
='Ignore Dead Targets',flag='STOP_TRACKING_ON_DEATH',default=true,callback=
function(ai)v:Set('STOP_TRACKING_ON_DEATH',ai)syncDeathLock(ai==true)end}})local
ai,aj,ak=buildLabeledDropdownOptions(K,v:Get('DEATH_DETECT_METHOD')or'Health',
'Health')ah=createDropdown(ab.Hitbox,'Death Detection','DEATH_DETECT_METHOD',ai,
ak,false,function(al)v:Set('DEATH_DETECT_METHOD',aj[al]or'Health')end,nil,
[[Choose whether dead targets are detected via Health == 0 or Humanoid.Died]])
syncDeathLock(v:Get('STOP_TRACKING_ON_DEATH')~=false)if not yieldTab()then
return end ab.Players:CreateSection({name='Players'})createToggle(ab.Players,
'Players','PLAYER_ENABLED',true)if#G.list==0 and next(E)==nil then
initializePlayerScanning()end local function filterOnlinePlayerNames(al)if type(
al)~='table'then return{}end local am,an={},{}for _=1,#al do local ao=al[_]local
ap=type(ao)=='number'and F[ao]or(type(ao)=='string'and E[ao]~=nil and ao or nil)
if ap and not an[ap]then an[ap]=true am[#am+1]=ap end end return am end
local function buildUpdatedPlayerEntries(al)local am,an={},{}for ao=1,#al do
local ap=al[ao]local _=E[ap]if _ then if not an[_]then an[_]=true am[#am+1]=_
end elseif type(ap)=='string'and ap~=''and ap~=n then am[#am+1]=ap end end
return am end local al=filterOnlinePlayerNames(v:Get('PLAYER_WHITELIST'))local
am=filterOnlinePlayerNames(v:Get('PLAYER_BLACKLIST'))local an=#G.list>0 and
table.clone(G.list)or{n}c.whitelistPlayersDropdown=createDropdown(ab.Players,
'Whitelist Players','PLAYER_WHITELIST_DROPDOWN',an,al,true,function(ao)v:Set(
'PLAYER_WHITELIST',buildUpdatedPlayerEntries(ao))end,n)c.
blacklistPlayersDropdown=createDropdown(ab.Players,'Blacklist Players',
'PLAYER_BLACKLIST_DROPDOWN',an,am,true,function(ao)v:Set('PLAYER_BLACKLIST',
buildUpdatedPlayerEntries(ao))end,n)ab.Players:CreateSection({name='Teams'})
local function syncTeamLocks(ao)setElementLocked(c.whitelistTeamsDropdown,ao~=
'whitelist','Set Team Filter to Whitelist')setElementLocked(c.
blacklistTeamsDropdown,ao~='blacklist','Set Team Filter to Blacklist')end local
ao,ap,_=buildLabeledDropdownOptions(M,v:Get('TEAM_MODE')or'none','None')
createDropdown(ab.Players,'Team Filter','TEAM_MODE',ao,_,false,function(aq)local
ar=ap[aq]or'none'v:Set('TEAM_MODE',ar)syncTeamLocks(ar)end,nil,
'Filter targets by team relation, whitelist, or blacklist')local aq=v:Get(
'TEAM_WHITELIST')or{}local ar=v:Get('TEAM_BLACKLIST')or{}local as=
mergeSavedStringsIntoOptions(D.list,aq,ar,m)c.whitelistTeamsDropdown=
createDropdown(ab.Players,'Whitelist Teams','TEAM_WHITELIST_DROPDOWN',as,aq,true
,function(at)v:Set('TEAM_WHITELIST',at)end,m)c.blacklistTeamsDropdown=
createDropdown(ab.Players,'Blacklist Teams','TEAM_BLACKLIST_DROPDOWN',as,ar,true
,function(at)v:Set('TEAM_BLACKLIST',at)end,m)syncTeamLocks(v:Get('TEAM_MODE')or
'none')if not yieldTab()then return end ab.NPCs:CreateSection({name='Detection'}
)createToggle(ab.NPCs,'NPCs','NPC_ENABLED',false)local at,au,av=
buildLabeledDropdownOptions(L,v:Get('NPC_DETECTION_MODE')or'Humanoid',
'Humanoid Only')createDropdown(ab.NPCs,'NPC Detection','NPC_DETECTION_MODE',at,
av,false,function(aw)v:Set('NPC_DETECTION_MODE',au[aw]or'Humanoid')end,nil,
[[Choose how NPCs are detected: Humanoid Only, Smart heuristics, or All models in explicit NPC Directories]]
)ab.NPCs:CreateSection({name='Directories'})local aw={}local ax=false
local function getStringDirectories()local ay=v:GetDirectories()local az={}for
aA=1,#ay do if type(ay[aA])=='string'and ay[aA]~=''then az[#az+1]=ay[aA]end end
return az end local function addKnownNpcDir(ay)if type(ay)=='string'and ay~=''
and not table.find(aw,ay)then aw[#aw+1]=ay end end local ay=
getStringDirectories()for az=1,#ay do addKnownNpcDir(ay[az])end local function
syncNpcDirDropdown()if not c.npcDirsDropdown then return end local az=
getStringDirectories()for aA=1,#az do addKnownNpcDir(az[aA])end local aA=(#aw>0)
and aw or{o}local aB=(#az>0)and az or{o}ax=true pcall(c.npcDirsDropdown.Refresh,
c.npcDirsDropdown,aA)if type(c.npcDirsDropdown.Set)=='function'then pcall(c.
npcDirsDropdown.Set,c.npcDirsDropdown,aB)end ax=false end local az=#aw>0 and aw
or{o}local aA=#ay>0 and ay or{o}c.npcDirsDropdown=createDropdown(ab.NPCs,
'NPC Directories',nil,az,aA,true,function(aB)if ax then return end local aC=
type(aB)=='table'and aB or{}local aD={}for aE=1,#aC do aD[aC[aE] ]=true end
local aE=getStringDirectories()local aF={}for aG=1,#aE do aF[aE[aG] ]=true end
for aG=1,#aE do if not aD[aE[aG] ]then v:RemoveDirectory(aE[aG])end end for aG=1
,#aC do if not aF[aC[aG] ]then v:AddDirectory(aC[aG])end end if#aC==0 and#aw==0
and type(c.npcDirsDropdown.Set)=='function'then ax=true pcall(c.npcDirsDropdown.
Set,c.npcDirsDropdown,{o})ax=false end end,o,
[[Checked folders are actively scanned; uncheck all for workspace fallback]])
local aB local aC=false local function clearAddNpcDirInput()if aB and type(aB.
Set)=='function'then aC=true pcall(aB.Set,aB,'')aC=false end end aB=ab.NPCs:
CreateInput({name='Add NPC Directory',description=
[[Dot-separated path to an NPC container (e.g. Workspace.NPCs)]],value='',
placeholder='e.g. Workspace.NPCs',callback=function(aD)if aC then return end
local aE=trimPatternInput(aD)if aE==''then return end local aF=v:
NormalizeDirectoryPath(aE)if aF==''then notifyActiveUI('NPC Directory',
'Invalid directory path',3,true)return end if table.find(getStringDirectories(),
aF)then clearAddNpcDirInput()notifyActiveUI('NPC Directory','Already active: '..
aF,3,true)return end addKnownNpcDir(aF)v:AddDirectory(aF)syncNpcDirDropdown()
clearAddNpcDirInput()notifyActiveUI('NPC Directory','Added '..aF,3,true)end})
createButtonRow(ab.NPCs,{{name='Remove Selected Directories',description=
'Delete checked folders from the NPC directory list',callback=function()local aD
=getStringDirectories()if#aD==0 then notifyActiveUI('NPC Directory',
'No active directories selected to remove',3,true)return end local aE={}for aF=1
,#aD do aE[aD[aF] ]=true v:RemoveDirectory(aD[aF])end for aF=#aw,1,-1 do if aE[
aw[aF] ]then table.remove(aw,aF)end end syncNpcDirDropdown()notifyActiveUI(
'NPC Directory','Removed '..tostring(#aD)..' directory(s)',3,true)end},{name=
'Clear Custom Directories',description=
'Reset NPC scan list back to workspace fallback',callback=function()local aD=
getStringDirectories()if#aD==0 and#aw==0 then syncNpcDirDropdown()
notifyActiveUI('NPC Directory','No custom directories to clear',3,true)return
end for aE=1,#aD do v:RemoveDirectory(aD[aE])end table.clear(aw)
syncNpcDirDropdown()notifyActiveUI('NPC Directory',
'Cleared custom NPC directories',3,true)end}})if not yieldTab()then return end T
:CreateSection({name='Visuals'})ab.Chams=T:CreateTab({name='Chams',icon=q.chams}
)ab.Chams:CreateSection({name='Highlight'})createToggleRow(ab.Chams,{{name=
'Chams Enabled',flag='CHAMS',default=false},{name='Always On Top',flag=
'CHAMS_ALWAYS_ON_TOP',default=false,description=
'Render chams highlights through walls and geometry'}})ab.Chams:CreateSection({
name='Colors'})local function createChamsColorPicker(aD,aE,aF,aG,aH)local aI=v:
Get(aF)ab.Chams:CreateColorPicker({name=aD,description=aH,flag=aE,color=v:Get(aE
)or aG,alpha=1-(aI~=nil and aI or 0.5),callback=function(aJ,aK)if typeof(aJ)==
'Color3'then v:Set(aE,aJ)end if type(aK)=='number'then v:Set(aF,math.clamp(1-aK,
0,1))end end})end createChamsColorPicker('Fill Color','CHAMS_FILL_COLOR',
'CHAMS_FILL_TRANSPARENCY',Color3.fromRGB(255,255,0),
'Highlight fill tint and opacity')createChamsColorPicker('Outline Color',
'CHAMS_OUTLINE_COLOR','CHAMS_OUTLINE_TRANSPARENCY',Color3.fromRGB(255,255,255),
'Highlight outline tint and opacity')if u then if not yieldTab()then return end
ab.ESP=T:CreateTab({name='ESP',icon=q.esp})ab.ESP:CreateSection({name='General'}
)createToggle(ab.ESP,'Enabled','ESP',true)local aD,aE local function
syncTracerLock(aF)setElementLocked(aD,not aF,'Enable Tracer')end local function
syncOffscreenLock(aF)setElementLocked(aE,not aF,'Enable Off-Screen Arrow')end ab
.ESP:CreateSection({name='Elements'})createToggleRow(ab.ESP,{{name='2D Box',flag
='ESP_BOX',default=true},{name='3D Box',flag='ESP_BOX3D',default=false}})
createToggleRow(ab.ESP,{{name='Tracer',flag='ESP_TRACER',default=true,callback=
function(aF)v:Set('ESP_TRACER',aF)syncTracerLock(aF==true)end},{name='Skeleton',
flag='ESP_SKELETON',default=true}})createToggleRow(ab.ESP,{{name='Health',flag=
'ESP_HEALTH',default=true},{name='Label',flag='ESP_LABEL',default=true}})
createToggleRow(ab.ESP,{{name='Distance Tag',flag='ESP_DISTANCE',default=false},
{name='Off-Screen Arrow',flag='ESP_OFFSCREEN_POINT',default=true,callback=
function(aF)v:Set('ESP_OFFSCREEN_POINT',aF)syncOffscreenLock(aF==true)end}})
local aF=v:Get('ESP_TRACER_ORIGIN')local aG=(type(aF)=='string'and table.find(J,
aF))and aF or'Bottom'aD=createDropdown(ab.ESP,'Tracer Origin',
'ESP_TRACER_ORIGIN',J,aG,false,function(aH)if type(aH)=='string'and aH~=''then v
:Set('ESP_TRACER_ORIGIN',aH)end end)syncTracerLock(v:Get('ESP_TRACER')~=false)ab
.ESP:CreateSection({name='Styling'})createColorPicker(ab.ESP,'Box / Tracer',
'ESP_COLOR')createColorPicker(ab.ESP,'3D Box','ESP_BOX3D_COLOR')
createColorPicker(ab.ESP,'Skeleton','ESP_SKELETON_COLOR')createColorPicker(ab.
ESP,'Health (Full)','ESP_HEALTH_COLOR')createColorPicker(ab.ESP,'Health (Empty)'
,'ESP_EMPTY_COLOR')createColorPicker(ab.ESP,'Text','ESP_TEXT_COLOR')
createSlider(ab.ESP,'Text Size','ESP_TEXT_SIZE',{8,32},1,'px',16)ab.ESP:
CreateDivider({text='Level of Detail'})ab.ESP:CreateSection({name=
'Distance Thresholds'})if type(ab.ESP.CreateText)=='function'then ab.ESP:
CreateText({name='Level of Detail (LOD)',text=
[[Targets within Near use Near. Between Near and Medium uses Medium. Beyond Medium up to Max uses Far.]]
})end local aH,aI,aJ local aK=false local function applySlider(aL,aM,aN)v:Set(aL
,aN)if not aM then return end if type(aM.Set)=='function'then pcall(aM.Set,aM,aN
)elseif type(aM.SetValue)=='function'then pcall(aM.SetValue,aM,aN)end end
local function clampLodDistances(aL,aM)if aL~=nil then v:Set(aL,aM)end if V or
aK then return end aK=true local aN=tonumber(v:Get('ESP_NEAR_DISTANCE'))or 100
local aO=tonumber(v:Get('ESP_MEDIUM_DISTANCE'))or 250 local aP=tonumber(v:Get(
'ESP_MAX_DISTANCE'))or 500 local aQ=tonumber(v:Get('ESP_OFFSCREEN_MAX_DISTANCE')
)or 500 if aL=='ESP_NEAR_DISTANCE'then if aN>aO then aO=math.clamp(aN,100,1000)
applySlider('ESP_MEDIUM_DISTANCE',aI,aO)end if aO>aP then aP=math.clamp(aO,100,
2000)applySlider('ESP_MAX_DISTANCE',aJ,aP)end elseif aL=='ESP_MEDIUM_DISTANCE'
then if aO<aN then aN=math.clamp(aO,50,500)applySlider('ESP_NEAR_DISTANCE',aH,aN
)end if aO>aP then aP=math.clamp(aO,100,2000)applySlider('ESP_MAX_DISTANCE',aJ,
aP)end elseif aL=='ESP_MAX_DISTANCE'then if aO>aP then aO=math.clamp(aP,100,1000
)applySlider('ESP_MEDIUM_DISTANCE',aI,aO)end if aN>aO then aN=math.clamp(aO,50,
500)applySlider('ESP_NEAR_DISTANCE',aH,aN)end if aQ>aP then aQ=math.clamp(aP,50,
2000)applySlider('ESP_OFFSCREEN_MAX_DISTANCE',aE,aQ)end elseif aL==
'ESP_OFFSCREEN_MAX_DISTANCE'then if aQ>aP then applySlider(
'ESP_OFFSCREEN_MAX_DISTANCE',aE,math.clamp(aP,50,2000))end else if aN>aO then aO
=math.clamp(aN,100,1000)applySlider('ESP_MEDIUM_DISTANCE',aI,aO)end if aO>aP
then aP=math.clamp(aO,100,2000)applySlider('ESP_MAX_DISTANCE',aJ,aP)end if aQ>aP
then aQ=math.clamp(aP,50,2000)applySlider('ESP_OFFSCREEN_MAX_DISTANCE',aE,aQ)end
end aK=false end X=clampLodDistances aH=createSlider(ab.ESP,'Near',
'ESP_NEAR_DISTANCE',{50,500},10,'st',100,
'Max studs for the Near LOD feature set',function(aL)clampLodDistances(
'ESP_NEAR_DISTANCE',aL)end)aI=createSlider(ab.ESP,'Medium','ESP_MEDIUM_DISTANCE'
,{100,1000},10,'st',250,'Max studs for the Medium LOD feature set',function(aL)
clampLodDistances('ESP_MEDIUM_DISTANCE',aL)end)aJ=createSlider(ab.ESP,'Max',
'ESP_MAX_DISTANCE',{100,2000},50,'st',500,
'Hard cutoff beyond which ESP stops rendering',function(aL)clampLodDistances(
'ESP_MAX_DISTANCE',aL)end)aE=createSlider(ab.ESP,'Off-Screen',
'ESP_OFFSCREEN_MAX_DISTANCE',{50,2000},25,'st',500,
'Max studs to draw off-screen arrows (capped by Max)',function(aL)
clampLodDistances('ESP_OFFSCREEN_MAX_DISTANCE',aL)end)syncOffscreenLock(v:Get(
'ESP_OFFSCREEN_POINT')~=false)ab.ESP:CreateDivider({text='LOD Tiers'})
createLodMatrix(ab.ESP)ab.ESP:CreateSection({name='Performance'})local aL
local function syncOcclusionLock(aM)setElementLocked(aL,not aM,
'Enable Occlusion Checking')end createToggle(ab.ESP,'Occlusion Checking',
'ESP_OCCLUSION',false,function(aM)v:Set('ESP_OCCLUSION',aM)syncOcclusionLock(aM
==true)end,'Raycast visibility checks to dim or hide occluded targets')aL=
createSlider(ab.ESP,'Occlusion Frequency','ESP_OCCLUSION_FREQUENCY',{1,20},1,
'frames',4,'Frames between raycast occlusion updates (higher = faster)')
syncOcclusionLock(v:Get('ESP_OCCLUSION')==true)end if not yieldTab()then return
end T:CreateSection({name='System'})ab.Settings=T:CreateTab({name='Settings',
icon=q.settings})ab.Settings:CreateSection({name='Interface'})createDropdown(ab.
Settings,'Current Theme','CurrentTheme',I,'default',false,function(aD)if type(aD
)=='string'and aD~=''and type(T.ChangeTheme)=='function'then pcall(T.ChangeTheme
,T,aD)end end)ab.Settings:CreateButton({name='Unload AXIOS',description=
'Tear down UI, scanners, and controller cleanly',callback=function()task.defer(
unloadAll)end})if task.delay then task.delay(5,function()if V and Y==0 then
flushBootAndConfig()end end)end end initializeLimbScanning()
initializeTeamScanning()initializePlayerScanning()buildUI()end)c.loading=false