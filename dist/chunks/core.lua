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
_hookBackend or nil g._raycastHooksArmed=g._raycastHooksArmed or false g.
_raycastHookBackend=g._raycastHookBackend or nil g._raycastOverrides=g.
_raycastOverrides or setmetatable({},{__mode='k'})g._getPropSigHandler=nil g.
_active=g._active or false local function terminateExisting()if type(g.terminate
)=='function'then pcall(g.terminate)g.terminate=nil end table.clear(g.
limbBlocked)g._active=false if type(g._disarmHooks)=='function'then pcall(g.
_disarmHooks)end end local h=require('util')local i=require('http')local j=type(
loadstring)=='function'local k,l=pcall(function()return game.
GetPropertyChangedSignal end)local m=k and type(l)=='function'local n=type(
checkcaller)=='function'local o=type(getconnections)=='function'local p=type(
hookmetamethod)=='function'local q=type(newcclosure)=='function'local r=type(
getrawmetatable)=='function'local s=type(setreadonly)=='function'local t=(p or r
)and h.HideStackFn or function(t)return t end local u=h.CloneDeep local v=h.
IsEmptyList local w=h.DisconnectList local x=h.ResolveCharacterRoot g.util=h if
m and not g._origGetPropSig then g._origGetPropSig=l end local y=type(
getthreadidentity)=='function'and getthreadidentity or nil local z=type(
setthreadidentity)=='function'and setthreadidentity or nil local A=y~=nil and z
~=nil local B=false local C local D=false local function probeIdentity()B=true
if not A then return end local E,F=pcall(y)if E and type(F)=='number'then C=F>=6
and F or 8 if F<C and pcall(z,C)then pcall(z,F)D=true end else C=8 end end local 
function beginElevated()if not A then return nil end if not B then
probeIdentity()end if D then local E=y()if type(E)=='number'and E<C then z(C)
return E end return nil end local E,F=pcall(y)if E and type(F)=='number'and F<C
then if pcall(z,C)then return F end end return nil end local function 
endElevated(E)if E~=nil then if D then z(E)else pcall(z,E)end end end local E=16
local F=16 local G=4 local H=10 local I=1/H local J=0.65 local K=0.03 local L=-
127 local M=5 local N=0.1 local O=0.05 local P=0.15 local Q=3 local R={'Mass',
'AssemblyMass','CenterOfMass','AssemblyCenterOfMass'}local S=3 local T={
'HumanoidRootPart','Root','UpperTorso','Torso','Head'}local U={Size={writable=
true,staticWatch=false,valType='Vector3'},Transparency={writable=true,
staticWatch=true,valType='number'},CanTouch={writable=true,staticWatch=true,
valType='boolean'},CastShadow={writable=true,staticWatch=true,valType='boolean'}
,Massless={writable=true,staticWatch=true,valType='boolean'},RootPriority={
writable=true,staticWatch=true,valType='int8'},Mass={writable=false,staticWatch=
false},AssemblyMass={writable=false,staticWatch=false},CenterOfMass={writable=
false,staticWatch=false},AssemblyCenterOfMass={writable=false,staticWatch=false}
}local V={size='Size',transparency='Transparency',canTouch='CanTouch',castShadow
='CastShadow',massless='Massless',rootPriority='RootPriority',mass='Mass',
assemblyMass='AssemblyMass',centerOfMass='CenterOfMass',assemblyCenterOfMass=
'AssemblyCenterOfMass'}local W={LIMB_TRANSPARENCY=true,CHAMS_FILL_TRANSPARENCY=
true,CHAMS_OUTLINE_TRANSPARENCY=true}local X={ESP_COLOR='Color',ESP_BOX3D_COLOR=
'Box3DColor',ESP_HEALTH_COLOR='HealthColor',ESP_EMPTY_COLOR='EmptyColor',
ESP_SKELETON_COLOR='SkeletonColor',ESP_TEXT_COLOR='TextColor',ESP_TEXT_SIZE=
'TextSize',ESP_DISTANCE='ShowDistance',ESP_OFFSCREEN_POINT='UseOffscreenPoint',
ESP_OFFSCREEN_MAX_DISTANCE='OffscreenMaxDistance',ESP_FILTER_LOCAL=
'FilterLocalCharacter',ESP_TRACER_ORIGIN='TracerOrigin',ESP_CAN_DRAW='CanDraw',
ESP_HEALTH_RESOLVER='HealthResolver',ESP_SKELETON_RESOLVER='SkeletonResolver',
ESP_BBOX_RESOLVER='BBoxResolver',ESP_ROOT_RESOLVER='RootResolver',
ESP_LIMB_BOUNDS_RESOLVER='LimbBoundsResolver'}local Y={}local Z={}local _=g.
_spoofReadKeys local aa=g._spoofWriteKeys local ab=g._spoofFirstByte table.
clear(_)table.clear(aa)table.clear(ab)g._readNegCount=0 g._writeNegCount=0 for
ac,ad in U do local ae='Original'..ac _[ac]=ae if ad.writable then Y[#Y+1]=ac aa
[ac]=ae end if ad.staticWatch then Z[ac]='Target'..ac end end for ac,ad in V do
_[ac]=_[ad]if aa[ad]then aa[ac]=aa[ad]end end if g._hooksV2DynamicCOM then _.
AssemblyCenterOfMass=S _.assemblyCenterOfMass=S end for ac in _ do local ad=
string.byte(ac,1)if ad then ab[ad]=true end end local ac={'CFrame','Position',
'Parent','Name','ClassName','AssemblyLinearVelocity','AssemblyAngularVelocity',
'Velocity','RotVelocity','CanCollide','Anchored','Color','BrickColor','Material'
,'Orientation','Rotation','Changed','GetPropertyChangedSignal','IsA',
'FindFirstChild','IsDescendantOf','GetAttribute'}for ad=1,#ac do local ae=ac[ad]
if _[ae]==nil then _[ae]=false end if aa[ae]==nil then aa[ae]=false end end
local function normalizeSpoofKey(ad)if type(ad)=='string'and ab[string.byte(ad,1
)]then local ae=string.find(ad,'\0',1,true)if ae then return ae>1 and string.
sub(ad,1,ae-1)or ad end end return ad end local ad={Vector3=function(ad)if
typeof(ad)~='Vector3'then return false,nil end return true,Vector3.new(math.max(
0.001,ad.X),math.max(0.001,ad.Y),math.max(0.001,ad.Z))end,boolean=function(ad)if
type(ad)~='boolean'then return false,nil end return true,ad end,number=function(
ad)if type(ad)~='number'or ad~=ad then return false,nil end return true,ad end,
int8=function(ad)if type(ad)~='number'or ad~=ad or ad<-127 or ad>127 then return
false,nil end return true,ad>=0 and math.floor(ad)or math.ceil(ad)end}local ae={
}for af,ag in U do if ag.writable then ae[af]={orig='Original'..af,canon=af,
validate=ad[ag.valType]}end end for af,ag in V do if ae[ag]then ae[af]=ae[ag]end
end local af={MANAGER=function()return require('manager')end,ESP=function()
return require('esp')end,CHAMS=function()return require('chams')end}local ag={[
1054526971]=
[[https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/projects/limb-extender/games/brm5.lua]]
,[113491250]=
[[https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/projects/limb-extender/games/pf.lua]]
}local ah={TARGET_LIMB={default='Head',kind='manager',manager='TARGET_LIMB'},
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
tablesShallowEqual(ai,aj)if ai==aj then return true end if v(ai)and v(aj)then
return true end if type(ai)~='table'or type(aj)~='table'then return false end if
#ai~=#aj then return false end for ak,al in ai do if aj[ak]~=al then return
false end end for ak in aj do if ai[ak]==nil then return false end end return
true end local function mergeSettings(ai)local aj={}for ak,al in ah do local am=
al.default if am~=nil then aj[ak]=type(am)=='table'and u(am)or am end end if
type(ai)~='table'then return aj end for ak,al in ai do local am=ah[ak]if am then
if am.merge then if type(al)=='table'and type(aj[ak])=='table'then for an,ao in
al do aj[ak][an]=ao end end elseif W[ak]and type(al)=='number'then aj[ak]=math.
clamp(al,0,1)else aj[ak]=type(al)=='table'and u(al)or al end end end return aj
end local function resolveSizeVector(ai)if typeof(ai)=='Vector3'then return
Vector3.new(math.max(O,ai.X),math.max(O,ai.Y),math.max(O,ai.Z))end local aj=math
.max(O,tonumber(ai)or 15)return Vector3.new(aj,aj,aj)end local function 
resolveUpdateInterval(ai)local aj=tonumber(ai)return(aj and aj>0)and(1/aj)or
0.125 end local ai={}local aj=g._gameScriptFns local function runSingleFlight(ak
,al)local am=ai[ak]if am then local an=coroutine.running()if an then am[#am+1]=
an coroutine.yield()end return end ai[ak]={}pcall(al)local an=ai[ak]ai[ak]=nil
if an then for ao=1,#an do task.spawn(an[ao])end end end local function 
ensureBundledModule(ak)if g[ak]then return g[ak]end local al=af[ak]if not al
then return nil end local am,an=pcall(al)if am and an then g[ak]=an return an
end return nil end local function ensureGameScriptFn(ak,al)if aj[ak]then return
aj[ak]end if al and al[ak]then return nil end local am=ag[ak]if not am then
return nil end runSingleFlight('game:'..tostring(ak),function()if not aj[ak]then
local an=i.FetchFn(am)if an then aj[ak]=an end end end)return aj[ak]end local 
function prefetchRemoteModules()local ak={}local al=game.GameId if ag[al]and not
aj[al]then if not ensureGameScriptFn(al)then ak[al]=true end end return ak end
local function nextChamsSourceKey()g.chamsIdCounter=g.chamsIdCounter+1 return
'LimbExtender_'..g.chamsIdCounter end local ak=g.limbBlocked local al=g.
ownWatchCallbacks local function getRealPropSig(am,an,ao)local ap=am.
_realPropSigs if not ap then ap={}am._realPropSigs=ap end local aq=ap[ao]if not
aq and m then local ar=g._origGetPropSig or l aq=ar(an,ao)if aq then ap[ao]=aq
end end return aq end local function suppressSignalConnections(am,an,ao)if not
am then return end local ap=getconnections(am)for aq=1,#ap do local ar=ap[aq]if
ar.ForeignState~=true and ar.LuaConnection~=false then local as=ar.Function if
not(as and al[as])then if ar.Enabled then pcall(ar.Disable,ar)if ar.Enabled then
pcall(ar.Disconnect,ar)elseif ao and not ao[ar]then ao[ar]=true an[#an+1]=ar end
end end end end end local function beginSuppressedWrite(am,an,ao)if not(o and am
and an)then return end local ap=am._disabledConns if not ap then ap={}am.
_disabledConns=ap end local aq=am._disabledConnSet if not aq then aq=
setmetatable({},{__mode='k'})am._disabledConnSet=aq end if not am.
_realChangedSig then am._internalWrite=true am._realChangedSig=an.Changed am.
_internalWrite=false end suppressSignalConnections(am._realChangedSig,ap,aq)if
not ao then for ar=1,#Y do suppressSignalConnections(getRealPropSig(am,an,Y[ar])
,ap,aq)end for ar=1,#R do suppressSignalConnections(getRealPropSig(am,an,R[ar]),
ap,aq)end elseif aa[ao]then local ar=V[ao]or ao suppressSignalConnections(
getRealPropSig(am,an,ar),ap,aq)if ar=='Size'then for as=1,#R do
suppressSignalConnections(getRealPropSig(am,an,R[as]),ap,aq)end end end end
local function capturePhysicsSnapshot(am,an)local ao=an.AssemblyCenterOfMass am.
OriginalMass=an.Mass am.OriginalAssemblyMass=an.AssemblyMass am.
OriginalCenterOfMass=an.CenterOfMass or Vector3.new()am.
OriginalAssemblyCenterOfMass=ao am.OriginalCOMOffset=an.CFrame:
PointToObjectSpace(ao)end local function rawWriteProp(am,an,ao)local ap=g.
_origNewIndex if ap then ap(am,an,ao)else am[an]=ao end end local function 
setLimbPropSuppressed(am,an,ao,ap)beginSuppressedWrite(am,an,ao)am.
_internalWrite=true rawWriteProp(an,ao,ap)am._internalWrite=false end local 
function runSuppressedMultiWrite(am,an,ao)beginSuppressedWrite(am,an,nil)am.
_internalWrite=true ao(am,an)am._internalWrite=false end local function 
rawRestoreBody(am,an)local ao=g._origNewIndex if ao then if am.OriginalSize~=nil
then ao(an,'Size',am.OriginalSize)end if am.OriginalTransparency~=nil then ao(an
,'Transparency',am.OriginalTransparency)end if am.OriginalCanTouch~=nil then ao(
an,'CanTouch',am.OriginalCanTouch)end if am.OriginalCastShadow~=nil then ao(an,
'CastShadow',am.OriginalCastShadow)end if am.TargetMassless~=nil and am.
OriginalMassless~=nil then ao(an,'Massless',am.OriginalMassless)end if am.
TargetRootPriority~=nil and am.OriginalRootPriority~=nil then ao(an,
'RootPriority',am.OriginalRootPriority)end return end if am.OriginalSize~=nil
then an.Size=am.OriginalSize end if am.OriginalTransparency~=nil then an.
Transparency=am.OriginalTransparency end if am.OriginalCanTouch~=nil then an.
CanTouch=am.OriginalCanTouch end if am.OriginalCastShadow~=nil then an.
CastShadow=am.OriginalCastShadow end if am.TargetMassless~=nil and am.
OriginalMassless~=nil then an.Massless=am.OriginalMassless end if am.
TargetRootPriority~=nil and am.OriginalRootPriority~=nil then an.RootPriority=am
.OriginalRootPriority end end local function restoreEntryRawProps(am,an)
runSuppressedMultiWrite(am,an,rawRestoreBody)end local function 
adoptPendingReenables(am,an,ao)if not(am and an and ao)then return end local ap=
#am if ap==0 then return end local aq=ao._disabledConns local ar=ao.
_disabledConnSet local as=1 while as<=ap do local at=am[as]if at.limb==an then
am[as]=am[ap]am[ap]=nil ap=ap-1 if not aq then aq={}ao._disabledConns=aq end if
not ar then ar=setmetatable({},{__mode='k'})ao._disabledConnSet=ar end local au=
at.conns for av=1,#au do local aw=au[av]if not ar[aw]then ar[aw]=true aq[#aq+1]=
aw end end else as=as+1 end end end local function reenableDisabledConns(am,an)
if an and ak[an]then return end local ao=beginElevated()for ap=1,#am do pcall(am
[ap].Enable,am[ap])end endElevated(ao)end local function flushReenableBatches(am
)if not am or#am==0 then return end local an=beginElevated()for ao=1,#am do
local ap=am[ao]if not(ap.limb and ak[ap.limb])then local aq=ap.conns for ar=1,#
aq do pcall(aq[ar].Enable,aq[ar])end end end endElevated(an)end local function 
detachEntrySignals(am,an,ao,ap)local aq=ap or am.Limb am._realChangedSig=nil am.
_realPropSigs=nil am._connEmptyAt=nil am._disabledConnSet=nil local ar=am.
_disabledConns am._disabledConns=nil if ar and#ar>0 and an then if ao then ao[#
ao+1]={limb=aq,conns=ar,dueAt=os.clock()+P,framesLeft=Q}return true elseif task.
delay then task.delay(P,reenableDisabledConns,ar,aq)else task.defer(function()
task.defer(reenableDisabledConns,ar,aq)end)end end return false end g._readSpoof
=t(function(am,an,ao,ap)if am._internalWrite then return false,nil end local aq=
ao~=nil and ao or an if type(aq)=='string'then local ar=_[aq]if type(ar)==
'string'then return true,am[ar]elseif ar==nil then local as=normalizeSpoofKey(aq
)if as~=aq then ar=_[as]if type(ar)=='string'then return true,am[ar]end end end
aq=ar end if aq==S then local ar=am.Limb local as=am.OriginalCOMOffset if ar and
as then if ap then if ap(ar,'Parent')~=nil then local at=ap(ar,'CFrame')if at
then return true,at:PointToWorldSpace(as)end end elseif ar.Parent~=nil then am.
_internalWrite=true local at=ar.CFrame am._internalWrite=false if at then return
true,at:PointToWorldSpace(as)end end end return true,am.
OriginalAssemblyCenterOfMass end return false,nil end)local function 
fireSignalConnections(am,an,...)if not(o and am)then return end local ao,ap=
pcall(getconnections,am)if not ao or type(ap)~='table'then return end for aq=1,#
ap do local ar=ap[aq]if ar.ForeignState~=true and ar.LuaConnection~=false then
local as=ar.Function if not(as and al[as])then if ar.Enabled then if type(ar.
Fire)=='function'then pcall(ar.Fire,ar,...)elseif type(as)=='function'then task.
spawn(as,...)end elseif an and an[ar]and type(as)=='function'then task.spawn(as,
...)end end end end end local am=t(function(am,an,ao)an._connEmptyAt=nil local
ap=an._disabledConnSet fireSignalConnections(getRealPropSig(an,am,ao),ap)
fireSignalConnections(an._realChangedSig,ap,ao)end)g._writeSpoof=t(function(an,
ao,ap,aq,ar)if ao._internalWrite then return false end local as=ae[ap]if not as
then if ar then return false end ap=normalizeSpoofKey(ap)as=ae[ap]if not as then
return false end end local at,au=as.validate(aq)if not at then return false end
aq=au local av=as.canon ar=ar or as.orig if(av=='RootPriority'and ao.
TargetRootPriority==nil)or(av=='Massless'and ao.TargetMassless==nil)then ao[ar]=
aq return false end local aw=ao[ar]if aw==aq then return true end if av=='Size'
and type(ao.OriginalMass)=='number'and typeof(aw)=='Vector3'then local ax=aw.X*
aw.Y*aw.Z local ay=aq.X*aq.Y*aq.Z if ax>0 and ay>0 then local az=ao.OriginalMass
local aA=az*(ay/ax)ao.OriginalMass=aA if type(ao.OriginalAssemblyMass)=='number'
then ao.OriginalAssemblyMass=ao.OriginalAssemblyMass+(aA-az)end end end ao[ar]=
aq local ax=beginElevated()am(an,ao,av)endElevated(ax)return true end)local an=0
local function sweepDeadLimbBlocked()local ao=os.clock()if(ao-an)<10 then return
end an=ao for ap in ak do if ap.Parent==nil then ak[ap]=nil end end end local ao
=checkcaller local ap=type local aq=string.byte local ar=string.find local as=
string.sub local at=ab local au=256 local av=0.995 local aw=1e-3 local ax=g.
_raycastOverrides local ay={Position='Position',position='Position',Distance=
'Distance',distance='Distance',Normal='Normal',normal='Normal'}local az=t(
function(az,aA,aB)local aC=aA(az,'Instance')if not aC then return false end
local aD=ak[aC]if not aD then return false end local aE=aD.OriginalSize if not
aE then return false end local aF=aB(aC,'CFrame')if not aF then return false end
local aG=aA(az,'Position')if not aG then return false end local aH=aF:
PointToObjectSpace(aG)local aI=aE.X*0.5 local aJ=aE.Y*0.5 local aK=aE.Z*0.5
local aL,aM,aN=aH.X,aH.Y,aH.Z if math.abs(aL)<=(aI+aw)and math.abs(aM)<=(aJ+aw)
and math.abs(aN)<=(aK+aw)then return false end local aO=aI*av local aP=aJ*av
local aQ=aK*av local aR=math.clamp(aL,-aO,aO)local aS=math.clamp(aM,-aP,aP)local
aT=math.clamp(aN,-aQ,aQ)local aU=aF:PointToWorldSpace(Vector3.new(aR,aS,aT))
local aV=aA(az,'Normal')local aW=aA(az,'Distance')local aX=aI>0 and(math.abs(aL)
/aI)or 0 local aY=aJ>0 and(math.abs(aM)/aJ)or 0 local aZ=aK>0 and(math.abs(aN)/
aK)or 0 local a_ if aX>=aY and aX>=aZ then a_=Vector3.new(aL>=0 and 1 or-1,0,0)
elseif aY>=aX and aY>=aZ then a_=Vector3.new(0,aM>=0 and 1 or-1,0)else a_=
Vector3.new(0,0,aN>=0 and 1 or-1)end local a0=aF:VectorToWorldSpace(a_)if a0.
Magnitude>1e-4 then a0=a0.Unit else a0=aV end local a1=aW if type(aW)=='number'
and aV then local a2=-(aU-aG):Dot(aV)if a2>0 then a1=aW+a2 end end return{
Position=aU,Normal=a0,Distance=a1}end)local aA=t(function(aA,aB,aC,aD)if aC==S
then local aE=g._readSpoof if aE then return aE(aA,aB,aC,aD)end return false,nil
end if ap(aB)~='string'or aA._internalWrite or ao()then return false,nil end if
at[aq(aB,1)]then local aE=ar(aB,'\0',1,true)if aE then if aE>1 then local aF=_[
as(aB,1,aE-1)]if aF then if aF~=S then return true,aA[aF]end local aG=g.
_readSpoof if aG then return aG(aA,aB,aF,aD)end end end return false,nil end end
if g._readNegCount<au then _[aB]=false g._readNegCount+=1 end return false,nil
end)local aB=t(function(aB,aC,aD,aE,aF)if aC._internalWrite or ao()then return
false end if aF then local aG=g._writeSpoof return aG~=nil and aG(aB,aC,aD,aE,aF
)end if ap(aD)~='string'then return false end if at[aq(aD,1)]then local aG=ar(aD
,'\0',1,true)if aG then if aG>1 then local aH=as(aD,1,aG-1)local aI=aa[aH]if aI
then local aJ=g._writeSpoof return aJ~=nil and aJ(aB,aC,aH,aE,aI)end end return
false end end if g._writeNegCount<au then aa[aD]=false g._writeNegCount+=1 end
return false end)local aC=
'--!native\r\n--!optimize 2\r\nreturn function(activeLimbBlocked, activeSpoofRead, activeSpoofWrite, checkcallerFn, indexSlow, newIndexSlow, specialComTag, activeRaycastOverrides, activeRaycastKeys, resolveRaycastFn)\r\n\tlocal originalIndex, originalNewIndex, originalRaycastIndex\r\n\tlocal function setOriginals(oi, oni)\r\n\t\toriginalIndex, originalNewIndex = oi, oni\r\n\tend\r\n\tlocal function setRaycastOriginal(orci)\r\n\t\toriginalRaycastIndex = orci\r\n\tend\r\n\r\n\tlocal function rawIndexHook(...)\r\n\t\tlocal self = ...\r\n\t\tlocal data = activeLimbBlocked[self]\r\n\t\tif data then\r\n\t\t\tlocal _, key = ...\r\n\t\t\tlocal tag = activeSpoofRead[key]\r\n\t\t\tif tag ~= false then\r\n\t\t\t\tif tag then\r\n\t\t\t\t\tif not data._internalWrite and not checkcallerFn() then\r\n\t\t\t\t\t\tif tag ~= specialComTag then\r\n\t\t\t\t\t\t\treturn data[tag]\r\n\t\t\t\t\t\tend\r\n\t\t\t\t\t\tlocal hit, val = indexSlow(data, key, tag, originalIndex)\r\n\t\t\t\t\t\tif hit then\r\n\t\t\t\t\t\t\treturn val\r\n\t\t\t\t\t\tend\r\n\t\t\t\t\tend\r\n\t\t\t\telse\r\n\t\t\t\t\tlocal hit, val = indexSlow(data, key, nil, originalIndex)\r\n\t\t\t\t\tif hit then\r\n\t\t\t\t\t\treturn val\r\n\t\t\t\t\tend\r\n\t\t\t\tend\r\n\t\t\tend\r\n\t\tend\r\n\t\treturn originalIndex(...)\r\n\tend\r\n\r\n\tlocal function rawNewIndexHook(...)\r\n\t\tlocal self = ...\r\n\t\tlocal data = activeLimbBlocked[self]\r\n\t\tif data then\r\n\t\t\tlocal _, key, value = ...\r\n\t\t\tlocal orig = activeSpoofWrite[key]\r\n\t\t\tif orig ~= false then\r\n\t\t\t\tif newIndexSlow(self, data, key, value, orig) then\r\n\t\t\t\t\treturn\r\n\t\t\t\tend\r\n\t\t\tend\r\n\t\tend\r\n\t\treturn originalNewIndex(...)\r\n\tend\r\n\r\n\tlocal function rawRaycastIndexHook(...)\r\n\t\tlocal self, key = ...\r\n\t\tlocal field = activeRaycastKeys[key]\r\n\t\tif field and not checkcallerFn() then\r\n\t\t\tlocal ov = activeRaycastOverrides[self]\r\n\t\t\tif ov == nil then\r\n\t\t\t\tov = resolveRaycastFn(self, originalRaycastIndex, originalIndex)\r\n\t\t\t\tactiveRaycastOverrides[self] = ov\r\n\t\t\tend\r\n\t\t\tif ov ~= false then\r\n\t\t\t\treturn ov[field]\r\n\t\t\tend\r\n\t\tend\r\n\t\treturn originalRaycastIndex(...)\r\n\tend\r\n\r\n\treturn rawIndexHook, rawNewIndexHook, rawRaycastIndexHook, setOriginals, setRaycastOriginal\r\nend'
local function fallbackHookFactory(aD,aE,aF,aG,aH,aI,aJ,aK,aL,aM)local aN,aO,aP
local function setOriginals(aQ,aR)aN,aO=aQ,aR end local function 
setRaycastOriginal(aQ)aP=aQ end local function rawIndexHook(...)local aQ=...
local aR=aD[aQ]if aR then local aS,aT=...local aU=aE[aT]if aU~=false then if aU
then if not aR._internalWrite and not aG()then if aU~=aJ then return aR[aU]end
local aV,aW=aH(aR,aT,aU,aN)if aV then return aW end end else local aV,aW=aH(aR,
aT,nil,aN)if aV then return aW end end end end return aN(...)end local function 
rawNewIndexHook(...)local aQ=...local aR=aD[aQ]if aR then local aS,aT,aU=...
local aV=aF[aT]if aV~=false then if aI(aQ,aR,aT,aU,aV)then return end end end
return aO(...)end local function rawRaycastIndexHook(...)local aQ,aR=...local aS
=aL[aR]if aS and not aG()then local aT=aK[aQ]if aT==nil then aT=aM(aQ,aP,aN)aK[
aQ]=aT end if aT~=false then return aT[aS]end end return aP(...)end return
rawIndexHook,rawNewIndexHook,rawRaycastIndexHook,setOriginals,setRaycastOriginal
end local function wrapHookClosure(aD)if q then local aE,aF=pcall(newcclosure,aD
)if aE and type(aF)=='function'then return t(aF)end end return aD end local 
function getOrCreateHookClosures()if g._idxClosure and g._newIdxClosure and g.
_rcIdxClosure and g._idxCClosure and g._newIdxCClosure and g._rcIdxCClosure and
g._setHookOriginals and g._setRaycastOriginal then return g._idxClosure,g.
_newIdxClosure,g._rcIdxClosure,g._idxCClosure,g._newIdxCClosure,g._rcIdxCClosure
,g._setHookOriginals,g._setRaycastOriginal end local aD if j then local aE,aF=
pcall(loadstring,aC)if aE and type(aF)=='function'then local aG,aH=pcall(aF)if
aG and type(aH)=='function'then aD=aH end end end if not aD then aD=
fallbackHookFactory end local aE,aF,aG,aH,aI=aD(ak,_,aa,ao,aA,aB,S,ax,ay,az)
local aJ=t(aE)local aK=t(aF)local aL=t(aG)g._idxClosure=aJ g._newIdxClosure=aK g
._rcIdxClosure=aL g._idxCClosure=wrapHookClosure(aJ)g._newIdxCClosure=
wrapHookClosure(aK)g._rcIdxCClosure=wrapHookClosure(aL)g._setHookOriginals=aH g.
_setRaycastOriginal=aI return g._idxClosure,g._newIdxClosure,g._rcIdxClosure,g.
_idxCClosure,g._newIdxCClosure,g._rcIdxCClosure,g._setHookOriginals,g.
_setRaycastOriginal end local function sampleRaycastResult(aD)if aD and aD.
Parent then local aE,aF=pcall(function()return aD.Position end)local aG,aH=
pcall(function()return aD.Size end)if aE and aG and typeof(aF)=='Vector3'and
typeof(aH)=='Vector3'then local aI=RaycastParams.new()aI.FilterType=Enum.
RaycastFilterType.Include aI.FilterDescendantsInstances={aD}aI.IgnoreWater=true
local aJ=math.max(aH.X,aH.Y,aH.Z)+4 local aK,aL=pcall(e.Raycast,e,aF+Vector3.
new(0,aJ,0),Vector3.new(0,-aJ*2,0),aI)if aK and aL then return aL end end end
local aE=e.CurrentCamera if aE then local aF,aG=pcall(e.Raycast,e,aE.CFrame.
Position,Vector3.new(0,-2E3,0))if aF and aG then return aG end end local aF,aG=
pcall(e.Raycast,e,Vector3.new(0,500,0),Vector3.new(0,-2E3,0))if aF and aG then
return aG end return nil end local function ensureRaycastHookArmed(aD)if g.
_raycastHooksArmed then return true end if not n or not g._hooksArmed then
return false end local aE=sampleRaycastResult(aD)if not aE then return false end
local aF,aG,aH,aI,aJ,aK,aL,aM=getOrCreateHookClosures()local aN local aO=false
local aP if p then local aQ,aR=pcall(hookmetamethod,aE,'__index',aK)if aQ and aR
then aN=aR aO=true aP='hookmetamethod'end end if not aO and r and s then local
aQ,aR=pcall(getrawmetatable,aE)if aQ and type(aR)=='table'and aR.__index then
local aS=pcall(setreadonly,aR,false)if aS then aN=aR.__index aR.__index=aH
pcall(setreadonly,aR,true)aO=true aP='rawmt'end end end if aO and aN then aM(aN)
g._origRaycastIndex=aN g._raycastHookBackend=aP g._raycastSample=aE g.
_raycastHooksArmed=true return true end return false end local function 
ensureHooksArmed(aD)if g._hooksArmed then if not g._raycastHooksArmed then
ensureRaycastHookArmed(aD)end return true end if not n then return false end
local aE,aH,aK,aL,aM,aN,aO=getOrCreateHookClosures()local aP,aQ local aR=false
local aS=false local aT if p then local aU,aV=pcall(hookmetamethod,game,
'__index',aL)if aU and aV then aP=aV aR=true local aW,aX=pcall(hookmetamethod,
game,'__newindex',aM)if aW and aX then aQ=aX aS=true aT='hookmetamethod'else
pcall(hookmetamethod,game,'__index',aV)aP=nil aR=false end end end if not(aR and
aS)and r and s then local aU=getrawmetatable(game)setreadonly(aU,false)aP=aU.
__index aQ=aU.__newindex aU.__index=aE aU.__newindex=aH setreadonly(aU,true)aR=
true aS=true aT='rawmt'end if aR and aS then aO(aP,aQ)g._origIndex=aP g.
_origNewIndex=aQ g._hookBackend=aT g._hooksArmed=true g._hooksV2Installed=true g
._hooksV2DynamicCOM=true _.AssemblyCenterOfMass=S _.assemblyCenterOfMass=S
ensureRaycastHookArmed(aD)return true end return false end local function 
disarmRaycastHook()if not g._raycastHooksArmed then return end local aD=g.
_origRaycastIndex local aE=g._raycastHookBackend local aH=g._raycastSample local
aL=false if aD and aH then if aE=='hookmetamethod'and p then local aM=pcall(
hookmetamethod,aH,'__index',aD)aL=aM elseif aE=='rawmt'and r and s then local aM
,aN=pcall(getrawmetatable,aH)if aM and type(aN)=='table'then pcall(setreadonly,
aN,false)aN.__index=aD pcall(setreadonly,aN,true)aL=true end end end table.
clear(ax)if aL then g._raycastHooksArmed=false g._origRaycastIndex=nil g.
_raycastHookBackend=nil g._raycastSample=nil end end local function disarmHooks(
)disarmRaycastHook()if not g._hooksArmed then return end local aD=g._origIndex
local aE=g._origNewIndex local aH=g._hookBackend if not(aD and aE)then return
end local aL=false if aH=='hookmetamethod'and p then local aM=pcall(
hookmetamethod,game,'__index',aD)local aN=pcall(hookmetamethod,game,'__newindex'
,aE)aL=aM and aN elseif aH=='rawmt'and r and s then local aM=getrawmetatable(
game)setreadonly(aM,false)aM.__index=aD aM.__newindex=aE setreadonly(aM,true)aL=
true end if aL then g._hooksArmed=false g._hooksV2Installed=false g._origIndex=
nil g._origNewIndex=nil end end g._disarmHooks=disarmHooks local function 
recalcEntryDistFields(aD,aE)local aH=aD.LimbRadius if not aH then return end aD.
_maxDistSq=(aH*aE+M)^2 aD._minDistSq=(aH*N)^2 local aL=aD._maxDistSq-aD.
_minDistSq aD._rangeInvSq=(aL>0)and(1/aL)or 0 aD._scaleStep=nil end local 
function applyEntryTargets(aD,aE,aH,aL)aD.BaseTargetSize=aE aD.TargetSize=aE aD.
TargetTransparency=aL.LIMB_TRANSPARENCY aD.TargetCanTouch=aL.LIMB_CAN_TOUCH==
true aD.TargetCastShadow=false if aH then aD.TargetMassless=nil aD.
TargetRootPriority=nil else aD.TargetMassless=true aD.TargetRootPriority=L end
aD.LimbRadius=math.max(aE.X,aE.Y,aE.Z)*0.5 recalcEntryDistFields(aD,aL.
DYNAMIC_SCALE_RANGE_MULT or 1)end local function evalDynamicStep(aD,aE,aH)local
aL=aD.BaseTargetSize local aM=aD.OriginalSize local aN=aD._maxDistSq if not aL
or not aM or not aN or not aH then return H end local aO=aE-aH local aP=vector.
dot(aO,aO)if aP>=aN then return H end local aQ=aD._minDistSq local aR=aD.
_rangeInvSq if not aR or aR<=0 then return H end if aP<=aQ then return 0 end
local aS=math.sqrt(math.clamp((aP-aQ)*aR,0,1))local aT=aS*H local aU=aD.
_scaleStep if aU~=nil and aU>0 and aU<H then if math.abs(aT-aU)<J then return aU
end end local aV=(aT+0.5)//1 if aV<1 then aV=1 elseif aV>=H then aV=H-1 end
return aV end local function stepToSizeAndBound(aD,aE)if aE>=H then return aD.
BaseTargetSize,'max'elseif aE<=0 then return aD.OriginalSize,'min'end return aD.
OriginalSize:Lerp(aD.BaseTargetSize,aE*I),nil end local function writeLimbSize(
aD,aE,aH,aL,aM)setLimbPropSuppressed(aD,aE,'Size',aH)aD.TargetSize=aH aD.
_appliedSize=aH aD._scaleBound=aL aD._scaleStep=aM end local function 
syncSizeWatchdog(aD,aE,aH)aD._watchSize=not aH end local function 
disconnectEntryWatchdogs(aD)if aD._watchConn then aD._watchConn:Disconnect()aD.
_watchConn=nil end end local function setupLimbWatchdog(aD,aE,aH)if not aD or
not aE then return end disconnectEntryWatchdogs(aD)aD._watchSize=not aH.
DYNAMIC_SCALE_ENABLED local aL=aD._realChangedSig if not aL then aD.
_internalWrite=true aL=aE.Changed aD._internalWrite=false aD._realChangedSig=aL
end local aM=function(aM)if aD._internalWrite or not aE.Parent then return end
local aN=Z[aM]if not aN then if aM=='Size'and aD._watchSize then aN='TargetSize'
else return end end local aO=aD[aN]if aO~=nil and aE[aM]~=aO then local aP=
beginElevated()setLimbPropSuppressed(aD,aE,aM,aO)endElevated(aP)if aM=='Size'
then aD._appliedSize=aO end end end al[aM]=true aD._watchConn=aL:Connect(aM)end
local aD={}aD.__index=aD function aD:_saveEntryData(aE,aH)local aL=self.
_playerCache local aM=aL[aE]if aM then if aM.Limb==aH then return aM end local
aN=aM.Limb if aN then disconnectEntryWatchdogs(aM)local aO=aN.Parent~=nil if aO
then restoreEntryRawProps(aM,aN)end ak[aN]=nil if detachEntrySignals(aM,aO,self.
_pendingReenables,aN)then self:_syncHeartbeat()end end aM._appliedSize=nil aM.
_scaleBound=nil aM._scaleStep=nil else aM={Character=false,Limb=false,
OriginalSize=false,OriginalTransparency=false,OriginalCanTouch=false,
OriginalCastShadow=false,OriginalMassless=false,OriginalRootPriority=false,
OriginalMass=false,OriginalAssemblyMass=false,OriginalCenterOfMass=false,
OriginalAssemblyCenterOfMass=false,OriginalCOMOffset=false,BaseTargetSize=false,
TargetSize=false,TargetTransparency=false,TargetCanTouch=false,TargetCastShadow=
false,TargetMassless=nil,TargetRootPriority=nil,LimbRadius=false,_internalWrite=
false,_appliedSize=nil,_scaleBound=nil,_scaleStep=nil,_maxDistSq=nil,_minDistSq=
nil,_rangeInvSq=nil,_watchSize=false,_watchConn=nil,_realChangedSig=false,
_realPropSigs=nil,_disabledConns=nil,_disabledConnSet=nil,_connEmptyAt=nil}aL[aE
]=aM local aN=self._cacheCount+1 self._cacheCount=aN self._cacheList[aN]=aM self
._cacheIndex[aE]=aN end aM._internalWrite=true aM.Character=aE aM.Limb=aH aM.
OriginalSize=aH.Size aM.OriginalTransparency=aH.Transparency aM.OriginalCanTouch
=aH.CanTouch aM.OriginalCastShadow=aH.CastShadow aM.OriginalMassless=aH.Massless
aM.OriginalRootPriority=aH.RootPriority aM._realChangedSig=aH.Changed local aN=
ensureHooksArmed(aH)if aN then capturePhysicsSnapshot(aM,aH)end aM.
_internalWrite=false adoptPendingReenables(self._pendingReenables,aH,aM)ak[aH]=
aM g._active=true sweepDeadLimbBlocked()return aM end function aD:
_syncESPLocalCharacter(aE)if self._ESP and type(self._ESP.SetLocalCharacter)==
'function'then self._ESP:SetLocalCharacter(aE)end end function aD:
_updateLocalCharacter()local aE if self._manager and type(self._manager.
GetLocalCharacter)=='function'then aE=self._manager:GetLocalCharacter()end if
not aE then local aH=self._customLocalChar if aH and aH.Parent then aE=aH else
self._customLocalChar=nil aE=f and f.Character or nil end end self._localChar=aE
if self._manager and type(self._manager.GetLocalAnchor)=='function'then self.
_localHRP=self._manager:GetLocalAnchor()else self._localHRP=x(aE)end self:
_syncESPLocalCharacter(aE)if aE and(self._playerCache[aE]or self._trackedTargets
[aE]~=nil)then local aH=beginElevated()self:_onTargetRemoved(aE)endElevated(aH)
end end function aD:_getLocalPosition()local aE=self._localHRP if aE and aE.
Parent then return aE.Position end if self._manager and type(self._manager.
GetLocalAnchor)=='function'then aE=self._manager:GetLocalAnchor()self._localHRP=
aE if aE and aE.Parent then return aE.Position end end local aH=self._localChar
if aH and aH.Parent then aE=x(aH)self._localHRP=aE if aE and aE.Parent then
return aE.Position end elseif self._customLocalChar then self._customLocalChar=
nil self._localChar=nil end local aL=e.CurrentCamera return aL and aL.CFrame.
Position or nil end local function rawApplyTargetsBody(aE,aH)local aL=g.
_origNewIndex if aL then if aH.Size~=aE.TargetSize then aL(aH,'Size',aE.
TargetSize)end if aH.Transparency~=aE.TargetTransparency then aL(aH,
'Transparency',aE.TargetTransparency)end if aH.CanTouch~=aE.TargetCanTouch then
aL(aH,'CanTouch',aE.TargetCanTouch)end if aH.CastShadow~=aE.TargetCastShadow
then aL(aH,'CastShadow',aE.TargetCastShadow)end if aE.TargetMassless~=nil and aH
.Massless~=aE.TargetMassless then aL(aH,'Massless',aE.TargetMassless)end if aE.
TargetRootPriority~=nil and aH.RootPriority~=aE.TargetRootPriority then aL(aH,
'RootPriority',aE.TargetRootPriority)end return end if aH.Size~=aE.TargetSize
then aH.Size=aE.TargetSize end if aH.Transparency~=aE.TargetTransparency then aH
.Transparency=aE.TargetTransparency end if aH.CanTouch~=aE.TargetCanTouch then
aH.CanTouch=aE.TargetCanTouch end if aH.CastShadow~=aE.TargetCastShadow then aH.
CastShadow=aE.TargetCastShadow end if aE.TargetMassless~=nil and aH.Massless~=aE
.TargetMassless then aH.Massless=aE.TargetMassless end if aE.TargetRootPriority
~=nil and aH.RootPriority~=aE.TargetRootPriority then aH.RootPriority=aE.
TargetRootPriority end end function aD:_syncLimbProperties(aE,aH,aL,aM)local aN=
self._settings local aO=self._limbSizeVec local aP=aH.Name=='HumanoidRootPart'
applyEntryTargets(aE,aO,aP,aN)local aQ,aR,aS if aN.DYNAMIC_SCALE_ENABLED then
local aT=aM or self:_getLocalPosition()if aT then aS=evalDynamicStep(aE,aH.
Position,aT)else aS=H end aQ,aR=stepToSizeAndBound(aE,aS)else aS=H aQ,aR=aO,
'max'end aE.TargetSize=aQ aE._appliedSize=aQ aE._scaleBound=aR aE._scaleStep=aS
runSuppressedMultiWrite(aE,aH,rawApplyTargetsBody)if aL or not aE._watchConn
then setupLimbWatchdog(aE,aH,aN)end end function aD:_cancelESPRetry(aE)local aH=
self._espRetryConns[aE]if aH then self._espRetryConns[aE]=nil if aH.Connected
then aH:Disconnect()end end end function aD:_enqueueESPRetry(aE)if not aE or
self._espRetryConns[aE]then return end if not self._running or self._destroyed
or not self._settings.ESP or not self._ESP then return end if aE.Parent~=nil
then local aH=self._targetAnchors[aE]local aL=self._targetHumanoids[aE]if self.
_ESP:Track(aE,aH,aL)then return end end local aH=self._runId self._espRetryConns
[aE]=aE.AncestryChanged:Connect(function()if self._destroyed or not self.
_running or self._runId~=aH or self._trackedTargets[aE]==nil or not self.
_settings.ESP or not self._ESP then self:_cancelESPRetry(aE)return end if aE.
Parent~=nil then local aL=beginElevated()local aM=self._targetAnchors[aE]local
aN=self._targetHumanoids[aE]if(not aM or not aM.Parent)and self._manager and
type(self._manager.GetTargetContext)=='function'then local aO,aP=self._manager:
GetTargetContext(aE)aM=aO or aM aN=aP or aN self._targetAnchors[aE]=aM self.
_targetHumanoids[aE]=aN end if self._ESP:Track(aE,aM,aN)then self:
_cancelESPRetry(aE)end endElevated(aL)end end)end function aD:_attachVisuals(aE,
aH,aL)if aH==nil and aL==nil and self._manager and type(self._manager.
GetTargetContext)=='function'then aH,aL=self._manager:GetTargetContext(aE)end if
aH then self._targetAnchors[aE]=aH end if aL then self._targetHumanoids[aE]=aL
end if self._settings.ESP and self._ESP then if not self._ESP:Track(aE,aH or
self._targetAnchors[aE],aL or self._targetHumanoids[aE])then self:
_enqueueESPRetry(aE)end end if self._settings.CHAMS and self._CHAMS then local
aM=self._cachedChamsConfig if not aM then aM=self:_buildChamsConfig()self.
_cachedChamsConfig=aM end self._chamsActive=true self._CHAMS.AddHighlight(aE,
self._chamsSourceKey,aM,0,true,aH or self._targetAnchors[aE])end end function aD
:_detachVisuals(aE)self:_cancelESPRetry(aE)if self._ESP then self._ESP:Untrack(
aE)end if self._CHAMS and self._chamsActive then self._CHAMS.RemoveHighlight(aE,
self._chamsSourceKey)end end function aD:_isLocalChar(aE)return aE==self.
_localChar or aE==self._customLocalChar or(f and f.Character==aE)end function aD
:_markTargetActive(aE,aH,aL,aM)if aL then self._targetAnchors[aH]=aL end if aM
then self._targetHumanoids[aH]=aM end if self._trackedTargets[aH]==nil then self
._trackedTargets[aH]=aE or false self:_attachVisuals(aH,aL,aM)elseif aE then
self._trackedTargets[aH]=aE end end function aD:_canTrackCategory(aE)if not self
._running or self._destroyed then return false end if aE~=nil then return self.
_settings.PLAYER_ENABLED==true end return self._settings.NPC_ENABLED==true end
function aD:_onTargetAdded(aE,aH,aL,aM)if not aH or not self:_canTrackCategory(
aE)or self:_isLocalChar(aH)then return end local aN=beginElevated()self:
_markTargetActive(aE,aH,aL,aM)endElevated(aN)end function aD:_onTargetRemoved(aE
)if not aE then return end local aH=beginElevated()self._trackedTargets[aE]=nil
self._targetAnchors[aE]=nil self._targetHumanoids[aE]=nil self:_restoreLimb(aE)
self:_detachVisuals(aE)endElevated(aH)end function aD:_onTargetRevived(aE,aH,aL,
aM)if not aH or not self:_canTrackCategory(aE)or self:_isLocalChar(aH)then
return end local aN=beginElevated()self:_markTargetActive(aE,aH,aL,aM)
endElevated(aN)end function aD:_applyLimb(aE,aH)local aL=self:_saveEntryData(aE,
aH)if not aL then return end self:_syncLimbProperties(aL,aH,true)self:
_syncHeartbeat()end function aD:_restoreLimb(aE,aH)local aL=self._playerCache
local aM=aL[aE]if not aM then return end disconnectEntryWatchdogs(aM)local aN=aH
or aM.Limb local aO=aN~=nil and aN.Parent~=nil if aO then restoreEntryRawProps(
aM,aN)end if aN then ak[aN]=nil end if aM.Limb and aM.Limb~=aN then if aM.Limb.
Parent~=nil then restoreEntryRawProps(aM,aM.Limb)end ak[aM.Limb]=nil end local
aP=detachEntrySignals(aM,aO,self._pendingReenables,aN)aL[aE]=nil local aQ=self.
_cacheIndex[aE]local aR=self._cacheCount if aQ then self._cacheIndex[aE]=nil
local aS=self._cacheList if aQ~=aR then local aT=aS[aR]aS[aQ]=aT self.
_cacheIndex[aT.Character]=aQ if self._cosmeticCursor>0 and aQ<self.
_cosmeticCursor and aR>=self._cosmeticCursor then self._cosmeticCursor=aQ end
end aS[aR]=nil if self._scaleCursor>aR-1 then self._scaleCursor=1 end if self.
_cosmeticCursor>aR-1 then self._cosmeticCursor=0 end end if aR>0 then aR=aR-1
self._cacheCount=aR end if aR<=0 then g._active=false self._cosmeticCursor=0
disarmHooks()end if aP or aR<=0 then self:_syncHeartbeat()end
sweepDeadLimbBlocked()table.clear(aM)end function aD:_applyLimbs(aE,aH,aL)if not
aH or not aL or not self:_canTrackCategory(aE)or self:_isLocalChar(aH)then
return end local aM=beginElevated()self:_markTargetActive(aE,aH)if self.
_customHitboxMode then if type(self._customHitboxSync)=='function'then pcall(
self._customHitboxSync,self)end else self:_applyLimb(aH,aL)end endElevated(aM)
end function aD:_removeLimbs(aE,aH,aL)if self._suppressOnLimbLost or not aH then
return end local aM=beginElevated()self:_restoreLimb(aH,aL)if self.
_trackedTargets[aH]==nil or not aH.Parent then self._trackedTargets[aH]=nil self
._targetAnchors[aH]=nil self._targetHumanoids[aH]=nil self:_detachVisuals(aH)end
endElevated(aM)end function aD:_needsHeartbeat()if self._destroyed then return
false end if#self._pendingReenables>0 then return true end if not self._running
then return false end if self._dirtyESP or self._dirtyCHAMS or self.
_dirtyCosmetic or self._cosmeticCursor>0 then return true end if self._settings.
DYNAMIC_SCALE_ENABLED and self._cacheCount>0 then return true end if self.
_chamsActive and self._CHAMS and type(self._CHAMS.NeedsBudgetStep)=='function'
and self._CHAMS.NeedsBudgetStep()then return true end if self._manager and type(
self._manager.HasPendingTickWork)=='function'and self._manager:
HasPendingTickWork()then return true end return false end function aD:
_syncHeartbeat()if self._destroyed then return end local aE=self:
_needsHeartbeat()if aE and not self._hbActive then self._hbActive=true self.
_conns:Connect(d.Heartbeat,function(aH)self:_onHeartbeat(aH)end,'MainHeartbeat')
elseif not aE and self._hbActive then self._hbActive=false self._conns:
Disconnect('MainHeartbeat')self._scaleCursor=1 end end function aD:
_stopAuxQueues()for aE,aH in self._espRetryConns do if aH and aH.Connected then
aH:Disconnect()end end table.clear(self._espRetryConns)end function aD:_syncESP(
aE)local aH=self._settings if aH.ESP then local aL=ensureBundledModule('ESP')if
self._destroyed then return end if not aH.ESP then if self._ESP then self._ESP:
Destroy()self._ESP=nil end return end if aL then if not self._ESP then self._ESP
=aL.new(self:_buildESPConfig())self:_syncESPLocalCharacter(self._localChar)if
self._running then self._ESP:Start()for aM in self._trackedTargets do if not
self._ESP:Track(aM,self._targetAnchors[aM],self._targetHumanoids[aM])then self:
_enqueueESPRetry(aM)end end end else self._ESP:SetOptions(self:_buildESPConfig()
)end else aH.ESP=false end elseif self._ESP then self:_stopAuxQueues()self._ESP:
Destroy()self._ESP=nil end end function aD:_detachAllChams(aE)local aH=self.
_CHAMS if not aH then self._chamsActive=false return end if aE and type(aH.
SetExternalTicker)=='function'then aH.SetExternalTicker(false)end if aE and
type(aH.SetOriginProvider)=='function'then aH.SetOriginProvider(nil)end if self.
_chamsActive then if type(aH.RemoveSource)=='function'then aH.RemoveSource(self.
_chamsSourceKey)else for aL in self._trackedTargets do aH.RemoveHighlight(aL,
self._chamsSourceKey)end end end self._chamsActive=false end function aD:
_syncChams(aE)local aH=self._settings self._cachedChamsConfig=nil if aH.CHAMS
then local aL=ensureBundledModule('CHAMS')if self._destroyed then return end if
aH.CHAMS then if aL then self._CHAMS=aL if type(aL.SetOriginProvider)==
'function'then aL.SetOriginProvider(self._originProviderFn)end if type(aL.
SetExternalTicker)=='function'then aL.SetExternalTicker(true,self.
_wakeHeartbeatFn)end local aM=self:_buildChamsConfig()self._cachedChamsConfig=aM
if self._running and next(self._trackedTargets)~=nil then self._chamsActive=true
for aN in self._trackedTargets do if not aL.UpdateHighlight(aN,self.
_chamsSourceKey,aM)then aL.AddHighlight(aN,self._chamsSourceKey,aM,0,true,self.
_targetAnchors[aN])end end if type(aL.StepBudget)=='function'then aL.StepBudget(
self:_getLocalPosition(),true)end self:_syncHeartbeat()end return else aH.CHAMS=
false end end end self:_detachAllChams(true)self:_syncHeartbeat()end function aD
:_restoreAllCachedLimbs()local aE=self._cacheList for aH=self._cacheCount,1,-1
do local aL=aE[aH]if aL and aL.Character then self:_restoreLimb(aL.Character,aL.
Limb)end end table.clear(self._playerCache)table.clear(aE)table.clear(self.
_cacheIndex)self._cacheCount=0 table.clear(ak)g._active=false disarmHooks()end
function aD:_teardownAllTargets()self:_restoreAllCachedLimbs()self:
_stopAuxQueues()if self._ESP then if type(self._ESP.ClearCharacters)=='function'
then self._ESP:ClearCharacters()else for aE in self._trackedTargets do self._ESP
:Untrack(aE)end end end self:_detachAllChams(false)table.clear(self.
_trackedTargets)table.clear(self._targetAnchors)table.clear(self.
_targetHumanoids)end function aD:_scheduleDirtyWork()if not self._running or
self._destroyed then return end if self._dirtyFlushAt==0 then self._dirtyFlushAt
=os.clock()+K end self:_syncHeartbeat()end function aD:_flushDirtyFlags()self.
_dirtyFlushAt=0 if self._dirtyESP then self._dirtyESP=false if self._settings.
ESP and not g.ESP then task.spawn(function()if not self._running or self.
_destroyed then return end local aE=beginElevated()pcall(self._syncESP,self)
endElevated(aE)self:_syncHeartbeat()end)else local aE=beginElevated()pcall(self.
_syncESP,self)endElevated(aE)end end if self._dirtyCHAMS then self._dirtyCHAMS=
false if self._settings.CHAMS and not g.CHAMS then task.spawn(function()if not
self._running or self._destroyed then return end local aE=beginElevated()pcall(
self._syncChams,self)endElevated(aE)self:_syncHeartbeat()end)else local aE=
beginElevated()pcall(self._syncChams,self)endElevated(aE)end end if self.
_dirtyCosmetic then self._dirtyCosmetic=false if self._cacheCount>0 then self.
_cosmeticCursor=1 else self._cosmeticCursor=0 end end end function aD:
_stepCosmeticSlice()local aE=self._cacheCount local aH=self._cosmeticCursor if
aH<=0 or aE==0 or aH>aE then self._cosmeticCursor=0 return end local aL=self.
_cacheList local aM=self._settings.DYNAMIC_SCALE_ENABLED local aN=aM and self:
_getLocalPosition()or nil local aO=math.min(aH+E-1,aE)local aP=beginElevated()
for aQ=aH,aO do local aR=aL[aQ]if aR then local aS=aR.Limb if aS and aS.Parent
then self:_syncLimbProperties(aR,aS,false,aN)end end end endElevated(aP)if aO>=
self._cacheCount then self._cosmeticCursor=0 else self._cosmeticCursor=aO+1 end
end function aD:_drainPendingReenables(aE)local aH=self._pendingReenables local
aL=#aH if aL==0 then return end local aM=false local aN local aO=1 while aO<=aL
do local aP=aH[aO]local aQ=aP.limb if aQ and ak[aQ]then local aR=ak[aQ]aH[aO]=aH
[aL]aH[aL]=nil aL=aL-1 if type(aR)=='table'then local aS=aR._disabledConns if
not aS then aS={}aR._disabledConns=aS end local aT=aR._disabledConnSet if not aT
then aT=setmetatable({},{__mode='k'})aR._disabledConnSet=aT end local aU=aP.
conns for aV=1,#aU do local aW=aU[aV]if not aT[aW]then aT[aW]=true aS[#aS+1]=aW
end end end else aP.framesLeft=(aP.framesLeft or 1)-1 if aP.framesLeft<=0 and aE
>=aP.dueAt then aH[aO]=aH[aL]aH[aL]=nil aL=aL-1 if not aM then aM=true aN=
beginElevated()end local aR=aP.conns for aS=1,#aR do pcall(aR[aS].Enable,aR[aS])
end else aO=aO+1 end end end if aM then endElevated(aN)end end function aD:
_onHeartbeat(aE)local aH=os.clock()self:_drainPendingReenables(aH)if not self.
_running or self._destroyed then self:_syncHeartbeat()return end if self.
_dirtyFlushAt>0 and aH>=self._dirtyFlushAt then self:_flushDirtyFlags()end if
self._cosmeticCursor>0 then self:_stepCosmeticSlice()end if self._settings.
DYNAMIC_SCALE_ENABLED and self._cacheCount>0 then self:_stepDynamicScale(aE)end
if self._chamsActive and self._CHAMS and type(self._CHAMS.NeedsBudgetStep)==
'function'and self._CHAMS.NeedsBudgetStep()and aH>=self._nextChamsBudgetAt then
self._nextChamsBudgetAt=aH+0.15 self._CHAMS.StepBudget(self:_getLocalPosition(),
false)end if self._manager and type(self._manager.HasPendingTickWork)==
'function'and self._manager:HasPendingTickWork()and aH>=self._nextManagerStepAt
then self._nextManagerStepAt=aH+0.25 local aL=beginElevated()self._manager:Step(
aH)endElevated(aL)end self:_syncHeartbeat()end function aD:_initGameScript(aE)
local aH=game.GameId local aL=ag[aH]if not aL or self._gameScriptFetched or self
._fetchingGameScript then return end self._fetchingGameScript=true task.spawn(
function()local aM=beginElevated()local aN=ensureGameScriptFn(aH,aE)local aO=
false if type(aN)=='function'and not self._destroyed then aO=pcall(aN,self)end
endElevated(aM)self._fetchingGameScript=false if aO then self._gameScriptFetched
=true if self._destroyed then if type(self._customDestroy)=='function'then
pcall(self._customDestroy,self)end return end if self._running and self.
_customSetup and not self._runningCustomSetup then self._runningCustomSetup=true
local aP=beginElevated()pcall(self._customSetup,self)endElevated(aP)self.
_runningCustomSetup=false end elseif self._destroyed and type(self.
_customDestroy)=='function'then pcall(self._customDestroy,self)end end)end
function aD:_runGameScriptIfNeeded()local aE=game.GameId local aH=ag[aE]if not
aH then return end if self._customSetup then if self._runningCustomSetup or not
self._running or self._destroyed then return end local aL=self._runId task.
spawn(function()if not self._running or self._destroyed or self._runId~=aL or
self._runningCustomSetup then return end self._runningCustomSetup=true local aM=
beginElevated()pcall(self._customSetup,self)endElevated(aM)self.
_runningCustomSetup=false end)return end self:_initGameScript()end function aD:
_syncAllSizeWatchdogs(aE)local aH=self._cacheList for aL=1,self._cacheCount do
local aM=aH[aL]if aM then local aN=aM.Limb if aN and aN.Parent then
syncSizeWatchdog(aM,aN,aE)end end end end function aD:_stepDynamicScale(aE)if
not self._running or self._destroyed then return end local aH=self._cacheCount
if aH==0 then return end local aL=self._cacheList local aM=self._dynamicInterval
self._nextDynamicUpdate=self._nextDynamicUpdate+aE local aN=self._scaleCursor
local aO if aN==1 then if self._nextDynamicUpdate<aM then return end self.
_nextDynamicUpdate=aM>0 and(self._nextDynamicUpdate%aM)or 0 aO=self:
_getLocalPosition()if not aO then return end else aO=self:_getLocalPosition()if
not aO then self._scaleCursor=1 return end end local aP=math.min(aN+F-1,aH)local
aQ=false local aR local aS=0 local aT=aP for aU=aN,aP do local aV=aL[aU]local aW
=aV and aV.Limb if aW and aW.Parent and aV._maxDistSq then local aX=aV.
_scaleStep local aY=evalDynamicStep(aV,aW.Position,aO)if aY~=aX then local aZ,a_
=stepToSizeAndBound(aV,aY)if aZ then if not aQ then aQ=true aR=beginElevated()
end writeLimbSize(aV,aW,aZ,a_,aY)aS=aS+1 if aS>=G then aT=aU break end end end
end end if aQ then endElevated(aR)end self._scaleCursor=aT>=aH and 1 or(aT+1)end
function aD:_resolveTargetLabel(aE)local aH=self._trackedTargets[aE]if aH~=nil
then if aH~=false and typeof(aH)=='Instance'then return aH.Name end return aE.
Name end if self._manager and type(self._manager.GetPlayerFromCharacter)==
'function'then local aL=self._manager:GetPlayerFromCharacter(aE)if aL and
typeof(aL)=='Instance'then return aL.Name end end return aE.Name end local 
function syncTogglesInto(aE,aH,aL)local aM=type(aL)=='table'aE.Box=aM and(aH.
ESP_BOX and aL.Box)or false aE.Box3D=aM and(aH.ESP_BOX3D and aL.Box3D)or false
aE.Tracer=aM and(aH.ESP_TRACER and aL.Tracer)or false aE.Skeleton=aM and(aH.
ESP_SKELETON and aL.Skeleton)or false aE.Health=aM and(aH.ESP_HEALTH and aL.
Health)or false aE.Label=aM and(aH.ESP_LABEL and aL.Label)or false end function
aD:_buildESPConfig()local aE=self._settings local aH=self._espConfigCache if not
aH then aH={AutoUntrackMissing=false,LOD={},Flags={Near={},Medium={},Far={}}}
self._espConfigCache=aH end aH.Color=aE.ESP_COLOR aH.Box3DColor=aE.
ESP_BOX3D_COLOR aH.HealthColor=aE.ESP_HEALTH_COLOR aH.EmptyColor=aE.
ESP_EMPTY_COLOR aH.SkeletonColor=aE.ESP_SKELETON_COLOR aH.TextColor=aE.
ESP_TEXT_COLOR aH.TextSize=aE.ESP_TEXT_SIZE aH.ShowDistance=aE.ESP_DISTANCE aH.
UseOffscreenPoint=aE.ESP_OFFSCREEN_POINT aH.OffscreenMaxDistance=aE.
ESP_OFFSCREEN_MAX_DISTANCE aH.FilterLocalCharacter=aE.ESP_FILTER_LOCAL aH.
TextResolver=aE.ESP_TEXT_RESOLVER or self._defaultTextResolver aH.CanDraw=aE.
ESP_CAN_DRAW aH.HealthResolver=aE.ESP_HEALTH_RESOLVER aH.SkeletonResolver=aE.
ESP_SKELETON_RESOLVER aH.BBoxResolver=aE.ESP_BBOX_RESOLVER aH.RootResolver=aE.
ESP_ROOT_RESOLVER aH.LimbBoundsResolver=aE.ESP_LIMB_BOUNDS_RESOLVER aH.
TracerOrigin=aE.ESP_TRACER_ORIGIN local aL=aH.LOD aL.MaxDistance=aE.
ESP_MAX_DISTANCE aL.NearDistance=aE.ESP_NEAR_DISTANCE aL.MediumDistance=aE.
ESP_MEDIUM_DISTANCE aL.OcclusionEnabled=aE.ESP_OCCLUSION aL.OcclusionFrequency=
aE.ESP_OCCLUSION_FREQUENCY syncTogglesInto(aH.Flags.Near,aE,aE.ESP_NEAR_FLAGS)
syncTogglesInto(aH.Flags.Medium,aE,aE.ESP_MEDIUM_FLAGS)syncTogglesInto(aH.Flags.
Far,aE,aE.ESP_FAR_FLAGS)return aH end function aD:_buildChamsConfig()local aE=
self._settings return{FillColor=aE.CHAMS_FILL_COLOR,OutlineColor=aE.
CHAMS_OUTLINE_COLOR,FillTransparency=aE.CHAMS_FILL_TRANSPARENCY,
OutlineTransparency=aE.CHAMS_OUTLINE_TRANSPARENCY,DepthMode=aE.
CHAMS_ALWAYS_ON_TOP and Enum.HighlightDepthMode.AlwaysOnTop or Enum.
HighlightDepthMode.Occluded}end function aD:_buildManagerConfig()local aE=self.
_settings local aH={ON_CHARACTER_ADDED=function(aH,aL,aM,aN)self:_onTargetAdded(
aH,aL,aM,aN)end,ON_CHARACTER_REMOVING=function(aH,aL)self:_onTargetRemoved(aL)
end,ON_NPC_ADDED=function(aH,aL,aM)self:_onTargetAdded(nil,aH,aL,aM)end,
ON_NPC_REMOVING=function(aH)self:_onTargetRemoved(aH)end,ON_LIMB_READY=function(
aH,aL,aM)self:_applyLimbs(aH,aL,aM)end,ON_LIMB_LOST=function(aH,aL,aM)self:
_removeLimbs(aH,aL,aM)end,ON_TARGET_REVIVED=function(aH,aL,aM,aN)self:
_onTargetRevived(aH,aL,aM,aN)end}for aL,aM in ah do if aM.manager then aH[aM.
manager]=aE[aL]end end return aH end function aD:_syncDirectoriesFromManager()
local aE=self._manager:GetDirectories()if type(aE)=='table'then self._settings.
NPC_DIRECTORIES=table.clone(aE)end end function aD.new(aE)local aH=
beginElevated()local aL=(g._createEpoch or 0)+1 g._createEpoch=aL
terminateExisting()local aM=mergeSettings(aE)local aN=prefetchRemoteModules()if
aH==nil then aH=beginElevated()end if g._createEpoch~=aL then endElevated(aH)
return false end local aO=ensureBundledModule('MANAGER')if g._createEpoch~=aL or
not aO or not aO.Manager then endElevated(aH)return false end terminateExisting(
)local aP={}g.playerCache=aP g.targetLimbName=aM.TARGET_LIMB local aQ local aR=
setmetatable({_settings=aM,_limbSizeVec=resolveSizeVector(aM.LIMB_SIZE),
_dynamicInterval=resolveUpdateInterval(aM.DYNAMIC_SCALE_UPDATE_RATE),
_playerCache=aP,_trackedTargets={},_targetAnchors={},_targetHumanoids={},
_cacheCount=0,_cacheList={},_cacheIndex={},_manager=nil,_managerModule=aO,_conns
=aO.ConnectionManager.new(),_ESP=nil,_espConfigCache=nil,_CHAMS=nil,_chamsActive
=false,_cachedChamsConfig=nil,_originProviderFn=nil,_running=false,_destroyed=
false,_runId=0,_dirtyCosmetic=false,_dirtyESP=false,_dirtyCHAMS=false,
_suppressOnLimbLost=false,_dirtyFlushAt=0,_cosmeticCursor=0,_nextChamsBudgetAt=0
,_nextManagerStepAt=0,_pendingReenables={},_hbActive=false,_wakeHeartbeatFn=nil,
_gameScriptFetched=false,_fetchingGameScript=false,_runningCustomSetup=false,
_customSetup=nil,_customCleanup=nil,_customDestroy=nil,_customHitboxMode=false,
_customHitboxSync=nil,_nextDynamicUpdate=0,_scaleCursor=1,_espRetryConns={},
_customLocalChar=nil,_sampleChar=nil,_fallbackRefBindable=nil,
ReferenceCharacterChanged=nil,_localChar=nil,_localHRP=nil,_chamsSourceKey=
nextChamsSourceKey(),_defaultTextResolver=nil,_terminateFn=nil},aD)aR.
_defaultTextResolver=function(aS)return aR:_resolveTargetLabel(aS)end aR.
_originProviderFn=function()return aR:_getLocalPosition()end aR._wakeHeartbeatFn
=function()aR:_syncHeartbeat()end local aS=aO.Manager.new(aR:
_buildManagerConfig())aR._manager=aS if type(aS.SetExternalPoller)=='function'
then aS:SetExternalPoller(true,aR._wakeHeartbeatFn)end local aT=function()aR:
Destroy()end aR._terminateFn=aT g.terminate=aT if type(aS.
OnReferenceCharacterChanged)=='function'then aR.ReferenceCharacterChanged=aS.
ReferenceCharacterChanged aR._conns:Connect(aS.ReferenceCharacterChanged,
function()aR:_updateLocalCharacter()end,'MgrRef')else aQ=Instance.new(
'BindableEvent')aR._fallbackRefBindable=aQ aR.ReferenceCharacterChanged=aQ.Event
end aR:_updateLocalCharacter()aR:_initGameScript(aN)if aR._settings.ESP or aR.
_settings.CHAMS then task.spawn(function()task.wait()if aR._destroyed or g.
_createEpoch~=aL then return end local aU=beginElevated()if aR._settings.ESP
then aR:_syncESP(aN)end if not aR._destroyed and g._createEpoch==aL and aR.
_settings.CHAMS then task.wait()if not aR._destroyed and g._createEpoch==aL then
aR:_syncChams(aN)end end endElevated(aU)end)end endElevated(aH)return aR end
function aD:IsRunning()return self._running and not self._destroyed end function
aD:SetLocalCharacter(aE)if self._destroyed then return end if aE~=nil and(
typeof(aE)~='Instance'or not aE.Parent)then aE=nil end self._customLocalChar=aE
if self._manager and type(self._manager.SetLocalCharacter)=='function'then local
aH=beginElevated()self._manager:SetLocalCharacter(aE)endElevated(aH)end self:
_updateLocalCharacter()if self._fallbackRefBindable and aE then self.
_fallbackRefBindable:Fire(aE)end end function aD:GetLocalCharacter()if self.
_destroyed then return nil end local aE=self._localChar if aE and aE.Parent then
return aE end self:_updateLocalCharacter()return self._localChar end function aD
:SetSampleCharacter(aE)if self._destroyed then return end if aE~=nil and(typeof(
aE)~='Instance'or not aE.Parent)then aE=nil end self._sampleChar=aE if self.
_manager and type(self._manager.SetSampleCharacter)=='function'then local aH=
beginElevated()self._manager:SetSampleCharacter(aE)endElevated(aH)elseif self.
_fallbackRefBindable and not self._localChar and aE then self.
_fallbackRefBindable:Fire(aE)end end function aD:GetReferenceCharacter()if self.
_destroyed then return nil end if self._manager and type(self._manager.
GetReferenceCharacter)=='function'then local aE=self._manager:
GetReferenceCharacter()if aE and aE.Parent then return aE end end local aE=self:
GetLocalCharacter()if aE and aE.Parent then return aE end if self._sampleChar
and self._sampleChar.Parent then return self._sampleChar end for aH in self.
_trackedTargets do if aH and aH.Parent then return aH end end return nil end
function aD:OnReferenceCharacterChanged(aE)if self._destroyed or type(aE)~=
'function'then return nil end if self._manager and type(self._manager.
OnReferenceCharacterChanged)=='function'then return self._manager:
OnReferenceCharacterChanged(aE)end if self._fallbackRefBindable then return self
._fallbackRefBindable.Event:Connect(aE)end return nil end function aD:Start()if
self._destroyed or self._running then return end local aE=beginElevated()self.
_running=true self._runId=self._runId+1 self._dirtyCosmetic=false self:
_updateLocalCharacter()if self._dirtyESP then self._dirtyESP=false self:
_syncESP()end if self._dirtyCHAMS then self._dirtyCHAMS=false self:_syncChams()
end if not self._running or self._destroyed then endElevated(aE)return end self.
_manager:Start()if self._ESP and self._settings.ESP then self._ESP:Start()end
self._nextDynamicUpdate=self._dynamicInterval if self._settings.CHAMS and self.
_CHAMS and type(self._CHAMS.SetOriginProvider)=='function'then self._CHAMS.
SetOriginProvider(self._originProviderFn)end if self._settings.CHAMS and self.
_CHAMS and type(self._CHAMS.SetExternalTicker)=='function'then self._CHAMS.
SetExternalTicker(true,self._wakeHeartbeatFn)end self:_runGameScriptIfNeeded()if
self._dirtyCosmetic or self._dirtyESP or self._dirtyCHAMS then self:
_scheduleDirtyWork()else self:_syncHeartbeat()end endElevated(aE)end function aD
:Stop()if self._destroyed or not self._running then return end self._running=
false self._runId=self._runId+1 local aE=beginElevated()if type(self.
_customCleanup)=='function'then pcall(self._customCleanup,self)end self.
_dirtyFlushAt=0 self._cosmeticCursor=0 self._scaleCursor=1 self:_stopAuxQueues()
self._suppressOnLimbLost=true self._manager:Stop()self._suppressOnLimbLost=false
if self._ESP then self._ESP:Stop()end self:_teardownAllTargets()if self._CHAMS
then if type(self._CHAMS.SetExternalTicker)=='function'then self._CHAMS.
SetExternalTicker(false)end if type(self._CHAMS.SetOriginProvider)=='function'
then self._CHAMS.SetOriginProvider(nil)end end self:_syncHeartbeat()endElevated(
aE)end function aD:Toggle(aE)if self._destroyed then return end if type(aE)==
'boolean'then if aE then self:Start()else self:Stop()end else if self._running
then self:Stop()else self:Start()end end end function aD:SetDynamicScale(aE,aH)
if self._destroyed then return end local aL=beginElevated()aE=not not aE local
aM=self._settings local aN=aM.DYNAMIC_SCALE_ENABLED aM.DYNAMIC_SCALE_ENABLED=aE
if aH~=nil then aM.DYNAMIC_SCALE_RANGE_MULT=tonumber(aH)or aM.
DYNAMIC_SCALE_RANGE_MULT end self._scaleCursor=1 self._nextDynamicUpdate=self.
_dynamicInterval if aE then local aO=aM.DYNAMIC_SCALE_RANGE_MULT or 1 local aP=
self._cacheList for aQ=1,self._cacheCount do recalcEntryDistFields(aP[aQ],aO)end
else local aO=self._cacheList for aP=1,self._cacheCount do local aQ=aO[aP]local
aR=aQ.Limb local aS=aQ.BaseTargetSize if aR and aR.Parent and aS then
writeLimbSize(aQ,aR,aS,'max',H)end aQ._maxDistSq=nil aQ._minDistSq=nil aQ.
_rangeInvSq=nil aQ._scaleStep=nil end end if aE~=aN then self:
_syncAllSizeWatchdogs(aE)end self:_syncHeartbeat()endElevated(aL)end function aD
:_syncCustomHitboxState()if not self._customHitboxMode then return end if type(
self._customHitboxSync)=='function'then pcall(self._customHitboxSync,self)end if
self._ESP and type(self._ESP._resetBoundsCache)=='function'then self._ESP:
_resetBoundsCache()end end function aD:Set(aE,aH)if self._destroyed then return
end local aL=ah[aE]if not aL then return end local aM=self._settings if aE==
'DYNAMIC_SCALE_ENABLED'then local aN=not not aH if aM.DYNAMIC_SCALE_ENABLED==aN
then return end self:SetDynamicScale(aN)return end if aE=='LIMB_SIZE'then local
aN=resolveSizeVector(aH)aM[aE]=aH if aN==self._limbSizeVec then return end self.
_limbSizeVec=aN if self._customHitboxMode then local aO=beginElevated()self:
_syncCustomHitboxState()endElevated(aO)return end self._dirtyCosmetic=true self:
_scheduleDirtyWork()return end if W[aE]and type(aH)=='number'then aH=math.clamp(
aH,0,1)end if aL.merge then if type(aH)~='table'then return end if type(aM[aE])
~='table'then aM[aE]={}end local aN=false for aO,aP in aH do if aM[aE][aO]~=aP
then aM[aE][aO]=aP aN=true end end if not aN then return end elseif type(aH)==
'table'then if tablesShallowEqual(aM[aE],aH)then return end aM[aE]=u(aH)else if
aM[aE]==aH then return end aM[aE]=aH end local aN=aL.kind if aN=='manager'then
local aO=beginElevated()if aE=='TARGET_LIMB'then g.targetLimbName=aH if self.
_running and self._cacheCount>0 then self:_restoreAllCachedLimbs()end self:
_syncCustomHitboxState()end self._manager:Set(aL.manager,aM[aE])if aE==
'PLAYER_ENABLED'then self:_syncCustomHitboxState()end if(aE=='PLAYER_ENABLED'or
aE=='NPC_ENABLED')and not aM[aE]then local aP=(aE=='PLAYER_ENABLED')local aQ for
aR,aS in self._trackedTargets do local aT=(aS~=false)if aT==aP then if not aQ
then aQ={}end aQ[#aQ+1]=aR end end if aQ then for aR=1,#aQ do self:
_onTargetRemoved(aQ[aR])end end end endElevated(aO)return elseif aN=='dynamic'
then if aE=='DYNAMIC_SCALE_RANGE_MULT'then local aO=tonumber(aH)or 1 aM[aE]=aO
if aM.DYNAMIC_SCALE_ENABLED then local aP=self._cacheList for aQ=1,self.
_cacheCount do recalcEntryDistFields(aP[aQ],aO)end self._nextDynamicUpdate=self.
_dynamicInterval end elseif aE=='DYNAMIC_SCALE_UPDATE_RATE'then self.
_dynamicInterval=resolveUpdateInterval(aH)end return elseif aN=='esp'then local
aO=X[aE]if aO and self._ESP and aM.ESP then self._ESP:Set(aO,aM[aE])return end
self._dirtyESP=true elseif aN=='chams'then self._dirtyCHAMS=true else self.
_dirtyCosmetic=true end self:_scheduleDirtyWork()end function aD:Get(aE)local aH
=self._settings[aE]return type(aH)=='table'and u(aH)or aH end function aD:
_callManager(aE,...)if self._destroyed or not self._manager then return nil end
local aH=self._manager[aE]if type(aH)~='function'then return nil end local aL=
beginElevated()local aM=aH(self._manager,...)endElevated(aL)return aM end
function aD:AddDirectory(aE)self:_callManager('AddDirectory',aE)if not self.
_destroyed then local aH=beginElevated()self:_syncDirectoriesFromManager()
endElevated(aH)end end function aD:RemoveDirectory(aE)self:_callManager(
'RemoveDirectory',aE)if not self._destroyed then local aH=beginElevated()self:
_syncDirectoriesFromManager()endElevated(aH)end end function aD:GetDirectories()
local aE=self:_callManager('GetDirectories')return type(aE)=='table'and table.
clone(aE)or{}end function aD:RegisterPlayerCharacter(aE,aH)self:_callManager(
'RegisterPlayerCharacter',aE,aH)end function aD:UnregisterPlayerCharacter(aE,aH)
self:_callManager('UnregisterPlayerCharacter',aE,aH)end function aD:
SetTargetDead(aE,aH)self:_callManager('SetTargetDead',aE,aH)end function aD:
ReevaluateNPC(aE)self:_callManager('ReevaluateNPC',aE)end function aD:
ReevaluatePlayerFilters()self:_callManager('ReevaluatePlayerFilters')end
function aD:NewConnectionManager()local aE=self._managerModule return aE and aE.
ConnectionManager.new()or nil end function aD:NormalizeDirectoryPath(aE)local aH
=self._managerModule return aH and aH.NormalizeDirectoryPath(aE)or tostring(aE
or'')end function aD:IsLiveInstance(aE)local aH=self._managerModule if aH and aH
.IsLiveInstance then return aH.IsLiveInstance(aE)end return typeof(aE)==
'Instance'and aE.Parent~=nil and aE:IsDescendantOf(game)end function aD:Destroy(
)if self._destroyed then return end self:Stop()self._destroyed=true local aE=
beginElevated()if type(self._customDestroy)=='function'then pcall(self.
_customDestroy,self)end if self._conns then self._conns:Destroy()end self.
_hbActive=false if#self._pendingReenables>0 then local aH=table.clone(self.
_pendingReenables)table.clear(self._pendingReenables)if task.delay then task.
delay(P,flushReenableBatches,aH)else flushReenableBatches(aH)end end if self.
_fallbackRefBindable then self._fallbackRefBindable:Destroy()self.
_fallbackRefBindable=nil end self.ReferenceCharacterChanged=nil self:
_detachAllChams(true)self._cachedChamsConfig=nil self._CHAMS=nil if self._ESP
then self._ESP:Destroy()self._ESP=nil end if self._manager then if type(self.
_manager.SetExternalPoller)=='function'then self._manager:SetExternalPoller(
false)end if type(self._manager.Destroy)=='function'then self._manager:Destroy()
end self._manager=nil end if g.playerCache==self._playerCache then g.playerCache
=nil g.targetLimbName=nil end if g.terminate==self._terminateFn then g.terminate
=nil end endElevated(aE)end if g._lpWaitConn and g._lpWaitConn.Connected then g.
_lpWaitConn:Disconnect()end g._lpWaitConn=nil if not f then local aE aE=c:
GetPropertyChangedSignal('LocalPlayer'):Connect(function()f=c.LocalPlayer if f
and aE then aE:Disconnect()if g._lpWaitConn==aE then g._lpWaitConn=nil end aE=
nil end end)g._lpWaitConn=aE end return setmetatable(aD,{__call=function(aE,aH)
return aD.new(aH)end})