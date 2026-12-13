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
q={}local r if not c.limbExtender then return end if type(c._cleanupScanners)==
'function'then c._cleanupScanners()c._cleanupScanners=nil end destroyActiveUI()
if c.controller then pcall(c.controller.Destroy,c.controller)c.controller=nil
end local s=(function()local s,t=pcall(e.GetPlatform,e)if s and t then return t
==Enum.Platform.Windows or t==Enum.Platform.OSX or t==Enum.Platform.Linux or t==
Enum.Platform.UWP end return not e.TouchEnabled or e.KeyboardEnabled end)()local
t=c.limbExtender.new(not s and{ESP=false}or nil)if not t then return end c.
controller=t local function isControllerRunning()if type(t.IsRunning)==
'function'then return t:IsRunning()end return t._running==true end
local function setLodFlag(u,v,w)t:Set(u,{[v]=w})end local function
safeRefreshDropdown(u,v,w)if not u then return end local x=(#v>0)and v or{w}
pcall(u.Refresh,u,x)end local function mergeSavedStringsIntoOptions(u,v,w,x)
local y={}local z={}local function addList(A)if type(A)~='table'then return end
for B=1,#A do local C=A[B]if type(C)=='string'and C~=''and C~=x and not z[C]then
z[C]=true y[#y+1]=C end end end addList(u)addList(v)addList(w)if#y==0 then y[1]=
x end return y end local function normalizeSingleSelection(u)if type(u)=='table'
then return u[1]end return u end local function normalizeMultiSelection(u,v)
local w={}if type(u)=='table'then for x=1,#u do local y=u[x]if type(y)=='string'
and y~=v then w[#w+1]=y end end elseif type(u)=='string'and u~=v then w[1]=u end
return w end local u={}local function getLowerCached(v)local w=u[v]if not w then
w=string.lower(v)u[v]=w end return w end local function ciComparator(v,w)return
getLowerCached(v)<getLowerCached(w)end local function createListScanner(v,w)
local x={list={},set={},queued=false}function x:RefreshNow()self.queued=false
table.sort(self.list,v)w(self.list,self.set)end function x:Schedule()if self.
queued then return end self.queued=true task.defer(function()self:RefreshNow()
end)end function x:Insert(y)if not y or self.set[y]then return false end self.
set[y]=true self.list[#self.list+1]=y return true end function x:Register(y)if
self:Insert(y)then self:Schedule()end end function x:Unregister(y)if not y or
not self.set[y]then return false end self.set[y]=nil local z=table.find(self.
list,y)if z then table.remove(self.list,z)self:Schedule()end return true end
function x:Clear()table.clear(self.list)table.clear(self.set)end return x end
local v={}local w local x={'Head','HumanoidRootPart','UpperTorso','LowerTorso',
'Torso','LeftUpperArm','LeftLowerArm','LeftHand','RightUpperArm','RightLowerArm'
,'RightHand','Left Arm','Right Arm','LeftUpperLeg','LeftLowerLeg','LeftFoot',
'RightUpperLeg','RightLowerLeg','RightFoot','Left Leg','Right Leg'}local y={}for
z=1,#x do y[z]=string.lower(x[z])end local function getLimbPriority(z)local A=v[
z]if A then return A end local B=getLowerCached(z)for C=1,#y do if string.find(B
,y[C],1,true)then v[z]=C return C end end v[z]=math.huge return math.huge end
local function limbComparator(z,A)local B=getLimbPriority(z)local C=
getLimbPriority(A)if B~=C then return B<C end return getLowerCached(z)<
getLowerCached(A)end local z=createListScanner(limbComparator,function(z,A)local
B=t:Get('TARGET_LIMB')if type(B)=='string'and B~=''and not A[B]then local C=
table.clone(z)table.insert(C,1,B)safeRefreshDropdown(c.targetLimbDropdown,C,B)
return end safeRefreshDropdown(c.targetLimbDropdown,z,B or'Head')end)
local function resolveValidLimbPath(A,B)local C=A.Parent if C==B then return A.
Name end local D=A.Name while C and C~=B do if C:IsA('Accoutrement')or C:IsA(
'Tool')then return nil end D=C.Name..'.'..D C=C.Parent end if C~=B then return
nil end return D end local A=t:NewConnectionManager()local function
scanCharacter(B)if B and B==w and B.Parent~=nil then return end A:Disconnect(
'CharDesc')w=B if not B then return end z:Clear()local C={B}local D={''}local E=
1 while E>0 do local F=C[E]local G=D[E]C[E]=nil D[E]=nil E=E-1 local H=F:
GetChildren()for I=1,#H do local J=H[I]if not J:IsA('Accoutrement')and not J:
IsA('Tool')then local K=J:IsA('BasePart')local L=K or J:IsA('Model')or J:IsA(
'Folder')if L then local M=G==''and J.Name or(G..'.'..J.Name)if K then z:Insert(
M)end E=E+1 C[E]=J D[E]=M end end end end z:RefreshNow()A:Connect(B.
DescendantAdded,function(F)if not B.Parent or not F:IsA('BasePart')then return
end if F.Parent==B and z.set[F.Name]then return end local G=
resolveValidLimbPath(F,B)if G then z:Register(G)end end,'CharDesc')end
local function initializeLimbScanning()A:Disconnect('CharAdded')A:Disconnect(
'CharDesc')w=nil local B=t.ReferenceCharacterChanged if typeof(B)==
'RBXScriptSignal'then A:Connect(B,scanCharacter,'CharAdded')local C=t:
GetReferenceCharacter()if C then scanCharacter(C)end elseif g then A:Connect(g.
CharacterAdded,scanCharacter,'CharAdded')if g.Character then scanCharacter(g.
Character)end end end local B=createListScanner(ciComparator,function(B)
safeRefreshDropdown(c.whitelistTeamsDropdown,B,m)safeRefreshDropdown(c.
blacklistTeamsDropdown,B,m)end)local function initializeTeamScanning()A:
Disconnect('TeamsAdded')A:Disconnect('TeamsRemoved')B:Clear()local C=f:
GetChildren()for D=1,#C do local E=C[D]if E.ClassName=='Team'then B:Insert(E.
Name)end end B:RefreshNow()A:Connect(f.ChildAdded,function(D)if D.ClassName==
'Team'then B:Register(D.Name)end end,'TeamsAdded')A:Connect(f.ChildRemoved,
function(D)if D.ClassName=='Team'then B:Unregister(D.Name)end end,'TeamsRemoved'
)end local C={}local D={}local E=createListScanner(ciComparator,function(E)
safeRefreshDropdown(c.whitelistPlayersDropdown,E,n)safeRefreshDropdown(c.
blacklistPlayersDropdown,E,n)end)local function insertPlayer(F)if not F or F.
ClassName~='Player'then return false end local G=F.Name if C[G]then return false
end C[G]=F.UserId D[F.UserId]=G return E:Insert(G)end local function
initializePlayerScanning()A:Disconnect('PlayerAdded')A:Disconnect(
'PlayerRemoving')E:Clear()table.clear(C)table.clear(D)local F=g local G=d:
GetPlayers()for H=1,#G do if G[H]~=F then insertPlayer(G[H])end end E:
RefreshNow()A:Connect(d.PlayerAdded,function(H)if H~=g and insertPlayer(H)then E
:Schedule()end end,'PlayerAdded')A:Connect(d.PlayerRemoving,function(H)if not H
or H.ClassName~='Player'then return end local I=H.Name if not C[I]then return
end C[I]=nil D[H.UserId]=nil E:Unregister(I)end,'PlayerRemoving')end c.
_cleanupScanners=function()if h and h.Connected then h:Disconnect()end h=nil A:
Destroy()w=nil end local function unloadAll()if type(c._cleanupScanners)==
'function'then c._cleanupScanners()c._cleanupScanners=nil end table.clear(u)
table.clear(v)destroyActiveUI()if c.controller then pcall(c.controller.Destroy,c
.controller)c.controller=nil end end local F={'ESMIRINGHOY',
'im filipino how could you tell','goddamn discrete structures','im ovulating',
'im a stupid skid','ching chang chong',"jenson's huang",'ts so overrated',
'yall this script is 3 years old'}local G={'default','cobalt','ember','amethyst'
,'frost','rose'}local H={'Bottom','Center','Mouse','Top'}local I={{label=
'Health',value='Health'},{label='Humanoid.Died',value='Died'}}local J={{label=
'Humanoid Only',value='Humanoid'},{label='Smart (No-Humanoid)',value='Smart'},{
label='All (Dirs Only)',value='All'}}local K={{label='None',value='none'},{label
='Different Team',value='different'},{label='Same Team',value='same'},{label=
'Whitelist',value='whitelist'},{label='Blacklist',value='blacklist'}}local L={{
label='Near',key='ESP_NEAR_FLAGS'},{label='Medium',key='ESP_MEDIUM_FLAGS'},{
label='Far',key='ESP_FAR_FLAGS'}}local M={{name='2D Box',field='Box'},{name=
'3D Box',field='Box3D'},{name='Tracer',field='Tracer'},{name='Skeleton',field=
'Skeleton'},{name='Health',field='Health'},{name='Label',field='Label'}}
local function notifyActiveUI(N,O,P,Q)local R=c.activeUI local S=R and R.Window
if not S or S.unloaded then return end if Q and type(S.Toast)=='function'then
pcall(S.Toast,S,{title=N,subtitle=O,icon=q.axios,duration=P or 3.5})elseif type(
S.Notify)=='function'then pcall(S.Notify,S,{title=N,content=O,icon=q.axios,
duration=P or 4})end end local function buildLabeledDropdownOptions(N,O,P)local
Q=table.create(#N)local R={}local S=P for T=1,#N do local U=N[T]Q[T]=U.label R[U
.label]=U.value if U.value==O then S=U.label end end return Q,R,S end
local function trimPatternInput(N)return type(N)=='string'and string.match(N,
'^%s*(.-)%s*$')or''end local function buildUI()if not r then task.wait()local N=
j.Get(l)if not N then return end task.wait()r=j.Compile(N)end local N=r if not N
then return end destroyActiveUI()b.RAYFIELD_SECURE=true task.wait()local O,P=
pcall(N)if not(O and P)then error('Failed to initialize Rayfield Gen2')end c.
uiLibrary=P local Q=k.Preload(p,0)for R,S in pairs(Q)do q[R]=S end task.wait()
local R=P:CreateWindow({name='AXIOS',subtitle=F[math.random(#F)],icon=q.axios,
showName='AXIOS',showIcon=q.axios,theme='default',sidebarLayout=true,
configuration={autoSave=true,autoLoad=true,fileName='Configuration',customFolder
='LimbExtenderConfigs'}})c.uiLibrary.Window=R c.activeUI={Window=R}local S=c.
activeUI local T=true local U local V local W=0 local function
flushBootAndConfig()if c.activeUI~=S or t._destroyed then return end if W>0 then
return end T=false if V then V()end if U~=nil then local X=U U=nil t:Toggle(X)
end end local X=R.Load if type(X)=='function'then R.Load=function(Y,...)if Y==R
then W=W+1 T=true local Z,_=pcall(X,Y,...)W=W-1 task.defer(flushBootAndConfig)if
not Z then error(_)end return _ end return X(Y,...)end end local Y=R.Show if
type(Y)=='function'then R.Show=function(Z,...)if Z==R and T then task.defer(
flushBootAndConfig)end return Y(Z,...)end end local function setElementLocked(Z,
_,aa)if not Z then return end if _ and type(Z.Lock)=='function'then pcall(Z.Lock
,Z,aa)elseif not _ and type(Z.Unlock)=='function'then pcall(Z.Unlock,Z)end end
local function createToggle(aa,Z,_,ab,ac,ad)local ae=t:Get(_)local af=ae~=nil
and(ae==true)or(ab==true)return aa:CreateToggle({name=Z,description=ad,flag=_,
value=af,callback=ac or function(ag)t:Set(_,ag)end})end local function
createSlider(aa,ab,ac,ad,ae,af,ag,Z,_)local ah=t:Get(ac)local ai=ah~=nil and ah
or(ag~=nil and ag or ad[1])return aa:CreateSlider({name=ab,description=Z,flag=ac
,value=ai,range=ad,increment=ae,suffix=af or'',callback=_ or function(aj)t:Set(
ac,aj)end})end local function createColorPicker(aa,ab,ac,ad)return aa:
CreateColorPicker({name=ab,description=ad,flag=ac,color=t:Get(ac)or Color3.new(1
,1,1),callback=function(ae)t:Set(ac,ae)end})end local function createDropdown(aa
,ab,ac,ad,ae,af,ag,ah,ai)local aj=af and function(aj)ag(normalizeMultiSelection(
aj,ah))end or function(aj)ag(normalizeSingleSelection(aj))end return aa:
CreateDropdown({name=ab,description=ai,flag=ac,options=ad,value=ae,multiSelect=
af or false,callback=aj})end local function createToggleRow(aa,ab)local ac=table
.create(#ab)local ad=aa if type(aa.CreateGroup)=='function'then local ae,af=
pcall(aa.CreateGroup,aa,{direction='row'})if ae and af and type(af.CreateToggle)
=='function'then ad=af end end for ae=1,#ab do local af=ab[ae]ac[ae]=
createToggle(ad,af.name,af.flag,af.default,af.callback,af.description)end return
ac end local function createButtonRow(aa,ab)local ac=aa if type(aa.CreateGroup)
=='function'then local ad,ae=pcall(aa.CreateGroup,aa,{direction='row'})if ad and
ae and type(ae.CreateButton)=='function'then ac=ae end end for ad=1,#ab do ac:
CreateButton(ab[ad])end end local function createLodMatrix(aa)local ab,ac=pcall(
aa.CreateGroup,aa,{direction='row'})if not(ab and ac and type(ac.CreateGroup)==
'function')then return end for ad=1,#L do local ae=L[ad]local af=ae.key local ag
=t:Get(af)local ah=type(ag)=='table'local ai,aj=pcall(ac.CreateGroup,ac,{
direction='column'})if ai and aj and type(aj.CreateToggle)=='function'then aj:
CreateSection({name=ae.label})for Z=1,#M do local _=M[Z]local ak=_.field
createToggle(aj,_.name,af..'_'..ak,ah and ag[ak]==true,function(al)setLodFlag(af
,ak,al)end)end end end end local aa={}local function yieldTab()task.wait()return
c.activeUI==S and not t._destroyed end R:CreateSection({name='Extender'})aa.
Hitbox=R:CreateTab({name='Hitbox',icon=q['limb-extender']})aa.Players=R:
CreateTab({name='Players',icon=q.players})aa.NPCs=R:CreateTab({name='NPCs',icon=
q.npcs})aa.Hitbox:CreateSection({name='Control'})local ab=createToggle(aa.Hitbox
,'Modify Limbs','ModifyLimbs',isControllerRunning(),function(ab)local ac=(ab==
true)if T then U=ac return end t:Toggle(ac)end)aa.Hitbox:CreateKeybind({name=
'Toggle Keybind',flag='ToggleKeybind',value=Enum.KeyCode.L,hold=false,callback=
function()local ac=(T and U~=nil)and U or isControllerRunning()local ad=not ac
if T then U=ad end if ab then if type(ab.Set)=='function'then ab:Set(ad)elseif
type(ab.SetValue)=='function'then ab:SetValue(ad)end end if not T and
isControllerRunning()~=ad then t:Toggle(ad)end end})aa.Hitbox:CreateSection({
name='Limb'})local ac=t:Get('TARGET_LIMB')or'Head'local ad=#z.list>0 and table.
clone(z.list)or{ac}if not z.set[ac]and ad[1]~=ac then table.insert(ad,1,ac)end c
.targetLimbDropdown=createDropdown(aa.Hitbox,'Target Limb','TARGET_LIMB',ad,ac,
false,function(ae)if type(ae)=='string'and ae~=''then t:Set('TARGET_LIMB',ae)end
end)createSlider(aa.Hitbox,'Limb Size','LIMB_SIZE',{1,30},0.5,'',15)
createSlider(aa.Hitbox,'Limb Transparency','LIMB_TRANSPARENCY',{0,1},0.05,'',0.7
)createToggle(aa.Hitbox,'Limb CanTouch','LIMB_CAN_TOUCH',false)aa.Hitbox:
CreateDivider({text='Scaling'})aa.Hitbox:CreateSection({name='Proximity Shrink'}
)local ae,af local function syncShrinkLocks(ag)setElementLocked(ae,not ag,
'Enable Proximity Shrink')setElementLocked(af,not ag,'Enable Proximity Shrink')
end createToggle(aa.Hitbox,'Shrink Enabled','DYNAMIC_SCALE_ENABLED',true,
function(ag)t:Set('DYNAMIC_SCALE_ENABLED',ag)syncShrinkLocks(ag==true)end,
[[Automatically scale down extended limbs when targets get close]])ae=
createSlider(aa.Hitbox,'Shrink Range','DYNAMIC_SCALE_RANGE_MULT',{0.2,5},0.1,'x'
,1.5,'Multiplier on limb size controlling when shrink begins')af=createSlider(aa
.Hitbox,'Update Rate','DYNAMIC_SCALE_UPDATE_RATE',{5,60},1,'Hz',8,
'How often proximity scaling recalculates per second')syncShrinkLocks(t:Get(
'DYNAMIC_SCALE_ENABLED')~=false)aa.Hitbox:CreateDivider({text='Targeting'})aa.
Hitbox:CreateSection({name='Target Rules'})local ag local function syncDeathLock
(ah)setElementLocked(ag,not ah,'Enable Ignore Dead Targets')end createToggleRow(
aa.Hitbox,{{name='ForceField Check',flag='FORCEFIELD_CHECK',default=false},{name
='Ignore Dead Targets',flag='STOP_TRACKING_ON_DEATH',default=true,callback=
function(ah)t:Set('STOP_TRACKING_ON_DEATH',ah)syncDeathLock(ah==true)end}})local
ah,ai,aj=buildLabeledDropdownOptions(I,t:Get('DEATH_DETECT_METHOD')or'Health',
'Health')ag=createDropdown(aa.Hitbox,'Death Detection','DEATH_DETECT_METHOD',ah,
aj,false,function(ak)t:Set('DEATH_DETECT_METHOD',ai[ak]or'Health')end,nil,
[[Choose whether dead targets are detected via Health == 0 or Humanoid.Died]])
syncDeathLock(t:Get('STOP_TRACKING_ON_DEATH')~=false)if not yieldTab()then
return end aa.Players:CreateSection({name='Players'})createToggle(aa.Players,
'Players','PLAYER_ENABLED',true)if#E.list==0 and next(C)==nil then
initializePlayerScanning()end local function filterOnlinePlayerNames(ak)if type(
ak)~='table'then return{}end local al,Z={},{}for _=1,#ak do local am=ak[_]local
an=type(am)=='number'and D[am]or(type(am)=='string'and C[am]~=nil and am or nil)
if an and not Z[an]then Z[an]=true al[#al+1]=an end end return al end
local function buildUpdatedPlayerEntries(ak)local al,am={},{}for an=1,#ak do
local Z=ak[an]local _=C[Z]if _ then if not am[_]then am[_]=true al[#al+1]=_ end
elseif type(Z)=='string'and Z~=''and Z~=n then al[#al+1]=Z end end return al end
local ak=filterOnlinePlayerNames(t:Get('PLAYER_WHITELIST'))local al=
filterOnlinePlayerNames(t:Get('PLAYER_BLACKLIST'))local am=#E.list>0 and table.
clone(E.list)or{n}c.whitelistPlayersDropdown=createDropdown(aa.Players,
'Whitelist Players','PLAYER_WHITELIST_DROPDOWN',am,ak,true,function(an)t:Set(
'PLAYER_WHITELIST',buildUpdatedPlayerEntries(an))end,n)c.
blacklistPlayersDropdown=createDropdown(aa.Players,'Blacklist Players',
'PLAYER_BLACKLIST_DROPDOWN',am,al,true,function(an)t:Set('PLAYER_BLACKLIST',
buildUpdatedPlayerEntries(an))end,n)aa.Players:CreateSection({name='Teams'})
local function syncTeamLocks(an)setElementLocked(c.whitelistTeamsDropdown,an~=
'whitelist','Set Team Filter to Whitelist')setElementLocked(c.
blacklistTeamsDropdown,an~='blacklist','Set Team Filter to Blacklist')end local
an,Z,_=buildLabeledDropdownOptions(K,t:Get('TEAM_MODE')or'none','None')
createDropdown(aa.Players,'Team Filter','TEAM_MODE',an,_,false,function(ao)local
ap=Z[ao]or'none't:Set('TEAM_MODE',ap)syncTeamLocks(ap)end,nil,
'Filter targets by team relation, whitelist, or blacklist')local ao=t:Get(
'TEAM_WHITELIST')or{}local ap=t:Get('TEAM_BLACKLIST')or{}local aq=
mergeSavedStringsIntoOptions(B.list,ao,ap,m)c.whitelistTeamsDropdown=
createDropdown(aa.Players,'Whitelist Teams','TEAM_WHITELIST_DROPDOWN',aq,ao,true
,function(ar)t:Set('TEAM_WHITELIST',ar)end,m)c.blacklistTeamsDropdown=
createDropdown(aa.Players,'Blacklist Teams','TEAM_BLACKLIST_DROPDOWN',aq,ap,true
,function(ar)t:Set('TEAM_BLACKLIST',ar)end,m)syncTeamLocks(t:Get('TEAM_MODE')or
'none')if not yieldTab()then return end aa.NPCs:CreateSection({name='Detection'}
)createToggle(aa.NPCs,'NPCs','NPC_ENABLED',false)local ar,as,at=
buildLabeledDropdownOptions(J,t:Get('NPC_DETECTION_MODE')or'Humanoid',
'Humanoid Only')createDropdown(aa.NPCs,'NPC Detection','NPC_DETECTION_MODE',ar,
at,false,function(au)t:Set('NPC_DETECTION_MODE',as[au]or'Humanoid')end,nil,
[[Choose how NPCs are detected: Humanoid Only, Smart heuristics, or All models in explicit NPC Directories]]
)aa.NPCs:CreateSection({name='Directories'})local au={}local av=false
local function getStringDirectories()local aw=t:GetDirectories()local ax={}for
ay=1,#aw do if type(aw[ay])=='string'and aw[ay]~=''then ax[#ax+1]=aw[ay]end end
return ax end local function addKnownNpcDir(aw)if type(aw)=='string'and aw~=''
and not table.find(au,aw)then au[#au+1]=aw end end local aw=
getStringDirectories()for ax=1,#aw do addKnownNpcDir(aw[ax])end local function
syncNpcDirDropdown()if not c.npcDirsDropdown then return end local ax=
getStringDirectories()for ay=1,#ax do addKnownNpcDir(ax[ay])end local ay=(#au>0)
and au or{o}local az=(#ax>0)and ax or{o}av=true pcall(c.npcDirsDropdown.Refresh,
c.npcDirsDropdown,ay)if type(c.npcDirsDropdown.Set)=='function'then pcall(c.
npcDirsDropdown.Set,c.npcDirsDropdown,az)end av=false end local ax=#au>0 and au
or{o}local ay=#aw>0 and aw or{o}c.npcDirsDropdown=createDropdown(aa.NPCs,
'NPC Directories',nil,ax,ay,true,function(az)if av then return end local aA=
type(az)=='table'and az or{}local aB={}for aC=1,#aA do aB[aA[aC] ]=true end
local aC=getStringDirectories()local aD={}for aE=1,#aC do aD[aC[aE] ]=true end
for aE=1,#aC do if not aB[aC[aE] ]then t:RemoveDirectory(aC[aE])end end for aE=1
,#aA do if not aD[aA[aE] ]then t:AddDirectory(aA[aE])end end if#aA==0 and#au==0
and type(c.npcDirsDropdown.Set)=='function'then av=true pcall(c.npcDirsDropdown.
Set,c.npcDirsDropdown,{o})av=false end end,o,
[[Checked folders are actively scanned; uncheck all for workspace fallback]])
local az local aA=false local function clearAddNpcDirInput()if az and type(az.
Set)=='function'then aA=true pcall(az.Set,az,'')aA=false end end az=aa.NPCs:
CreateInput({name='Add NPC Directory',description=
[[Dot-separated path to an NPC container (e.g. Workspace.NPCs)]],value='',
placeholder='e.g. Workspace.NPCs',callback=function(aB)if aA then return end
local aC=trimPatternInput(aB)if aC==''then return end local aD=t:
NormalizeDirectoryPath(aC)if aD==''then notifyActiveUI('NPC Directory',
'Invalid directory path',3,true)return end if table.find(getStringDirectories(),
aD)then clearAddNpcDirInput()notifyActiveUI('NPC Directory','Already active: '..
aD,3,true)return end addKnownNpcDir(aD)t:AddDirectory(aD)syncNpcDirDropdown()
clearAddNpcDirInput()notifyActiveUI('NPC Directory','Added '..aD,3,true)end})
createButtonRow(aa.NPCs,{{name='Remove Selected Directories',description=
'Delete checked folders from the NPC directory list',callback=function()local aB
=getStringDirectories()if#aB==0 then notifyActiveUI('NPC Directory',
'No active directories selected to remove',3,true)return end local aC={}for aD=1
,#aB do aC[aB[aD] ]=true t:RemoveDirectory(aB[aD])end for aD=#au,1,-1 do if aC[
au[aD] ]then table.remove(au,aD)end end syncNpcDirDropdown()notifyActiveUI(
'NPC Directory','Removed '..tostring(#aB)..' directory(s)',3,true)end},{name=
'Clear Custom Directories',description=
'Reset NPC scan list back to workspace fallback',callback=function()local aB=
getStringDirectories()if#aB==0 and#au==0 then syncNpcDirDropdown()
notifyActiveUI('NPC Directory','No custom directories to clear',3,true)return
end for aC=1,#aB do t:RemoveDirectory(aB[aC])end table.clear(au)
syncNpcDirDropdown()notifyActiveUI('NPC Directory',
'Cleared custom NPC directories',3,true)end}})if not yieldTab()then return end R
:CreateSection({name='Visuals'})aa.Chams=R:CreateTab({name='Chams',icon=q.chams}
)aa.Chams:CreateSection({name='Highlight'})createToggleRow(aa.Chams,{{name=
'Chams Enabled',flag='CHAMS',default=false},{name='Always On Top',flag=
'CHAMS_ALWAYS_ON_TOP',default=false,description=
'Render chams highlights through walls and geometry'}})aa.Chams:CreateSection({
name='Colors'})local function createChamsColorPicker(aB,aC,aD,aE,aF)local aG=t:
Get(aD)aa.Chams:CreateColorPicker({name=aB,description=aF,flag=aC,color=t:Get(aC
)or aE,alpha=1-(aG~=nil and aG or 0.5),callback=function(aH,aI)if typeof(aH)==
'Color3'then t:Set(aC,aH)end if type(aI)=='number'then t:Set(aD,math.clamp(1-aI,
0,1))end end})end createChamsColorPicker('Fill Color','CHAMS_FILL_COLOR',
'CHAMS_FILL_TRANSPARENCY',Color3.fromRGB(255,255,0),
'Highlight fill tint and opacity')createChamsColorPicker('Outline Color',
'CHAMS_OUTLINE_COLOR','CHAMS_OUTLINE_TRANSPARENCY',Color3.fromRGB(255,255,255),
'Highlight outline tint and opacity')if s then if not yieldTab()then return end
aa.ESP=R:CreateTab({name='ESP',icon=q.esp})aa.ESP:CreateSection({name='General'}
)createToggle(aa.ESP,'Enabled','ESP',true)local aB,aC local function
syncTracerLock(aD)setElementLocked(aB,not aD,'Enable Tracer')end local function
syncOffscreenLock(aD)setElementLocked(aC,not aD,'Enable Off-Screen Arrow')end aa
.ESP:CreateSection({name='Elements'})createToggleRow(aa.ESP,{{name='2D Box',flag
='ESP_BOX',default=true},{name='3D Box',flag='ESP_BOX3D',default=false}})
createToggleRow(aa.ESP,{{name='Tracer',flag='ESP_TRACER',default=true,callback=
function(aD)t:Set('ESP_TRACER',aD)syncTracerLock(aD==true)end},{name='Skeleton',
flag='ESP_SKELETON',default=true}})createToggleRow(aa.ESP,{{name='Health',flag=
'ESP_HEALTH',default=true},{name='Label',flag='ESP_LABEL',default=true}})
createToggleRow(aa.ESP,{{name='Distance Tag',flag='ESP_DISTANCE',default=false},
{name='Off-Screen Arrow',flag='ESP_OFFSCREEN_POINT',default=true,callback=
function(aD)t:Set('ESP_OFFSCREEN_POINT',aD)syncOffscreenLock(aD==true)end}})
local aD=t:Get('ESP_TRACER_ORIGIN')local aE=(type(aD)=='string'and table.find(H,
aD))and aD or'Bottom'aB=createDropdown(aa.ESP,'Tracer Origin',
'ESP_TRACER_ORIGIN',H,aE,false,function(aF)if type(aF)=='string'and aF~=''then t
:Set('ESP_TRACER_ORIGIN',aF)end end)syncTracerLock(t:Get('ESP_TRACER')~=false)if
not yieldTab()then return end aa.ESP:CreateSection({name='Styling'})
createColorPicker(aa.ESP,'Box / Tracer','ESP_COLOR')createColorPicker(aa.ESP,
'3D Box','ESP_BOX3D_COLOR')createColorPicker(aa.ESP,'Skeleton',
'ESP_SKELETON_COLOR')createColorPicker(aa.ESP,'Health (Full)','ESP_HEALTH_COLOR'
)createColorPicker(aa.ESP,'Health (Empty)','ESP_EMPTY_COLOR')createColorPicker(
aa.ESP,'Text','ESP_TEXT_COLOR')createSlider(aa.ESP,'Text Size','ESP_TEXT_SIZE',{
8,32},1,'px',16)aa.ESP:CreateDivider({text='Level of Detail'})aa.ESP:
CreateSection({name='Distance Thresholds'})if type(aa.ESP.CreateText)==
'function'then aa.ESP:CreateText({name='Level of Detail (LOD)',text=
[[Targets within Near use Near. Between Near and Medium uses Medium. Beyond Medium up to Max uses Far.]]
})end local aF,aG,aH local aI=false local function applySlider(aJ,aK,aL)t:Set(aJ
,aL)if not aK then return end if type(aK.Set)=='function'then pcall(aK.Set,aK,aL
)elseif type(aK.SetValue)=='function'then pcall(aK.SetValue,aK,aL)end end
local function clampLodDistances(aJ,aK)if aJ~=nil then t:Set(aJ,aK)end if T or
aI then return end aI=true local aL=tonumber(t:Get('ESP_NEAR_DISTANCE'))or 100
local aM=tonumber(t:Get('ESP_MEDIUM_DISTANCE'))or 250 local aN=tonumber(t:Get(
'ESP_MAX_DISTANCE'))or 500 local aO=tonumber(t:Get('ESP_OFFSCREEN_MAX_DISTANCE')
)or 500 if aJ=='ESP_NEAR_DISTANCE'then if aL>aM then aM=math.clamp(aL,100,1000)
applySlider('ESP_MEDIUM_DISTANCE',aG,aM)end if aM>aN then aN=math.clamp(aM,100,
2000)applySlider('ESP_MAX_DISTANCE',aH,aN)end elseif aJ=='ESP_MEDIUM_DISTANCE'
then if aM<aL then aL=math.clamp(aM,50,500)applySlider('ESP_NEAR_DISTANCE',aF,aL
)end if aM>aN then aN=math.clamp(aM,100,2000)applySlider('ESP_MAX_DISTANCE',aH,
aN)end elseif aJ=='ESP_MAX_DISTANCE'then if aM>aN then aM=math.clamp(aN,100,1000
)applySlider('ESP_MEDIUM_DISTANCE',aG,aM)end if aL>aM then aL=math.clamp(aM,50,
500)applySlider('ESP_NEAR_DISTANCE',aF,aL)end if aO>aN then aO=math.clamp(aN,50,
2000)applySlider('ESP_OFFSCREEN_MAX_DISTANCE',aC,aO)end elseif aJ==
'ESP_OFFSCREEN_MAX_DISTANCE'then if aO>aN then applySlider(
'ESP_OFFSCREEN_MAX_DISTANCE',aC,math.clamp(aN,50,2000))end else if aL>aM then aM
=math.clamp(aL,100,1000)applySlider('ESP_MEDIUM_DISTANCE',aG,aM)end if aM>aN
then aN=math.clamp(aM,100,2000)applySlider('ESP_MAX_DISTANCE',aH,aN)end if aO>aN
then aO=math.clamp(aN,50,2000)applySlider('ESP_OFFSCREEN_MAX_DISTANCE',aC,aO)end
end aI=false end V=clampLodDistances aF=createSlider(aa.ESP,'Near',
'ESP_NEAR_DISTANCE',{50,500},10,'st',100,
'Max studs for the Near LOD feature set',function(aJ)clampLodDistances(
'ESP_NEAR_DISTANCE',aJ)end)aG=createSlider(aa.ESP,'Medium','ESP_MEDIUM_DISTANCE'
,{100,1000},10,'st',250,'Max studs for the Medium LOD feature set',function(aJ)
clampLodDistances('ESP_MEDIUM_DISTANCE',aJ)end)aH=createSlider(aa.ESP,'Max',
'ESP_MAX_DISTANCE',{100,2000},50,'st',500,
'Hard cutoff beyond which ESP stops rendering',function(aJ)clampLodDistances(
'ESP_MAX_DISTANCE',aJ)end)aC=createSlider(aa.ESP,'Off-Screen',
'ESP_OFFSCREEN_MAX_DISTANCE',{50,2000},25,'st',500,
'Max studs to draw off-screen arrows (capped by Max)',function(aJ)
clampLodDistances('ESP_OFFSCREEN_MAX_DISTANCE',aJ)end)syncOffscreenLock(t:Get(
'ESP_OFFSCREEN_POINT')~=false)if not yieldTab()then return end aa.ESP:
CreateDivider({text='LOD Tiers'})createLodMatrix(aa.ESP)aa.ESP:CreateSection({
name='Performance'})local aJ local function syncOcclusionLock(aK)
setElementLocked(aJ,not aK,'Enable Occlusion Checking')end createToggle(aa.ESP,
'Occlusion Checking','ESP_OCCLUSION',false,function(aK)t:Set('ESP_OCCLUSION',aK)
syncOcclusionLock(aK==true)end,
'Raycast visibility checks to dim or hide occluded targets')aJ=createSlider(aa.
ESP,'Occlusion Frequency','ESP_OCCLUSION_FREQUENCY',{1,20},1,'frames',4,
'Frames between raycast occlusion updates (higher = faster)')syncOcclusionLock(t
:Get('ESP_OCCLUSION')==true)end if not yieldTab()then return end R:
CreateSection({name='System'})aa.Settings=R:CreateTab({name='Settings',icon=q.
settings})aa.Settings:CreateSection({name='Interface'})createDropdown(aa.
Settings,'Current Theme','CurrentTheme',G,'default',false,function(aB)if type(aB
)=='string'and aB~=''and type(R.ChangeTheme)=='function'then pcall(R.ChangeTheme
,R,aB)end end)aa.Settings:CreateButton({name='Unload AXIOS',description=
'Tear down UI, scanners, and controller cleanly',callback=function()task.defer(
unloadAll)end})if task.delay then task.delay(5,function()if T and W==0 then
flushBootAndConfig()end end)end end initializeLimbScanning()
initializeTeamScanning()initializePlayerScanning()buildUI()end)c.loading=false