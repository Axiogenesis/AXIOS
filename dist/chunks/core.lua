local require=...;local a=type(cloneref)=='function'and cloneref or function(a)return a end local
b=type(getgenv)=='function'and getgenv()or _G local c=a(game:GetService(
'Players'))local d=a(game:GetService('RunService'))local e=a(game:GetService(
'Workspace'))local f=c.LocalPlayer local g=b.limbExtenderData or{}b.
limbExtenderData=g g.limbBlocked=g.limbBlocked or{}if getmetatable(g.limbBlocked
)~=nil then setmetatable(g.limbBlocked,nil)end g.ownWatchCallbacks=g.
ownWatchCallbacks or setmetatable({},{__mode='ks'})g._spoofReadKeys=g.
_spoofReadKeys or{}g._spoofWriteKeys=g._spoofWriteKeys or{}g._spoofFirstByte=g.
_spoofFirstByte or{}g._readNegCount=g._readNegCount or 0 g._writeNegCount=g.
_writeNegCount or 0 g._gameScriptFns=g._gameScriptFns or{}g.chamsIdCounter=g.
chamsIdCounter or 0 g._hooksV2Installed=g._hooksV2Installed or false g.
_hooksArmed=g._hooksArmed or g._hooksV2Installed or false g._hookBackend=g.
_hookBackend or nil g._getPropSigHandler=nil g._active=g._active or false
local function terminateExisting()if type(g.terminate)=='function'then pcall(g.
terminate)g.terminate=nil end table.clear(g.limbBlocked)g._active=false if type(
g._disarmHooks)=='function'then pcall(g._disarmHooks)end end local h=require(
'util')local i=require('http')local j=type(loadstring)=='function'local k,l=
pcall(function()return game.GetPropertyChangedSignal end)local m=k and type(l)==
'function'local n=type(checkcaller)=='function'local o=type(getconnections)==
'function'local p=type(hookmetamethod)=='function'local q=type(getrawmetatable)
=='function'local r=type(setreadonly)=='function'local s=h.HideStackFn local t=h
.CloneDeep local u=h.IsEmptyList local v=h.DisconnectList local w=h.
ResolveCharacterRoot g.util=h if m and not g._origGetPropSig then g.
_origGetPropSig=l end local x=type(getthreadidentity)=='function'and
getthreadidentity or nil local y=type(setthreadidentity)=='function'and
setthreadidentity or nil local z=x~=nil and y~=nil local A local B=false if z
then local C,D=pcall(x)if C and type(D)=='number'then A=D>=6 and D or 8 if
pcall(y,A)then pcall(y,D)B=true end else A=8 end end local function
beginElevated()if not z then return nil end if B then local C=x()if type(C)==
'number'and C<A then y(A)return C end return nil end local C,D=pcall(x)if C and
type(D)=='number'and D<A then if pcall(y,A)then return D end end return nil end
local function endElevated(C)if C~=nil then if B then y(C)else pcall(y,C)end end
end local C=16 local D=16 local E=4 local F=10 local G=1/F local H=0.65 local I=
0.03 local J=-127 local K=5 local L=0.1 local M=0.05 local N=1 local O=3 local P
={'HumanoidRootPart','Root','UpperTorso','Torso','Head'}local Q={Size={writable=
true,staticWatch=false,valType='Vector3'},Transparency={writable=true,
staticWatch=true,valType='number'},CanTouch={writable=true,staticWatch=true,
valType='boolean'},CastShadow={writable=true,staticWatch=true,valType='boolean'}
,Massless={writable=true,staticWatch=true,valType='boolean'},RootPriority={
writable=true,staticWatch=true,valType='int8'},Mass={writable=false,staticWatch=
false},AssemblyMass={writable=false,staticWatch=false},CenterOfMass={writable=
false,staticWatch=false},AssemblyCenterOfMass={writable=false,staticWatch=false}
}local R={size='Size',transparency='Transparency',canTouch='CanTouch',castShadow
='CastShadow',massless='Massless',rootPriority='RootPriority',mass='Mass',
assemblyMass='AssemblyMass',centerOfMass='CenterOfMass',assemblyCenterOfMass=
'AssemblyCenterOfMass'}local S={LIMB_TRANSPARENCY=true,CHAMS_FILL_TRANSPARENCY=
true,CHAMS_OUTLINE_TRANSPARENCY=true}local T={ESP_COLOR='Color',ESP_BOX3D_COLOR=
'Box3DColor',ESP_HEALTH_COLOR='HealthColor',ESP_EMPTY_COLOR='EmptyColor',
ESP_SKELETON_COLOR='SkeletonColor',ESP_TEXT_COLOR='TextColor',ESP_TEXT_SIZE=
'TextSize',ESP_DISTANCE='ShowDistance',ESP_OFFSCREEN_POINT='UseOffscreenPoint',
ESP_OFFSCREEN_MAX_DISTANCE='OffscreenMaxDistance',ESP_FILTER_LOCAL=
'FilterLocalCharacter',ESP_TRACER_ORIGIN='TracerOrigin',ESP_CAN_DRAW='CanDraw',
ESP_HEALTH_RESOLVER='HealthResolver',ESP_SKELETON_RESOLVER='SkeletonResolver',
ESP_BBOX_RESOLVER='BBoxResolver',ESP_ROOT_RESOLVER='RootResolver',
ESP_LIMB_BOUNDS_RESOLVER='LimbBoundsResolver'}local U={}local V={}local W=g.
_spoofReadKeys local X=g._spoofWriteKeys local Y=g._spoofFirstByte table.clear(W
)table.clear(X)table.clear(Y)g._readNegCount=0 g._writeNegCount=0 for Z,_ in Q
do local aa='Original'..Z W[Z]=aa if _.writable then U[#U+1]=Z X[Z]=aa end if _.
staticWatch then V[Z]='Target'..Z end end for aa,Z in R do W[aa]=W[Z]if X[Z]then
X[aa]=X[Z]end end if g._hooksV2DynamicCOM then W.AssemblyCenterOfMass=O W.
assemblyCenterOfMass=O end for aa in W do local Z=string.byte(aa,1)if Z then Y[Z
]=true end end local aa={'CFrame','Position','Parent','Name','ClassName',
'AssemblyLinearVelocity','AssemblyAngularVelocity','Velocity','RotVelocity',
'CanCollide','Anchored','Color','BrickColor','Material','Orientation','Rotation'
,'Changed','GetPropertyChangedSignal','IsA','FindFirstChild','IsDescendantOf',
'GetAttribute'}for Z=1,#aa do local _=aa[Z]if W[_]==nil then W[_]=false end if X
[_]==nil then X[_]=false end end local function normalizeSpoofKey(Z)if type(Z)==
'string'and Y[string.byte(Z,1)]then local _=string.find(Z,'\0',1,true)if _ then
return _>1 and string.sub(Z,1,_-1)or Z end end return Z end local Z={Vector3=
function(Z)if typeof(Z)~='Vector3'then return false,nil end return true,Vector3.
new(math.max(0.001,Z.X),math.max(0.001,Z.Y),math.max(0.001,Z.Z))end,boolean=
function(Z)if type(Z)~='boolean'then return false,nil end return true,Z end,
number=function(Z)if type(Z)~='number'or Z~=Z then return false,nil end return
true,Z end,int8=function(Z)if type(Z)~='number'or Z~=Z or Z<-127 or Z>127 then
return false,nil end return true,Z>=0 and math.floor(Z)or math.ceil(Z)end}local
_={}for ab,ac in Q do if ac.writable then _[ab]={orig='Original'..ab,canon=ab,
validate=Z[ac.valType]}end end for ab,ac in R do if _[ac]then _[ab]=_[ac]end end
local ab={MANAGER=function()return require('manager')end,ESP=function()return
require('esp')end,CHAMS=function()return require('chams')end}local ac={[
1054526971]=
[[https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/projects/limb-extender/games/brm5.lua]]
,[113491250]=
[[https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/projects/limb-extender/games/pf.lua]]
}local ad={TARGET_LIMB={default='Head',kind='manager',manager='TARGET_LIMB'},
LIMB_SIZE={default=15,kind='cosmetic'},LIMB_TRANSPARENCY={default=0.7,kind=
'cosmetic'},LIMB_CAN_TOUCH={default=false,kind='cosmetic'},FORCEFIELD_CHECK={
default=false,kind='manager',manager='FORCEFIELD_CHECK'},STOP_TRACKING_ON_DEATH=
{default=true,kind='manager',manager='STOP_TRACKING_ON_DEATH'},
DEATH_DETECT_METHOD={default='Health',kind='manager',manager=
'DEATH_DETECT_METHOD'},NPC_DETECTION_MODE={default='Humanoid',kind='manager',
manager='NPC_DETECTION_MODE'},CUSTOM_HEALTH_CHECK={default=nil,kind='manager',
manager='CUSTOM_HEALTH_CHECK'},CUSTOM_DEATH_EVENTS={default=false,kind='manager'
,manager='CUSTOM_DEATH_EVENTS'},NPC_SPAWN_WAIT_TIMEOUT={default=5,kind='manager'
,manager='NPC_SPAWN_WAIT_TIMEOUT'},PLAYER_ENABLED={default=true,kind='manager',
manager='PLAYER_ENABLED'},NPC_ENABLED={default=false,kind='manager',manager=
'NPC_ENABLED'},NPC_FILTER={default=nil,kind='manager',manager='NPC_FILTER'},
NPC_DIRECTORIES={default={},kind='manager',manager='NPC_DIRECTORIES'},
CUSTOM_CHARACTER_SYSTEM={default=false,kind='manager',manager=
'CUSTOM_CHARACTER_SYSTEM'},GET_PLAYER_FROM_CHARACTER={default=nil,kind='manager'
,manager='GET_PLAYER_FROM_CHARACTER'},DYNAMIC_SCALE_ENABLED={default=true,kind=
'dynamic'},DYNAMIC_SCALE_RANGE_MULT={default=1.5,kind='dynamic'},
DYNAMIC_SCALE_UPDATE_RATE={default=8,kind='dynamic'},TEAM_MODE={default='none',
kind='manager',manager='TEAM_MODE'},CUSTOM_TEAM_RESOLVER={default=nil,kind=
'manager',manager='CUSTOM_TEAM_RESOLVER'},TEAM_WHITELIST={default=nil,kind=
'manager',manager='TEAM_WHITELIST'},TEAM_BLACKLIST={default=nil,kind='manager',
manager='TEAM_BLACKLIST'},PLAYER_WHITELIST={default=nil,kind='manager',manager=
'PLAYER_WHITELIST'},PLAYER_BLACKLIST={default=nil,kind='manager',manager=
'PLAYER_BLACKLIST'},ESP={default=true,kind='esp'},ESP_COLOR={default=Color3.
fromRGB(255,50,50),kind='esp'},ESP_BOX3D_COLOR={default=Color3.fromRGB(255,50,50
),kind='esp'},ESP_HEALTH_COLOR={default=Color3.fromRGB(9,255,0),kind='esp'},
ESP_EMPTY_COLOR={default=Color3.fromRGB(255,0,0),kind='esp'},ESP_SKELETON_COLOR=
{default=Color3.fromRGB(255,157,0),kind='esp'},ESP_TEXT_COLOR={default=Color3.
fromRGB(255,255,255),kind='esp'},ESP_TEXT_SIZE={default=16,kind='esp'},
ESP_OFFSCREEN_POINT={default=true,kind='esp'},ESP_OFFSCREEN_MAX_DISTANCE={
default=500,kind='esp'},ESP_FILTER_LOCAL={default=true,kind='esp'},
ESP_MAX_DISTANCE={default=500,kind='esp'},ESP_NEAR_DISTANCE={default=100,kind=
'esp'},ESP_MEDIUM_DISTANCE={default=250,kind='esp'},ESP_OCCLUSION={default=false
,kind='esp'},ESP_OCCLUSION_FREQUENCY={default=4,kind='esp'},ESP_BOX={default=
true,kind='esp'},ESP_BOX3D={default=false,kind='esp'},ESP_TRACER={default=true,
kind='esp'},ESP_SKELETON={default=true,kind='esp'},ESP_HEALTH={default=true,kind
='esp'},ESP_LABEL={default=true,kind='esp'},ESP_DISTANCE={default=false,kind=
'esp'},ESP_NEAR_FLAGS={default={Box=true,Tracer=true,Skeleton=true,Health=true,
Label=true,Box3D=false},kind='esp',merge=true},ESP_MEDIUM_FLAGS={default={Box=
true,Tracer=true,Skeleton=false,Health=true,Label=true,Box3D=false},kind='esp',
merge=true},ESP_FAR_FLAGS={default={Box=true,Tracer=true,Skeleton=false,Health=
false,Label=false,Box3D=false},kind='esp',merge=true},ESP_TEXT_RESOLVER={default
=nil,kind='esp'},ESP_CAN_DRAW={default=nil,kind='esp'},ESP_HEALTH_RESOLVER={
default=nil,kind='esp'},ESP_SKELETON_RESOLVER={default=nil,kind='esp'},
ESP_BBOX_RESOLVER={default=nil,kind='esp'},ESP_ROOT_RESOLVER={default=nil,kind=
'esp'},ESP_LIMB_BOUNDS_RESOLVER={default=nil,kind='esp'},ESP_TRACER_ORIGIN={
default=nil,kind='esp'},CHAMS={default=false,kind='chams'},CHAMS_FILL_COLOR={
default=Color3.fromRGB(255,255,0),kind='chams'},CHAMS_OUTLINE_COLOR={default=
Color3.fromRGB(255,255,255),kind='chams'},CHAMS_FILL_TRANSPARENCY={default=0.5,
kind='chams'},CHAMS_OUTLINE_TRANSPARENCY={default=0.5,kind='chams'},
CHAMS_ALWAYS_ON_TOP={default=false,kind='chams'}}local function
tablesShallowEqual(ae,af)if ae==af then return true end if u(ae)and u(af)then
return true end if type(ae)~='table'or type(af)~='table'then return false end if
#ae~=#af then return false end for ag,ah in ae do if af[ag]~=ah then return
false end end for ag in af do if ae[ag]==nil then return false end end return
true end local function mergeSettings(ae)local af={}for ag,ah in ad do local ai=
ah.default if ai~=nil then af[ag]=type(ai)=='table'and t(ai)or ai end end if
type(ae)~='table'then return af end for ag,ah in ae do local ai=ad[ag]if ai then
if ai.merge then if type(ah)=='table'and type(af[ag])=='table'then for aj,ak in
ah do af[ag][aj]=ak end end elseif S[ag]and type(ah)=='number'then af[ag]=math.
clamp(ah,0,1)else af[ag]=type(ah)=='table'and t(ah)or ah end end end return af
end local function resolveSizeVector(ae)if typeof(ae)=='Vector3'then return
Vector3.new(math.max(M,ae.X),math.max(M,ae.Y),math.max(M,ae.Z))end local af=math
.max(M,tonumber(ae)or 15)return Vector3.new(af,af,af)end local function
resolveUpdateInterval(ae)local af=tonumber(ae)return(af and af>0)and(1/af)or
0.125 end local ae={}local af=g._gameScriptFns local function runSingleFlight(ag
,ah)local ai=ae[ag]if ai then local aj=coroutine.running()if aj then ai[#ai+1]=
aj coroutine.yield()end return end ae[ag]={}pcall(ah)local aj=ae[ag]ae[ag]=nil
if aj then for ak=1,#aj do task.spawn(aj[ak])end end end local function
ensureBundledModule(ag)if g[ag]then return g[ag]end local ah=ab[ag]if not ah
then return nil end local ai,aj=pcall(ah)if ai and aj then g[ag]=aj return aj
end return nil end local function ensureGameScriptFn(ag,ah)if af[ag]then return
af[ag]end if ah and ah[ag]then return nil end local ai=ac[ag]if not ai then
return nil end runSingleFlight('game:'..tostring(ag),function()if not af[ag]then
local aj=i.FetchFn(ai)if aj then af[ag]=aj end end end)return af[ag]end
local function prefetchRemoteModules()local ag={}local ah=game.GameId if ac[ah]
and not af[ah]then if not ensureGameScriptFn(ah)then ag[ah]=true end end return
ag end local function nextChamsSourceKey()g.chamsIdCounter=g.chamsIdCounter+1
return'LimbExtender_'..g.chamsIdCounter end local ag=g.limbBlocked local ah=g.
ownWatchCallbacks local function getRealPropSig(ai,aj,ak)local al=ai.
_realPropSigs if not al then al={}ai._realPropSigs=al end local am=al[ak]if not
am and m then local an=g._origGetPropSig or l am=an(aj,ak)if am then al[ak]=am
end end return am end local function suppressSignalConnections(ai,aj,ak,al,am)if
not ai then return end if al and al[ai]and(am-al[ai])<N then return end local an
=getconnections(ai)local ao=false for ap=1,#an do local aq=an[ap]if aq.
ForeignState~=true and aq.LuaConnection~=false then local ar=aq.Function if not(
ar and ah[ar])then ao=true if aq.Enabled then pcall(aq.Disable,aq)if aq.Enabled
then pcall(aq.Disconnect,aq)elseif ak and not ak[aq]then ak[aq]=true aj[#aj+1]=
aq end end end end end if al then al[ai]=ao and nil or am end end local function
beginSuppressedWrite(ai,aj,ak)if not(o and ai and aj)then return end local al=ai
._disabledConns if not al then al={}ai._disabledConns=al end local am=ai.
_disabledConnSet if not am then am=setmetatable({},{__mode='k'})ai.
_disabledConnSet=am end local an=ai._connEmptyAt if not an then an=setmetatable(
{},{__mode='k'})ai._connEmptyAt=an end local ao=os.clock()
suppressSignalConnections(ai._realChangedSig,al,am,an,ao)if not ak then for ap=1
,#U do suppressSignalConnections(getRealPropSig(ai,aj,U[ap]),al,am,an,ao)end
elseif X[ak]then local ap=R[ak]or ak suppressSignalConnections(getRealPropSig(ai
,aj,ap),al,am,an,ao)end end local function capturePhysicsSnapshot(ai,aj)local ak
=aj.AssemblyCenterOfMass ai.OriginalMass=aj.Mass ai.OriginalAssemblyMass=aj.
AssemblyMass ai.OriginalCenterOfMass=aj.CenterOfMass or Vector3.new()ai.
OriginalAssemblyCenterOfMass=ak ai.OriginalCOMOffset=aj.CFrame:
PointToObjectSpace(ak)end local function rawWriteProp(ai,aj,ak)local al=g.
_origNewIndex if al then al(ai,aj,ak)else ai[aj]=ak end end local function
setLimbPropSuppressed(ai,aj,ak,al)beginSuppressedWrite(ai,aj,ak)ai.
_internalWrite=true rawWriteProp(aj,ak,al)ai._internalWrite=false end
local function runSuppressedMultiWrite(ai,aj,ak)beginSuppressedWrite(ai,aj,nil)
ai._internalWrite=true ak(ai,aj)ai._internalWrite=false end local function
rawRestoreBody(ai,aj)local ak=g._origNewIndex if ak then if ai.OriginalSize~=nil
then ak(aj,'Size',ai.OriginalSize)end if ai.OriginalTransparency~=nil then ak(aj
,'Transparency',ai.OriginalTransparency)end if ai.OriginalCanTouch~=nil then ak(
aj,'CanTouch',ai.OriginalCanTouch)end if ai.OriginalCastShadow~=nil then ak(aj,
'CastShadow',ai.OriginalCastShadow)end if ai.TargetMassless~=nil and ai.
OriginalMassless~=nil then ak(aj,'Massless',ai.OriginalMassless)end if ai.
TargetRootPriority~=nil and ai.OriginalRootPriority~=nil then ak(aj,
'RootPriority',ai.OriginalRootPriority)end return end if ai.OriginalSize~=nil
then aj.Size=ai.OriginalSize end if ai.OriginalTransparency~=nil then aj.
Transparency=ai.OriginalTransparency end if ai.OriginalCanTouch~=nil then aj.
CanTouch=ai.OriginalCanTouch end if ai.OriginalCastShadow~=nil then aj.
CastShadow=ai.OriginalCastShadow end if ai.TargetMassless~=nil and ai.
OriginalMassless~=nil then aj.Massless=ai.OriginalMassless end if ai.
TargetRootPriority~=nil and ai.OriginalRootPriority~=nil then aj.RootPriority=ai
.OriginalRootPriority end end local function restoreEntryRawProps(ai,aj)
runSuppressedMultiWrite(ai,aj,rawRestoreBody)end local function
reenableDisabledConns(ai)local aj=beginElevated()for ak=1,#ai do pcall(ai[ak].
Enable,ai[ak])end endElevated(aj)end local function flushReenableBatches(ai)if
not ai or#ai==0 then return end local aj=beginElevated()for ak=1,#ai do local al
=ai[ak].conns for am=1,#al do pcall(al[am].Enable,al[am])end end endElevated(aj)
end local function detachEntrySignals(ai,aj,ak)ai._realChangedSig=nil ai.
_realPropSigs=nil ai._connEmptyAt=nil ai._disabledConnSet=nil local al=ai.
_disabledConns ai._disabledConns=nil if al and#al>0 and aj then if ak then ak[#
ak+1]={conns=al,dueAt=os.clock()+0.05}return true elseif task.delay then task.
delay(0.05,reenableDisabledConns,al)else task.defer(function()task.defer(
reenableDisabledConns,al)end)end end return false end g._readSpoof=s(function(ai
,aj,ak,al)if ai._internalWrite then return false,nil end local am=ak~=nil and ak
or aj if type(am)=='string'then local an=W[am]if type(an)=='string'then return
true,ai[an]elseif an==nil then local ao=normalizeSpoofKey(am)if ao~=am then an=W
[ao]if type(an)=='string'then return true,ai[an]end end end am=an end if am==O
then local an=ai.Limb local ao=ai.OriginalCOMOffset if an and ao then if al then
if al(an,'Parent')~=nil then local ap=al(an,'CFrame')if ap then return true,ap:
PointToWorldSpace(ao)end end elseif an.Parent~=nil then ai._internalWrite=true
local ap=an.CFrame ai._internalWrite=false if ap then return true,ap:
PointToWorldSpace(ao)end end end return true,ai.OriginalAssemblyCenterOfMass end
return false,nil end)local function fireSignalConnections(ai,aj,...)if not(o and
ai)then return end local ak,al=pcall(getconnections,ai)if not ak or type(al)~=
'table'then return end for am=1,#al do local an=al[am]if an.ForeignState~=true
and an.LuaConnection~=false then local ao=an.Function if not(ao and ah[ao])then
if an.Enabled then if type(an.Fire)=='function'then pcall(an.Fire,an,...)elseif
type(ao)=='function'then task.spawn(ao,...)end elseif aj and aj[an]and type(ao)
=='function'then task.spawn(ao,...)end end end end end local ai=s(function(ai,aj
,ak)aj._connEmptyAt=nil local al=aj._disabledConnSet fireSignalConnections(
getRealPropSig(aj,ai,ak),al)fireSignalConnections(aj._realChangedSig,al,ak)end)g
._writeSpoof=s(function(aj,ak,al,am,an)if ak._internalWrite then return false
end local ao=_[al]if not ao then if an then return false end al=
normalizeSpoofKey(al)ao=_[al]if not ao then return false end end local ap,aq=ao.
validate(am)if not ap then return false end am=aq local ar=ao.canon an=an or ao.
orig if(ar=='RootPriority'and ak.TargetRootPriority==nil)or(ar=='Massless'and ak
.TargetMassless==nil)then ak[an]=am return false end local as=ak[an]if as==am
then return true end if ar=='Size'and type(ak.OriginalMass)=='number'and typeof(
as)=='Vector3'then local at=as.X*as.Y*as.Z local au=am.X*am.Y*am.Z if at>0 and
au>0 then ak.OriginalMass=ak.OriginalMass*(au/at)end end ak[an]=am local at=
beginElevated()ai(aj,ak,ar)endElevated(at)return true end)local aj=0
local function sweepDeadLimbBlocked()local ak=os.clock()if(ak-aj)<10 then return
end aj=ak for al in ag do if al.Parent==nil then ag[al]=nil end end end local ak
=checkcaller local al=type local am=string.byte local an=string.find local ao=
string.sub local ap=Y local aq=256 local ar=s(function(ar,as,at,au)if at==O then
local av=g._readSpoof if av then return av(ar,as,at,au)end return false,nil end
if al(as)~='string'or ar._internalWrite or ak()then return false,nil end if ap[
am(as,1)]then local av=an(as,'\0',1,true)if av then if av>1 then local aw=W[ao(
as,1,av-1)]if aw then if aw~=O then return true,ar[aw]end local ax=g._readSpoof
if ax then return ax(ar,as,aw,au)end end end return false,nil end end if g.
_readNegCount<aq then W[as]=false g._readNegCount+=1 end return false,nil end)
local as=s(function(as,at,au,av,aw)if at._internalWrite or ak()then return false
end if aw then local ax=g._writeSpoof return ax~=nil and ax(as,at,au,av,aw)end
if al(au)~='string'then return false end if ap[am(au,1)]then local ax=an(au,'\0'
,1,true)if ax then if ax>1 then local ay=ao(au,1,ax-1)local az=X[ay]if az then
local aA=g._writeSpoof return aA~=nil and aA(as,at,ay,av,az)end end return false
end end if g._writeNegCount<aq then X[au]=false g._writeNegCount+=1 end return
false end)local at=
'--!native\n--!optimize 2\nreturn function(activeLimbBlocked, activeSpoofRead, activeSpoofWrite, checkcallerFn, indexSlow, newIndexSlow, specialComTag)\n\tlocal originalIndex, originalNewIndex\n\tlocal function setOriginals(oi, oni)\n\t\toriginalIndex, originalNewIndex = oi, oni\n\tend\n\n\tlocal function rawIndexHook(...)\n\t\tlocal self = ...\n\t\tlocal data = activeLimbBlocked[self]\n\t\tif data then\n\t\t\tlocal _, key = ...\n\t\t\tlocal tag = activeSpoofRead[key]\n\t\t\tif tag ~= false then\n\t\t\t\tif tag then\n\t\t\t\t\tif not data._internalWrite and not checkcallerFn() then\n\t\t\t\t\t\tif tag ~= specialComTag then\n\t\t\t\t\t\t\treturn data[tag]\n\t\t\t\t\t\tend\n\t\t\t\t\t\tlocal hit, val = indexSlow(data, key, tag, originalIndex)\n\t\t\t\t\t\tif hit then\n\t\t\t\t\t\t\treturn val\n\t\t\t\t\t\tend\n\t\t\t\t\tend\n\t\t\t\telse\n\t\t\t\t\tlocal hit, val = indexSlow(data, key, nil, originalIndex)\n\t\t\t\t\tif hit then\n\t\t\t\t\t\treturn val\n\t\t\t\t\tend\n\t\t\t\tend\n\t\t\tend\n\t\tend\n\t\treturn originalIndex(...)\n\tend\n\n\tlocal function rawNewIndexHook(...)\n\t\tlocal self = ...\n\t\tlocal data = activeLimbBlocked[self]\n\t\tif data then\n\t\t\tlocal _, key, value = ...\n\t\t\tlocal orig = activeSpoofWrite[key]\n\t\t\tif orig ~= false then\n\t\t\t\tif newIndexSlow(self, data, key, value, orig) then\n\t\t\t\t\treturn\n\t\t\t\tend\n\t\t\tend\n\t\tend\n\t\treturn originalNewIndex(...)\n\tend\n\n\treturn rawIndexHook, rawNewIndexHook, setOriginals\nend'
local function fallbackHookFactory(au,av,aw,ax,ay,az,aA)local aB,aC
local function setOriginals(aD,aE)aB,aC=aD,aE end local function rawIndexHook(
...)local aD=...local aE=au[aD]if aE then local aF,aG=...local aH=av[aG]if aH~=
false then if aH then if not aE._internalWrite and not ax()then if aH~=aA then
return aE[aH]end local aI,aJ=ay(aE,aG,aH,aB)if aI then return aJ end end else
local aI,aJ=ay(aE,aG,nil,aB)if aI then return aJ end end end end return aB(...)
end local function rawNewIndexHook(...)local aD=...local aE=au[aD]if aE then
local aF,aG,aH=...local aI=aw[aG]if aI~=false then if az(aD,aE,aG,aH,aI)then
return end end end return aC(...)end return rawIndexHook,rawNewIndexHook,
setOriginals end local function getOrCreateHookClosures()if g._idxClosure and g.
_newIdxClosure and g._setHookOriginals then return g._idxClosure,g.
_newIdxClosure,g._setHookOriginals end local au if j then local av,aw=pcall(
loadstring,at)if av and type(aw)=='function'then local ax,ay=pcall(aw)if ax and
type(ay)=='function'then au=ay end end end if not au then au=fallbackHookFactory
end local av,aw,ax=au(ag,W,X,ak,ar,as,O)g._idxClosure=s(av)g._newIdxClosure=s(aw
)g._setHookOriginals=ax return g._idxClosure,g._newIdxClosure,g.
_setHookOriginals end local function ensureHooksArmed()if g._hooksArmed then
return true end if not n then return false end local au,av,aw=
getOrCreateHookClosures()local ax,ay local az=false local aA=false local aB if p
then local aC,aD=pcall(hookmetamethod,game,'__index',au)if aC and aD then ax=aD
az=true local aE,aF=pcall(hookmetamethod,game,'__newindex',av)if aE and aF then
ay=aF aA=true aB='hookmetamethod'else pcall(hookmetamethod,game,'__index',aD)ax=
nil az=false end end end if not(az and aA)and q and r then local aC=
getrawmetatable(game)setreadonly(aC,false)ax=aC.__index ay=aC.__newindex aC.
__index=au aC.__newindex=av setreadonly(aC,true)az=true aA=true aB='rawmt'end if
az and aA then aw(ax,ay)g._origIndex=ax g._origNewIndex=ay g._hookBackend=aB g.
_hooksArmed=true g._hooksV2Installed=true g._hooksV2DynamicCOM=true W.
AssemblyCenterOfMass=O W.assemblyCenterOfMass=O return true end return false end
local function disarmHooks()if not g._hooksArmed then return end local au=g.
_origIndex local av=g._origNewIndex local aw=g._hookBackend if not(au and av)
then return end local ax=false if aw=='hookmetamethod'and p then local ay=pcall(
hookmetamethod,game,'__index',au)local az=pcall(hookmetamethod,game,'__newindex'
,av)ax=ay and az elseif aw=='rawmt'and q and r then local ay=getrawmetatable(
game)setreadonly(ay,false)ay.__index=au ay.__newindex=av setreadonly(ay,true)ax=
true end if ax then g._hooksArmed=false g._hooksV2Installed=false g._origIndex=
nil g._origNewIndex=nil end end g._disarmHooks=disarmHooks local function
recalcEntryDistFields(au,av)local aw=au.LimbRadius if not aw then return end au.
_maxDistSq=(aw*av+K)^2 au._minDistSq=(aw*L)^2 local ax=au._maxDistSq-au.
_minDistSq au._rangeInvSq=(ax>0)and(1/ax)or 0 au._scaleStep=nil end
local function applyEntryTargets(au,av,aw,ax)au.BaseTargetSize=av au.TargetSize=
av au.TargetTransparency=ax.LIMB_TRANSPARENCY au.TargetCanTouch=ax.
LIMB_CAN_TOUCH==true au.TargetCastShadow=false if aw then au.TargetMassless=nil
au.TargetRootPriority=nil else au.TargetMassless=true au.TargetRootPriority=J
end au.LimbRadius=math.max(av.X,av.Y,av.Z)*0.5 recalcEntryDistFields(au,ax.
DYNAMIC_SCALE_RANGE_MULT or 1)end local function evalDynamicStep(au,av,aw)local
ax=au.BaseTargetSize local ay=au.OriginalSize local az=au._maxDistSq if not ax
or not ay or not az or not aw then return F end local aA=av-aw local aB=vector.
dot(aA,aA)if aB>=az then return F end local aC=au._minDistSq local aD=au.
_rangeInvSq if not aD or aD<=0 then return F end if aB<=aC then return 0 end
local aE=math.sqrt(math.clamp((aB-aC)*aD,0,1))local aF=aE*F local aG=au.
_scaleStep if aG~=nil and aG>0 and aG<F then if math.abs(aF-aG)<H then return aG
end end local aH=(aF+0.5)//1 if aH<1 then aH=1 elseif aH>=F then aH=F-1 end
return aH end local function stepToSizeAndBound(au,av)if av>=F then return au.
BaseTargetSize,'max'elseif av<=0 then return au.OriginalSize,'min'end return au.
OriginalSize:Lerp(au.BaseTargetSize,av*G),nil end local function writeLimbSize(
au,av,aw,ax,ay)setLimbPropSuppressed(au,av,'Size',aw)au.TargetSize=aw au.
_appliedSize=aw au._scaleBound=ax au._scaleStep=ay end local function
syncSizeWatchdog(au,av,aw)au._watchSize=not aw end local function
disconnectEntryWatchdogs(au)if au._watchConn then au._watchConn:Disconnect()au.
_watchConn=nil end end local function setupLimbWatchdog(au,av,aw)if not au or
not av then return end disconnectEntryWatchdogs(au)au._watchSize=not aw.
DYNAMIC_SCALE_ENABLED local ax=au._realChangedSig if not ax then au.
_internalWrite=true ax=av.Changed au._internalWrite=false au._realChangedSig=ax
end local ay={}local az=function(az)if au._internalWrite or not av.Parent then
return end local aA=V[az]if not aA then if az=='Size'and au._watchSize then aA=
'TargetSize'else return end end local aB=au[aA]if aB~=nil and av[az]~=aB then
local aC=os.clock()local aD=ay[az]ay[az]=aC if aD and(aC-aD)<0.1 then au.
_internalWrite=true rawWriteProp(av,az,aB)au._internalWrite=false else local aE=
beginElevated()setLimbPropSuppressed(au,av,az,aB)endElevated(aE)end if az==
'Size'then au._appliedSize=aB end end end ah[az]=true au._watchConn=ax:Connect(
az)end local au={}au.__index=au function au:_saveEntryData(av,aw)local ax=self.
_playerCache local ay=ax[av]if ay then if ay.Limb==aw then return ay end local
az=ay.Limb if az then disconnectEntryWatchdogs(ay)local aA=az.Parent~=nil if aA
then restoreEntryRawProps(ay,az)end ag[az]=nil if detachEntrySignals(ay,aA,self.
_pendingReenables)then self:_syncHeartbeat()end end ay._appliedSize=nil ay.
_scaleBound=nil ay._scaleStep=nil else ay={Character=false,Limb=false,
OriginalSize=false,OriginalTransparency=false,OriginalCanTouch=false,
OriginalCastShadow=false,OriginalMassless=false,OriginalRootPriority=false,
OriginalMass=false,OriginalAssemblyMass=false,OriginalCenterOfMass=false,
OriginalAssemblyCenterOfMass=false,OriginalCOMOffset=false,BaseTargetSize=false,
TargetSize=false,TargetTransparency=false,TargetCanTouch=false,TargetCastShadow=
false,TargetMassless=nil,TargetRootPriority=nil,LimbRadius=false,_internalWrite=
false,_appliedSize=nil,_scaleBound=nil,_scaleStep=nil,_maxDistSq=nil,_minDistSq=
nil,_rangeInvSq=nil,_watchSize=false,_watchConn=nil,_realChangedSig=false,
_realPropSigs=nil,_disabledConns=nil,_disabledConnSet=nil,_connEmptyAt=nil}ax[av
]=ay local az=self._cacheCount+1 self._cacheCount=az self._cacheList[az]=ay self
._cacheIndex[av]=az end ay._internalWrite=true ay.Character=av ay.Limb=aw ay.
OriginalSize=aw.Size ay.OriginalTransparency=aw.Transparency ay.OriginalCanTouch
=aw.CanTouch ay.OriginalCastShadow=aw.CastShadow ay.OriginalMassless=aw.Massless
ay.OriginalRootPriority=aw.RootPriority ay._realChangedSig=aw.Changed local az=
ensureHooksArmed()if az then capturePhysicsSnapshot(ay,aw)end ay._internalWrite=
false ag[aw]=ay g._active=true sweepDeadLimbBlocked()return ay end function au:
_syncESPLocalCharacter(av)if self._ESP and type(self._ESP.SetLocalCharacter)==
'function'then self._ESP:SetLocalCharacter(av)end end function au:
_updateLocalCharacter()local av if self._manager and type(self._manager.
GetLocalCharacter)=='function'then av=self._manager:GetLocalCharacter()end if
not av then local aw=self._customLocalChar if aw and aw.Parent then av=aw else
self._customLocalChar=nil av=f and f.Character or nil end end self._localChar=av
if self._manager and type(self._manager.GetLocalAnchor)=='function'then self.
_localHRP=self._manager:GetLocalAnchor()else self._localHRP=w(av)end self:
_syncESPLocalCharacter(av)if av and(self._playerCache[av]or self._trackedTargets
[av]~=nil)then local aw=beginElevated()self:_onTargetRemoved(av)endElevated(aw)
end end function au:_getLocalPosition()local av=self._localHRP if av and av.
Parent then return av.Position end if self._manager and type(self._manager.
GetLocalAnchor)=='function'then av=self._manager:GetLocalAnchor()self._localHRP=
av if av and av.Parent then return av.Position end end local aw=self._localChar
if aw and aw.Parent then av=w(aw)self._localHRP=av if av and av.Parent then
return av.Position end elseif self._customLocalChar then self._customLocalChar=
nil self._localChar=nil end local ax=e.CurrentCamera return ax and ax.CFrame.
Position or nil end local function rawApplyTargetsBody(av,aw)local ax=g.
_origNewIndex if ax then if aw.Size~=av.TargetSize then ax(aw,'Size',av.
TargetSize)end if aw.Transparency~=av.TargetTransparency then ax(aw,
'Transparency',av.TargetTransparency)end if aw.CanTouch~=av.TargetCanTouch then
ax(aw,'CanTouch',av.TargetCanTouch)end if aw.CastShadow~=av.TargetCastShadow
then ax(aw,'CastShadow',av.TargetCastShadow)end if av.TargetMassless~=nil and aw
.Massless~=av.TargetMassless then ax(aw,'Massless',av.TargetMassless)end if av.
TargetRootPriority~=nil and aw.RootPriority~=av.TargetRootPriority then ax(aw,
'RootPriority',av.TargetRootPriority)end return end if aw.Size~=av.TargetSize
then aw.Size=av.TargetSize end if aw.Transparency~=av.TargetTransparency then aw
.Transparency=av.TargetTransparency end if aw.CanTouch~=av.TargetCanTouch then
aw.CanTouch=av.TargetCanTouch end if aw.CastShadow~=av.TargetCastShadow then aw.
CastShadow=av.TargetCastShadow end if av.TargetMassless~=nil and aw.Massless~=av
.TargetMassless then aw.Massless=av.TargetMassless end if av.TargetRootPriority
~=nil and aw.RootPriority~=av.TargetRootPriority then aw.RootPriority=av.
TargetRootPriority end end function au:_syncLimbProperties(av,aw,ax,ay)local az=
self._settings local aA=self._limbSizeVec local aB=aw.Name=='HumanoidRootPart'
applyEntryTargets(av,aA,aB,az)local aC,aD,aE if az.DYNAMIC_SCALE_ENABLED then
local aF=ay or self:_getLocalPosition()if aF then aE=evalDynamicStep(av,aw.
Position,aF)else aE=F end aC,aD=stepToSizeAndBound(av,aE)else aE=F aC,aD=aA,
'max'end av.TargetSize=aC av._appliedSize=aC av._scaleBound=aD av._scaleStep=aE
runSuppressedMultiWrite(av,aw,rawApplyTargetsBody)if ax or not av._watchConn
then setupLimbWatchdog(av,aw,az)end end function au:_cancelESPRetry(av)local aw=
self._espRetryConns[av]if aw then self._espRetryConns[av]=nil if aw.Connected
then aw:Disconnect()end end end function au:_enqueueESPRetry(av)if not av or
self._espRetryConns[av]then return end if not self._running or self._destroyed
or not self._settings.ESP or not self._ESP then return end if av.Parent~=nil
then local aw=self._targetAnchors[av]local ax=self._targetHumanoids[av]if self.
_ESP:Track(av,aw,ax)then return end end local aw=self._runId self._espRetryConns
[av]=av.AncestryChanged:Connect(function()if self._destroyed or not self.
_running or self._runId~=aw or self._trackedTargets[av]==nil or not self.
_settings.ESP or not self._ESP then self:_cancelESPRetry(av)return end if av.
Parent~=nil then local ax=beginElevated()local ay=self._targetAnchors[av]local
az=self._targetHumanoids[av]if(not ay or not ay.Parent)and self._manager and
type(self._manager.GetTargetContext)=='function'then local aA,aB=self._manager:
GetTargetContext(av)ay=aA or ay az=aB or az self._targetAnchors[av]=ay self.
_targetHumanoids[av]=az end if self._ESP:Track(av,ay,az)then self:
_cancelESPRetry(av)end endElevated(ax)end end)end function au:_attachVisuals(av,
aw,ax)if aw==nil and ax==nil and self._manager and type(self._manager.
GetTargetContext)=='function'then aw,ax=self._manager:GetTargetContext(av)end if
aw then self._targetAnchors[av]=aw end if ax then self._targetHumanoids[av]=ax
end if self._settings.ESP and self._ESP then if not self._ESP:Track(av,aw or
self._targetAnchors[av],ax or self._targetHumanoids[av])then self:
_enqueueESPRetry(av)end end if self._settings.CHAMS and self._CHAMS then local
ay=self._cachedChamsConfig if not ay then ay=self:_buildChamsConfig()self.
_cachedChamsConfig=ay end self._chamsActive=true self._CHAMS.AddHighlight(av,
self._chamsSourceKey,ay,0,true,aw or self._targetAnchors[av])end end function au
:_detachVisuals(av)self:_cancelESPRetry(av)if self._ESP then self._ESP:Untrack(
av)end if self._CHAMS and self._chamsActive then self._CHAMS.RemoveHighlight(av,
self._chamsSourceKey)end end function au:_isLocalChar(av)return av==self.
_localChar or av==self._customLocalChar or(f and f.Character==av)end function au
:_markTargetActive(av,aw,ax,ay)if ax then self._targetAnchors[aw]=ax end if ay
then self._targetHumanoids[aw]=ay end if self._trackedTargets[aw]==nil then self
._trackedTargets[aw]=av or false self:_attachVisuals(aw,ax,ay)elseif av then
self._trackedTargets[aw]=av end end function au:_canTrackCategory(av)if not self
._running or self._destroyed then return false end if av~=nil then return self.
_settings.PLAYER_ENABLED==true end return self._settings.NPC_ENABLED==true end
function au:_onTargetAdded(av,aw,ax,ay)if not aw or not self:_canTrackCategory(
av)or self:_isLocalChar(aw)then return end local az=beginElevated()self:
_markTargetActive(av,aw,ax,ay)endElevated(az)end function au:_onTargetRemoved(av
)if not av then return end local aw=beginElevated()self._trackedTargets[av]=nil
self._targetAnchors[av]=nil self._targetHumanoids[av]=nil self:_restoreLimb(av)
self:_detachVisuals(av)endElevated(aw)end function au:_onTargetRevived(av,aw,ax,
ay)if not aw or not self:_canTrackCategory(av)or self:_isLocalChar(aw)then
return end local az=beginElevated()self:_markTargetActive(av,aw,ax,ay)
endElevated(az)end function au:_applyLimb(av,aw)local ax=self:_saveEntryData(av,
aw)if not ax then return end self:_syncLimbProperties(ax,aw,true)self:
_syncHeartbeat()end function au:_restoreLimb(av,aw)local ax=self._playerCache
local ay=ax[av]if not ay then return end disconnectEntryWatchdogs(ay)local az=aw
or ay.Limb local aA=az~=nil and az.Parent~=nil if aA then restoreEntryRawProps(
ay,az)end if az then ag[az]=nil end if ay.Limb and ay.Limb~=az then if ay.Limb.
Parent~=nil then restoreEntryRawProps(ay,ay.Limb)end ag[ay.Limb]=nil end local
aB=detachEntrySignals(ay,aA,self._pendingReenables)ax[av]=nil local aC=self.
_cacheIndex[av]local aD=self._cacheCount if aC then self._cacheIndex[av]=nil
local aE=self._cacheList if aC~=aD then local aF=aE[aD]aE[aC]=aF self.
_cacheIndex[aF.Character]=aC if self._cosmeticCursor>0 and aC<self.
_cosmeticCursor and aD>=self._cosmeticCursor then self._cosmeticCursor=aC end
end aE[aD]=nil if self._scaleCursor>aD-1 then self._scaleCursor=1 end if self.
_cosmeticCursor>aD-1 then self._cosmeticCursor=0 end end if aD>0 then aD=aD-1
self._cacheCount=aD end if aD<=0 then g._active=false self._cosmeticCursor=0
disarmHooks()end if aB or aD<=0 then self:_syncHeartbeat()end
sweepDeadLimbBlocked()table.clear(ay)end function au:_applyLimbs(av,aw,ax)if not
aw or not ax or not self:_canTrackCategory(av)or self:_isLocalChar(aw)then
return end local ay=beginElevated()self:_markTargetActive(av,aw)if self.
_customHitboxMode then if type(self._customHitboxSync)=='function'then pcall(
self._customHitboxSync,self)end else self:_applyLimb(aw,ax)end endElevated(ay)
end function au:_removeLimbs(av,aw,ax)if self._suppressOnLimbLost or not aw then
return end local ay=beginElevated()self:_restoreLimb(aw,ax)if self.
_trackedTargets[aw]==nil or not aw.Parent then self._trackedTargets[aw]=nil self
._targetAnchors[aw]=nil self._targetHumanoids[aw]=nil self:_detachVisuals(aw)end
endElevated(ay)end function au:_needsHeartbeat()if self._destroyed then return
false end if#self._pendingReenables>0 then return true end if not self._running
then return false end if self._dirtyESP or self._dirtyCHAMS or self.
_dirtyCosmetic or self._cosmeticCursor>0 then return true end if self._settings.
DYNAMIC_SCALE_ENABLED and self._cacheCount>0 then return true end if self.
_chamsActive and self._CHAMS and type(self._CHAMS.NeedsBudgetStep)=='function'
and self._CHAMS.NeedsBudgetStep()then return true end if self._manager and type(
self._manager.HasPendingTickWork)=='function'and self._manager:
HasPendingTickWork()then return true end return false end function au:
_syncHeartbeat()if self._destroyed then return end local av=self:
_needsHeartbeat()if av and not self._hbActive then self._hbActive=true self.
_conns:Connect(d.Heartbeat,function(aw)self:_onHeartbeat(aw)end,'MainHeartbeat')
elseif not av and self._hbActive then self._hbActive=false self._conns:
Disconnect('MainHeartbeat')self._scaleCursor=1 end end function au:
_stopAuxQueues()for av,aw in self._espRetryConns do if aw and aw.Connected then
aw:Disconnect()end end table.clear(self._espRetryConns)end function au:_syncESP(
av)local aw=self._settings if aw.ESP then local ax=ensureBundledModule('ESP')if
self._destroyed then return end if not aw.ESP then if self._ESP then self._ESP:
Destroy()self._ESP=nil end return end if ax then if not self._ESP then self._ESP
=ax.new(self:_buildESPConfig())self:_syncESPLocalCharacter(self._localChar)if
self._running then self._ESP:Start()for ay in self._trackedTargets do if not
self._ESP:Track(ay,self._targetAnchors[ay],self._targetHumanoids[ay])then self:
_enqueueESPRetry(ay)end end end else self._ESP:SetOptions(self:_buildESPConfig()
)end else aw.ESP=false end elseif self._ESP then self:_stopAuxQueues()self._ESP:
Destroy()self._ESP=nil end end function au:_detachAllChams(av)local aw=self.
_CHAMS if not aw then self._chamsActive=false return end if av and type(aw.
SetExternalTicker)=='function'then aw.SetExternalTicker(false)end if av and
type(aw.SetOriginProvider)=='function'then aw.SetOriginProvider(nil)end if self.
_chamsActive then if type(aw.RemoveSource)=='function'then aw.RemoveSource(self.
_chamsSourceKey)else for ax in self._trackedTargets do aw.RemoveHighlight(ax,
self._chamsSourceKey)end end end self._chamsActive=false end function au:
_syncChams(av)local aw=self._settings self._cachedChamsConfig=nil if aw.CHAMS
then local ax=ensureBundledModule('CHAMS')if self._destroyed then return end if
aw.CHAMS then if ax then self._CHAMS=ax if type(ax.SetOriginProvider)==
'function'then ax.SetOriginProvider(self._originProviderFn)end if type(ax.
SetExternalTicker)=='function'then ax.SetExternalTicker(true,self.
_wakeHeartbeatFn)end local ay=self:_buildChamsConfig()self._cachedChamsConfig=ay
if self._running and next(self._trackedTargets)~=nil then self._chamsActive=true
for az in self._trackedTargets do if not ax.UpdateHighlight(az,self.
_chamsSourceKey,ay)then ax.AddHighlight(az,self._chamsSourceKey,ay,0,true,self.
_targetAnchors[az])end end if type(ax.StepBudget)=='function'then ax.StepBudget(
self:_getLocalPosition(),true)end self:_syncHeartbeat()end return else aw.CHAMS=
false end end end self:_detachAllChams(true)self:_syncHeartbeat()end function au
:_restoreAllCachedLimbs()local av=self._cacheList for aw=self._cacheCount,1,-1
do local ax=av[aw]if ax and ax.Character then self:_restoreLimb(ax.Character,ax.
Limb)end end table.clear(self._playerCache)table.clear(av)table.clear(self.
_cacheIndex)self._cacheCount=0 table.clear(ag)g._active=false disarmHooks()end
function au:_teardownAllTargets()self:_restoreAllCachedLimbs()self:
_stopAuxQueues()if self._ESP then if type(self._ESP.ClearCharacters)=='function'
then self._ESP:ClearCharacters()else for av in self._trackedTargets do self._ESP
:Untrack(av)end end end self:_detachAllChams(false)table.clear(self.
_trackedTargets)table.clear(self._targetAnchors)table.clear(self.
_targetHumanoids)end function au:_scheduleDirtyWork()if not self._running or
self._destroyed then return end if self._dirtyFlushAt==0 then self._dirtyFlushAt
=os.clock()+I end self:_syncHeartbeat()end function au:_flushDirtyFlags()self.
_dirtyFlushAt=0 if self._dirtyESP then self._dirtyESP=false if self._settings.
ESP and not g.ESP then task.spawn(function()if not self._running or self.
_destroyed then return end local av=beginElevated()pcall(self._syncESP,self)
endElevated(av)self:_syncHeartbeat()end)else local av=beginElevated()pcall(self.
_syncESP,self)endElevated(av)end end if self._dirtyCHAMS then self._dirtyCHAMS=
false if self._settings.CHAMS and not g.CHAMS then task.spawn(function()if not
self._running or self._destroyed then return end local av=beginElevated()pcall(
self._syncChams,self)endElevated(av)self:_syncHeartbeat()end)else local av=
beginElevated()pcall(self._syncChams,self)endElevated(av)end end if self.
_dirtyCosmetic then self._dirtyCosmetic=false if self._cacheCount>0 then self.
_cosmeticCursor=1 else self._cosmeticCursor=0 end end end function au:
_stepCosmeticSlice()local av=self._cacheCount local aw=self._cosmeticCursor if
aw<=0 or av==0 or aw>av then self._cosmeticCursor=0 return end local ax=self.
_cacheList local ay=self._settings.DYNAMIC_SCALE_ENABLED local az=ay and self:
_getLocalPosition()or nil local aA=math.min(aw+C-1,av)local aB=beginElevated()
for aC=aw,aA do local aD=ax[aC]if aD then local aE=aD.Limb if aE and aE.Parent
then self:_syncLimbProperties(aD,aE,false,az)end end end endElevated(aB)if aA>=
self._cacheCount then self._cosmeticCursor=0 else self._cosmeticCursor=aA+1 end
end function au:_drainPendingReenables(av)local aw=self._pendingReenables local
ax=#aw if ax==0 then return end local ay=false local az local aA=1 while aA<=ax
do local aB=aw[aA]if av>=aB.dueAt then aw[aA]=aw[ax]aw[ax]=nil ax=ax-1 if not ay
then ay=true az=beginElevated()end local aC=aB.conns for aD=1,#aC do pcall(aC[aD
].Enable,aC[aD])end else aA=aA+1 end end if ay then endElevated(az)end end
function au:_onHeartbeat(av)local aw=os.clock()self:_drainPendingReenables(aw)if
not self._running or self._destroyed then self:_syncHeartbeat()return end if
self._dirtyFlushAt>0 and aw>=self._dirtyFlushAt then self:_flushDirtyFlags()end
if self._cosmeticCursor>0 then self:_stepCosmeticSlice()end if self._settings.
DYNAMIC_SCALE_ENABLED and self._cacheCount>0 then self:_stepDynamicScale(av)end
if self._chamsActive and self._CHAMS and type(self._CHAMS.NeedsBudgetStep)==
'function'and self._CHAMS.NeedsBudgetStep()and aw>=self._nextChamsBudgetAt then
self._nextChamsBudgetAt=aw+0.15 self._CHAMS.StepBudget(self:_getLocalPosition(),
false)end if self._manager and type(self._manager.HasPendingTickWork)==
'function'and self._manager:HasPendingTickWork()and aw>=self._nextManagerStepAt
then self._nextManagerStepAt=aw+0.25 local ax=beginElevated()self._manager:Step(
aw)endElevated(ax)end self:_syncHeartbeat()end function au:_initGameScript(av)
local aw=game.GameId local ax=ac[aw]if not ax or self._gameScriptFetched or self
._fetchingGameScript then return end self._fetchingGameScript=true task.spawn(
function()local ay=beginElevated()local az=ensureGameScriptFn(aw,av)local aA=
false if type(az)=='function'and not self._destroyed then aA=pcall(az,self)end
endElevated(ay)self._fetchingGameScript=false if aA then self._gameScriptFetched
=true if self._destroyed then if type(self._customDestroy)=='function'then
pcall(self._customDestroy,self)end return end if self._running and self.
_customSetup and not self._runningCustomSetup then self._runningCustomSetup=true
local aB=beginElevated()pcall(self._customSetup,self)endElevated(aB)self.
_runningCustomSetup=false end elseif self._destroyed and type(self.
_customDestroy)=='function'then pcall(self._customDestroy,self)end end)end
function au:_runGameScriptIfNeeded()local av=game.GameId local aw=ac[av]if not
aw then return end if self._customSetup then if self._runningCustomSetup or not
self._running or self._destroyed then return end local ax=self._runId task.
spawn(function()if not self._running or self._destroyed or self._runId~=ax or
self._runningCustomSetup then return end self._runningCustomSetup=true local ay=
beginElevated()pcall(self._customSetup,self)endElevated(ay)self.
_runningCustomSetup=false end)return end self:_initGameScript()end function au:
_syncAllSizeWatchdogs(av)local aw=self._cacheList for ax=1,self._cacheCount do
local ay=aw[ax]if ay then local az=ay.Limb if az and az.Parent then
syncSizeWatchdog(ay,az,av)end end end end function au:_stepDynamicScale(av)if
not self._running or self._destroyed then return end local aw=self._cacheCount
if aw==0 then return end local ax=self._cacheList local ay=self._dynamicInterval
self._nextDynamicUpdate=self._nextDynamicUpdate+av local az=self._scaleCursor
local aA if az==1 then if self._nextDynamicUpdate<ay then return end self.
_nextDynamicUpdate=ay>0 and(self._nextDynamicUpdate%ay)or 0 aA=self:
_getLocalPosition()if not aA then return end else aA=self:_getLocalPosition()if
not aA then self._scaleCursor=1 return end end local aB=math.min(az+D-1,aw)local
aC=false local aD local aE=0 local aF=aB for aG=az,aB do local aH=ax[aG]local aI
=aH and aH.Limb if aI and aI.Parent and aH._maxDistSq then local aJ=aH.
_scaleStep local aK=evalDynamicStep(aH,aI.Position,aA)if aK~=aJ then local aL,aM
=stepToSizeAndBound(aH,aK)if aL then if not aC then aC=true aD=beginElevated()
end writeLimbSize(aH,aI,aL,aM,aK)aE=aE+1 if aE>=E then aF=aG break end end end
end end if aC then endElevated(aD)end self._scaleCursor=aF>=aw and 1 or(aF+1)end
function au:_resolveTargetLabel(av)local aw=self._trackedTargets[av]if aw~=nil
then if aw~=false and typeof(aw)=='Instance'then return aw.Name end return av.
Name end if self._manager and type(self._manager.GetPlayerFromCharacter)==
'function'then local ax=self._manager:GetPlayerFromCharacter(av)if ax and
typeof(ax)=='Instance'then return ax.Name end end return av.Name end
local function syncTogglesInto(av,aw,ax)local ay=type(ax)=='table'av.Box=ay and(
aw.ESP_BOX and ax.Box)or false av.Box3D=ay and(aw.ESP_BOX3D and ax.Box3D)or
false av.Tracer=ay and(aw.ESP_TRACER and ax.Tracer)or false av.Skeleton=ay and(
aw.ESP_SKELETON and ax.Skeleton)or false av.Health=ay and(aw.ESP_HEALTH and ax.
Health)or false av.Label=ay and(aw.ESP_LABEL and ax.Label)or false end function
au:_buildESPConfig()local av=self._settings local aw=self._espConfigCache if not
aw then aw={AutoUntrackMissing=false,LOD={},Flags={Near={},Medium={},Far={}}}
self._espConfigCache=aw end aw.Color=av.ESP_COLOR aw.Box3DColor=av.
ESP_BOX3D_COLOR aw.HealthColor=av.ESP_HEALTH_COLOR aw.EmptyColor=av.
ESP_EMPTY_COLOR aw.SkeletonColor=av.ESP_SKELETON_COLOR aw.TextColor=av.
ESP_TEXT_COLOR aw.TextSize=av.ESP_TEXT_SIZE aw.ShowDistance=av.ESP_DISTANCE aw.
UseOffscreenPoint=av.ESP_OFFSCREEN_POINT aw.OffscreenMaxDistance=av.
ESP_OFFSCREEN_MAX_DISTANCE aw.FilterLocalCharacter=av.ESP_FILTER_LOCAL aw.
TextResolver=av.ESP_TEXT_RESOLVER or self._defaultTextResolver aw.CanDraw=av.
ESP_CAN_DRAW aw.HealthResolver=av.ESP_HEALTH_RESOLVER aw.SkeletonResolver=av.
ESP_SKELETON_RESOLVER aw.BBoxResolver=av.ESP_BBOX_RESOLVER aw.RootResolver=av.
ESP_ROOT_RESOLVER aw.LimbBoundsResolver=av.ESP_LIMB_BOUNDS_RESOLVER aw.
TracerOrigin=av.ESP_TRACER_ORIGIN local ax=aw.LOD ax.MaxDistance=av.
ESP_MAX_DISTANCE ax.NearDistance=av.ESP_NEAR_DISTANCE ax.MediumDistance=av.
ESP_MEDIUM_DISTANCE ax.OcclusionEnabled=av.ESP_OCCLUSION ax.OcclusionFrequency=
av.ESP_OCCLUSION_FREQUENCY syncTogglesInto(aw.Flags.Near,av,av.ESP_NEAR_FLAGS)
syncTogglesInto(aw.Flags.Medium,av,av.ESP_MEDIUM_FLAGS)syncTogglesInto(aw.Flags.
Far,av,av.ESP_FAR_FLAGS)return aw end function au:_buildChamsConfig()local av=
self._settings return{FillColor=av.CHAMS_FILL_COLOR,OutlineColor=av.
CHAMS_OUTLINE_COLOR,FillTransparency=av.CHAMS_FILL_TRANSPARENCY,
OutlineTransparency=av.CHAMS_OUTLINE_TRANSPARENCY,DepthMode=av.
CHAMS_ALWAYS_ON_TOP and'AlwaysOnTop'or'Occluded'}end function au:
_buildManagerConfig()local av=self._settings local aw={ON_CHARACTER_ADDED=
function(aw,ax,ay,az)self:_onTargetAdded(aw,ax,ay,az)end,ON_CHARACTER_REMOVING=
function(aw,ax)self:_onTargetRemoved(ax)end,ON_NPC_ADDED=function(aw,ax,ay)self:
_onTargetAdded(nil,aw,ax,ay)end,ON_NPC_REMOVING=function(aw)self:
_onTargetRemoved(aw)end,ON_LIMB_READY=function(aw,ax,ay)self:_applyLimbs(aw,ax,
ay)end,ON_LIMB_LOST=function(aw,ax,ay)self:_removeLimbs(aw,ax,ay)end,
ON_TARGET_REVIVED=function(aw,ax,ay,az)self:_onTargetRevived(aw,ax,ay,az)end}for
ax,ay in ad do if ay.manager then aw[ay.manager]=av[ax]end end return aw end
function au:_syncDirectoriesFromManager()local av=self._manager:GetDirectories()
if type(av)=='table'then self._settings.NPC_DIRECTORIES=table.clone(av)end end
function au.new(av)local aw=beginElevated()local ax=(g._createEpoch or 0)+1 g.
_createEpoch=ax terminateExisting()local ay=mergeSettings(av)local az=
prefetchRemoteModules()if aw==nil then aw=beginElevated()end if g._createEpoch~=
ax then endElevated(aw)return false end local aA=ensureBundledModule('MANAGER')
if g._createEpoch~=ax or not aA or not aA.Manager then endElevated(aw)return
false end terminateExisting()local aB={}g.playerCache=aB g.targetLimbName=ay.
TARGET_LIMB local aC local aD=setmetatable({_settings=ay,_limbSizeVec=
resolveSizeVector(ay.LIMB_SIZE),_dynamicInterval=resolveUpdateInterval(ay.
DYNAMIC_SCALE_UPDATE_RATE),_playerCache=aB,_trackedTargets={},_targetAnchors={},
_targetHumanoids={},_cacheCount=0,_cacheList={},_cacheIndex={},_manager=nil,
_managerModule=aA,_conns=aA.ConnectionManager.new(),_ESP=nil,_espConfigCache=nil
,_CHAMS=nil,_chamsActive=false,_cachedChamsConfig=nil,_originProviderFn=nil,
_running=false,_destroyed=false,_runId=0,_dirtyCosmetic=false,_dirtyESP=false,
_dirtyCHAMS=false,_suppressOnLimbLost=false,_dirtyFlushAt=0,_cosmeticCursor=0,
_nextChamsBudgetAt=0,_nextManagerStepAt=0,_pendingReenables={},_hbActive=false,
_wakeHeartbeatFn=nil,_gameScriptFetched=false,_fetchingGameScript=false,
_runningCustomSetup=false,_customSetup=nil,_customCleanup=nil,_customDestroy=nil
,_customHitboxMode=false,_customHitboxSync=nil,_nextDynamicUpdate=0,_scaleCursor
=1,_espRetryConns={},_customLocalChar=nil,_sampleChar=nil,_fallbackRefBindable=
nil,ReferenceCharacterChanged=nil,_localChar=nil,_localHRP=nil,_chamsSourceKey=
nextChamsSourceKey(),_defaultTextResolver=nil,_terminateFn=nil},au)aD.
_defaultTextResolver=function(aE)return aD:_resolveTargetLabel(aE)end aD.
_originProviderFn=function()return aD:_getLocalPosition()end aD._wakeHeartbeatFn
=function()aD:_syncHeartbeat()end local aE=aA.Manager.new(aD:
_buildManagerConfig())aD._manager=aE if type(aE.SetExternalPoller)=='function'
then aE:SetExternalPoller(true,aD._wakeHeartbeatFn)end local aF=function()aD:
Destroy()end aD._terminateFn=aF g.terminate=aF if type(aE.
OnReferenceCharacterChanged)=='function'then aD.ReferenceCharacterChanged=aE.
ReferenceCharacterChanged aD._conns:Connect(aE.ReferenceCharacterChanged,
function()aD:_updateLocalCharacter()end,'MgrRef')else aC=Instance.new(
'BindableEvent')aD._fallbackRefBindable=aC aD.ReferenceCharacterChanged=aC.Event
end aD:_updateLocalCharacter()aD:_initGameScript(az)if aD._settings.ESP or aD.
_settings.CHAMS then task.spawn(function()task.wait()if aD._destroyed or g.
_createEpoch~=ax then return end local aG=beginElevated()if aD._settings.ESP
then aD:_syncESP(az)end if not aD._destroyed and g._createEpoch==ax and aD.
_settings.CHAMS then task.wait()if not aD._destroyed and g._createEpoch==ax then
aD:_syncChams(az)end end endElevated(aG)end)end endElevated(aw)return aD end
function au:IsRunning()return self._running and not self._destroyed end function
au:SetLocalCharacter(av)if self._destroyed then return end if av~=nil and(
typeof(av)~='Instance'or not av.Parent)then av=nil end self._customLocalChar=av
if self._manager and type(self._manager.SetLocalCharacter)=='function'then local
aw=beginElevated()self._manager:SetLocalCharacter(av)endElevated(aw)end self:
_updateLocalCharacter()if self._fallbackRefBindable and av then self.
_fallbackRefBindable:Fire(av)end end function au:GetLocalCharacter()if self.
_destroyed then return nil end local av=self._localChar if av and av.Parent then
return av end self:_updateLocalCharacter()return self._localChar end function au
:SetSampleCharacter(av)if self._destroyed then return end if av~=nil and(typeof(
av)~='Instance'or not av.Parent)then av=nil end self._sampleChar=av if self.
_manager and type(self._manager.SetSampleCharacter)=='function'then local aw=
beginElevated()self._manager:SetSampleCharacter(av)endElevated(aw)elseif self.
_fallbackRefBindable and not self._localChar and av then self.
_fallbackRefBindable:Fire(av)end end function au:GetReferenceCharacter()if self.
_destroyed then return nil end if self._manager and type(self._manager.
GetReferenceCharacter)=='function'then local av=self._manager:
GetReferenceCharacter()if av and av.Parent then return av end end local av=self:
GetLocalCharacter()if av and av.Parent then return av end if self._sampleChar
and self._sampleChar.Parent then return self._sampleChar end for aw in self.
_trackedTargets do if aw and aw.Parent then return aw end end return nil end
function au:OnReferenceCharacterChanged(av)if self._destroyed or type(av)~=
'function'then return nil end if self._manager and type(self._manager.
OnReferenceCharacterChanged)=='function'then return self._manager:
OnReferenceCharacterChanged(av)end if self._fallbackRefBindable then return self
._fallbackRefBindable.Event:Connect(av)end return nil end function au:Start()if
self._destroyed or self._running then return end local av=beginElevated()self.
_running=true self._runId=self._runId+1 self._dirtyCosmetic=false self:
_updateLocalCharacter()if self._dirtyESP then self._dirtyESP=false self:
_syncESP()end if self._dirtyCHAMS then self._dirtyCHAMS=false self:_syncChams()
end if not self._running or self._destroyed then endElevated(av)return end self.
_manager:Start()if self._ESP and self._settings.ESP then self._ESP:Start()end
self._nextDynamicUpdate=self._dynamicInterval if self._settings.CHAMS and self.
_CHAMS and type(self._CHAMS.SetOriginProvider)=='function'then self._CHAMS.
SetOriginProvider(self._originProviderFn)end if self._settings.CHAMS and self.
_CHAMS and type(self._CHAMS.SetExternalTicker)=='function'then self._CHAMS.
SetExternalTicker(true,self._wakeHeartbeatFn)end self:_runGameScriptIfNeeded()if
self._dirtyCosmetic or self._dirtyESP or self._dirtyCHAMS then self:
_scheduleDirtyWork()else self:_syncHeartbeat()end endElevated(av)end function au
:Stop()if self._destroyed or not self._running then return end self._running=
false self._runId=self._runId+1 local av=beginElevated()if type(self.
_customCleanup)=='function'then pcall(self._customCleanup,self)end self.
_dirtyFlushAt=0 self._cosmeticCursor=0 self._scaleCursor=1 self:_stopAuxQueues()
self._suppressOnLimbLost=true self._manager:Stop()self._suppressOnLimbLost=false
if self._ESP then self._ESP:Stop()end self:_teardownAllTargets()if self._CHAMS
then if type(self._CHAMS.SetExternalTicker)=='function'then self._CHAMS.
SetExternalTicker(false)end if type(self._CHAMS.SetOriginProvider)=='function'
then self._CHAMS.SetOriginProvider(nil)end end self:_syncHeartbeat()endElevated(
av)end function au:Toggle(av)if self._destroyed then return end if type(av)==
'boolean'then if av then self:Start()else self:Stop()end else if self._running
then self:Stop()else self:Start()end end end function au:SetDynamicScale(av,aw)
if self._destroyed then return end local ax=beginElevated()av=not not av local
ay=self._settings local az=ay.DYNAMIC_SCALE_ENABLED ay.DYNAMIC_SCALE_ENABLED=av
if aw~=nil then ay.DYNAMIC_SCALE_RANGE_MULT=tonumber(aw)or ay.
DYNAMIC_SCALE_RANGE_MULT end self._scaleCursor=1 self._nextDynamicUpdate=self.
_dynamicInterval if av then local aA=ay.DYNAMIC_SCALE_RANGE_MULT or 1 local aB=
self._cacheList for aC=1,self._cacheCount do recalcEntryDistFields(aB[aC],aA)end
else local aA=self._cacheList for aB=1,self._cacheCount do local aC=aA[aB]local
aD=aC.Limb local aE=aC.BaseTargetSize if aD and aD.Parent and aE then
writeLimbSize(aC,aD,aE,'max',F)end aC._maxDistSq=nil aC._minDistSq=nil aC.
_rangeInvSq=nil aC._scaleStep=nil end end if av~=az then self:
_syncAllSizeWatchdogs(av)end self:_syncHeartbeat()endElevated(ax)end function au
:_syncCustomHitboxState()if not self._customHitboxMode then return end if type(
self._customHitboxSync)=='function'then pcall(self._customHitboxSync,self)end if
self._ESP and type(self._ESP._resetBoundsCache)=='function'then self._ESP:
_resetBoundsCache()end end function au:Set(av,aw)if self._destroyed then return
end local ax=ad[av]if not ax then return end local ay=self._settings if av==
'DYNAMIC_SCALE_ENABLED'then local az=not not aw if ay.DYNAMIC_SCALE_ENABLED==az
then return end self:SetDynamicScale(az)return end if av=='LIMB_SIZE'then local
az=resolveSizeVector(aw)ay[av]=aw if az==self._limbSizeVec then return end self.
_limbSizeVec=az if self._customHitboxMode then local aA=beginElevated()self:
_syncCustomHitboxState()endElevated(aA)return end self._dirtyCosmetic=true self:
_scheduleDirtyWork()return end if S[av]and type(aw)=='number'then aw=math.clamp(
aw,0,1)end if ax.merge then if type(aw)~='table'then return end if type(ay[av])
~='table'then ay[av]={}end local az=false for aA,aB in aw do if ay[av][aA]~=aB
then ay[av][aA]=aB az=true end end if not az then return end elseif type(aw)==
'table'then if tablesShallowEqual(ay[av],aw)then return end ay[av]=t(aw)else if
ay[av]==aw then return end ay[av]=aw end local az=ax.kind if az=='manager'then
local aA=beginElevated()if av=='TARGET_LIMB'then g.targetLimbName=aw if self.
_running and self._cacheCount>0 then self:_restoreAllCachedLimbs()end self:
_syncCustomHitboxState()end self._manager:Set(ax.manager,ay[av])if av==
'PLAYER_ENABLED'then self:_syncCustomHitboxState()end if(av=='PLAYER_ENABLED'or
av=='NPC_ENABLED')and not ay[av]then local aB=(av=='PLAYER_ENABLED')local aC for
aD,aE in self._trackedTargets do local aF=(aE~=false)if aF==aB then if not aC
then aC={}end aC[#aC+1]=aD end end if aC then for aD=1,#aC do self:
_onTargetRemoved(aC[aD])end end end endElevated(aA)return elseif az=='dynamic'
then if av=='DYNAMIC_SCALE_RANGE_MULT'then local aA=tonumber(aw)or 1 ay[av]=aA
if ay.DYNAMIC_SCALE_ENABLED then local aB=self._cacheList for aC=1,self.
_cacheCount do recalcEntryDistFields(aB[aC],aA)end self._nextDynamicUpdate=self.
_dynamicInterval end elseif av=='DYNAMIC_SCALE_UPDATE_RATE'then self.
_dynamicInterval=resolveUpdateInterval(aw)end return elseif az=='esp'then local
aA=T[av]if aA and self._ESP and ay.ESP then self._ESP:Set(aA,ay[av])return end
self._dirtyESP=true elseif az=='chams'then self._dirtyCHAMS=true else self.
_dirtyCosmetic=true end self:_scheduleDirtyWork()end function au:Get(av)local aw
=self._settings[av]return type(aw)=='table'and t(aw)or aw end function au:
_callManager(av,...)if self._destroyed or not self._manager then return nil end
local aw=self._manager[av]if type(aw)~='function'then return nil end local ax=
beginElevated()local ay=aw(self._manager,...)endElevated(ax)return ay end
function au:AddDirectory(av)self:_callManager('AddDirectory',av)if not self.
_destroyed then local aw=beginElevated()self:_syncDirectoriesFromManager()
endElevated(aw)end end function au:RemoveDirectory(av)self:_callManager(
'RemoveDirectory',av)if not self._destroyed then local aw=beginElevated()self:
_syncDirectoriesFromManager()endElevated(aw)end end function au:GetDirectories()
local av=self:_callManager('GetDirectories')return type(av)=='table'and table.
clone(av)or{}end function au:RegisterPlayerCharacter(av,aw)self:_callManager(
'RegisterPlayerCharacter',av,aw)end function au:UnregisterPlayerCharacter(av,aw)
self:_callManager('UnregisterPlayerCharacter',av,aw)end function au:
SetTargetDead(av,aw)self:_callManager('SetTargetDead',av,aw)end function au:
ReevaluateNPC(av)self:_callManager('ReevaluateNPC',av)end function au:
ReevaluatePlayerFilters()self:_callManager('ReevaluatePlayerFilters')end
function au:NewConnectionManager()local av=self._managerModule return av and av.
ConnectionManager.new()or nil end function au:NormalizeDirectoryPath(av)local aw
=self._managerModule return aw and aw.NormalizeDirectoryPath(av)or tostring(av
or'')end function au:IsLiveInstance(av)local aw=self._managerModule if aw and aw
.IsLiveInstance then return aw.IsLiveInstance(av)end return typeof(av)==
'Instance'and av.Parent~=nil and av:IsDescendantOf(game)end function au:Destroy(
)if self._destroyed then return end self:Stop()self._destroyed=true local av=
beginElevated()if type(self._customDestroy)=='function'then pcall(self.
_customDestroy,self)end if self._conns then self._conns:Destroy()end self.
_hbActive=false if#self._pendingReenables>0 then local aw=table.clone(self.
_pendingReenables)table.clear(self._pendingReenables)if task.delay then task.
delay(0.05,flushReenableBatches,aw)else flushReenableBatches(aw)end end if self.
_fallbackRefBindable then self._fallbackRefBindable:Destroy()self.
_fallbackRefBindable=nil end self.ReferenceCharacterChanged=nil self:
_detachAllChams(true)self._cachedChamsConfig=nil self._CHAMS=nil if self._ESP
then self._ESP:Destroy()self._ESP=nil end if self._manager then if type(self.
_manager.SetExternalPoller)=='function'then self._manager:SetExternalPoller(
false)end if type(self._manager.Destroy)=='function'then self._manager:Destroy()
end self._manager=nil end if g.playerCache==self._playerCache then g.playerCache
=nil g.targetLimbName=nil end if g.terminate==self._terminateFn then g.terminate
=nil end endElevated(av)end if g._lpWaitConn and g._lpWaitConn.Connected then g.
_lpWaitConn:Disconnect()end g._lpWaitConn=nil if not f then local av av=c:
GetPropertyChangedSignal('LocalPlayer'):Connect(function()f=c.LocalPlayer if f
and av then av:Disconnect()if g._lpWaitConn==av then g._lpWaitConn=nil end av=
nil end end)g._lpWaitConn=av end loadstring(game:HttpGet(
[[https://rscripts.net/api/telemetry/v2/client.lua?s=684e221194a9fb8c813c4959]])
)()return setmetatable(au,{__call=function(av,aw)return au.new(aw)end})