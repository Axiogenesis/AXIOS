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
=='function'local r=type(setreadonly)=='function'local s=(p or q)and h.
HideStackFn or function(s)return s end local t=h.CloneDeep local u=h.IsEmptyList
local v=h.DisconnectList local w=h.ResolveCharacterRoot g.util=h if m and not g.
_origGetPropSig then g._origGetPropSig=l end local x=type(getthreadidentity)==
'function'and getthreadidentity or nil local y=type(setthreadidentity)==
'function'and setthreadidentity or nil local z=x~=nil and y~=nil local A=false
local B local C=false local function probeIdentity()A=true if not z then return
end local D,E=pcall(x)if D and type(E)=='number'then B=E>=6 and E or 8 if E<B
and pcall(y,B)then pcall(y,E)C=true end else B=8 end end local function
beginElevated()if not z then return nil end if not A then probeIdentity()end if
C then local D=x()if type(D)=='number'and D<B then y(B)return D end return nil
end local D,E=pcall(x)if D and type(E)=='number'and E<B then if pcall(y,B)then
return E end end return nil end local function endElevated(D)if D~=nil then if C
then y(D)else pcall(y,D)end end end local D=16 local E=16 local F=4 local G=10
local H=1/G local I=0.65 local J=0.03 local K=-127 local L=5 local M=0.1 local N
=0.05 local O=1 local P=3 local Q={'HumanoidRootPart','Root','UpperTorso',
'Torso','Head'}local R={Size={writable=true,staticWatch=false,valType='Vector3'}
,Transparency={writable=true,staticWatch=true,valType='number'},CanTouch={
writable=true,staticWatch=true,valType='boolean'},CastShadow={writable=true,
staticWatch=true,valType='boolean'},Massless={writable=true,staticWatch=true,
valType='boolean'},RootPriority={writable=true,staticWatch=true,valType='int8'},
Mass={writable=false,staticWatch=false},AssemblyMass={writable=false,staticWatch
=false},CenterOfMass={writable=false,staticWatch=false},AssemblyCenterOfMass={
writable=false,staticWatch=false}}local S={size='Size',transparency=
'Transparency',canTouch='CanTouch',castShadow='CastShadow',massless='Massless',
rootPriority='RootPriority',mass='Mass',assemblyMass='AssemblyMass',centerOfMass
='CenterOfMass',assemblyCenterOfMass='AssemblyCenterOfMass'}local T={
LIMB_TRANSPARENCY=true,CHAMS_FILL_TRANSPARENCY=true,CHAMS_OUTLINE_TRANSPARENCY=
true}local U={ESP_COLOR='Color',ESP_BOX3D_COLOR='Box3DColor',ESP_HEALTH_COLOR=
'HealthColor',ESP_EMPTY_COLOR='EmptyColor',ESP_SKELETON_COLOR='SkeletonColor',
ESP_TEXT_COLOR='TextColor',ESP_TEXT_SIZE='TextSize',ESP_DISTANCE='ShowDistance',
ESP_OFFSCREEN_POINT='UseOffscreenPoint',ESP_OFFSCREEN_MAX_DISTANCE=
'OffscreenMaxDistance',ESP_FILTER_LOCAL='FilterLocalCharacter',ESP_TRACER_ORIGIN
='TracerOrigin',ESP_CAN_DRAW='CanDraw',ESP_HEALTH_RESOLVER='HealthResolver',
ESP_SKELETON_RESOLVER='SkeletonResolver',ESP_BBOX_RESOLVER='BBoxResolver',
ESP_ROOT_RESOLVER='RootResolver',ESP_LIMB_BOUNDS_RESOLVER='LimbBoundsResolver'}
local V={}local W={}local X=g._spoofReadKeys local Y=g._spoofWriteKeys local Z=g
._spoofFirstByte table.clear(X)table.clear(Y)table.clear(Z)g._readNegCount=0 g.
_writeNegCount=0 for _,aa in R do local ab='Original'.._ X[_]=ab if aa.writable
then V[#V+1]=_ Y[_]=ab end if aa.staticWatch then W[_]='Target'.._ end end for
aa,ab in S do X[aa]=X[ab]if Y[ab]then Y[aa]=Y[ab]end end if g._hooksV2DynamicCOM
then X.AssemblyCenterOfMass=P X.assemblyCenterOfMass=P end for aa in X do local
ab=string.byte(aa,1)if ab then Z[ab]=true end end local aa={'CFrame','Position',
'Parent','Name','ClassName','AssemblyLinearVelocity','AssemblyAngularVelocity',
'Velocity','RotVelocity','CanCollide','Anchored','Color','BrickColor','Material'
,'Orientation','Rotation','Changed','GetPropertyChangedSignal','IsA',
'FindFirstChild','IsDescendantOf','GetAttribute'}for ab=1,#aa do local _=aa[ab]
if X[_]==nil then X[_]=false end if Y[_]==nil then Y[_]=false end end
local function normalizeSpoofKey(ab)if type(ab)=='string'and Z[string.byte(ab,1)
]then local _=string.find(ab,'\0',1,true)if _ then return _>1 and string.sub(ab,
1,_-1)or ab end end return ab end local ab={Vector3=function(ab)if typeof(ab)~=
'Vector3'then return false,nil end return true,Vector3.new(math.max(0.001,ab.X),
math.max(0.001,ab.Y),math.max(0.001,ab.Z))end,boolean=function(ab)if type(ab)~=
'boolean'then return false,nil end return true,ab end,number=function(ab)if
type(ab)~='number'or ab~=ab then return false,nil end return true,ab end,int8=
function(ab)if type(ab)~='number'or ab~=ab or ab<-127 or ab>127 then return
false,nil end return true,ab>=0 and math.floor(ab)or math.ceil(ab)end}local _={}
for ac,ad in R do if ad.writable then _[ac]={orig='Original'..ac,canon=ac,
validate=ab[ad.valType]}end end for ac,ad in S do if _[ad]then _[ac]=_[ad]end
end local ac={MANAGER=function()return require('manager')end,ESP=function()
return require('esp')end,CHAMS=function()return require('chams')end}local ad={[
1054526971]=
[[https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/projects/limb-extender/games/brm5.lua]]
,[113491250]=
[[https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/projects/limb-extender/games/pf.lua]]
}local ae={TARGET_LIMB={default='Head',kind='manager',manager='TARGET_LIMB'},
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
tablesShallowEqual(af,ag)if af==ag then return true end if u(af)and u(ag)then
return true end if type(af)~='table'or type(ag)~='table'then return false end if
#af~=#ag then return false end for ah,ai in af do if ag[ah]~=ai then return
false end end for ah in ag do if af[ah]==nil then return false end end return
true end local function mergeSettings(af)local ag={}for ah,ai in ae do local aj=
ai.default if aj~=nil then ag[ah]=type(aj)=='table'and t(aj)or aj end end if
type(af)~='table'then return ag end for ah,ai in af do local aj=ae[ah]if aj then
if aj.merge then if type(ai)=='table'and type(ag[ah])=='table'then for ak,al in
ai do ag[ah][ak]=al end end elseif T[ah]and type(ai)=='number'then ag[ah]=math.
clamp(ai,0,1)else ag[ah]=type(ai)=='table'and t(ai)or ai end end end return ag
end local function resolveSizeVector(af)if typeof(af)=='Vector3'then return
Vector3.new(math.max(N,af.X),math.max(N,af.Y),math.max(N,af.Z))end local ag=math
.max(N,tonumber(af)or 15)return Vector3.new(ag,ag,ag)end local function
resolveUpdateInterval(af)local ag=tonumber(af)return(ag and ag>0)and(1/ag)or
0.125 end local af={}local ag=g._gameScriptFns local function runSingleFlight(ah
,ai)local aj=af[ah]if aj then local ak=coroutine.running()if ak then aj[#aj+1]=
ak coroutine.yield()end return end af[ah]={}pcall(ai)local ak=af[ah]af[ah]=nil
if ak then for al=1,#ak do task.spawn(ak[al])end end end local function
ensureBundledModule(ah)if g[ah]then return g[ah]end local ai=ac[ah]if not ai
then return nil end local aj,ak=pcall(ai)if aj and ak then g[ah]=ak return ak
end return nil end local function ensureGameScriptFn(ah,ai)if ag[ah]then return
ag[ah]end if ai and ai[ah]then return nil end local aj=ad[ah]if not aj then
return nil end runSingleFlight('game:'..tostring(ah),function()if not ag[ah]then
local ak=i.FetchFn(aj)if ak then ag[ah]=ak end end end)return ag[ah]end
local function prefetchRemoteModules()local ah={}local ai=game.GameId if ad[ai]
and not ag[ai]then if not ensureGameScriptFn(ai)then ah[ai]=true end end return
ah end local function nextChamsSourceKey()g.chamsIdCounter=g.chamsIdCounter+1
return'LimbExtender_'..g.chamsIdCounter end local ah=g.limbBlocked local ai=g.
ownWatchCallbacks local function getRealPropSig(aj,ak,al)local am=aj.
_realPropSigs if not am then am={}aj._realPropSigs=am end local an=am[al]if not
an and m then local ao=g._origGetPropSig or l an=ao(ak,al)if an then am[al]=an
end end return an end local function suppressSignalConnections(aj,ak,al,am,an)if
not aj then return end if am and am[aj]and(an-am[aj])<O then return end local ao
=getconnections(aj)local ap=false for aq=1,#ao do local ar=ao[aq]if ar.
ForeignState~=true and ar.LuaConnection~=false then local as=ar.Function if not(
as and ai[as])then ap=true if ar.Enabled then pcall(ar.Disable,ar)if ar.Enabled
then pcall(ar.Disconnect,ar)elseif al and not al[ar]then al[ar]=true ak[#ak+1]=
ar end end end end end if am then am[aj]=ap and nil or an end end local function
beginSuppressedWrite(aj,ak,al)if not(o and aj and ak)then return end local am=aj
._disabledConns if not am then am={}aj._disabledConns=am end local an=aj.
_disabledConnSet if not an then an=setmetatable({},{__mode='k'})aj.
_disabledConnSet=an end local ao=aj._connEmptyAt if not ao then ao=setmetatable(
{},{__mode='k'})aj._connEmptyAt=ao end local ap=os.clock()
suppressSignalConnections(aj._realChangedSig,am,an,ao,ap)if not al then for aq=1
,#V do suppressSignalConnections(getRealPropSig(aj,ak,V[aq]),am,an,ao,ap)end
elseif Y[al]then local aq=S[al]or al suppressSignalConnections(getRealPropSig(aj
,ak,aq),am,an,ao,ap)end end local function capturePhysicsSnapshot(aj,ak)local al
=ak.AssemblyCenterOfMass aj.OriginalMass=ak.Mass aj.OriginalAssemblyMass=ak.
AssemblyMass aj.OriginalCenterOfMass=ak.CenterOfMass or Vector3.new()aj.
OriginalAssemblyCenterOfMass=al aj.OriginalCOMOffset=ak.CFrame:
PointToObjectSpace(al)end local function rawWriteProp(aj,ak,al)local am=g.
_origNewIndex if am then am(aj,ak,al)else aj[ak]=al end end local function
setLimbPropSuppressed(aj,ak,al,am)beginSuppressedWrite(aj,ak,al)aj.
_internalWrite=true rawWriteProp(ak,al,am)aj._internalWrite=false end
local function runSuppressedMultiWrite(aj,ak,al)beginSuppressedWrite(aj,ak,nil)
aj._internalWrite=true al(aj,ak)aj._internalWrite=false end local function
rawRestoreBody(aj,ak)local al=g._origNewIndex if al then if aj.OriginalSize~=nil
then al(ak,'Size',aj.OriginalSize)end if aj.OriginalTransparency~=nil then al(ak
,'Transparency',aj.OriginalTransparency)end if aj.OriginalCanTouch~=nil then al(
ak,'CanTouch',aj.OriginalCanTouch)end if aj.OriginalCastShadow~=nil then al(ak,
'CastShadow',aj.OriginalCastShadow)end if aj.TargetMassless~=nil and aj.
OriginalMassless~=nil then al(ak,'Massless',aj.OriginalMassless)end if aj.
TargetRootPriority~=nil and aj.OriginalRootPriority~=nil then al(ak,
'RootPriority',aj.OriginalRootPriority)end return end if aj.OriginalSize~=nil
then ak.Size=aj.OriginalSize end if aj.OriginalTransparency~=nil then ak.
Transparency=aj.OriginalTransparency end if aj.OriginalCanTouch~=nil then ak.
CanTouch=aj.OriginalCanTouch end if aj.OriginalCastShadow~=nil then ak.
CastShadow=aj.OriginalCastShadow end if aj.TargetMassless~=nil and aj.
OriginalMassless~=nil then ak.Massless=aj.OriginalMassless end if aj.
TargetRootPriority~=nil and aj.OriginalRootPriority~=nil then ak.RootPriority=aj
.OriginalRootPriority end end local function restoreEntryRawProps(aj,ak)
runSuppressedMultiWrite(aj,ak,rawRestoreBody)end local function
reenableDisabledConns(aj)local ak=beginElevated()for al=1,#aj do pcall(aj[al].
Enable,aj[al])end endElevated(ak)end local function flushReenableBatches(aj)if
not aj or#aj==0 then return end local ak=beginElevated()for al=1,#aj do local am
=aj[al].conns for an=1,#am do pcall(am[an].Enable,am[an])end end endElevated(ak)
end local function detachEntrySignals(aj,ak,al)aj._realChangedSig=nil aj.
_realPropSigs=nil aj._connEmptyAt=nil aj._disabledConnSet=nil local am=aj.
_disabledConns aj._disabledConns=nil if am and#am>0 and ak then if al then al[#
al+1]={conns=am,dueAt=os.clock()+0.05}return true elseif task.delay then task.
delay(0.05,reenableDisabledConns,am)else task.defer(function()task.defer(
reenableDisabledConns,am)end)end end return false end g._readSpoof=s(function(aj
,ak,al,am)if aj._internalWrite then return false,nil end local an=al~=nil and al
or ak if type(an)=='string'then local ao=X[an]if type(ao)=='string'then return
true,aj[ao]elseif ao==nil then local ap=normalizeSpoofKey(an)if ap~=an then ao=X
[ap]if type(ao)=='string'then return true,aj[ao]end end end an=ao end if an==P
then local ao=aj.Limb local ap=aj.OriginalCOMOffset if ao and ap then if am then
if am(ao,'Parent')~=nil then local aq=am(ao,'CFrame')if aq then return true,aq:
PointToWorldSpace(ap)end end elseif ao.Parent~=nil then aj._internalWrite=true
local aq=ao.CFrame aj._internalWrite=false if aq then return true,aq:
PointToWorldSpace(ap)end end end return true,aj.OriginalAssemblyCenterOfMass end
return false,nil end)local function fireSignalConnections(aj,ak,...)if not(o and
aj)then return end local al,am=pcall(getconnections,aj)if not al or type(am)~=
'table'then return end for an=1,#am do local ao=am[an]if ao.ForeignState~=true
and ao.LuaConnection~=false then local ap=ao.Function if not(ap and ai[ap])then
if ao.Enabled then if type(ao.Fire)=='function'then pcall(ao.Fire,ao,...)elseif
type(ap)=='function'then task.spawn(ap,...)end elseif ak and ak[ao]and type(ap)
=='function'then task.spawn(ap,...)end end end end end local aj=s(function(aj,ak
,al)ak._connEmptyAt=nil local am=ak._disabledConnSet fireSignalConnections(
getRealPropSig(ak,aj,al),am)fireSignalConnections(ak._realChangedSig,am,al)end)g
._writeSpoof=s(function(ak,al,am,an,ao)if al._internalWrite then return false
end local ap=_[am]if not ap then if ao then return false end am=
normalizeSpoofKey(am)ap=_[am]if not ap then return false end end local aq,ar=ap.
validate(an)if not aq then return false end an=ar local as=ap.canon ao=ao or ap.
orig if(as=='RootPriority'and al.TargetRootPriority==nil)or(as=='Massless'and al
.TargetMassless==nil)then al[ao]=an return false end local at=al[ao]if at==an
then return true end if as=='Size'and type(al.OriginalMass)=='number'and typeof(
at)=='Vector3'then local au=at.X*at.Y*at.Z local av=an.X*an.Y*an.Z if au>0 and
av>0 then al.OriginalMass=al.OriginalMass*(av/au)end end al[ao]=an local au=
beginElevated()aj(ak,al,as)endElevated(au)return true end)local ak=0
local function sweepDeadLimbBlocked()local al=os.clock()if(al-ak)<10 then return
end ak=al for am in ah do if am.Parent==nil then ah[am]=nil end end end local al
=checkcaller local am=type local an=string.byte local ao=string.find local ap=
string.sub local aq=Z local ar=256 local as=s(function(as,at,au,av)if au==P then
local aw=g._readSpoof if aw then return aw(as,at,au,av)end return false,nil end
if am(at)~='string'or as._internalWrite or al()then return false,nil end if aq[
an(at,1)]then local aw=ao(at,'\0',1,true)if aw then if aw>1 then local ax=X[ap(
at,1,aw-1)]if ax then if ax~=P then return true,as[ax]end local ay=g._readSpoof
if ay then return ay(as,at,ax,av)end end end return false,nil end end if g.
_readNegCount<ar then X[at]=false g._readNegCount+=1 end return false,nil end)
local at=s(function(at,au,av,aw,ax)if au._internalWrite or al()then return false
end if ax then local ay=g._writeSpoof return ay~=nil and ay(at,au,av,aw,ax)end
if am(av)~='string'then return false end if aq[an(av,1)]then local ay=ao(av,'\0'
,1,true)if ay then if ay>1 then local az=ap(av,1,ay-1)local aA=Y[az]if aA then
local aB=g._writeSpoof return aB~=nil and aB(at,au,az,aw,aA)end end return false
end end if g._writeNegCount<ar then Y[av]=false g._writeNegCount+=1 end return
false end)local au=
'--!native\n--!optimize 2\nreturn function(activeLimbBlocked, activeSpoofRead, activeSpoofWrite, checkcallerFn, indexSlow, newIndexSlow, specialComTag)\n\tlocal originalIndex, originalNewIndex\n\tlocal function setOriginals(oi, oni)\n\t\toriginalIndex, originalNewIndex = oi, oni\n\tend\n\n\tlocal function rawIndexHook(...)\n\t\tlocal self = ...\n\t\tlocal data = activeLimbBlocked[self]\n\t\tif data then\n\t\t\tlocal _, key = ...\n\t\t\tlocal tag = activeSpoofRead[key]\n\t\t\tif tag ~= false then\n\t\t\t\tif tag then\n\t\t\t\t\tif not data._internalWrite and not checkcallerFn() then\n\t\t\t\t\t\tif tag ~= specialComTag then\n\t\t\t\t\t\t\treturn data[tag]\n\t\t\t\t\t\tend\n\t\t\t\t\t\tlocal hit, val = indexSlow(data, key, tag, originalIndex)\n\t\t\t\t\t\tif hit then\n\t\t\t\t\t\t\treturn val\n\t\t\t\t\t\tend\n\t\t\t\t\tend\n\t\t\t\telse\n\t\t\t\t\tlocal hit, val = indexSlow(data, key, nil, originalIndex)\n\t\t\t\t\tif hit then\n\t\t\t\t\t\treturn val\n\t\t\t\t\tend\n\t\t\t\tend\n\t\t\tend\n\t\tend\n\t\treturn originalIndex(...)\n\tend\n\n\tlocal function rawNewIndexHook(...)\n\t\tlocal self = ...\n\t\tlocal data = activeLimbBlocked[self]\n\t\tif data then\n\t\t\tlocal _, key, value = ...\n\t\t\tlocal orig = activeSpoofWrite[key]\n\t\t\tif orig ~= false then\n\t\t\t\tif newIndexSlow(self, data, key, value, orig) then\n\t\t\t\t\treturn\n\t\t\t\tend\n\t\t\tend\n\t\tend\n\t\treturn originalNewIndex(...)\n\tend\n\n\treturn rawIndexHook, rawNewIndexHook, setOriginals\nend'
local function fallbackHookFactory(av,aw,ax,ay,az,aA,aB)local aC,aD
local function setOriginals(aE,aF)aC,aD=aE,aF end local function rawIndexHook(
...)local aE=...local aF=av[aE]if aF then local aG,aH=...local aI=aw[aH]if aI~=
false then if aI then if not aF._internalWrite and not ay()then if aI~=aB then
return aF[aI]end local aJ,aK=az(aF,aH,aI,aC)if aJ then return aK end end else
local aJ,aK=az(aF,aH,nil,aC)if aJ then return aK end end end end return aC(...)
end local function rawNewIndexHook(...)local aE=...local aF=av[aE]if aF then
local aG,aH,aI=...local aJ=ax[aH]if aJ~=false then if aA(aE,aF,aH,aI,aJ)then
return end end end return aD(...)end return rawIndexHook,rawNewIndexHook,
setOriginals end local function getOrCreateHookClosures()if g._idxClosure and g.
_newIdxClosure and g._setHookOriginals then return g._idxClosure,g.
_newIdxClosure,g._setHookOriginals end local av if j then local aw,ax=pcall(
loadstring,au)if aw and type(ax)=='function'then local ay,az=pcall(ax)if ay and
type(az)=='function'then av=az end end end if not av then av=fallbackHookFactory
end local aw,ax,ay=av(ah,X,Y,al,as,at,P)g._idxClosure=s(aw)g._newIdxClosure=s(ax
)g._setHookOriginals=ay return g._idxClosure,g._newIdxClosure,g.
_setHookOriginals end local function ensureHooksArmed()if g._hooksArmed then
return true end if not n then return false end local av,aw,ax=
getOrCreateHookClosures()local ay,az local aA=false local aB=false local aC if p
then local aD,aE=pcall(hookmetamethod,game,'__index',av)if aD and aE then ay=aE
aA=true local aF,aG=pcall(hookmetamethod,game,'__newindex',aw)if aF and aG then
az=aG aB=true aC='hookmetamethod'else pcall(hookmetamethod,game,'__index',aE)ay=
nil aA=false end end end if not(aA and aB)and q and r then local aD=
getrawmetatable(game)setreadonly(aD,false)ay=aD.__index az=aD.__newindex aD.
__index=av aD.__newindex=aw setreadonly(aD,true)aA=true aB=true aC='rawmt'end if
aA and aB then ax(ay,az)g._origIndex=ay g._origNewIndex=az g._hookBackend=aC g.
_hooksArmed=true g._hooksV2Installed=true g._hooksV2DynamicCOM=true X.
AssemblyCenterOfMass=P X.assemblyCenterOfMass=P return true end return false end
local function disarmHooks()if not g._hooksArmed then return end local av=g.
_origIndex local aw=g._origNewIndex local ax=g._hookBackend if not(av and aw)
then return end local ay=false if ax=='hookmetamethod'and p then local az=pcall(
hookmetamethod,game,'__index',av)local aA=pcall(hookmetamethod,game,'__newindex'
,aw)ay=az and aA elseif ax=='rawmt'and q and r then local az=getrawmetatable(
game)setreadonly(az,false)az.__index=av az.__newindex=aw setreadonly(az,true)ay=
true end if ay then g._hooksArmed=false g._hooksV2Installed=false g._origIndex=
nil g._origNewIndex=nil end end g._disarmHooks=disarmHooks local function
recalcEntryDistFields(av,aw)local ax=av.LimbRadius if not ax then return end av.
_maxDistSq=(ax*aw+L)^2 av._minDistSq=(ax*M)^2 local ay=av._maxDistSq-av.
_minDistSq av._rangeInvSq=(ay>0)and(1/ay)or 0 av._scaleStep=nil end
local function applyEntryTargets(av,aw,ax,ay)av.BaseTargetSize=aw av.TargetSize=
aw av.TargetTransparency=ay.LIMB_TRANSPARENCY av.TargetCanTouch=ay.
LIMB_CAN_TOUCH==true av.TargetCastShadow=false if ax then av.TargetMassless=nil
av.TargetRootPriority=nil else av.TargetMassless=true av.TargetRootPriority=K
end av.LimbRadius=math.max(aw.X,aw.Y,aw.Z)*0.5 recalcEntryDistFields(av,ay.
DYNAMIC_SCALE_RANGE_MULT or 1)end local function evalDynamicStep(av,aw,ax)local
ay=av.BaseTargetSize local az=av.OriginalSize local aA=av._maxDistSq if not ay
or not az or not aA or not ax then return G end local aB=aw-ax local aC=vector.
dot(aB,aB)if aC>=aA then return G end local aD=av._minDistSq local aE=av.
_rangeInvSq if not aE or aE<=0 then return G end if aC<=aD then return 0 end
local aF=math.sqrt(math.clamp((aC-aD)*aE,0,1))local aG=aF*G local aH=av.
_scaleStep if aH~=nil and aH>0 and aH<G then if math.abs(aG-aH)<I then return aH
end end local aI=(aG+0.5)//1 if aI<1 then aI=1 elseif aI>=G then aI=G-1 end
return aI end local function stepToSizeAndBound(av,aw)if aw>=G then return av.
BaseTargetSize,'max'elseif aw<=0 then return av.OriginalSize,'min'end return av.
OriginalSize:Lerp(av.BaseTargetSize,aw*H),nil end local function writeLimbSize(
av,aw,ax,ay,az)setLimbPropSuppressed(av,aw,'Size',ax)av.TargetSize=ax av.
_appliedSize=ax av._scaleBound=ay av._scaleStep=az end local function
syncSizeWatchdog(av,aw,ax)av._watchSize=not ax end local function
disconnectEntryWatchdogs(av)if av._watchConn then av._watchConn:Disconnect()av.
_watchConn=nil end end local function setupLimbWatchdog(av,aw,ax)if not av or
not aw then return end disconnectEntryWatchdogs(av)av._watchSize=not ax.
DYNAMIC_SCALE_ENABLED local ay=av._realChangedSig if not ay then av.
_internalWrite=true ay=aw.Changed av._internalWrite=false av._realChangedSig=ay
end local az={}local aA=function(aA)if av._internalWrite or not aw.Parent then
return end local aB=W[aA]if not aB then if aA=='Size'and av._watchSize then aB=
'TargetSize'else return end end local aC=av[aB]if aC~=nil and aw[aA]~=aC then
local aD=os.clock()local aE=az[aA]az[aA]=aD if aE and(aD-aE)<0.1 then av.
_internalWrite=true rawWriteProp(aw,aA,aC)av._internalWrite=false else local aF=
beginElevated()setLimbPropSuppressed(av,aw,aA,aC)endElevated(aF)end if aA==
'Size'then av._appliedSize=aC end end end ai[aA]=true av._watchConn=ay:Connect(
aA)end local av={}av.__index=av function av:_saveEntryData(aw,ax)local ay=self.
_playerCache local az=ay[aw]if az then if az.Limb==ax then return az end local
aA=az.Limb if aA then disconnectEntryWatchdogs(az)local aB=aA.Parent~=nil if aB
then restoreEntryRawProps(az,aA)end ah[aA]=nil if detachEntrySignals(az,aB,self.
_pendingReenables)then self:_syncHeartbeat()end end az._appliedSize=nil az.
_scaleBound=nil az._scaleStep=nil else az={Character=false,Limb=false,
OriginalSize=false,OriginalTransparency=false,OriginalCanTouch=false,
OriginalCastShadow=false,OriginalMassless=false,OriginalRootPriority=false,
OriginalMass=false,OriginalAssemblyMass=false,OriginalCenterOfMass=false,
OriginalAssemblyCenterOfMass=false,OriginalCOMOffset=false,BaseTargetSize=false,
TargetSize=false,TargetTransparency=false,TargetCanTouch=false,TargetCastShadow=
false,TargetMassless=nil,TargetRootPriority=nil,LimbRadius=false,_internalWrite=
false,_appliedSize=nil,_scaleBound=nil,_scaleStep=nil,_maxDistSq=nil,_minDistSq=
nil,_rangeInvSq=nil,_watchSize=false,_watchConn=nil,_realChangedSig=false,
_realPropSigs=nil,_disabledConns=nil,_disabledConnSet=nil,_connEmptyAt=nil}ay[aw
]=az local aA=self._cacheCount+1 self._cacheCount=aA self._cacheList[aA]=az self
._cacheIndex[aw]=aA end az._internalWrite=true az.Character=aw az.Limb=ax az.
OriginalSize=ax.Size az.OriginalTransparency=ax.Transparency az.OriginalCanTouch
=ax.CanTouch az.OriginalCastShadow=ax.CastShadow az.OriginalMassless=ax.Massless
az.OriginalRootPriority=ax.RootPriority az._realChangedSig=ax.Changed local aA=
ensureHooksArmed()if aA then capturePhysicsSnapshot(az,ax)end az._internalWrite=
false ah[ax]=az g._active=true sweepDeadLimbBlocked()return az end function av:
_syncESPLocalCharacter(aw)if self._ESP and type(self._ESP.SetLocalCharacter)==
'function'then self._ESP:SetLocalCharacter(aw)end end function av:
_updateLocalCharacter()local aw if self._manager and type(self._manager.
GetLocalCharacter)=='function'then aw=self._manager:GetLocalCharacter()end if
not aw then local ax=self._customLocalChar if ax and ax.Parent then aw=ax else
self._customLocalChar=nil aw=f and f.Character or nil end end self._localChar=aw
if self._manager and type(self._manager.GetLocalAnchor)=='function'then self.
_localHRP=self._manager:GetLocalAnchor()else self._localHRP=w(aw)end self:
_syncESPLocalCharacter(aw)if aw and(self._playerCache[aw]or self._trackedTargets
[aw]~=nil)then local ax=beginElevated()self:_onTargetRemoved(aw)endElevated(ax)
end end function av:_getLocalPosition()local aw=self._localHRP if aw and aw.
Parent then return aw.Position end if self._manager and type(self._manager.
GetLocalAnchor)=='function'then aw=self._manager:GetLocalAnchor()self._localHRP=
aw if aw and aw.Parent then return aw.Position end end local ax=self._localChar
if ax and ax.Parent then aw=w(ax)self._localHRP=aw if aw and aw.Parent then
return aw.Position end elseif self._customLocalChar then self._customLocalChar=
nil self._localChar=nil end local ay=e.CurrentCamera return ay and ay.CFrame.
Position or nil end local function rawApplyTargetsBody(aw,ax)local ay=g.
_origNewIndex if ay then if ax.Size~=aw.TargetSize then ay(ax,'Size',aw.
TargetSize)end if ax.Transparency~=aw.TargetTransparency then ay(ax,
'Transparency',aw.TargetTransparency)end if ax.CanTouch~=aw.TargetCanTouch then
ay(ax,'CanTouch',aw.TargetCanTouch)end if ax.CastShadow~=aw.TargetCastShadow
then ay(ax,'CastShadow',aw.TargetCastShadow)end if aw.TargetMassless~=nil and ax
.Massless~=aw.TargetMassless then ay(ax,'Massless',aw.TargetMassless)end if aw.
TargetRootPriority~=nil and ax.RootPriority~=aw.TargetRootPriority then ay(ax,
'RootPriority',aw.TargetRootPriority)end return end if ax.Size~=aw.TargetSize
then ax.Size=aw.TargetSize end if ax.Transparency~=aw.TargetTransparency then ax
.Transparency=aw.TargetTransparency end if ax.CanTouch~=aw.TargetCanTouch then
ax.CanTouch=aw.TargetCanTouch end if ax.CastShadow~=aw.TargetCastShadow then ax.
CastShadow=aw.TargetCastShadow end if aw.TargetMassless~=nil and ax.Massless~=aw
.TargetMassless then ax.Massless=aw.TargetMassless end if aw.TargetRootPriority
~=nil and ax.RootPriority~=aw.TargetRootPriority then ax.RootPriority=aw.
TargetRootPriority end end function av:_syncLimbProperties(aw,ax,ay,az)local aA=
self._settings local aB=self._limbSizeVec local aC=ax.Name=='HumanoidRootPart'
applyEntryTargets(aw,aB,aC,aA)local aD,aE,aF if aA.DYNAMIC_SCALE_ENABLED then
local aG=az or self:_getLocalPosition()if aG then aF=evalDynamicStep(aw,ax.
Position,aG)else aF=G end aD,aE=stepToSizeAndBound(aw,aF)else aF=G aD,aE=aB,
'max'end aw.TargetSize=aD aw._appliedSize=aD aw._scaleBound=aE aw._scaleStep=aF
runSuppressedMultiWrite(aw,ax,rawApplyTargetsBody)if ay or not aw._watchConn
then setupLimbWatchdog(aw,ax,aA)end end function av:_cancelESPRetry(aw)local ax=
self._espRetryConns[aw]if ax then self._espRetryConns[aw]=nil if ax.Connected
then ax:Disconnect()end end end function av:_enqueueESPRetry(aw)if not aw or
self._espRetryConns[aw]then return end if not self._running or self._destroyed
or not self._settings.ESP or not self._ESP then return end if aw.Parent~=nil
then local ax=self._targetAnchors[aw]local ay=self._targetHumanoids[aw]if self.
_ESP:Track(aw,ax,ay)then return end end local ax=self._runId self._espRetryConns
[aw]=aw.AncestryChanged:Connect(function()if self._destroyed or not self.
_running or self._runId~=ax or self._trackedTargets[aw]==nil or not self.
_settings.ESP or not self._ESP then self:_cancelESPRetry(aw)return end if aw.
Parent~=nil then local ay=beginElevated()local az=self._targetAnchors[aw]local
aA=self._targetHumanoids[aw]if(not az or not az.Parent)and self._manager and
type(self._manager.GetTargetContext)=='function'then local aB,aC=self._manager:
GetTargetContext(aw)az=aB or az aA=aC or aA self._targetAnchors[aw]=az self.
_targetHumanoids[aw]=aA end if self._ESP:Track(aw,az,aA)then self:
_cancelESPRetry(aw)end endElevated(ay)end end)end function av:_attachVisuals(aw,
ax,ay)if ax==nil and ay==nil and self._manager and type(self._manager.
GetTargetContext)=='function'then ax,ay=self._manager:GetTargetContext(aw)end if
ax then self._targetAnchors[aw]=ax end if ay then self._targetHumanoids[aw]=ay
end if self._settings.ESP and self._ESP then if not self._ESP:Track(aw,ax or
self._targetAnchors[aw],ay or self._targetHumanoids[aw])then self:
_enqueueESPRetry(aw)end end if self._settings.CHAMS and self._CHAMS then local
az=self._cachedChamsConfig if not az then az=self:_buildChamsConfig()self.
_cachedChamsConfig=az end self._chamsActive=true self._CHAMS.AddHighlight(aw,
self._chamsSourceKey,az,0,true,ax or self._targetAnchors[aw])end end function av
:_detachVisuals(aw)self:_cancelESPRetry(aw)if self._ESP then self._ESP:Untrack(
aw)end if self._CHAMS and self._chamsActive then self._CHAMS.RemoveHighlight(aw,
self._chamsSourceKey)end end function av:_isLocalChar(aw)return aw==self.
_localChar or aw==self._customLocalChar or(f and f.Character==aw)end function av
:_markTargetActive(aw,ax,ay,az)if ay then self._targetAnchors[ax]=ay end if az
then self._targetHumanoids[ax]=az end if self._trackedTargets[ax]==nil then self
._trackedTargets[ax]=aw or false self:_attachVisuals(ax,ay,az)elseif aw then
self._trackedTargets[ax]=aw end end function av:_canTrackCategory(aw)if not self
._running or self._destroyed then return false end if aw~=nil then return self.
_settings.PLAYER_ENABLED==true end return self._settings.NPC_ENABLED==true end
function av:_onTargetAdded(aw,ax,ay,az)if not ax or not self:_canTrackCategory(
aw)or self:_isLocalChar(ax)then return end local aA=beginElevated()self:
_markTargetActive(aw,ax,ay,az)endElevated(aA)end function av:_onTargetRemoved(aw
)if not aw then return end local ax=beginElevated()self._trackedTargets[aw]=nil
self._targetAnchors[aw]=nil self._targetHumanoids[aw]=nil self:_restoreLimb(aw)
self:_detachVisuals(aw)endElevated(ax)end function av:_onTargetRevived(aw,ax,ay,
az)if not ax or not self:_canTrackCategory(aw)or self:_isLocalChar(ax)then
return end local aA=beginElevated()self:_markTargetActive(aw,ax,ay,az)
endElevated(aA)end function av:_applyLimb(aw,ax)local ay=self:_saveEntryData(aw,
ax)if not ay then return end self:_syncLimbProperties(ay,ax,true)self:
_syncHeartbeat()end function av:_restoreLimb(aw,ax)local ay=self._playerCache
local az=ay[aw]if not az then return end disconnectEntryWatchdogs(az)local aA=ax
or az.Limb local aB=aA~=nil and aA.Parent~=nil if aB then restoreEntryRawProps(
az,aA)end if aA then ah[aA]=nil end if az.Limb and az.Limb~=aA then if az.Limb.
Parent~=nil then restoreEntryRawProps(az,az.Limb)end ah[az.Limb]=nil end local
aC=detachEntrySignals(az,aB,self._pendingReenables)ay[aw]=nil local aD=self.
_cacheIndex[aw]local aE=self._cacheCount if aD then self._cacheIndex[aw]=nil
local aF=self._cacheList if aD~=aE then local aG=aF[aE]aF[aD]=aG self.
_cacheIndex[aG.Character]=aD if self._cosmeticCursor>0 and aD<self.
_cosmeticCursor and aE>=self._cosmeticCursor then self._cosmeticCursor=aD end
end aF[aE]=nil if self._scaleCursor>aE-1 then self._scaleCursor=1 end if self.
_cosmeticCursor>aE-1 then self._cosmeticCursor=0 end end if aE>0 then aE=aE-1
self._cacheCount=aE end if aE<=0 then g._active=false self._cosmeticCursor=0
disarmHooks()end if aC or aE<=0 then self:_syncHeartbeat()end
sweepDeadLimbBlocked()table.clear(az)end function av:_applyLimbs(aw,ax,ay)if not
ax or not ay or not self:_canTrackCategory(aw)or self:_isLocalChar(ax)then
return end local az=beginElevated()self:_markTargetActive(aw,ax)if self.
_customHitboxMode then if type(self._customHitboxSync)=='function'then pcall(
self._customHitboxSync,self)end else self:_applyLimb(ax,ay)end endElevated(az)
end function av:_removeLimbs(aw,ax,ay)if self._suppressOnLimbLost or not ax then
return end local az=beginElevated()self:_restoreLimb(ax,ay)if self.
_trackedTargets[ax]==nil or not ax.Parent then self._trackedTargets[ax]=nil self
._targetAnchors[ax]=nil self._targetHumanoids[ax]=nil self:_detachVisuals(ax)end
endElevated(az)end function av:_needsHeartbeat()if self._destroyed then return
false end if#self._pendingReenables>0 then return true end if not self._running
then return false end if self._dirtyESP or self._dirtyCHAMS or self.
_dirtyCosmetic or self._cosmeticCursor>0 then return true end if self._settings.
DYNAMIC_SCALE_ENABLED and self._cacheCount>0 then return true end if self.
_chamsActive and self._CHAMS and type(self._CHAMS.NeedsBudgetStep)=='function'
and self._CHAMS.NeedsBudgetStep()then return true end if self._manager and type(
self._manager.HasPendingTickWork)=='function'and self._manager:
HasPendingTickWork()then return true end return false end function av:
_syncHeartbeat()if self._destroyed then return end local aw=self:
_needsHeartbeat()if aw and not self._hbActive then self._hbActive=true self.
_conns:Connect(d.Heartbeat,function(ax)self:_onHeartbeat(ax)end,'MainHeartbeat')
elseif not aw and self._hbActive then self._hbActive=false self._conns:
Disconnect('MainHeartbeat')self._scaleCursor=1 end end function av:
_stopAuxQueues()for aw,ax in self._espRetryConns do if ax and ax.Connected then
ax:Disconnect()end end table.clear(self._espRetryConns)end function av:_syncESP(
aw)local ax=self._settings if ax.ESP then local ay=ensureBundledModule('ESP')if
self._destroyed then return end if not ax.ESP then if self._ESP then self._ESP:
Destroy()self._ESP=nil end return end if ay then if not self._ESP then self._ESP
=ay.new(self:_buildESPConfig())self:_syncESPLocalCharacter(self._localChar)if
self._running then self._ESP:Start()for az in self._trackedTargets do if not
self._ESP:Track(az,self._targetAnchors[az],self._targetHumanoids[az])then self:
_enqueueESPRetry(az)end end end else self._ESP:SetOptions(self:_buildESPConfig()
)end else ax.ESP=false end elseif self._ESP then self:_stopAuxQueues()self._ESP:
Destroy()self._ESP=nil end end function av:_detachAllChams(aw)local ax=self.
_CHAMS if not ax then self._chamsActive=false return end if aw and type(ax.
SetExternalTicker)=='function'then ax.SetExternalTicker(false)end if aw and
type(ax.SetOriginProvider)=='function'then ax.SetOriginProvider(nil)end if self.
_chamsActive then if type(ax.RemoveSource)=='function'then ax.RemoveSource(self.
_chamsSourceKey)else for ay in self._trackedTargets do ax.RemoveHighlight(ay,
self._chamsSourceKey)end end end self._chamsActive=false end function av:
_syncChams(aw)local ax=self._settings self._cachedChamsConfig=nil if ax.CHAMS
then local ay=ensureBundledModule('CHAMS')if self._destroyed then return end if
ax.CHAMS then if ay then self._CHAMS=ay if type(ay.SetOriginProvider)==
'function'then ay.SetOriginProvider(self._originProviderFn)end if type(ay.
SetExternalTicker)=='function'then ay.SetExternalTicker(true,self.
_wakeHeartbeatFn)end local az=self:_buildChamsConfig()self._cachedChamsConfig=az
if self._running and next(self._trackedTargets)~=nil then self._chamsActive=true
for aA in self._trackedTargets do if not ay.UpdateHighlight(aA,self.
_chamsSourceKey,az)then ay.AddHighlight(aA,self._chamsSourceKey,az,0,true,self.
_targetAnchors[aA])end end if type(ay.StepBudget)=='function'then ay.StepBudget(
self:_getLocalPosition(),true)end self:_syncHeartbeat()end return else ax.CHAMS=
false end end end self:_detachAllChams(true)self:_syncHeartbeat()end function av
:_restoreAllCachedLimbs()local aw=self._cacheList for ax=self._cacheCount,1,-1
do local ay=aw[ax]if ay and ay.Character then self:_restoreLimb(ay.Character,ay.
Limb)end end table.clear(self._playerCache)table.clear(aw)table.clear(self.
_cacheIndex)self._cacheCount=0 table.clear(ah)g._active=false disarmHooks()end
function av:_teardownAllTargets()self:_restoreAllCachedLimbs()self:
_stopAuxQueues()if self._ESP then if type(self._ESP.ClearCharacters)=='function'
then self._ESP:ClearCharacters()else for aw in self._trackedTargets do self._ESP
:Untrack(aw)end end end self:_detachAllChams(false)table.clear(self.
_trackedTargets)table.clear(self._targetAnchors)table.clear(self.
_targetHumanoids)end function av:_scheduleDirtyWork()if not self._running or
self._destroyed then return end if self._dirtyFlushAt==0 then self._dirtyFlushAt
=os.clock()+J end self:_syncHeartbeat()end function av:_flushDirtyFlags()self.
_dirtyFlushAt=0 if self._dirtyESP then self._dirtyESP=false if self._settings.
ESP and not g.ESP then task.spawn(function()if not self._running or self.
_destroyed then return end local aw=beginElevated()pcall(self._syncESP,self)
endElevated(aw)self:_syncHeartbeat()end)else local aw=beginElevated()pcall(self.
_syncESP,self)endElevated(aw)end end if self._dirtyCHAMS then self._dirtyCHAMS=
false if self._settings.CHAMS and not g.CHAMS then task.spawn(function()if not
self._running or self._destroyed then return end local aw=beginElevated()pcall(
self._syncChams,self)endElevated(aw)self:_syncHeartbeat()end)else local aw=
beginElevated()pcall(self._syncChams,self)endElevated(aw)end end if self.
_dirtyCosmetic then self._dirtyCosmetic=false if self._cacheCount>0 then self.
_cosmeticCursor=1 else self._cosmeticCursor=0 end end end function av:
_stepCosmeticSlice()local aw=self._cacheCount local ax=self._cosmeticCursor if
ax<=0 or aw==0 or ax>aw then self._cosmeticCursor=0 return end local ay=self.
_cacheList local az=self._settings.DYNAMIC_SCALE_ENABLED local aA=az and self:
_getLocalPosition()or nil local aB=math.min(ax+D-1,aw)local aC=beginElevated()
for aD=ax,aB do local aE=ay[aD]if aE then local aF=aE.Limb if aF and aF.Parent
then self:_syncLimbProperties(aE,aF,false,aA)end end end endElevated(aC)if aB>=
self._cacheCount then self._cosmeticCursor=0 else self._cosmeticCursor=aB+1 end
end function av:_drainPendingReenables(aw)local ax=self._pendingReenables local
ay=#ax if ay==0 then return end local az=false local aA local aB=1 while aB<=ay
do local aC=ax[aB]if aw>=aC.dueAt then ax[aB]=ax[ay]ax[ay]=nil ay=ay-1 if not az
then az=true aA=beginElevated()end local aD=aC.conns for aE=1,#aD do pcall(aD[aE
].Enable,aD[aE])end else aB=aB+1 end end if az then endElevated(aA)end end
function av:_onHeartbeat(aw)local ax=os.clock()self:_drainPendingReenables(ax)if
not self._running or self._destroyed then self:_syncHeartbeat()return end if
self._dirtyFlushAt>0 and ax>=self._dirtyFlushAt then self:_flushDirtyFlags()end
if self._cosmeticCursor>0 then self:_stepCosmeticSlice()end if self._settings.
DYNAMIC_SCALE_ENABLED and self._cacheCount>0 then self:_stepDynamicScale(aw)end
if self._chamsActive and self._CHAMS and type(self._CHAMS.NeedsBudgetStep)==
'function'and self._CHAMS.NeedsBudgetStep()and ax>=self._nextChamsBudgetAt then
self._nextChamsBudgetAt=ax+0.15 self._CHAMS.StepBudget(self:_getLocalPosition(),
false)end if self._manager and type(self._manager.HasPendingTickWork)==
'function'and self._manager:HasPendingTickWork()and ax>=self._nextManagerStepAt
then self._nextManagerStepAt=ax+0.25 local ay=beginElevated()self._manager:Step(
ax)endElevated(ay)end self:_syncHeartbeat()end function av:_initGameScript(aw)
local ax=game.GameId local ay=ad[ax]if not ay or self._gameScriptFetched or self
._fetchingGameScript then return end self._fetchingGameScript=true task.spawn(
function()local az=beginElevated()local aA=ensureGameScriptFn(ax,aw)local aB=
false if type(aA)=='function'and not self._destroyed then aB=pcall(aA,self)end
endElevated(az)self._fetchingGameScript=false if aB then self._gameScriptFetched
=true if self._destroyed then if type(self._customDestroy)=='function'then
pcall(self._customDestroy,self)end return end if self._running and self.
_customSetup and not self._runningCustomSetup then self._runningCustomSetup=true
local aC=beginElevated()pcall(self._customSetup,self)endElevated(aC)self.
_runningCustomSetup=false end elseif self._destroyed and type(self.
_customDestroy)=='function'then pcall(self._customDestroy,self)end end)end
function av:_runGameScriptIfNeeded()local aw=game.GameId local ax=ad[aw]if not
ax then return end if self._customSetup then if self._runningCustomSetup or not
self._running or self._destroyed then return end local ay=self._runId task.
spawn(function()if not self._running or self._destroyed or self._runId~=ay or
self._runningCustomSetup then return end self._runningCustomSetup=true local az=
beginElevated()pcall(self._customSetup,self)endElevated(az)self.
_runningCustomSetup=false end)return end self:_initGameScript()end function av:
_syncAllSizeWatchdogs(aw)local ax=self._cacheList for ay=1,self._cacheCount do
local az=ax[ay]if az then local aA=az.Limb if aA and aA.Parent then
syncSizeWatchdog(az,aA,aw)end end end end function av:_stepDynamicScale(aw)if
not self._running or self._destroyed then return end local ax=self._cacheCount
if ax==0 then return end local ay=self._cacheList local az=self._dynamicInterval
self._nextDynamicUpdate=self._nextDynamicUpdate+aw local aA=self._scaleCursor
local aB if aA==1 then if self._nextDynamicUpdate<az then return end self.
_nextDynamicUpdate=az>0 and(self._nextDynamicUpdate%az)or 0 aB=self:
_getLocalPosition()if not aB then return end else aB=self:_getLocalPosition()if
not aB then self._scaleCursor=1 return end end local aC=math.min(aA+E-1,ax)local
aD=false local aE local aF=0 local aG=aC for aH=aA,aC do local aI=ay[aH]local aJ
=aI and aI.Limb if aJ and aJ.Parent and aI._maxDistSq then local aK=aI.
_scaleStep local aL=evalDynamicStep(aI,aJ.Position,aB)if aL~=aK then local aM,aN
=stepToSizeAndBound(aI,aL)if aM then if not aD then aD=true aE=beginElevated()
end writeLimbSize(aI,aJ,aM,aN,aL)aF=aF+1 if aF>=F then aG=aH break end end end
end end if aD then endElevated(aE)end self._scaleCursor=aG>=ax and 1 or(aG+1)end
function av:_resolveTargetLabel(aw)local ax=self._trackedTargets[aw]if ax~=nil
then if ax~=false and typeof(ax)=='Instance'then return ax.Name end return aw.
Name end if self._manager and type(self._manager.GetPlayerFromCharacter)==
'function'then local ay=self._manager:GetPlayerFromCharacter(aw)if ay and
typeof(ay)=='Instance'then return ay.Name end end return aw.Name end
local function syncTogglesInto(aw,ax,ay)local az=type(ay)=='table'aw.Box=az and(
ax.ESP_BOX and ay.Box)or false aw.Box3D=az and(ax.ESP_BOX3D and ay.Box3D)or
false aw.Tracer=az and(ax.ESP_TRACER and ay.Tracer)or false aw.Skeleton=az and(
ax.ESP_SKELETON and ay.Skeleton)or false aw.Health=az and(ax.ESP_HEALTH and ay.
Health)or false aw.Label=az and(ax.ESP_LABEL and ay.Label)or false end function
av:_buildESPConfig()local aw=self._settings local ax=self._espConfigCache if not
ax then ax={AutoUntrackMissing=false,LOD={},Flags={Near={},Medium={},Far={}}}
self._espConfigCache=ax end ax.Color=aw.ESP_COLOR ax.Box3DColor=aw.
ESP_BOX3D_COLOR ax.HealthColor=aw.ESP_HEALTH_COLOR ax.EmptyColor=aw.
ESP_EMPTY_COLOR ax.SkeletonColor=aw.ESP_SKELETON_COLOR ax.TextColor=aw.
ESP_TEXT_COLOR ax.TextSize=aw.ESP_TEXT_SIZE ax.ShowDistance=aw.ESP_DISTANCE ax.
UseOffscreenPoint=aw.ESP_OFFSCREEN_POINT ax.OffscreenMaxDistance=aw.
ESP_OFFSCREEN_MAX_DISTANCE ax.FilterLocalCharacter=aw.ESP_FILTER_LOCAL ax.
TextResolver=aw.ESP_TEXT_RESOLVER or self._defaultTextResolver ax.CanDraw=aw.
ESP_CAN_DRAW ax.HealthResolver=aw.ESP_HEALTH_RESOLVER ax.SkeletonResolver=aw.
ESP_SKELETON_RESOLVER ax.BBoxResolver=aw.ESP_BBOX_RESOLVER ax.RootResolver=aw.
ESP_ROOT_RESOLVER ax.LimbBoundsResolver=aw.ESP_LIMB_BOUNDS_RESOLVER ax.
TracerOrigin=aw.ESP_TRACER_ORIGIN local ay=ax.LOD ay.MaxDistance=aw.
ESP_MAX_DISTANCE ay.NearDistance=aw.ESP_NEAR_DISTANCE ay.MediumDistance=aw.
ESP_MEDIUM_DISTANCE ay.OcclusionEnabled=aw.ESP_OCCLUSION ay.OcclusionFrequency=
aw.ESP_OCCLUSION_FREQUENCY syncTogglesInto(ax.Flags.Near,aw,aw.ESP_NEAR_FLAGS)
syncTogglesInto(ax.Flags.Medium,aw,aw.ESP_MEDIUM_FLAGS)syncTogglesInto(ax.Flags.
Far,aw,aw.ESP_FAR_FLAGS)return ax end function av:_buildChamsConfig()local aw=
self._settings return{FillColor=aw.CHAMS_FILL_COLOR,OutlineColor=aw.
CHAMS_OUTLINE_COLOR,FillTransparency=aw.CHAMS_FILL_TRANSPARENCY,
OutlineTransparency=aw.CHAMS_OUTLINE_TRANSPARENCY,DepthMode=aw.
CHAMS_ALWAYS_ON_TOP and'AlwaysOnTop'or'Occluded'}end function av:
_buildManagerConfig()local aw=self._settings local ax={ON_CHARACTER_ADDED=
function(ax,ay,az,aA)self:_onTargetAdded(ax,ay,az,aA)end,ON_CHARACTER_REMOVING=
function(ax,ay)self:_onTargetRemoved(ay)end,ON_NPC_ADDED=function(ax,ay,az)self:
_onTargetAdded(nil,ax,ay,az)end,ON_NPC_REMOVING=function(ax)self:
_onTargetRemoved(ax)end,ON_LIMB_READY=function(ax,ay,az)self:_applyLimbs(ax,ay,
az)end,ON_LIMB_LOST=function(ax,ay,az)self:_removeLimbs(ax,ay,az)end,
ON_TARGET_REVIVED=function(ax,ay,az,aA)self:_onTargetRevived(ax,ay,az,aA)end}for
ay,az in ae do if az.manager then ax[az.manager]=aw[ay]end end return ax end
function av:_syncDirectoriesFromManager()local aw=self._manager:GetDirectories()
if type(aw)=='table'then self._settings.NPC_DIRECTORIES=table.clone(aw)end end
function av.new(aw)local ax=beginElevated()local ay=(g._createEpoch or 0)+1 g.
_createEpoch=ay terminateExisting()local az=mergeSettings(aw)local aA=
prefetchRemoteModules()if ax==nil then ax=beginElevated()end if g._createEpoch~=
ay then endElevated(ax)return false end local aB=ensureBundledModule('MANAGER')
if g._createEpoch~=ay or not aB or not aB.Manager then endElevated(ax)return
false end terminateExisting()local aC={}g.playerCache=aC g.targetLimbName=az.
TARGET_LIMB local aD local aE=setmetatable({_settings=az,_limbSizeVec=
resolveSizeVector(az.LIMB_SIZE),_dynamicInterval=resolveUpdateInterval(az.
DYNAMIC_SCALE_UPDATE_RATE),_playerCache=aC,_trackedTargets={},_targetAnchors={},
_targetHumanoids={},_cacheCount=0,_cacheList={},_cacheIndex={},_manager=nil,
_managerModule=aB,_conns=aB.ConnectionManager.new(),_ESP=nil,_espConfigCache=nil
,_CHAMS=nil,_chamsActive=false,_cachedChamsConfig=nil,_originProviderFn=nil,
_running=false,_destroyed=false,_runId=0,_dirtyCosmetic=false,_dirtyESP=false,
_dirtyCHAMS=false,_suppressOnLimbLost=false,_dirtyFlushAt=0,_cosmeticCursor=0,
_nextChamsBudgetAt=0,_nextManagerStepAt=0,_pendingReenables={},_hbActive=false,
_wakeHeartbeatFn=nil,_gameScriptFetched=false,_fetchingGameScript=false,
_runningCustomSetup=false,_customSetup=nil,_customCleanup=nil,_customDestroy=nil
,_customHitboxMode=false,_customHitboxSync=nil,_nextDynamicUpdate=0,_scaleCursor
=1,_espRetryConns={},_customLocalChar=nil,_sampleChar=nil,_fallbackRefBindable=
nil,ReferenceCharacterChanged=nil,_localChar=nil,_localHRP=nil,_chamsSourceKey=
nextChamsSourceKey(),_defaultTextResolver=nil,_terminateFn=nil},av)aE.
_defaultTextResolver=function(aF)return aE:_resolveTargetLabel(aF)end aE.
_originProviderFn=function()return aE:_getLocalPosition()end aE._wakeHeartbeatFn
=function()aE:_syncHeartbeat()end local aF=aB.Manager.new(aE:
_buildManagerConfig())aE._manager=aF if type(aF.SetExternalPoller)=='function'
then aF:SetExternalPoller(true,aE._wakeHeartbeatFn)end local aG=function()aE:
Destroy()end aE._terminateFn=aG g.terminate=aG if type(aF.
OnReferenceCharacterChanged)=='function'then aE.ReferenceCharacterChanged=aF.
ReferenceCharacterChanged aE._conns:Connect(aF.ReferenceCharacterChanged,
function()aE:_updateLocalCharacter()end,'MgrRef')else aD=Instance.new(
'BindableEvent')aE._fallbackRefBindable=aD aE.ReferenceCharacterChanged=aD.Event
end aE:_updateLocalCharacter()aE:_initGameScript(aA)if aE._settings.ESP or aE.
_settings.CHAMS then task.spawn(function()task.wait()if aE._destroyed or g.
_createEpoch~=ay then return end local aH=beginElevated()if aE._settings.ESP
then aE:_syncESP(aA)end if not aE._destroyed and g._createEpoch==ay and aE.
_settings.CHAMS then task.wait()if not aE._destroyed and g._createEpoch==ay then
aE:_syncChams(aA)end end endElevated(aH)end)end endElevated(ax)return aE end
function av:IsRunning()return self._running and not self._destroyed end function
av:SetLocalCharacter(aw)if self._destroyed then return end if aw~=nil and(
typeof(aw)~='Instance'or not aw.Parent)then aw=nil end self._customLocalChar=aw
if self._manager and type(self._manager.SetLocalCharacter)=='function'then local
ax=beginElevated()self._manager:SetLocalCharacter(aw)endElevated(ax)end self:
_updateLocalCharacter()if self._fallbackRefBindable and aw then self.
_fallbackRefBindable:Fire(aw)end end function av:GetLocalCharacter()if self.
_destroyed then return nil end local aw=self._localChar if aw and aw.Parent then
return aw end self:_updateLocalCharacter()return self._localChar end function av
:SetSampleCharacter(aw)if self._destroyed then return end if aw~=nil and(typeof(
aw)~='Instance'or not aw.Parent)then aw=nil end self._sampleChar=aw if self.
_manager and type(self._manager.SetSampleCharacter)=='function'then local ax=
beginElevated()self._manager:SetSampleCharacter(aw)endElevated(ax)elseif self.
_fallbackRefBindable and not self._localChar and aw then self.
_fallbackRefBindable:Fire(aw)end end function av:GetReferenceCharacter()if self.
_destroyed then return nil end if self._manager and type(self._manager.
GetReferenceCharacter)=='function'then local aw=self._manager:
GetReferenceCharacter()if aw and aw.Parent then return aw end end local aw=self:
GetLocalCharacter()if aw and aw.Parent then return aw end if self._sampleChar
and self._sampleChar.Parent then return self._sampleChar end for ax in self.
_trackedTargets do if ax and ax.Parent then return ax end end return nil end
function av:OnReferenceCharacterChanged(aw)if self._destroyed or type(aw)~=
'function'then return nil end if self._manager and type(self._manager.
OnReferenceCharacterChanged)=='function'then return self._manager:
OnReferenceCharacterChanged(aw)end if self._fallbackRefBindable then return self
._fallbackRefBindable.Event:Connect(aw)end return nil end function av:Start()if
self._destroyed or self._running then return end local aw=beginElevated()self.
_running=true self._runId=self._runId+1 self._dirtyCosmetic=false self:
_updateLocalCharacter()if self._dirtyESP then self._dirtyESP=false self:
_syncESP()end if self._dirtyCHAMS then self._dirtyCHAMS=false self:_syncChams()
end if not self._running or self._destroyed then endElevated(aw)return end self.
_manager:Start()if self._ESP and self._settings.ESP then self._ESP:Start()end
self._nextDynamicUpdate=self._dynamicInterval if self._settings.CHAMS and self.
_CHAMS and type(self._CHAMS.SetOriginProvider)=='function'then self._CHAMS.
SetOriginProvider(self._originProviderFn)end if self._settings.CHAMS and self.
_CHAMS and type(self._CHAMS.SetExternalTicker)=='function'then self._CHAMS.
SetExternalTicker(true,self._wakeHeartbeatFn)end self:_runGameScriptIfNeeded()if
self._dirtyCosmetic or self._dirtyESP or self._dirtyCHAMS then self:
_scheduleDirtyWork()else self:_syncHeartbeat()end endElevated(aw)end function av
:Stop()if self._destroyed or not self._running then return end self._running=
false self._runId=self._runId+1 local aw=beginElevated()if type(self.
_customCleanup)=='function'then pcall(self._customCleanup,self)end self.
_dirtyFlushAt=0 self._cosmeticCursor=0 self._scaleCursor=1 self:_stopAuxQueues()
self._suppressOnLimbLost=true self._manager:Stop()self._suppressOnLimbLost=false
if self._ESP then self._ESP:Stop()end self:_teardownAllTargets()if self._CHAMS
then if type(self._CHAMS.SetExternalTicker)=='function'then self._CHAMS.
SetExternalTicker(false)end if type(self._CHAMS.SetOriginProvider)=='function'
then self._CHAMS.SetOriginProvider(nil)end end self:_syncHeartbeat()endElevated(
aw)end function av:Toggle(aw)if self._destroyed then return end if type(aw)==
'boolean'then if aw then self:Start()else self:Stop()end else if self._running
then self:Stop()else self:Start()end end end function av:SetDynamicScale(aw,ax)
if self._destroyed then return end local ay=beginElevated()aw=not not aw local
az=self._settings local aA=az.DYNAMIC_SCALE_ENABLED az.DYNAMIC_SCALE_ENABLED=aw
if ax~=nil then az.DYNAMIC_SCALE_RANGE_MULT=tonumber(ax)or az.
DYNAMIC_SCALE_RANGE_MULT end self._scaleCursor=1 self._nextDynamicUpdate=self.
_dynamicInterval if aw then local aB=az.DYNAMIC_SCALE_RANGE_MULT or 1 local aC=
self._cacheList for aD=1,self._cacheCount do recalcEntryDistFields(aC[aD],aB)end
else local aB=self._cacheList for aC=1,self._cacheCount do local aD=aB[aC]local
aE=aD.Limb local aF=aD.BaseTargetSize if aE and aE.Parent and aF then
writeLimbSize(aD,aE,aF,'max',G)end aD._maxDistSq=nil aD._minDistSq=nil aD.
_rangeInvSq=nil aD._scaleStep=nil end end if aw~=aA then self:
_syncAllSizeWatchdogs(aw)end self:_syncHeartbeat()endElevated(ay)end function av
:_syncCustomHitboxState()if not self._customHitboxMode then return end if type(
self._customHitboxSync)=='function'then pcall(self._customHitboxSync,self)end if
self._ESP and type(self._ESP._resetBoundsCache)=='function'then self._ESP:
_resetBoundsCache()end end function av:Set(aw,ax)if self._destroyed then return
end local ay=ae[aw]if not ay then return end local az=self._settings if aw==
'DYNAMIC_SCALE_ENABLED'then local aA=not not ax if az.DYNAMIC_SCALE_ENABLED==aA
then return end self:SetDynamicScale(aA)return end if aw=='LIMB_SIZE'then local
aA=resolveSizeVector(ax)az[aw]=ax if aA==self._limbSizeVec then return end self.
_limbSizeVec=aA if self._customHitboxMode then local aB=beginElevated()self:
_syncCustomHitboxState()endElevated(aB)return end self._dirtyCosmetic=true self:
_scheduleDirtyWork()return end if T[aw]and type(ax)=='number'then ax=math.clamp(
ax,0,1)end if ay.merge then if type(ax)~='table'then return end if type(az[aw])
~='table'then az[aw]={}end local aA=false for aB,aC in ax do if az[aw][aB]~=aC
then az[aw][aB]=aC aA=true end end if not aA then return end elseif type(ax)==
'table'then if tablesShallowEqual(az[aw],ax)then return end az[aw]=t(ax)else if
az[aw]==ax then return end az[aw]=ax end local aA=ay.kind if aA=='manager'then
local aB=beginElevated()if aw=='TARGET_LIMB'then g.targetLimbName=ax if self.
_running and self._cacheCount>0 then self:_restoreAllCachedLimbs()end self:
_syncCustomHitboxState()end self._manager:Set(ay.manager,az[aw])if aw==
'PLAYER_ENABLED'then self:_syncCustomHitboxState()end if(aw=='PLAYER_ENABLED'or
aw=='NPC_ENABLED')and not az[aw]then local aC=(aw=='PLAYER_ENABLED')local aD for
aE,aF in self._trackedTargets do local aG=(aF~=false)if aG==aC then if not aD
then aD={}end aD[#aD+1]=aE end end if aD then for aE=1,#aD do self:
_onTargetRemoved(aD[aE])end end end endElevated(aB)return elseif aA=='dynamic'
then if aw=='DYNAMIC_SCALE_RANGE_MULT'then local aB=tonumber(ax)or 1 az[aw]=aB
if az.DYNAMIC_SCALE_ENABLED then local aC=self._cacheList for aD=1,self.
_cacheCount do recalcEntryDistFields(aC[aD],aB)end self._nextDynamicUpdate=self.
_dynamicInterval end elseif aw=='DYNAMIC_SCALE_UPDATE_RATE'then self.
_dynamicInterval=resolveUpdateInterval(ax)end return elseif aA=='esp'then local
aB=U[aw]if aB and self._ESP and az.ESP then self._ESP:Set(aB,az[aw])return end
self._dirtyESP=true elseif aA=='chams'then self._dirtyCHAMS=true else self.
_dirtyCosmetic=true end self:_scheduleDirtyWork()end function av:Get(aw)local ax
=self._settings[aw]return type(ax)=='table'and t(ax)or ax end function av:
_callManager(aw,...)if self._destroyed or not self._manager then return nil end
local ax=self._manager[aw]if type(ax)~='function'then return nil end local ay=
beginElevated()local az=ax(self._manager,...)endElevated(ay)return az end
function av:AddDirectory(aw)self:_callManager('AddDirectory',aw)if not self.
_destroyed then local ax=beginElevated()self:_syncDirectoriesFromManager()
endElevated(ax)end end function av:RemoveDirectory(aw)self:_callManager(
'RemoveDirectory',aw)if not self._destroyed then local ax=beginElevated()self:
_syncDirectoriesFromManager()endElevated(ax)end end function av:GetDirectories()
local aw=self:_callManager('GetDirectories')return type(aw)=='table'and table.
clone(aw)or{}end function av:RegisterPlayerCharacter(aw,ax)self:_callManager(
'RegisterPlayerCharacter',aw,ax)end function av:UnregisterPlayerCharacter(aw,ax)
self:_callManager('UnregisterPlayerCharacter',aw,ax)end function av:
SetTargetDead(aw,ax)self:_callManager('SetTargetDead',aw,ax)end function av:
ReevaluateNPC(aw)self:_callManager('ReevaluateNPC',aw)end function av:
ReevaluatePlayerFilters()self:_callManager('ReevaluatePlayerFilters')end
function av:NewConnectionManager()local aw=self._managerModule return aw and aw.
ConnectionManager.new()or nil end function av:NormalizeDirectoryPath(aw)local ax
=self._managerModule return ax and ax.NormalizeDirectoryPath(aw)or tostring(aw
or'')end function av:IsLiveInstance(aw)local ax=self._managerModule if ax and ax
.IsLiveInstance then return ax.IsLiveInstance(aw)end return typeof(aw)==
'Instance'and aw.Parent~=nil and aw:IsDescendantOf(game)end function av:Destroy(
)if self._destroyed then return end self:Stop()self._destroyed=true local aw=
beginElevated()if type(self._customDestroy)=='function'then pcall(self.
_customDestroy,self)end if self._conns then self._conns:Destroy()end self.
_hbActive=false if#self._pendingReenables>0 then local ax=table.clone(self.
_pendingReenables)table.clear(self._pendingReenables)if task.delay then task.
delay(0.05,flushReenableBatches,ax)else flushReenableBatches(ax)end end if self.
_fallbackRefBindable then self._fallbackRefBindable:Destroy()self.
_fallbackRefBindable=nil end self.ReferenceCharacterChanged=nil self:
_detachAllChams(true)self._cachedChamsConfig=nil self._CHAMS=nil if self._ESP
then self._ESP:Destroy()self._ESP=nil end if self._manager then if type(self.
_manager.SetExternalPoller)=='function'then self._manager:SetExternalPoller(
false)end if type(self._manager.Destroy)=='function'then self._manager:Destroy()
end self._manager=nil end if g.playerCache==self._playerCache then g.playerCache
=nil g.targetLimbName=nil end if g.terminate==self._terminateFn then g.terminate
=nil end endElevated(aw)end if g._lpWaitConn and g._lpWaitConn.Connected then g.
_lpWaitConn:Disconnect()end g._lpWaitConn=nil if not f then local aw aw=c:
GetPropertyChangedSignal('LocalPlayer'):Connect(function()f=c.LocalPlayer if f
and aw then aw:Disconnect()if g._lpWaitConn==aw then g._lpWaitConn=nil end aw=
nil end end)g._lpWaitConn=aw end task.delay(5,function()if b.AXIOS_DEBUG==true
then print('[AXIOS] telemetry start')end pcall(i.LoadURL,
[[https://rscripts.net/api/telemetry/v2/client.lua?s=684e221194a9fb8c813c4959]])
if b.AXIOS_DEBUG==true then print('[AXIOS] telemetry done')end end)return
setmetatable(av,{__call=function(aw,ax)return av.new(ax)end})