local require=...;local a=type(cloneref)=='function'and cloneref or function(a)return a end local
b=type(getgenv)=='function'and getgenv()or _G b.uiLE=b.uiLE or{}local c=b.uiLE
local d=b.AXIOS_DEBUG==true local function trace(e)if d then print('[AXIOS] '..e
)end end if c.loading then return end c.loading=true local function 
clearDropdownRefs()c.targetLimbDropdown=nil c.whitelistTeamsDropdown=nil c.
blacklistTeamsDropdown=nil c.whitelistPlayersDropdown=nil c.
blacklistPlayersDropdown=nil c.npcDirsDropdown=nil end local function 
destroyActiveUI()clearDropdownRefs()local e=c.activeUI c.activeUI=nil c.
uiLibrary=nil if e and e.Window then pcall(e.Window.Unload,e.Window)end end
local aa,ab=pcall(function()local e=a(game:GetService('Players'))local f=a(game:
GetService('UserInputService'))local g=a(game:GetService('Teams'))local h=e.
LocalPlayer local i if not h then i=e:GetPropertyChangedSignal('LocalPlayer'):
Connect(function()h=e.LocalPlayer if h and i then i:Disconnect()i=nil end end)
end local j=require('core')local k=require('http')local l=require('icons')local
m='https://sirius.menu/gen2'local n='(no teams found)'local o=
'(no players online)'local p='(workspace fallback)'local q={'axios',
'limb-extender','players','npcs','chams','esp','settings'}c.limbExtender=j local
r={}local s if not c.limbExtender then return end if type(c._cleanupScanners)==
'function'then c._cleanupScanners()c._cleanupScanners=nil end destroyActiveUI()
if c.controller then pcall(c.controller.Destroy,c.controller)c.controller=nil
end local t=(function()local t,u=pcall(f.GetPlatform,f)if t and u then return u
==Enum.Platform.Windows or u==Enum.Platform.OSX or u==Enum.Platform.Linux or u==
Enum.Platform.UWP end return not f.TouchEnabled or f.KeyboardEnabled end)()
trace('ui: ctrl.new')local u=c.limbExtender.new(not t and{ESP=false}or nil)if
not u then return end c.controller=u trace('ui: ctrl ready')local function 
isControllerRunning()if type(u.IsRunning)=='function'then return u:IsRunning()
end return u._running==true end local function setLodFlag(v,w,x)u:Set(v,{[w]=x})
end local function safeRefreshDropdown(v,w,x)if not v then return end local y=(#
w>0)and w or{x}pcall(v.Refresh,v,y)end local function 
mergeSavedStringsIntoOptions(v,w,x,y)local z={}local A={}local function addList(
B)if type(B)~='table'then return end for C=1,#B do local D=B[C]if type(D)==
'string'and D~=''and D~=y and not A[D]then A[D]=true z[#z+1]=D end end end
addList(v)addList(w)addList(x)if#z==0 then z[1]=y end return z end local 
function normalizeSingleSelection(v)if type(v)=='table'then return v[1]end
return v end local function normalizeMultiSelection(v,w)local x={}if type(v)==
'table'then for y=1,#v do local z=v[y]if type(z)=='string'and z~=w then x[#x+1]=
z end end elseif type(v)=='string'and v~=w then x[1]=v end return x end local v=
{}local function getLowerCached(w)local x=v[w]if not x then x=string.lower(w)v[w
]=x end return x end local function ciComparator(w,x)return getLowerCached(w)<
getLowerCached(x)end local function createListScanner(w,x)local y={list={},set={
},queued=false}function y:RefreshNow()self.queued=false table.sort(self.list,w)
x(self.list,self.set)end function y:Schedule()if self.queued then return end
self.queued=true task.defer(function()self:RefreshNow()end)end function y:Insert
(z)if not z or self.set[z]then return false end self.set[z]=true self.list[#self
.list+1]=z return true end function y:Register(z)if self:Insert(z)then self:
Schedule()end end function y:Unregister(z)if not z or not self.set[z]then return
false end self.set[z]=nil local A=table.find(self.list,z)if A then table.remove(
self.list,A)self:Schedule()end return true end function y:Clear()table.clear(
self.list)table.clear(self.set)end return y end local w={}local x local y={
'Head','HumanoidRootPart','UpperTorso','LowerTorso','Torso','LeftUpperArm',
'LeftLowerArm','LeftHand','RightUpperArm','RightLowerArm','RightHand','Left Arm'
,'Right Arm','LeftUpperLeg','LeftLowerLeg','LeftFoot','RightUpperLeg',
'RightLowerLeg','RightFoot','Left Leg','Right Leg'}local z={}for A=1,#y do z[A]=
string.lower(y[A])end local function getLimbPriority(A)local B=w[A]if B then
return B end local C=getLowerCached(A)for D=1,#z do if string.find(C,z[D],1,true
)then w[A]=D return D end end w[A]=math.huge return math.huge end local function 
limbComparator(A,B)local C=getLimbPriority(A)local D=getLimbPriority(B)if C~=D
then return C<D end return getLowerCached(A)<getLowerCached(B)end local A=
createListScanner(limbComparator,function(A,B)local C=u:Get('TARGET_LIMB')if
type(C)=='string'and C~=''and not B[C]then local D=table.clone(A)table.insert(D,
1,C)safeRefreshDropdown(c.targetLimbDropdown,D,C)return end safeRefreshDropdown(
c.targetLimbDropdown,A,C or'Head')end)local function resolveValidLimbPath(B,C)
local D=B.Parent if D==C then return B.Name end local E=B.Name while D and D~=C
do if D:IsA('Accoutrement')or D:IsA('Tool')then return nil end E=D.Name..'.'..E
D=D.Parent end if D~=C then return nil end return E end local B=u:
NewConnectionManager()local function scanCharacter(C)if C and C==x and C.Parent
~=nil then return end B:Disconnect('CharDesc')x=C if not C then return end A:
Clear()local D={C}local E={''}local F=1 while F>0 do local G=D[F]local H=E[F]D[F
]=nil E[F]=nil F=F-1 local I=G:GetChildren()for J=1,#I do local K=I[J]if not K:
IsA('Accoutrement')and not K:IsA('Tool')then local L=K:IsA('BasePart')local M=L
or K:IsA('Model')or K:IsA('Folder')if M then local N=H==''and K.Name or(H..'.'..
K.Name)if L then A:Insert(N)end F=F+1 D[F]=K E[F]=N end end end end A:
RefreshNow()B:Connect(C.DescendantAdded,function(G)if not C.Parent or not G:IsA(
'BasePart')then return end if G.Parent==C and A.set[G.Name]then return end local
H=resolveValidLimbPath(G,C)if H then A:Register(H)end end,'CharDesc')end local 
function initializeLimbScanning()B:Disconnect('CharAdded')B:Disconnect(
'CharDesc')x=nil local C=u.ReferenceCharacterChanged if typeof(C)==
'RBXScriptSignal'then B:Connect(C,scanCharacter,'CharAdded')local D=u:
GetReferenceCharacter()if D then scanCharacter(D)end elseif h then B:Connect(h.
CharacterAdded,scanCharacter,'CharAdded')if h.Character then scanCharacter(h.
Character)end end end local C=createListScanner(ciComparator,function(C)
safeRefreshDropdown(c.whitelistTeamsDropdown,C,n)safeRefreshDropdown(c.
blacklistTeamsDropdown,C,n)end)local function initializeTeamScanning()B:
Disconnect('TeamsAdded')B:Disconnect('TeamsRemoved')C:Clear()local D=g:
GetChildren()for E=1,#D do local F=D[E]if F.ClassName=='Team'then C:Insert(F.
Name)end end C:RefreshNow()B:Connect(g.ChildAdded,function(E)if E.ClassName==
'Team'then C:Register(E.Name)end end,'TeamsAdded')B:Connect(g.ChildRemoved,
function(E)if E.ClassName=='Team'then C:Unregister(E.Name)end end,'TeamsRemoved'
)end local D={}local E={}local F=createListScanner(ciComparator,function(F)
safeRefreshDropdown(c.whitelistPlayersDropdown,F,o)safeRefreshDropdown(c.
blacklistPlayersDropdown,F,o)end)local function insertPlayer(G)if not G or G.
ClassName~='Player'then return false end local H=G.Name if D[H]then return false
end D[H]=G.UserId E[G.UserId]=H return F:Insert(H)end local function 
initializePlayerScanning()B:Disconnect('PlayerAdded')B:Disconnect(
'PlayerRemoving')F:Clear()table.clear(D)table.clear(E)local G=h local H=e:
GetPlayers()for I=1,#H do if H[I]~=G then insertPlayer(H[I])end end F:
RefreshNow()B:Connect(e.PlayerAdded,function(I)if I~=h and insertPlayer(I)then F
:Schedule()end end,'PlayerAdded')B:Connect(e.PlayerRemoving,function(I)if not I
or I.ClassName~='Player'then return end local J=I.Name if not D[J]then return
end D[J]=nil E[I.UserId]=nil F:Unregister(J)end,'PlayerRemoving')end c.
_cleanupScanners=function()if i and i.Connected then i:Disconnect()end i=nil B:
Destroy()x=nil end local function unloadAll()if type(c._cleanupScanners)==
'function'then c._cleanupScanners()c._cleanupScanners=nil end table.clear(v)
table.clear(w)destroyActiveUI()if c.controller then pcall(c.controller.Destroy,c
.controller)c.controller=nil end end local G={'ESMIRINGHOY',
'im filipino how could you tell','goddamn discrete structures','im ovulating',
'im a stupid skid','ching chang chong',"jenson's huang",'ts so overrated',
'yall this script is 3 years old'}local H={'default','cobalt','ember','amethyst'
,'frost','rose'}local I={'Bottom','Center','Mouse','Top'}local J={{label=
'Health',value='Health'},{label='Humanoid.Died',value='Died'}}local K={{label=
'Humanoid Only',value='Humanoid'},{label='Smart (No-Humanoid)',value='Smart'},{
label='All (Dirs Only)',value='All'}}local L={{label='None',value='none'},{label
='Different Team',value='different'},{label='Same Team',value='same'},{label=
'Whitelist',value='whitelist'},{label='Blacklist',value='blacklist'}}local M={{
label='Near',key='ESP_NEAR_FLAGS'},{label='Medium',key='ESP_MEDIUM_FLAGS'},{
label='Far',key='ESP_FAR_FLAGS'}}local N={{name='2D Box',field='Box'},{name=
'3D Box',field='Box3D'},{name='Tracer',field='Tracer'},{name='Skeleton',field=
'Skeleton'},{name='Health',field='Health'},{name='Label',field='Label'}}local 
function notifyActiveUI(O,P,Q,R)local S=c.activeUI local T=S and S.Window if not
T or T.unloaded then return end if R and type(T.Toast)=='function'then pcall(T.
Toast,T,{title=O,subtitle=P,icon=r.axios,duration=Q or 3.5})elseif type(T.Notify
)=='function'then pcall(T.Notify,T,{title=O,content=P,icon=r.axios,duration=Q or
4})end end local function buildLabeledDropdownOptions(O,P,Q)local R=table.
create(#O)local S={}local T=Q for U=1,#O do local V=O[U]R[U]=V.label S[V.label]=
V.value if V.value==P then T=V.label end end return R,S,T end local function 
trimPatternInput(O)return type(O)=='string'and string.match(O,'^%s*(.-)%s*$')or
''end local function buildUI()if not s then trace('ui: fetch rayfield')task.
wait()local O=k.Get(m)if not O then trace('ui: rayfield fetch nil')return end
trace('ui: compile rayfield ('..tostring(#O)..'B)')task.wait()s=k.Compile(O)end
local O=s if not O then trace('ui: rayfield compile nil')return end
destroyActiveUI()b.RAYFIELD_SECURE=true trace('ui: exec rayfield')task.wait()
local P,Q=pcall(O)if not(P and Q)then error('Failed to initialize Rayfield Gen2'
)end c.uiLibrary=Q trace('ui: icons preload')local R=l.Preload(q,0)for S,T in
pairs(R)do r[S]=T end trace('ui: CreateWindow')task.wait()local S=Q:
CreateWindow({name='AXIOS',subtitle=G[math.random(#G)],icon=r.axios,showName=
'AXIOS',showIcon=r.axios,theme='default',sidebarLayout=true,configuration={
autoSave=true,autoLoad=true,fileName='Configuration',customFolder=
'LimbExtenderConfigs'}})c.uiLibrary.Window=S c.activeUI={Window=S}local T=c.
activeUI local U=true local V local W local X=0 local function 
flushBootAndConfig()if c.activeUI~=T or u._destroyed then return end if X>0 then
return end trace('ui: flushBoot (modify='..tostring(V)..')')U=false if W then W(
)end if V~=nil then local Y=V V=nil u:Toggle(Y)end end local Y=S.Load if type(Y)
=='function'then S.Load=function(Z,...)if Z==S then X=X+1 U=true local _,aa=
pcall(Y,Z,...)X=X-1 task.defer(flushBootAndConfig)if not _ then error(aa)end
return aa end return Y(Z,...)end end local aa=S.Show if type(aa)=='function'then
S.Show=function(Z,...)if Z==S and U then task.defer(flushBootAndConfig)end
return aa(Z,...)end end local function setElementLocked(Z,_,ab)if not Z then
return end if _ and type(Z.Lock)=='function'then pcall(Z.Lock,Z,ab)elseif not _
and type(Z.Unlock)=='function'then pcall(Z.Unlock,Z)end end local function 
createToggle(ab,Z,_,ac,ad,ae)local af=u:Get(_)local ag=af~=nil and(af==true)or(
ac==true)return ab:CreateToggle({name=Z,description=ae,flag=_,value=ag,callback=
ad or function(ah)u:Set(_,ah)end})end local function createSlider(ab,ac,ad,ae,af
,ag,ah,Z,_)local ai=u:Get(ad)local aj=ai~=nil and ai or(ah~=nil and ah or ae[1])
return ab:CreateSlider({name=ac,description=Z,flag=ad,value=aj,range=ae,
increment=af,suffix=ag or'',callback=_ or function(ak)u:Set(ad,ak)end})end local 
function createColorPicker(ab,ac,ad,ae)return ab:CreateColorPicker({name=ac,
description=ae,flag=ad,color=u:Get(ad)or Color3.new(1,1,1),callback=function(af)
u:Set(ad,af)end})end local function createDropdown(ab,ac,ad,ae,af,ag,ah,ai,aj)
local ak=ag and function(ak)ah(normalizeMultiSelection(ak,ai))end or function(ak
)ah(normalizeSingleSelection(ak))end return ab:CreateDropdown({name=ac,
description=aj,flag=ad,options=ae,value=af,multiSelect=ag or false,callback=ak})
end local function createToggleRow(ab,ac)local ad=table.create(#ac)local ae=ab
if type(ab.CreateGroup)=='function'then local af,ag=pcall(ab.CreateGroup,ab,{
direction='row'})if af and ag and type(ag.CreateToggle)=='function'then ae=ag
end end for af=1,#ac do local ag=ac[af]ad[af]=createToggle(ae,ag.name,ag.flag,ag
.default,ag.callback,ag.description)end return ad end local function 
createButtonRow(ab,ac)local ad=ab if type(ab.CreateGroup)=='function'then local
ae,af=pcall(ab.CreateGroup,ab,{direction='row'})if ae and af and type(af.
CreateButton)=='function'then ad=af end end for ae=1,#ac do ad:CreateButton(ac[
ae])end end local function createLodMatrix(ab)local ac,ad=pcall(ab.CreateGroup,
ab,{direction='row'})if not(ac and ad and type(ad.CreateGroup)=='function')then
return end for ae=1,#M do local af=M[ae]local ag=af.key local ah=u:Get(ag)local
ai=type(ah)=='table'local aj,ak=pcall(ad.CreateGroup,ad,{direction='column'})if
aj and ak and type(ak.CreateToggle)=='function'then ak:CreateSection({name=af.
label})for Z=1,#N do local _=N[Z]local al=_.field createToggle(ak,_.name,ag..'_'
..al,ai and ah[al]==true,function(am)setLodFlag(ag,al,am)end)end end end end
local ab={}local function yieldTab()task.wait()return c.activeUI==T and not u.
_destroyed end trace('ui: tab Hitbox')S:CreateSection({name='Extender'})ab.
Hitbox=S:CreateTab({name='Hitbox',icon=r['limb-extender']})ab.Players=S:
CreateTab({name='Players',icon=r.players})ab.NPCs=S:CreateTab({name='NPCs',icon=
r.npcs})ab.Hitbox:CreateSection({name='Control'})local ac=createToggle(ab.Hitbox
,'Modify Limbs','ModifyLimbs',isControllerRunning(),function(ac)local ad=(ac==
true)if U then V=ad return end u:Toggle(ad)end)ab.Hitbox:CreateKeybind({name=
'Toggle Keybind',flag='ToggleKeybind',value=Enum.KeyCode.L,hold=false,callback=
function()local ad=(U and V~=nil)and V or isControllerRunning()local ae=not ad
if U then V=ae end if ac then if type(ac.Set)=='function'then ac:Set(ae)elseif
type(ac.SetValue)=='function'then ac:SetValue(ae)end end if not U and
isControllerRunning()~=ae then u:Toggle(ae)end end})ab.Hitbox:CreateSection({
name='Limb'})local ad=u:Get('TARGET_LIMB')or'Head'local ae=#A.list>0 and table.
clone(A.list)or{ad}if not A.set[ad]and ae[1]~=ad then table.insert(ae,1,ad)end c
.targetLimbDropdown=createDropdown(ab.Hitbox,'Target Limb','TARGET_LIMB',ae,ad,
false,function(af)if type(af)=='string'and af~=''then u:Set('TARGET_LIMB',af)end
end)createSlider(ab.Hitbox,'Limb Size','LIMB_SIZE',{1,30},0.5,'',15)
createSlider(ab.Hitbox,'Limb Transparency','LIMB_TRANSPARENCY',{0,1},0.05,'',0.7
)createToggle(ab.Hitbox,'Limb CanTouch','LIMB_CAN_TOUCH',false)ab.Hitbox:
CreateDivider({text='Scaling'})ab.Hitbox:CreateSection({name='Proximity Shrink'}
)local af,ag local function syncShrinkLocks(ah)setElementLocked(af,not ah,
'Enable Proximity Shrink')setElementLocked(ag,not ah,'Enable Proximity Shrink')
end createToggle(ab.Hitbox,'Shrink Enabled','DYNAMIC_SCALE_ENABLED',true,
function(ah)u:Set('DYNAMIC_SCALE_ENABLED',ah)syncShrinkLocks(ah==true)end,
[[Automatically scale down extended limbs when targets get close]])af=
createSlider(ab.Hitbox,'Shrink Range','DYNAMIC_SCALE_RANGE_MULT',{0.2,5},0.1,'x'
,1.5,'Multiplier on limb size controlling when shrink begins')ag=createSlider(ab
.Hitbox,'Update Rate','DYNAMIC_SCALE_UPDATE_RATE',{5,60},1,'Hz',8,
'How often proximity scaling recalculates per second')syncShrinkLocks(u:Get(
'DYNAMIC_SCALE_ENABLED')~=false)ab.Hitbox:CreateDivider({text='Targeting'})ab.
Hitbox:CreateSection({name='Target Rules'})local ah local function syncDeathLock
(ai)setElementLocked(ah,not ai,'Enable Ignore Dead Targets')end createToggleRow(
ab.Hitbox,{{name='ForceField Check',flag='FORCEFIELD_CHECK',default=false},{name
='Ignore Dead Targets',flag='STOP_TRACKING_ON_DEATH',default=true,callback=
function(ai)u:Set('STOP_TRACKING_ON_DEATH',ai)syncDeathLock(ai==true)end}})local
ai,aj,ak=buildLabeledDropdownOptions(J,u:Get('DEATH_DETECT_METHOD')or'Health',
'Health')ah=createDropdown(ab.Hitbox,'Death Detection','DEATH_DETECT_METHOD',ai,
ak,false,function(al)u:Set('DEATH_DETECT_METHOD',aj[al]or'Health')end,nil,
[[Choose whether dead targets are detected via Health == 0 or Humanoid.Died]])
syncDeathLock(u:Get('STOP_TRACKING_ON_DEATH')~=false)if not yieldTab()then
return end trace('ui: tab Players')ab.Players:CreateSection({name='Players'})
createToggle(ab.Players,'Players','PLAYER_ENABLED',true)if#F.list==0 and next(D)
==nil then initializePlayerScanning()end local function filterOnlinePlayerNames(
al)if type(al)~='table'then return{}end local am,Z={},{}for _=1,#al do local an=
al[_]local ao=type(an)=='number'and E[an]or(type(an)=='string'and D[an]~=nil and
an or nil)if ao and not Z[ao]then Z[ao]=true am[#am+1]=ao end end return am end
local function buildUpdatedPlayerEntries(al)local am,an={},{}for ao=1,#al do
local Z=al[ao]local _=D[Z]if _ then if not an[_]then an[_]=true am[#am+1]=_ end
elseif type(Z)=='string'and Z~=''and Z~=o then am[#am+1]=Z end end return am end
local al=filterOnlinePlayerNames(u:Get('PLAYER_WHITELIST'))local am=
filterOnlinePlayerNames(u:Get('PLAYER_BLACKLIST'))local an=#F.list>0 and table.
clone(F.list)or{o}c.whitelistPlayersDropdown=createDropdown(ab.Players,
'Whitelist Players','PLAYER_WHITELIST_DROPDOWN',an,al,true,function(ao)u:Set(
'PLAYER_WHITELIST',buildUpdatedPlayerEntries(ao))end,o)c.
blacklistPlayersDropdown=createDropdown(ab.Players,'Blacklist Players',
'PLAYER_BLACKLIST_DROPDOWN',an,am,true,function(ao)u:Set('PLAYER_BLACKLIST',
buildUpdatedPlayerEntries(ao))end,o)ab.Players:CreateSection({name='Teams'})
local function syncTeamLocks(ao)setElementLocked(c.whitelistTeamsDropdown,ao~=
'whitelist','Set Team Filter to Whitelist')setElementLocked(c.
blacklistTeamsDropdown,ao~='blacklist','Set Team Filter to Blacklist')end local
ao,Z,_=buildLabeledDropdownOptions(L,u:Get('TEAM_MODE')or'none','None')
createDropdown(ab.Players,'Team Filter','TEAM_MODE',ao,_,false,function(ap)local
aq=Z[ap]or'none'u:Set('TEAM_MODE',aq)syncTeamLocks(aq)end,nil,
'Filter targets by team relation, whitelist, or blacklist')local ap=u:Get(
'TEAM_WHITELIST')or{}local aq=u:Get('TEAM_BLACKLIST')or{}local ar=
mergeSavedStringsIntoOptions(C.list,ap,aq,n)c.whitelistTeamsDropdown=
createDropdown(ab.Players,'Whitelist Teams','TEAM_WHITELIST_DROPDOWN',ar,ap,true
,function(as)u:Set('TEAM_WHITELIST',as)end,n)c.blacklistTeamsDropdown=
createDropdown(ab.Players,'Blacklist Teams','TEAM_BLACKLIST_DROPDOWN',ar,aq,true
,function(as)u:Set('TEAM_BLACKLIST',as)end,n)syncTeamLocks(u:Get('TEAM_MODE')or
'none')if not yieldTab()then return end trace('ui: tab NPCs')ab.NPCs:
CreateSection({name='Detection'})createToggle(ab.NPCs,'NPCs','NPC_ENABLED',false
)local as,at,au=buildLabeledDropdownOptions(K,u:Get('NPC_DETECTION_MODE')or
'Humanoid','Humanoid Only')createDropdown(ab.NPCs,'NPC Detection',
'NPC_DETECTION_MODE',as,au,false,function(av)u:Set('NPC_DETECTION_MODE',at[av]or
'Humanoid')end,nil,
[[Choose how NPCs are detected: Humanoid Only, Smart heuristics, or All models in explicit NPC Directories]]
)ab.NPCs:CreateSection({name='Directories'})local av={}local aw=false local 
function getStringDirectories()local ax=u:GetDirectories()local ay={}for az=1,#
ax do if type(ax[az])=='string'and ax[az]~=''then ay[#ay+1]=ax[az]end end return
ay end local function addKnownNpcDir(ax)if type(ax)=='string'and ax~=''and not
table.find(av,ax)then av[#av+1]=ax end end local ax=getStringDirectories()for ay
=1,#ax do addKnownNpcDir(ax[ay])end local function syncNpcDirDropdown()if not c.
npcDirsDropdown then return end local ay=getStringDirectories()for az=1,#ay do
addKnownNpcDir(ay[az])end local az=(#av>0)and av or{p}local aA=(#ay>0)and ay or{
p}aw=true pcall(c.npcDirsDropdown.Refresh,c.npcDirsDropdown,az)if type(c.
npcDirsDropdown.Set)=='function'then pcall(c.npcDirsDropdown.Set,c.
npcDirsDropdown,aA)end aw=false end local ay=#av>0 and av or{p}local az=#ax>0
and ax or{p}c.npcDirsDropdown=createDropdown(ab.NPCs,'NPC Directories',nil,ay,az
,true,function(aA)if aw then return end local aB=type(aA)=='table'and aA or{}
local aC={}for aD=1,#aB do aC[aB[aD] ]=true end local aD=getStringDirectories()
local aE={}for aF=1,#aD do aE[aD[aF] ]=true end for aF=1,#aD do if not aC[aD[aF]
]then u:RemoveDirectory(aD[aF])end end for aF=1,#aB do if not aE[aB[aF] ]then u:
AddDirectory(aB[aF])end end if#aB==0 and#av==0 and type(c.npcDirsDropdown.Set)==
'function'then aw=true pcall(c.npcDirsDropdown.Set,c.npcDirsDropdown,{p})aw=
false end end,p,
[[Checked folders are actively scanned; uncheck all for workspace fallback]])
local aA local aB=false local function clearAddNpcDirInput()if aA and type(aA.
Set)=='function'then aB=true pcall(aA.Set,aA,'')aB=false end end aA=ab.NPCs:
CreateInput({name='Add NPC Directory',description=
[[Dot-separated path to an NPC container (e.g. Workspace.NPCs)]],value='',
placeholder='e.g. Workspace.NPCs',callback=function(aC)if aB then return end
local aD=trimPatternInput(aC)if aD==''then return end local aE=u:
NormalizeDirectoryPath(aD)if aE==''then notifyActiveUI('NPC Directory',
'Invalid directory path',3,true)return end if table.find(getStringDirectories(),
aE)then clearAddNpcDirInput()notifyActiveUI('NPC Directory','Already active: '..
aE,3,true)return end addKnownNpcDir(aE)u:AddDirectory(aE)syncNpcDirDropdown()
clearAddNpcDirInput()notifyActiveUI('NPC Directory','Added '..aE,3,true)end})
createButtonRow(ab.NPCs,{{name='Remove Selected Directories',description=
'Delete checked folders from the NPC directory list',callback=function()local aC
=getStringDirectories()if#aC==0 then notifyActiveUI('NPC Directory',
'No active directories selected to remove',3,true)return end local aD={}for aE=1
,#aC do aD[aC[aE] ]=true u:RemoveDirectory(aC[aE])end for aE=#av,1,-1 do if aD[
av[aE] ]then table.remove(av,aE)end end syncNpcDirDropdown()notifyActiveUI(
'NPC Directory','Removed '..tostring(#aC)..' directory(s)',3,true)end},{name=
'Clear Custom Directories',description=
'Reset NPC scan list back to workspace fallback',callback=function()local aC=
getStringDirectories()if#aC==0 and#av==0 then syncNpcDirDropdown()
notifyActiveUI('NPC Directory','No custom directories to clear',3,true)return
end for aD=1,#aC do u:RemoveDirectory(aC[aD])end table.clear(av)
syncNpcDirDropdown()notifyActiveUI('NPC Directory',
'Cleared custom NPC directories',3,true)end}})if not yieldTab()then return end
trace('ui: tab Chams')S:CreateSection({name='Visuals'})ab.Chams=S:CreateTab({
name='Chams',icon=r.chams})ab.Chams:CreateSection({name='Highlight'})
createToggleRow(ab.Chams,{{name='Chams Enabled',flag='CHAMS',default=false},{
name='Always On Top',flag='CHAMS_ALWAYS_ON_TOP',default=false,description=
'Render chams highlights through walls and geometry'}})ab.Chams:CreateSection({
name='Colors'})local function createChamsColorPicker(aC,aD,aE,aF,aG)local aH=u:
Get(aE)ab.Chams:CreateColorPicker({name=aC,description=aG,flag=aD,color=u:Get(aD
)or aF,alpha=1-(aH~=nil and aH or 0.5),callback=function(aI,aJ)if typeof(aI)==
'Color3'then u:Set(aD,aI)end if type(aJ)=='number'then u:Set(aE,math.clamp(1-aJ,
0,1))end end})end createChamsColorPicker('Fill Color','CHAMS_FILL_COLOR',
'CHAMS_FILL_TRANSPARENCY',Color3.fromRGB(255,255,0),
'Highlight fill tint and opacity')createChamsColorPicker('Outline Color',
'CHAMS_OUTLINE_COLOR','CHAMS_OUTLINE_TRANSPARENCY',Color3.fromRGB(255,255,255),
'Highlight outline tint and opacity')if t then if not yieldTab()then return end
trace('ui: tab ESP')ab.ESP=S:CreateTab({name='ESP',icon=r.esp})ab.ESP:
CreateSection({name='General'})createToggle(ab.ESP,'Enabled','ESP',true)local aC
,aD local function syncTracerLock(aE)setElementLocked(aC,not aE,'Enable Tracer')
end local function syncOffscreenLock(aE)setElementLocked(aD,not aE,
'Enable Off-Screen Arrow')end ab.ESP:CreateSection({name='Elements'})
createToggleRow(ab.ESP,{{name='2D Box',flag='ESP_BOX',default=true},{name=
'3D Box',flag='ESP_BOX3D',default=false}})createToggleRow(ab.ESP,{{name='Tracer'
,flag='ESP_TRACER',default=true,callback=function(aE)u:Set('ESP_TRACER',aE)
syncTracerLock(aE==true)end},{name='Skeleton',flag='ESP_SKELETON',default=true}}
)createToggleRow(ab.ESP,{{name='Health',flag='ESP_HEALTH',default=true},{name=
'Label',flag='ESP_LABEL',default=true}})createToggleRow(ab.ESP,{{name=
'Distance Tag',flag='ESP_DISTANCE',default=false},{name='Off-Screen Arrow',flag=
'ESP_OFFSCREEN_POINT',default=true,callback=function(aE)u:Set(
'ESP_OFFSCREEN_POINT',aE)syncOffscreenLock(aE==true)end}})local aE=u:Get(
'ESP_TRACER_ORIGIN')local aF=(type(aE)=='string'and table.find(I,aE))and aE or
'Bottom'aC=createDropdown(ab.ESP,'Tracer Origin','ESP_TRACER_ORIGIN',I,aF,false,
function(aG)if type(aG)=='string'and aG~=''then u:Set('ESP_TRACER_ORIGIN',aG)end
end)syncTracerLock(u:Get('ESP_TRACER')~=false)if not yieldTab()then return end
ab.ESP:CreateSection({name='Styling'})createColorPicker(ab.ESP,'Box / Tracer',
'ESP_COLOR')createColorPicker(ab.ESP,'3D Box','ESP_BOX3D_COLOR')
createColorPicker(ab.ESP,'Skeleton','ESP_SKELETON_COLOR')createColorPicker(ab.
ESP,'Health (Full)','ESP_HEALTH_COLOR')createColorPicker(ab.ESP,'Health (Empty)'
,'ESP_EMPTY_COLOR')createColorPicker(ab.ESP,'Text','ESP_TEXT_COLOR')
createSlider(ab.ESP,'Text Size','ESP_TEXT_SIZE',{8,32},1,'px',16)ab.ESP:
CreateDivider({text='Level of Detail'})ab.ESP:CreateSection({name=
'Distance Thresholds'})if type(ab.ESP.CreateText)=='function'then ab.ESP:
CreateText({name='Level of Detail (LOD)',text=
[[Targets within Near use Near. Between Near and Medium uses Medium. Beyond Medium up to Max uses Far.]]
})end local aG,aH,aI local aJ=false local function applySlider(aK,aL,aM)u:Set(aK
,aM)if not aL then return end if type(aL.Set)=='function'then pcall(aL.Set,aL,aM
)elseif type(aL.SetValue)=='function'then pcall(aL.SetValue,aL,aM)end end local 
function clampLodDistances(aK,aL)if aK~=nil then u:Set(aK,aL)end if U or aJ then
return end aJ=true local aM=tonumber(u:Get('ESP_NEAR_DISTANCE'))or 100 local aN=
tonumber(u:Get('ESP_MEDIUM_DISTANCE'))or 250 local aO=tonumber(u:Get(
'ESP_MAX_DISTANCE'))or 500 local aP=tonumber(u:Get('ESP_OFFSCREEN_MAX_DISTANCE')
)or 500 if aK=='ESP_NEAR_DISTANCE'then if aM>aN then aN=math.clamp(aM,100,1000)
applySlider('ESP_MEDIUM_DISTANCE',aH,aN)end if aN>aO then aO=math.clamp(aN,100,
2000)applySlider('ESP_MAX_DISTANCE',aI,aO)end elseif aK=='ESP_MEDIUM_DISTANCE'
then if aN<aM then aM=math.clamp(aN,50,500)applySlider('ESP_NEAR_DISTANCE',aG,aM
)end if aN>aO then aO=math.clamp(aN,100,2000)applySlider('ESP_MAX_DISTANCE',aI,
aO)end elseif aK=='ESP_MAX_DISTANCE'then if aN>aO then aN=math.clamp(aO,100,1000
)applySlider('ESP_MEDIUM_DISTANCE',aH,aN)end if aM>aN then aM=math.clamp(aN,50,
500)applySlider('ESP_NEAR_DISTANCE',aG,aM)end if aP>aO then aP=math.clamp(aO,50,
2000)applySlider('ESP_OFFSCREEN_MAX_DISTANCE',aD,aP)end elseif aK==
'ESP_OFFSCREEN_MAX_DISTANCE'then if aP>aO then applySlider(
'ESP_OFFSCREEN_MAX_DISTANCE',aD,math.clamp(aO,50,2000))end else if aM>aN then aN
=math.clamp(aM,100,1000)applySlider('ESP_MEDIUM_DISTANCE',aH,aN)end if aN>aO
then aO=math.clamp(aN,100,2000)applySlider('ESP_MAX_DISTANCE',aI,aO)end if aP>aO
then aP=math.clamp(aO,50,2000)applySlider('ESP_OFFSCREEN_MAX_DISTANCE',aD,aP)end
end aJ=false end W=clampLodDistances aG=createSlider(ab.ESP,'Near',
'ESP_NEAR_DISTANCE',{50,500},10,'st',100,
'Max studs for the Near LOD feature set',function(aK)clampLodDistances(
'ESP_NEAR_DISTANCE',aK)end)aH=createSlider(ab.ESP,'Medium','ESP_MEDIUM_DISTANCE'
,{100,1000},10,'st',250,'Max studs for the Medium LOD feature set',function(aK)
clampLodDistances('ESP_MEDIUM_DISTANCE',aK)end)aI=createSlider(ab.ESP,'Max',
'ESP_MAX_DISTANCE',{100,2000},50,'st',500,
'Hard cutoff beyond which ESP stops rendering',function(aK)clampLodDistances(
'ESP_MAX_DISTANCE',aK)end)aD=createSlider(ab.ESP,'Off-Screen',
'ESP_OFFSCREEN_MAX_DISTANCE',{50,2000},25,'st',500,
'Max studs to draw off-screen arrows (capped by Max)',function(aK)
clampLodDistances('ESP_OFFSCREEN_MAX_DISTANCE',aK)end)syncOffscreenLock(u:Get(
'ESP_OFFSCREEN_POINT')~=false)if not yieldTab()then return end ab.ESP:
CreateDivider({text='LOD Tiers'})createLodMatrix(ab.ESP)ab.ESP:CreateSection({
name='Performance'})local aK local function syncOcclusionLock(aL)
setElementLocked(aK,not aL,'Enable Occlusion Checking')end createToggle(ab.ESP,
'Occlusion Checking','ESP_OCCLUSION',false,function(aL)u:Set('ESP_OCCLUSION',aL)
syncOcclusionLock(aL==true)end,
'Raycast visibility checks to dim or hide occluded targets')aK=createSlider(ab.
ESP,'Occlusion Frequency','ESP_OCCLUSION_FREQUENCY',{1,20},1,'frames',4,
'Frames between raycast occlusion updates (higher = faster)')syncOcclusionLock(u
:Get('ESP_OCCLUSION')==true)end if not yieldTab()then return end trace(
'ui: tab Settings')S:CreateSection({name='System'})ab.Settings=S:CreateTab({name
='Settings',icon=r.settings})ab.Settings:CreateSection({name='Interface'})
createDropdown(ab.Settings,'Current Theme','CurrentTheme',H,'default',false,
function(aC)if type(aC)=='string'and aC~=''and type(S.ChangeTheme)=='function'
then pcall(S.ChangeTheme,S,aC)end end)ab.Settings:CreateButton({name=
'Unload AXIOS',description='Tear down UI, scanners, and controller cleanly',
callback=function()task.defer(unloadAll)end})trace('ui: buildUI done')if task.
delay then task.delay(5,function()if U and X==0 then flushBootAndConfig()end end
)end end initializeLimbScanning()initializeTeamScanning()
initializePlayerScanning()buildUI()end)c.loading=false