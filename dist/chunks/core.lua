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
hookmetamethod)=='function'local q=type(getrawmetatable)=='function'local r=
type(setreadonly)=='function'local s=(p or q)and h.HideStackFn or function(s)
return s end local t=h.CloneDeep local u=h.IsEmptyList local v=h.DisconnectList
local w=h.ResolveCharacterRoot g.util=h if m and not g._origGetPropSig then g.
_origGetPropSig=l end local x=type(getthreadidentity)=='function'and
getthreadidentity or nil local y=type(setthreadidentity)=='function'and
setthreadidentity or nil local z=x~=nil and y~=nil local A=false local B local C
=false local function probeIdentity()A=true if not z then return end local D,E=
pcall(x)if D and type(E)=='number'then B=E>=6 and E or 8 if E<B and pcall(y,B)
then pcall(y,E)C=true end else B=8 end end local function beginElevated()if not
z then return nil end if not A then probeIdentity()end if C then local D=x()if
type(D)=='number'and D<B then y(B)return D end return nil end local D,E=pcall(x)
if D and type(E)=='number'and E<B then if pcall(y,B)then return E end end return
nil end local function endElevated(D)if D~=nil then if C then y(D)else pcall(y,D
)end end end local D=16 local E=16 local F=4 local G=10 local H=1/G local I=0.65
local J=0.03 local K=-127 local L=5 local M=0.1 local N=0.05 local O=0.15 local
P=3 local Q={'Mass','AssemblyMass','CenterOfMass','AssemblyCenterOfMass'}local R
=3 local S={'HumanoidRootPart','Root','UpperTorso','Torso','Head'}local T={Size=
{writable=true,staticWatch=false,valType='Vector3'},Transparency={writable=true,
staticWatch=true,valType='number'},CanTouch={writable=true,staticWatch=true,
valType='boolean'},CastShadow={writable=true,staticWatch=true,valType='boolean'}
,Massless={writable=true,staticWatch=true,valType='boolean'},RootPriority={
writable=true,staticWatch=true,valType='int8'},Mass={writable=false,staticWatch=
false},AssemblyMass={writable=false,staticWatch=false},CenterOfMass={writable=
false,staticWatch=false},AssemblyCenterOfMass={writable=false,staticWatch=false}
}local U={size='Size',transparency='Transparency',canTouch='CanTouch',castShadow
='CastShadow',massless='Massless',rootPriority='RootPriority',mass='Mass',
assemblyMass='AssemblyMass',centerOfMass='CenterOfMass',assemblyCenterOfMass=
'AssemblyCenterOfMass'}local V={LIMB_TRANSPARENCY=true,CHAMS_FILL_TRANSPARENCY=
true,CHAMS_OUTLINE_TRANSPARENCY=true}local W={ESP_COLOR='Color',ESP_BOX3D_COLOR=
'Box3DColor',ESP_HEALTH_COLOR='HealthColor',ESP_EMPTY_COLOR='EmptyColor',
ESP_SKELETON_COLOR='SkeletonColor',ESP_TEXT_COLOR='TextColor',ESP_TEXT_SIZE=
'TextSize',ESP_DISTANCE='ShowDistance',ESP_OFFSCREEN_POINT='UseOffscreenPoint',
ESP_OFFSCREEN_MAX_DISTANCE='OffscreenMaxDistance',ESP_FILTER_LOCAL=
'FilterLocalCharacter',ESP_TRACER_ORIGIN='TracerOrigin',ESP_CAN_DRAW='CanDraw',
ESP_HEALTH_RESOLVER='HealthResolver',ESP_SKELETON_RESOLVER='SkeletonResolver',
ESP_BBOX_RESOLVER='BBoxResolver',ESP_ROOT_RESOLVER='RootResolver',
ESP_LIMB_BOUNDS_RESOLVER='LimbBoundsResolver'}local X={}local Y={}local Z=g.
_spoofReadKeys local _=g._spoofWriteKeys local aa=g._spoofFirstByte table.clear(
Z)table.clear(_)table.clear(aa)g._readNegCount=0 g._writeNegCount=0 for ab,ac in
T do local ad='Original'..ab Z[ab]=ad if ac.writable then X[#X+1]=ab _[ab]=ad
end if ac.staticWatch then Y[ab]='Target'..ab end end for ab,ac in U do Z[ab]=Z[
ac]if _[ac]then _[ab]=_[ac]end end if g._hooksV2DynamicCOM then Z.
AssemblyCenterOfMass=R Z.assemblyCenterOfMass=R end for ab in Z do local ac=
string.byte(ab,1)if ac then aa[ac]=true end end local ab={'CFrame','Position',
'Parent','Name','ClassName','AssemblyLinearVelocity','AssemblyAngularVelocity',
'Velocity','RotVelocity','CanCollide','Anchored','Color','BrickColor','Material'
,'Orientation','Rotation','Changed','GetPropertyChangedSignal','IsA',
'FindFirstChild','IsDescendantOf','GetAttribute'}for ac=1,#ab do local ad=ab[ac]
if Z[ad]==nil then Z[ad]=false end if _[ad]==nil then _[ad]=false end end local 
function normalizeSpoofKey(ac)if type(ac)=='string'and aa[string.byte(ac,1)]then
local ad=string.find(ac,'\0',1,true)if ad then return ad>1 and string.sub(ac,1,
ad-1)or ac end end return ac end local ac={Vector3=function(ac)if typeof(ac)~=
'Vector3'then return false,nil end return true,Vector3.new(math.max(0.001,ac.X),
math.max(0.001,ac.Y),math.max(0.001,ac.Z))end,boolean=function(ac)if type(ac)~=
'boolean'then return false,nil end return true,ac end,number=function(ac)if
type(ac)~='number'or ac~=ac then return false,nil end return true,ac end,int8=
function(ac)if type(ac)~='number'or ac~=ac or ac<-127 or ac>127 then return
false,nil end return true,ac>=0 and math.floor(ac)or math.ceil(ac)end}local ad={
}for ae,af in T do if af.writable then ad[ae]={orig='Original'..ae,canon=ae,
validate=ac[af.valType]}end end for ae,af in U do if ad[af]then ad[ae]=ad[af]end
end local ae={MANAGER=function()return require('manager')end,ESP=function()
return require('esp')end,CHAMS=function()return require('chams')end}local af={[
1054526971]=
[[https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/projects/limb-extender/games/brm5.lua]]
,[113491250]=
[[https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/projects/limb-extender/games/pf.lua]]
}local ag={TARGET_LIMB={default='Head',kind='manager',manager='TARGET_LIMB'},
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
tablesShallowEqual(ah,ai)if ah==ai then return true end if u(ah)and u(ai)then
return true end if type(ah)~='table'or type(ai)~='table'then return false end if
#ah~=#ai then return false end for aj,ak in ah do if ai[aj]~=ak then return
false end end for aj in ai do if ah[aj]==nil then return false end end return
true end local function mergeSettings(ah)local ai={}for aj,ak in ag do local al=
ak.default if al~=nil then ai[aj]=type(al)=='table'and t(al)or al end end if
type(ah)~='table'then return ai end for aj,ak in ah do local al=ag[aj]if al then
if al.merge then if type(ak)=='table'and type(ai[aj])=='table'then for am,an in
ak do ai[aj][am]=an end end elseif V[aj]and type(ak)=='number'then ai[aj]=math.
clamp(ak,0,1)else ai[aj]=type(ak)=='table'and t(ak)or ak end end end return ai
end local function resolveSizeVector(ah)if typeof(ah)=='Vector3'then return
Vector3.new(math.max(N,ah.X),math.max(N,ah.Y),math.max(N,ah.Z))end local ai=math
.max(N,tonumber(ah)or 15)return Vector3.new(ai,ai,ai)end local function 
resolveUpdateInterval(ah)local ai=tonumber(ah)return(ai and ai>0)and(1/ai)or
0.125 end local ah={}local ai=g._gameScriptFns local function runSingleFlight(aj
,ak)local al=ah[aj]if al then local am=coroutine.running()if am then al[#al+1]=
am coroutine.yield()end return end ah[aj]={}pcall(ak)local am=ah[aj]ah[aj]=nil
if am then for an=1,#am do task.spawn(am[an])end end end local function 
ensureBundledModule(aj)if g[aj]then return g[aj]end local ak=ae[aj]if not ak
then return nil end local al,am=pcall(ak)if al and am then g[aj]=am return am
end return nil end local function ensureGameScriptFn(aj,ak)if ai[aj]then return
ai[aj]end if ak and ak[aj]then return nil end local al=af[aj]if not al then
return nil end runSingleFlight('game:'..tostring(aj),function()if not ai[aj]then
local am=i.FetchFn(al)if am then ai[aj]=am end end end)return ai[aj]end local 
function prefetchRemoteModules()local aj={}local ak=game.GameId if af[ak]and not
ai[ak]then if not ensureGameScriptFn(ak)then aj[ak]=true end end return aj end
local function nextChamsSourceKey()g.chamsIdCounter=g.chamsIdCounter+1 return
'LimbExtender_'..g.chamsIdCounter end local aj=g.limbBlocked local ak=g.
ownWatchCallbacks local function getRealPropSig(al,am,an)local ao=al.
_realPropSigs if not ao then ao={}al._realPropSigs=ao end local ap=ao[an]if not
ap and m then local aq=g._origGetPropSig or l ap=aq(am,an)if ap then ao[an]=ap
end end return ap end local function suppressSignalConnections(al,am,an)if not
al then return end local ao=getconnections(al)for ap=1,#ao do local aq=ao[ap]if
aq.ForeignState~=true and aq.LuaConnection~=false then local ar=aq.Function if
not(ar and ak[ar])then if aq.Enabled then pcall(aq.Disable,aq)if aq.Enabled then
pcall(aq.Disconnect,aq)elseif an and not an[aq]then an[aq]=true am[#am+1]=aq end
end end end end end local function beginSuppressedWrite(al,am,an)if not(o and al
and am)then return end local ao=al._disabledConns if not ao then ao={}al.
_disabledConns=ao end local ap=al._disabledConnSet if not ap then ap=
setmetatable({},{__mode='k'})al._disabledConnSet=ap end if not al.
_realChangedSig then al._internalWrite=true al._realChangedSig=am.Changed al.
_internalWrite=false end suppressSignalConnections(al._realChangedSig,ao,ap)if
not an then for aq=1,#X do suppressSignalConnections(getRealPropSig(al,am,X[aq])
,ao,ap)end for aq=1,#Q do suppressSignalConnections(getRealPropSig(al,am,Q[aq]),
ao,ap)end elseif _[an]then local aq=U[an]or an suppressSignalConnections(
getRealPropSig(al,am,aq),ao,ap)if aq=='Size'then for ar=1,#Q do
suppressSignalConnections(getRealPropSig(al,am,Q[ar]),ao,ap)end end end end
local function capturePhysicsSnapshot(al,am)local an=am.AssemblyCenterOfMass al.
OriginalMass=am.Mass al.OriginalAssemblyMass=am.AssemblyMass al.
OriginalCenterOfMass=am.CenterOfMass or Vector3.new()al.
OriginalAssemblyCenterOfMass=an al.OriginalCOMOffset=am.CFrame:
PointToObjectSpace(an)end local function rawWriteProp(al,am,an)local ao=g.
_origNewIndex if ao then ao(al,am,an)else al[am]=an end end local function 
setLimbPropSuppressed(al,am,an,ao)beginSuppressedWrite(al,am,an)al.
_internalWrite=true rawWriteProp(am,an,ao)al._internalWrite=false end local 
function runSuppressedMultiWrite(al,am,an)beginSuppressedWrite(al,am,nil)al.
_internalWrite=true an(al,am)al._internalWrite=false end local function 
rawRestoreBody(al,am)local an=g._origNewIndex if an then if al.OriginalSize~=nil
then an(am,'Size',al.OriginalSize)end if al.OriginalTransparency~=nil then an(am
,'Transparency',al.OriginalTransparency)end if al.OriginalCanTouch~=nil then an(
am,'CanTouch',al.OriginalCanTouch)end if al.OriginalCastShadow~=nil then an(am,
'CastShadow',al.OriginalCastShadow)end if al.TargetMassless~=nil and al.
OriginalMassless~=nil then an(am,'Massless',al.OriginalMassless)end if al.
TargetRootPriority~=nil and al.OriginalRootPriority~=nil then an(am,
'RootPriority',al.OriginalRootPriority)end return end if al.OriginalSize~=nil
then am.Size=al.OriginalSize end if al.OriginalTransparency~=nil then am.
Transparency=al.OriginalTransparency end if al.OriginalCanTouch~=nil then am.
CanTouch=al.OriginalCanTouch end if al.OriginalCastShadow~=nil then am.
CastShadow=al.OriginalCastShadow end if al.TargetMassless~=nil and al.
OriginalMassless~=nil then am.Massless=al.OriginalMassless end if al.
TargetRootPriority~=nil and al.OriginalRootPriority~=nil then am.RootPriority=al
.OriginalRootPriority end end local function restoreEntryRawProps(al,am)
runSuppressedMultiWrite(al,am,rawRestoreBody)end local function 
adoptPendingReenables(al,am,an)if not(al and am and an)then return end local ao=
#al if ao==0 then return end local ap=an._disabledConns local aq=an.
_disabledConnSet local ar=1 while ar<=ao do local as=al[ar]if as.limb==am then
al[ar]=al[ao]al[ao]=nil ao=ao-1 if not ap then ap={}an._disabledConns=ap end if
not aq then aq=setmetatable({},{__mode='k'})an._disabledConnSet=aq end local at=
as.conns for au=1,#at do local av=at[au]if not aq[av]then aq[av]=true ap[#ap+1]=
av end end else ar=ar+1 end end end local function reenableDisabledConns(al,am)
if am and aj[am]then return end local an=beginElevated()for ao=1,#al do pcall(al
[ao].Enable,al[ao])end endElevated(an)end local function flushReenableBatches(al
)if not al or#al==0 then return end local am=beginElevated()for an=1,#al do
local ao=al[an]if not(ao.limb and aj[ao.limb])then local ap=ao.conns for aq=1,#
ap do pcall(ap[aq].Enable,ap[aq])end end end endElevated(am)end local function 
detachEntrySignals(al,am,an,ao)local ap=ao or al.Limb al._realChangedSig=nil al.
_realPropSigs=nil al._connEmptyAt=nil al._disabledConnSet=nil local aq=al.
_disabledConns al._disabledConns=nil if aq and#aq>0 and am then if an then an[#
an+1]={limb=ap,conns=aq,dueAt=os.clock()+O,framesLeft=P}return true elseif task.
delay then task.delay(O,reenableDisabledConns,aq,ap)else task.defer(function()
task.defer(reenableDisabledConns,aq,ap)end)end end return false end g._readSpoof
=s(function(al,am,an,ao)if al._internalWrite then return false,nil end local ap=
an~=nil and an or am if type(ap)=='string'then local aq=Z[ap]if type(aq)==
'string'then return true,al[aq]elseif aq==nil then local ar=normalizeSpoofKey(ap
)if ar~=ap then aq=Z[ar]if type(aq)=='string'then return true,al[aq]end end end
ap=aq end if ap==R then local aq=al.Limb local ar=al.OriginalCOMOffset if aq and
ar then if ao then if ao(aq,'Parent')~=nil then local as=ao(aq,'CFrame')if as
then return true,as:PointToWorldSpace(ar)end end elseif aq.Parent~=nil then al.
_internalWrite=true local as=aq.CFrame al._internalWrite=false if as then return
true,as:PointToWorldSpace(ar)end end end return true,al.
OriginalAssemblyCenterOfMass end return false,nil end)local function 
fireSignalConnections(al,am,...)if not(o and al)then return end local an,ao=
pcall(getconnections,al)if not an or type(ao)~='table'then return end for ap=1,#
ao do local aq=ao[ap]if aq.ForeignState~=true and aq.LuaConnection~=false then
local ar=aq.Function if not(ar and ak[ar])then if aq.Enabled then if type(aq.
Fire)=='function'then pcall(aq.Fire,aq,...)elseif type(ar)=='function'then task.
spawn(ar,...)end elseif am and am[aq]and type(ar)=='function'then task.spawn(ar,
...)end end end end end local al=s(function(al,am,an)am._connEmptyAt=nil local
ao=am._disabledConnSet fireSignalConnections(getRealPropSig(am,al,an),ao)
fireSignalConnections(am._realChangedSig,ao,an)end)g._writeSpoof=s(function(am,
an,ao,ap,aq)if an._internalWrite then return false end local ar=ad[ao]if not ar
then if aq then return false end ao=normalizeSpoofKey(ao)ar=ad[ao]if not ar then
return false end end local as,at=ar.validate(ap)if not as then return false end
ap=at local au=ar.canon aq=aq or ar.orig if(au=='RootPriority'and an.
TargetRootPriority==nil)or(au=='Massless'and an.TargetMassless==nil)then an[aq]=
ap return false end local av=an[aq]if av==ap then return true end if au=='Size'
and type(an.OriginalMass)=='number'and typeof(av)=='Vector3'then local aw=av.X*
av.Y*av.Z local ax=ap.X*ap.Y*ap.Z if aw>0 and ax>0 then local ay=an.OriginalMass
local az=ay*(ax/aw)an.OriginalMass=az if type(an.OriginalAssemblyMass)=='number'
then an.OriginalAssemblyMass=an.OriginalAssemblyMass+(az-ay)end end end an[aq]=
ap local aw=beginElevated()al(am,an,au)endElevated(aw)return true end)local am=0
local function sweepDeadLimbBlocked()local an=os.clock()if(an-am)<10 then return
end am=an for ao in aj do if ao.Parent==nil then aj[ao]=nil end end end local an
=checkcaller local ao=type local ap=string.byte local aq=string.find local ar=
string.sub local as=aa local at=256 local au=0.995 local av=1e-3 local aw=g.
_raycastOverrides local ax={Position='Position',position='Position',Distance=
'Distance',distance='Distance',Normal='Normal',normal='Normal'}local ay=s(
function(ay,az,aA)local aB=az(ay,'Instance')if not aB then return false end
local aC=aj[aB]if not aC then return false end local aD=aC.OriginalSize if not
aD then return false end local aE=aA(aB,'CFrame')if not aE then return false end
local aF=az(ay,'Position')if not aF then return false end local aG=aE:
PointToObjectSpace(aF)local aH=aD.X*0.5 local aI=aD.Y*0.5 local aJ=aD.Z*0.5
local aK,aL,aM=aG.X,aG.Y,aG.Z if math.abs(aK)<=(aH+av)and math.abs(aL)<=(aI+av)
and math.abs(aM)<=(aJ+av)then return false end local aN=aH*au local aO=aI*au
local aP=aJ*au local aQ=math.clamp(aK,-aN,aN)local aR=math.clamp(aL,-aO,aO)local
aS=math.clamp(aM,-aP,aP)local aT=aE:PointToWorldSpace(Vector3.new(aQ,aR,aS))
local aU=az(ay,'Normal')local aV=az(ay,'Distance')local aW=aH>0 and(math.abs(aK)
/aH)or 0 local aX=aI>0 and(math.abs(aL)/aI)or 0 local aY=aJ>0 and(math.abs(aM)/
aJ)or 0 local aZ if aW>=aX and aW>=aY then aZ=Vector3.new(aK>=0 and 1 or-1,0,0)
elseif aX>=aW and aX>=aY then aZ=Vector3.new(0,aL>=0 and 1 or-1,0)else aZ=
Vector3.new(0,0,aM>=0 and 1 or-1)end local a_=aE:VectorToWorldSpace(aZ)if a_.
Magnitude>1e-4 then a_=a_.Unit else a_=aU end local a0=aV if type(aV)=='number'
and aU then local a1=-(aT-aF):Dot(aU)if a1>0 then a0=aV+a1 end end return{
Position=aT,Normal=a_,Distance=a0}end)local az=s(function(az,aA,aB,aC)if aB==R
then local aD=g._readSpoof if aD then return aD(az,aA,aB,aC)end return false,nil
end if ao(aA)~='string'or az._internalWrite or an()then return false,nil end if
as[ap(aA,1)]then local aD=aq(aA,'\0',1,true)if aD then if aD>1 then local aE=Z[
ar(aA,1,aD-1)]if aE then if aE~=R then return true,az[aE]end local aF=g.
_readSpoof if aF then return aF(az,aA,aE,aC)end end end return false,nil end end
if g._readNegCount<at then Z[aA]=false g._readNegCount+=1 end return false,nil
end)local aA=s(function(aA,aB,aC,aD,aE)if aB._internalWrite or an()then return
false end if aE then local aF=g._writeSpoof return aF~=nil and aF(aA,aB,aC,aD,aE
)end if ao(aC)~='string'then return false end if as[ap(aC,1)]then local aF=aq(aC
,'\0',1,true)if aF then if aF>1 then local aG=ar(aC,1,aF-1)local aH=_[aG]if aH
then local aI=g._writeSpoof return aI~=nil and aI(aA,aB,aG,aD,aH)end end return
false end end if g._writeNegCount<at then _[aC]=false g._writeNegCount+=1 end
return false end)local aB=
'--!native\r\n--!optimize 2\r\nreturn function(activeLimbBlocked, activeSpoofRead, activeSpoofWrite, checkcallerFn, indexSlow, newIndexSlow, specialComTag, activeRaycastOverrides, activeRaycastKeys, resolveRaycastFn)\r\n\tlocal originalIndex, originalNewIndex, originalRaycastIndex\r\n\tlocal function setOriginals(oi, oni)\r\n\t\toriginalIndex, originalNewIndex = oi, oni\r\n\tend\r\n\tlocal function setRaycastOriginal(orci)\r\n\t\toriginalRaycastIndex = orci\r\n\tend\r\n\r\n\tlocal function rawIndexHook(...)\r\n\t\tlocal self = ...\r\n\t\tlocal data = activeLimbBlocked[self]\r\n\t\tif data then\r\n\t\t\tlocal _, key = ...\r\n\t\t\tlocal tag = activeSpoofRead[key]\r\n\t\t\tif tag ~= false then\r\n\t\t\t\tif tag then\r\n\t\t\t\t\tif not data._internalWrite and not checkcallerFn() then\r\n\t\t\t\t\t\tif tag ~= specialComTag then\r\n\t\t\t\t\t\t\treturn data[tag]\r\n\t\t\t\t\t\tend\r\n\t\t\t\t\t\tlocal hit, val = indexSlow(data, key, tag, originalIndex)\r\n\t\t\t\t\t\tif hit then\r\n\t\t\t\t\t\t\treturn val\r\n\t\t\t\t\t\tend\r\n\t\t\t\t\tend\r\n\t\t\t\telse\r\n\t\t\t\t\tlocal hit, val = indexSlow(data, key, nil, originalIndex)\r\n\t\t\t\t\tif hit then\r\n\t\t\t\t\t\treturn val\r\n\t\t\t\t\tend\r\n\t\t\t\tend\r\n\t\t\tend\r\n\t\tend\r\n\t\treturn originalIndex(...)\r\n\tend\r\n\r\n\tlocal function rawNewIndexHook(...)\r\n\t\tlocal self = ...\r\n\t\tlocal data = activeLimbBlocked[self]\r\n\t\tif data then\r\n\t\t\tlocal _, key, value = ...\r\n\t\t\tlocal orig = activeSpoofWrite[key]\r\n\t\t\tif orig ~= false then\r\n\t\t\t\tif newIndexSlow(self, data, key, value, orig) then\r\n\t\t\t\t\treturn\r\n\t\t\t\tend\r\n\t\t\tend\r\n\t\tend\r\n\t\treturn originalNewIndex(...)\r\n\tend\r\n\r\n\tlocal function rawRaycastIndexHook(...)\r\n\t\tlocal self, key = ...\r\n\t\tlocal field = activeRaycastKeys[key]\r\n\t\tif field and not checkcallerFn() then\r\n\t\t\tlocal ov = activeRaycastOverrides[self]\r\n\t\t\tif ov == nil then\r\n\t\t\t\tov = resolveRaycastFn(self, originalRaycastIndex, originalIndex)\r\n\t\t\t\tactiveRaycastOverrides[self] = ov\r\n\t\t\tend\r\n\t\t\tif ov ~= false then\r\n\t\t\t\treturn ov[field]\r\n\t\t\tend\r\n\t\tend\r\n\t\treturn originalRaycastIndex(...)\r\n\tend\r\n\r\n\treturn rawIndexHook, rawNewIndexHook, rawRaycastIndexHook, setOriginals, setRaycastOriginal\r\nend'
local function fallbackHookFactory(aC,aD,aE,aF,aG,aH,aI,aJ,aK,aL)local aM,aN,aO
local function setOriginals(aP,aQ)aM,aN=aP,aQ end local function 
setRaycastOriginal(aP)aO=aP end local function rawIndexHook(...)local aP=...
local aQ=aC[aP]if aQ then local aR,aS=...local aT=aD[aS]if aT~=false then if aT
then if not aQ._internalWrite and not aF()then if aT~=aI then return aQ[aT]end
local aU,aV=aG(aQ,aS,aT,aM)if aU then return aV end end else local aU,aV=aG(aQ,
aS,nil,aM)if aU then return aV end end end end return aM(...)end local function 
rawNewIndexHook(...)local aP=...local aQ=aC[aP]if aQ then local aR,aS,aT=...
local aU=aE[aS]if aU~=false then if aH(aP,aQ,aS,aT,aU)then return end end end
return aN(...)end local function rawRaycastIndexHook(...)local aP,aQ=...local aR
=aK[aQ]if aR and not aF()then local aS=aJ[aP]if aS==nil then aS=aL(aP,aO,aM)aJ[
aP]=aS end if aS~=false then return aS[aR]end end return aO(...)end return
rawIndexHook,rawNewIndexHook,rawRaycastIndexHook,setOriginals,setRaycastOriginal
end local function getOrCreateHookClosures()if g._idxClosure and g.
_newIdxClosure and g._rcIdxClosure and g._setHookOriginals and g.
_setRaycastOriginal then return g._idxClosure,g._newIdxClosure,g._rcIdxClosure,g
._setHookOriginals,g._setRaycastOriginal end local aC if j then local aD,aE=
pcall(loadstring,aB)if aD and type(aE)=='function'then local aF,aG=pcall(aE)if
aF and type(aG)=='function'then aC=aG end end end if not aC then aC=
fallbackHookFactory end local aD,aE,aF,aG,aH=aC(aj,Z,_,an,az,aA,R,aw,ax,ay)g.
_idxClosure=s(aD)g._newIdxClosure=s(aE)g._rcIdxClosure=s(aF)g._setHookOriginals=
aG g._setRaycastOriginal=aH return g._idxClosure,g._newIdxClosure,g.
_rcIdxClosure,g._setHookOriginals,g._setRaycastOriginal end local function 
sampleRaycastResult(aC)if aC and aC.Parent then local aD,aE=pcall(function()
return aC.Position end)local aF,aG=pcall(function()return aC.Size end)if aD and
aF and typeof(aE)=='Vector3'and typeof(aG)=='Vector3'then local aH=RaycastParams
.new()aH.FilterType=Enum.RaycastFilterType.Include aH.FilterDescendantsInstances
={aC}aH.IgnoreWater=true local aI=math.max(aG.X,aG.Y,aG.Z)+4 local aJ,aK=pcall(e
.Raycast,e,aE+Vector3.new(0,aI,0),Vector3.new(0,-aI*2,0),aH)if aJ and aK then
return aK end end end local aD=e.CurrentCamera if aD then local aE,aF=pcall(e.
Raycast,e,aD.CFrame.Position,Vector3.new(0,-2E3,0))if aE and aF then return aF
end end local aE,aF=pcall(e.Raycast,e,Vector3.new(0,500,0),Vector3.new(0,-2E3,0)
)if aE and aF then return aF end return nil end local function 
ensureRaycastHookArmed(aC)if g._raycastHooksArmed then return true end if not n
or not g._hooksArmed then return false end local aD=sampleRaycastResult(aC)if
not aD then return false end local aE,aF,aG,aH,aI=getOrCreateHookClosures()local
aJ local aK=false local aL if p then local aM,aN=pcall(hookmetamethod,aD,
'__index',aG)if aM and aN then aJ=aN aK=true aL='hookmetamethod'end end if not
aK and q and r then local aM,aN=pcall(getrawmetatable,aD)if aM and type(aN)==
'table'and aN.__index then local aO=pcall(setreadonly,aN,false)if aO then aJ=aN.
__index aN.__index=aG pcall(setreadonly,aN,true)aK=true aL='rawmt'end end end if
aK and aJ then aI(aJ)g._origRaycastIndex=aJ g._raycastHookBackend=aL g.
_raycastSample=aD g._raycastHooksArmed=true return true end return false end
local function ensureHooksArmed(aC)if g._hooksArmed then if not g.
_raycastHooksArmed then ensureRaycastHookArmed(aC)end return true end if not n
then return false end local aD,aG,aH,aI=getOrCreateHookClosures()local aJ,aK
local aL=false local aM=false local aN if p then local aO,aP=pcall(
hookmetamethod,game,'__index',aD)if aO and aP then aJ=aP aL=true local aQ,aR=
pcall(hookmetamethod,game,'__newindex',aG)if aQ and aR then aK=aR aM=true aN=
'hookmetamethod'else pcall(hookmetamethod,game,'__index',aP)aJ=nil aL=false end
end end if not(aL and aM)and q and r then local aO=getrawmetatable(game)
setreadonly(aO,false)aJ=aO.__index aK=aO.__newindex aO.__index=aD aO.__newindex=
aG setreadonly(aO,true)aL=true aM=true aN='rawmt'end if aL and aM then aI(aJ,aK)
g._origIndex=aJ g._origNewIndex=aK g._hookBackend=aN g._hooksArmed=true g.
_hooksV2Installed=true g._hooksV2DynamicCOM=true Z.AssemblyCenterOfMass=R Z.
assemblyCenterOfMass=R ensureRaycastHookArmed(aC)return true end return false
end local function disarmRaycastHook()if not g._raycastHooksArmed then return
end local aC=g._origRaycastIndex local aD=g._raycastHookBackend local aG=g.
_raycastSample local aH=false if aC and aG then if aD=='hookmetamethod'and p
then local aI=pcall(hookmetamethod,aG,'__index',aC)aH=aI elseif aD=='rawmt'and q
and r then local aI,aJ=pcall(getrawmetatable,aG)if aI and type(aJ)=='table'then
pcall(setreadonly,aJ,false)aJ.__index=aC pcall(setreadonly,aJ,true)aH=true end
end end table.clear(aw)if aH then g._raycastHooksArmed=false g._origRaycastIndex
=nil g._raycastHookBackend=nil g._raycastSample=nil end end local function 
disarmHooks()disarmRaycastHook()if not g._hooksArmed then return end local aC=g.
_origIndex local aD=g._origNewIndex local aG=g._hookBackend if not(aC and aD)
then return end local aH=false if aG=='hookmetamethod'and p then local aI=pcall(
hookmetamethod,game,'__index',aC)local aJ=pcall(hookmetamethod,game,'__newindex'
,aD)aH=aI and aJ elseif aG=='rawmt'and q and r then local aI=getrawmetatable(
game)setreadonly(aI,false)aI.__index=aC aI.__newindex=aD setreadonly(aI,true)aH=
true end if aH then g._hooksArmed=false g._hooksV2Installed=false g._origIndex=
nil g._origNewIndex=nil end end g._disarmHooks=disarmHooks local function 
recalcEntryDistFields(aC,aD)local aG=aC.LimbRadius if not aG then return end aC.
_maxDistSq=(aG*aD+L)^2 aC._minDistSq=(aG*M)^2 local aH=aC._maxDistSq-aC.
_minDistSq aC._rangeInvSq=(aH>0)and(1/aH)or 0 aC._scaleStep=nil end local 
function applyEntryTargets(aC,aD,aG,aH)aC.BaseTargetSize=aD aC.TargetSize=aD aC.
TargetTransparency=aH.LIMB_TRANSPARENCY aC.TargetCanTouch=aH.LIMB_CAN_TOUCH==
true aC.TargetCastShadow=false if aG then aC.TargetMassless=nil aC.
TargetRootPriority=nil else aC.TargetMassless=true aC.TargetRootPriority=K end
aC.LimbRadius=math.max(aD.X,aD.Y,aD.Z)*0.5 recalcEntryDistFields(aC,aH.
DYNAMIC_SCALE_RANGE_MULT or 1)end local function evalDynamicStep(aC,aD,aG)local
aH=aC.BaseTargetSize local aI=aC.OriginalSize local aJ=aC._maxDistSq if not aH
or not aI or not aJ or not aG then return G end local aK=aD-aG local aL=vector.
dot(aK,aK)if aL>=aJ then return G end local aM=aC._minDistSq local aN=aC.
_rangeInvSq if not aN or aN<=0 then return G end if aL<=aM then return 0 end
local aO=math.sqrt(math.clamp((aL-aM)*aN,0,1))local aP=aO*G local aQ=aC.
_scaleStep if aQ~=nil and aQ>0 and aQ<G then if math.abs(aP-aQ)<I then return aQ
end end local aR=(aP+0.5)//1 if aR<1 then aR=1 elseif aR>=G then aR=G-1 end
return aR end local function stepToSizeAndBound(aC,aD)if aD>=G then return aC.
BaseTargetSize,'max'elseif aD<=0 then return aC.OriginalSize,'min'end return aC.
OriginalSize:Lerp(aC.BaseTargetSize,aD*H),nil end local function writeLimbSize(
aC,aD,aG,aH,aI)setLimbPropSuppressed(aC,aD,'Size',aG)aC.TargetSize=aG aC.
_appliedSize=aG aC._scaleBound=aH aC._scaleStep=aI end local function 
syncSizeWatchdog(aC,aD,aG)aC._watchSize=not aG end local function 
disconnectEntryWatchdogs(aC)if aC._watchConn then aC._watchConn:Disconnect()aC.
_watchConn=nil end end local function setupLimbWatchdog(aC,aD,aG)if not aC or
not aD then return end disconnectEntryWatchdogs(aC)aC._watchSize=not aG.
DYNAMIC_SCALE_ENABLED local aH=aC._realChangedSig if not aH then aC.
_internalWrite=true aH=aD.Changed aC._internalWrite=false aC._realChangedSig=aH
end local aI=function(aI)if aC._internalWrite or not aD.Parent then return end
local aJ=Y[aI]if not aJ then if aI=='Size'and aC._watchSize then aJ='TargetSize'
else return end end local aK=aC[aJ]if aK~=nil and aD[aI]~=aK then local aL=
beginElevated()setLimbPropSuppressed(aC,aD,aI,aK)endElevated(aL)if aI=='Size'
then aC._appliedSize=aK end end end ak[aI]=true aC._watchConn=aH:Connect(aI)end
local aC={}aC.__index=aC function aC:_saveEntryData(aD,aG)local aH=self.
_playerCache local aI=aH[aD]if aI then if aI.Limb==aG then return aI end local
aJ=aI.Limb if aJ then disconnectEntryWatchdogs(aI)local aK=aJ.Parent~=nil if aK
then restoreEntryRawProps(aI,aJ)end aj[aJ]=nil if detachEntrySignals(aI,aK,self.
_pendingReenables,aJ)then self:_syncHeartbeat()end end aI._appliedSize=nil aI.
_scaleBound=nil aI._scaleStep=nil else aI={Character=false,Limb=false,
OriginalSize=false,OriginalTransparency=false,OriginalCanTouch=false,
OriginalCastShadow=false,OriginalMassless=false,OriginalRootPriority=false,
OriginalMass=false,OriginalAssemblyMass=false,OriginalCenterOfMass=false,
OriginalAssemblyCenterOfMass=false,OriginalCOMOffset=false,BaseTargetSize=false,
TargetSize=false,TargetTransparency=false,TargetCanTouch=false,TargetCastShadow=
false,TargetMassless=nil,TargetRootPriority=nil,LimbRadius=false,_internalWrite=
false,_appliedSize=nil,_scaleBound=nil,_scaleStep=nil,_maxDistSq=nil,_minDistSq=
nil,_rangeInvSq=nil,_watchSize=false,_watchConn=nil,_realChangedSig=false,
_realPropSigs=nil,_disabledConns=nil,_disabledConnSet=nil,_connEmptyAt=nil}aH[aD
]=aI local aJ=self._cacheCount+1 self._cacheCount=aJ self._cacheList[aJ]=aI self
._cacheIndex[aD]=aJ end aI._internalWrite=true aI.Character=aD aI.Limb=aG aI.
OriginalSize=aG.Size aI.OriginalTransparency=aG.Transparency aI.OriginalCanTouch
=aG.CanTouch aI.OriginalCastShadow=aG.CastShadow aI.OriginalMassless=aG.Massless
aI.OriginalRootPriority=aG.RootPriority aI._realChangedSig=aG.Changed local aJ=
ensureHooksArmed(aG)if aJ then capturePhysicsSnapshot(aI,aG)end aI.
_internalWrite=false adoptPendingReenables(self._pendingReenables,aG,aI)aj[aG]=
aI g._active=true sweepDeadLimbBlocked()return aI end function aC:
_syncESPLocalCharacter(aD)if self._ESP and type(self._ESP.SetLocalCharacter)==
'function'then self._ESP:SetLocalCharacter(aD)end end function aC:
_updateLocalCharacter()local aD if self._manager and type(self._manager.
GetLocalCharacter)=='function'then aD=self._manager:GetLocalCharacter()end if
not aD then local aG=self._customLocalChar if aG and aG.Parent then aD=aG else
self._customLocalChar=nil aD=f and f.Character or nil end end self._localChar=aD
if self._manager and type(self._manager.GetLocalAnchor)=='function'then self.
_localHRP=self._manager:GetLocalAnchor()else self._localHRP=w(aD)end self:
_syncESPLocalCharacter(aD)if aD and(self._playerCache[aD]or self._trackedTargets
[aD]~=nil)then local aG=beginElevated()self:_onTargetRemoved(aD)endElevated(aG)
end end function aC:_getLocalPosition()local aD=self._localHRP if aD and aD.
Parent then return aD.Position end if self._manager and type(self._manager.
GetLocalAnchor)=='function'then aD=self._manager:GetLocalAnchor()self._localHRP=
aD if aD and aD.Parent then return aD.Position end end local aG=self._localChar
if aG and aG.Parent then aD=w(aG)self._localHRP=aD if aD and aD.Parent then
return aD.Position end elseif self._customLocalChar then self._customLocalChar=
nil self._localChar=nil end local aH=e.CurrentCamera return aH and aH.CFrame.
Position or nil end local function rawApplyTargetsBody(aD,aG)local aH=g.
_origNewIndex if aH then if aG.Size~=aD.TargetSize then aH(aG,'Size',aD.
TargetSize)end if aG.Transparency~=aD.TargetTransparency then aH(aG,
'Transparency',aD.TargetTransparency)end if aG.CanTouch~=aD.TargetCanTouch then
aH(aG,'CanTouch',aD.TargetCanTouch)end if aG.CastShadow~=aD.TargetCastShadow
then aH(aG,'CastShadow',aD.TargetCastShadow)end if aD.TargetMassless~=nil and aG
.Massless~=aD.TargetMassless then aH(aG,'Massless',aD.TargetMassless)end if aD.
TargetRootPriority~=nil and aG.RootPriority~=aD.TargetRootPriority then aH(aG,
'RootPriority',aD.TargetRootPriority)end return end if aG.Size~=aD.TargetSize
then aG.Size=aD.TargetSize end if aG.Transparency~=aD.TargetTransparency then aG
.Transparency=aD.TargetTransparency end if aG.CanTouch~=aD.TargetCanTouch then
aG.CanTouch=aD.TargetCanTouch end if aG.CastShadow~=aD.TargetCastShadow then aG.
CastShadow=aD.TargetCastShadow end if aD.TargetMassless~=nil and aG.Massless~=aD
.TargetMassless then aG.Massless=aD.TargetMassless end if aD.TargetRootPriority
~=nil and aG.RootPriority~=aD.TargetRootPriority then aG.RootPriority=aD.
TargetRootPriority end end function aC:_syncLimbProperties(aD,aG,aH,aI)local aJ=
self._settings local aK=self._limbSizeVec local aL=aG.Name=='HumanoidRootPart'
applyEntryTargets(aD,aK,aL,aJ)local aM,aN,aO if aJ.DYNAMIC_SCALE_ENABLED then
local aP=aI or self:_getLocalPosition()if aP then aO=evalDynamicStep(aD,aG.
Position,aP)else aO=G end aM,aN=stepToSizeAndBound(aD,aO)else aO=G aM,aN=aK,
'max'end aD.TargetSize=aM aD._appliedSize=aM aD._scaleBound=aN aD._scaleStep=aO
runSuppressedMultiWrite(aD,aG,rawApplyTargetsBody)if aH or not aD._watchConn
then setupLimbWatchdog(aD,aG,aJ)end end function aC:_cancelESPRetry(aD)local aG=
self._espRetryConns[aD]if aG then self._espRetryConns[aD]=nil if aG.Connected
then aG:Disconnect()end end end function aC:_enqueueESPRetry(aD)if not aD or
self._espRetryConns[aD]then return end if not self._running or self._destroyed
or not self._settings.ESP or not self._ESP then return end if aD.Parent~=nil
then local aG=self._targetAnchors[aD]local aH=self._targetHumanoids[aD]if self.
_ESP:Track(aD,aG,aH)then return end end local aG=self._runId self._espRetryConns
[aD]=aD.AncestryChanged:Connect(function()if self._destroyed or not self.
_running or self._runId~=aG or self._trackedTargets[aD]==nil or not self.
_settings.ESP or not self._ESP then self:_cancelESPRetry(aD)return end if aD.
Parent~=nil then local aH=beginElevated()local aI=self._targetAnchors[aD]local
aJ=self._targetHumanoids[aD]if(not aI or not aI.Parent)and self._manager and
type(self._manager.GetTargetContext)=='function'then local aK,aL=self._manager:
GetTargetContext(aD)aI=aK or aI aJ=aL or aJ self._targetAnchors[aD]=aI self.
_targetHumanoids[aD]=aJ end if self._ESP:Track(aD,aI,aJ)then self:
_cancelESPRetry(aD)end endElevated(aH)end end)end function aC:_attachVisuals(aD,
aG,aH)if aG==nil and aH==nil and self._manager and type(self._manager.
GetTargetContext)=='function'then aG,aH=self._manager:GetTargetContext(aD)end if
aG then self._targetAnchors[aD]=aG end if aH then self._targetHumanoids[aD]=aH
end if self._settings.ESP and self._ESP then if not self._ESP:Track(aD,aG or
self._targetAnchors[aD],aH or self._targetHumanoids[aD])then self:
_enqueueESPRetry(aD)end end if self._settings.CHAMS and self._CHAMS then local
aI=self._cachedChamsConfig if not aI then aI=self:_buildChamsConfig()self.
_cachedChamsConfig=aI end self._chamsActive=true self._CHAMS.AddHighlight(aD,
self._chamsSourceKey,aI,0,true,aG or self._targetAnchors[aD])end end function aC
:_detachVisuals(aD)self:_cancelESPRetry(aD)if self._ESP then self._ESP:Untrack(
aD)end if self._CHAMS and self._chamsActive then self._CHAMS.RemoveHighlight(aD,
self._chamsSourceKey)end end function aC:_isLocalChar(aD)return aD==self.
_localChar or aD==self._customLocalChar or(f and f.Character==aD)end function aC
:_markTargetActive(aD,aG,aH,aI)if aH then self._targetAnchors[aG]=aH end if aI
then self._targetHumanoids[aG]=aI end if self._trackedTargets[aG]==nil then self
._trackedTargets[aG]=aD or false self:_attachVisuals(aG,aH,aI)elseif aD then
self._trackedTargets[aG]=aD end end function aC:_canTrackCategory(aD)if not self
._running or self._destroyed then return false end if aD~=nil then return self.
_settings.PLAYER_ENABLED==true end return self._settings.NPC_ENABLED==true end
function aC:_onTargetAdded(aD,aG,aH,aI)if not aG or not self:_canTrackCategory(
aD)or self:_isLocalChar(aG)then return end local aJ=beginElevated()self:
_markTargetActive(aD,aG,aH,aI)endElevated(aJ)end function aC:_onTargetRemoved(aD
)if not aD then return end local aG=beginElevated()self._trackedTargets[aD]=nil
self._targetAnchors[aD]=nil self._targetHumanoids[aD]=nil self:_restoreLimb(aD)
self:_detachVisuals(aD)endElevated(aG)end function aC:_onTargetRevived(aD,aG,aH,
aI)if not aG or not self:_canTrackCategory(aD)or self:_isLocalChar(aG)then
return end local aJ=beginElevated()self:_markTargetActive(aD,aG,aH,aI)
endElevated(aJ)end function aC:_applyLimb(aD,aG)local aH=self:_saveEntryData(aD,
aG)if not aH then return end self:_syncLimbProperties(aH,aG,true)self:
_syncHeartbeat()end function aC:_restoreLimb(aD,aG)local aH=self._playerCache
local aI=aH[aD]if not aI then return end disconnectEntryWatchdogs(aI)local aJ=aG
or aI.Limb local aK=aJ~=nil and aJ.Parent~=nil if aK then restoreEntryRawProps(
aI,aJ)end if aJ then aj[aJ]=nil end if aI.Limb and aI.Limb~=aJ then if aI.Limb.
Parent~=nil then restoreEntryRawProps(aI,aI.Limb)end aj[aI.Limb]=nil end local
aL=detachEntrySignals(aI,aK,self._pendingReenables,aJ)aH[aD]=nil local aM=self.
_cacheIndex[aD]local aN=self._cacheCount if aM then self._cacheIndex[aD]=nil
local aO=self._cacheList if aM~=aN then local aP=aO[aN]aO[aM]=aP self.
_cacheIndex[aP.Character]=aM if self._cosmeticCursor>0 and aM<self.
_cosmeticCursor and aN>=self._cosmeticCursor then self._cosmeticCursor=aM end
end aO[aN]=nil if self._scaleCursor>aN-1 then self._scaleCursor=1 end if self.
_cosmeticCursor>aN-1 then self._cosmeticCursor=0 end end if aN>0 then aN=aN-1
self._cacheCount=aN end if aN<=0 then g._active=false self._cosmeticCursor=0
disarmHooks()end if aL or aN<=0 then self:_syncHeartbeat()end
sweepDeadLimbBlocked()table.clear(aI)end function aC:_applyLimbs(aD,aG,aH)if not
aG or not aH or not self:_canTrackCategory(aD)or self:_isLocalChar(aG)then
return end local aI=beginElevated()self:_markTargetActive(aD,aG)if self.
_customHitboxMode then if type(self._customHitboxSync)=='function'then pcall(
self._customHitboxSync,self)end else self:_applyLimb(aG,aH)end endElevated(aI)
end function aC:_removeLimbs(aD,aG,aH)if self._suppressOnLimbLost or not aG then
return end local aI=beginElevated()self:_restoreLimb(aG,aH)if self.
_trackedTargets[aG]==nil or not aG.Parent then self._trackedTargets[aG]=nil self
._targetAnchors[aG]=nil self._targetHumanoids[aG]=nil self:_detachVisuals(aG)end
endElevated(aI)end function aC:_needsHeartbeat()if self._destroyed then return
false end if#self._pendingReenables>0 then return true end if not self._running
then return false end if self._dirtyESP or self._dirtyCHAMS or self.
_dirtyCosmetic or self._cosmeticCursor>0 then return true end if self._settings.
DYNAMIC_SCALE_ENABLED and self._cacheCount>0 then return true end if self.
_chamsActive and self._CHAMS and type(self._CHAMS.NeedsBudgetStep)=='function'
and self._CHAMS.NeedsBudgetStep()then return true end if self._manager and type(
self._manager.HasPendingTickWork)=='function'and self._manager:
HasPendingTickWork()then return true end return false end function aC:
_syncHeartbeat()if self._destroyed then return end local aD=self:
_needsHeartbeat()if aD and not self._hbActive then self._hbActive=true self.
_conns:Connect(d.Heartbeat,function(aG)self:_onHeartbeat(aG)end,'MainHeartbeat')
elseif not aD and self._hbActive then self._hbActive=false self._conns:
Disconnect('MainHeartbeat')self._scaleCursor=1 end end function aC:
_stopAuxQueues()for aD,aG in self._espRetryConns do if aG and aG.Connected then
aG:Disconnect()end end table.clear(self._espRetryConns)end function aC:_syncESP(
aD)local aG=self._settings if aG.ESP then local aH=ensureBundledModule('ESP')if
self._destroyed then return end if not aG.ESP then if self._ESP then self._ESP:
Destroy()self._ESP=nil end return end if aH then if not self._ESP then self._ESP
=aH.new(self:_buildESPConfig())self:_syncESPLocalCharacter(self._localChar)if
self._running then self._ESP:Start()for aI in self._trackedTargets do if not
self._ESP:Track(aI,self._targetAnchors[aI],self._targetHumanoids[aI])then self:
_enqueueESPRetry(aI)end end end else self._ESP:SetOptions(self:_buildESPConfig()
)end else aG.ESP=false end elseif self._ESP then self:_stopAuxQueues()self._ESP:
Destroy()self._ESP=nil end end function aC:_detachAllChams(aD)local aG=self.
_CHAMS if not aG then self._chamsActive=false return end if aD and type(aG.
SetExternalTicker)=='function'then aG.SetExternalTicker(false)end if aD and
type(aG.SetOriginProvider)=='function'then aG.SetOriginProvider(nil)end if self.
_chamsActive then if type(aG.RemoveSource)=='function'then aG.RemoveSource(self.
_chamsSourceKey)else for aH in self._trackedTargets do aG.RemoveHighlight(aH,
self._chamsSourceKey)end end end self._chamsActive=false end function aC:
_syncChams(aD)local aG=self._settings self._cachedChamsConfig=nil if aG.CHAMS
then local aH=ensureBundledModule('CHAMS')if self._destroyed then return end if
aG.CHAMS then if aH then self._CHAMS=aH if type(aH.SetOriginProvider)==
'function'then aH.SetOriginProvider(self._originProviderFn)end if type(aH.
SetExternalTicker)=='function'then aH.SetExternalTicker(true,self.
_wakeHeartbeatFn)end local aI=self:_buildChamsConfig()self._cachedChamsConfig=aI
if self._running and next(self._trackedTargets)~=nil then self._chamsActive=true
for aJ in self._trackedTargets do if not aH.UpdateHighlight(aJ,self.
_chamsSourceKey,aI)then aH.AddHighlight(aJ,self._chamsSourceKey,aI,0,true,self.
_targetAnchors[aJ])end end if type(aH.StepBudget)=='function'then aH.StepBudget(
self:_getLocalPosition(),true)end self:_syncHeartbeat()end return else aG.CHAMS=
false end end end self:_detachAllChams(true)self:_syncHeartbeat()end function aC
:_restoreAllCachedLimbs()local aD=self._cacheList for aG=self._cacheCount,1,-1
do local aH=aD[aG]if aH and aH.Character then self:_restoreLimb(aH.Character,aH.
Limb)end end table.clear(self._playerCache)table.clear(aD)table.clear(self.
_cacheIndex)self._cacheCount=0 table.clear(aj)g._active=false disarmHooks()end
function aC:_teardownAllTargets()self:_restoreAllCachedLimbs()self:
_stopAuxQueues()if self._ESP then if type(self._ESP.ClearCharacters)=='function'
then self._ESP:ClearCharacters()else for aD in self._trackedTargets do self._ESP
:Untrack(aD)end end end self:_detachAllChams(false)table.clear(self.
_trackedTargets)table.clear(self._targetAnchors)table.clear(self.
_targetHumanoids)end function aC:_scheduleDirtyWork()if not self._running or
self._destroyed then return end if self._dirtyFlushAt==0 then self._dirtyFlushAt
=os.clock()+J end self:_syncHeartbeat()end function aC:_flushDirtyFlags()self.
_dirtyFlushAt=0 if self._dirtyESP then self._dirtyESP=false if self._settings.
ESP and not g.ESP then task.spawn(function()if not self._running or self.
_destroyed then return end local aD=beginElevated()pcall(self._syncESP,self)
endElevated(aD)self:_syncHeartbeat()end)else local aD=beginElevated()pcall(self.
_syncESP,self)endElevated(aD)end end if self._dirtyCHAMS then self._dirtyCHAMS=
false if self._settings.CHAMS and not g.CHAMS then task.spawn(function()if not
self._running or self._destroyed then return end local aD=beginElevated()pcall(
self._syncChams,self)endElevated(aD)self:_syncHeartbeat()end)else local aD=
beginElevated()pcall(self._syncChams,self)endElevated(aD)end end if self.
_dirtyCosmetic then self._dirtyCosmetic=false if self._cacheCount>0 then self.
_cosmeticCursor=1 else self._cosmeticCursor=0 end end end function aC:
_stepCosmeticSlice()local aD=self._cacheCount local aG=self._cosmeticCursor if
aG<=0 or aD==0 or aG>aD then self._cosmeticCursor=0 return end local aH=self.
_cacheList local aI=self._settings.DYNAMIC_SCALE_ENABLED local aJ=aI and self:
_getLocalPosition()or nil local aK=math.min(aG+D-1,aD)local aL=beginElevated()
for aM=aG,aK do local aN=aH[aM]if aN then local aO=aN.Limb if aO and aO.Parent
then self:_syncLimbProperties(aN,aO,false,aJ)end end end endElevated(aL)if aK>=
self._cacheCount then self._cosmeticCursor=0 else self._cosmeticCursor=aK+1 end
end function aC:_drainPendingReenables(aD)local aG=self._pendingReenables local
aH=#aG if aH==0 then return end local aI=false local aJ local aK=1 while aK<=aH
do local aL=aG[aK]local aM=aL.limb if aM and aj[aM]then local aN=aj[aM]aG[aK]=aG
[aH]aG[aH]=nil aH=aH-1 if type(aN)=='table'then local aO=aN._disabledConns if
not aO then aO={}aN._disabledConns=aO end local aP=aN._disabledConnSet if not aP
then aP=setmetatable({},{__mode='k'})aN._disabledConnSet=aP end local aQ=aL.
conns for aR=1,#aQ do local aS=aQ[aR]if not aP[aS]then aP[aS]=true aO[#aO+1]=aS
end end end else aL.framesLeft=(aL.framesLeft or 1)-1 if aL.framesLeft<=0 and aD
>=aL.dueAt then aG[aK]=aG[aH]aG[aH]=nil aH=aH-1 if not aI then aI=true aJ=
beginElevated()end local aN=aL.conns for aO=1,#aN do pcall(aN[aO].Enable,aN[aO])
end else aK=aK+1 end end end if aI then endElevated(aJ)end end function aC:
_onHeartbeat(aD)local aG=os.clock()self:_drainPendingReenables(aG)if not self.
_running or self._destroyed then self:_syncHeartbeat()return end if self.
_dirtyFlushAt>0 and aG>=self._dirtyFlushAt then self:_flushDirtyFlags()end if
self._cosmeticCursor>0 then self:_stepCosmeticSlice()end if self._settings.
DYNAMIC_SCALE_ENABLED and self._cacheCount>0 then self:_stepDynamicScale(aD)end
if self._chamsActive and self._CHAMS and type(self._CHAMS.NeedsBudgetStep)==
'function'and self._CHAMS.NeedsBudgetStep()and aG>=self._nextChamsBudgetAt then
self._nextChamsBudgetAt=aG+0.15 self._CHAMS.StepBudget(self:_getLocalPosition(),
false)end if self._manager and type(self._manager.HasPendingTickWork)==
'function'and self._manager:HasPendingTickWork()and aG>=self._nextManagerStepAt
then self._nextManagerStepAt=aG+0.25 local aH=beginElevated()self._manager:Step(
aG)endElevated(aH)end self:_syncHeartbeat()end function aC:_initGameScript(aD)
local aG=game.GameId local aH=af[aG]if not aH or self._gameScriptFetched or self
._fetchingGameScript then return end self._fetchingGameScript=true task.spawn(
function()local aI=beginElevated()local aJ=ensureGameScriptFn(aG,aD)local aK=
false if type(aJ)=='function'and not self._destroyed then aK=pcall(aJ,self)end
endElevated(aI)self._fetchingGameScript=false if aK then self._gameScriptFetched
=true if self._destroyed then if type(self._customDestroy)=='function'then
pcall(self._customDestroy,self)end return end if self._running and self.
_customSetup and not self._runningCustomSetup then self._runningCustomSetup=true
local aL=beginElevated()pcall(self._customSetup,self)endElevated(aL)self.
_runningCustomSetup=false end elseif self._destroyed and type(self.
_customDestroy)=='function'then pcall(self._customDestroy,self)end end)end
function aC:_runGameScriptIfNeeded()local aD=game.GameId local aG=af[aD]if not
aG then return end if self._customSetup then if self._runningCustomSetup or not
self._running or self._destroyed then return end local aH=self._runId task.
spawn(function()if not self._running or self._destroyed or self._runId~=aH or
self._runningCustomSetup then return end self._runningCustomSetup=true local aI=
beginElevated()pcall(self._customSetup,self)endElevated(aI)self.
_runningCustomSetup=false end)return end self:_initGameScript()end function aC:
_syncAllSizeWatchdogs(aD)local aG=self._cacheList for aH=1,self._cacheCount do
local aI=aG[aH]if aI then local aJ=aI.Limb if aJ and aJ.Parent then
syncSizeWatchdog(aI,aJ,aD)end end end end function aC:_stepDynamicScale(aD)if
not self._running or self._destroyed then return end local aG=self._cacheCount
if aG==0 then return end local aH=self._cacheList local aI=self._dynamicInterval
self._nextDynamicUpdate=self._nextDynamicUpdate+aD local aJ=self._scaleCursor
local aK if aJ==1 then if self._nextDynamicUpdate<aI then return end self.
_nextDynamicUpdate=aI>0 and(self._nextDynamicUpdate%aI)or 0 aK=self:
_getLocalPosition()if not aK then return end else aK=self:_getLocalPosition()if
not aK then self._scaleCursor=1 return end end local aL=math.min(aJ+E-1,aG)local
aM=false local aN local aO=0 local aP=aL for aQ=aJ,aL do local aR=aH[aQ]local aS
=aR and aR.Limb if aS and aS.Parent and aR._maxDistSq then local aT=aR.
_scaleStep local aU=evalDynamicStep(aR,aS.Position,aK)if aU~=aT then local aV,aW
=stepToSizeAndBound(aR,aU)if aV then if not aM then aM=true aN=beginElevated()
end writeLimbSize(aR,aS,aV,aW,aU)aO=aO+1 if aO>=F then aP=aQ break end end end
end end if aM then endElevated(aN)end self._scaleCursor=aP>=aG and 1 or(aP+1)end
function aC:_resolveTargetLabel(aD)local aG=self._trackedTargets[aD]if aG~=nil
then if aG~=false and typeof(aG)=='Instance'then return aG.Name end return aD.
Name end if self._manager and type(self._manager.GetPlayerFromCharacter)==
'function'then local aH=self._manager:GetPlayerFromCharacter(aD)if aH and
typeof(aH)=='Instance'then return aH.Name end end return aD.Name end local 
function syncTogglesInto(aD,aG,aH)local aI=type(aH)=='table'aD.Box=aI and(aG.
ESP_BOX and aH.Box)or false aD.Box3D=aI and(aG.ESP_BOX3D and aH.Box3D)or false
aD.Tracer=aI and(aG.ESP_TRACER and aH.Tracer)or false aD.Skeleton=aI and(aG.
ESP_SKELETON and aH.Skeleton)or false aD.Health=aI and(aG.ESP_HEALTH and aH.
Health)or false aD.Label=aI and(aG.ESP_LABEL and aH.Label)or false end function
aC:_buildESPConfig()local aD=self._settings local aG=self._espConfigCache if not
aG then aG={AutoUntrackMissing=false,LOD={},Flags={Near={},Medium={},Far={}}}
self._espConfigCache=aG end aG.Color=aD.ESP_COLOR aG.Box3DColor=aD.
ESP_BOX3D_COLOR aG.HealthColor=aD.ESP_HEALTH_COLOR aG.EmptyColor=aD.
ESP_EMPTY_COLOR aG.SkeletonColor=aD.ESP_SKELETON_COLOR aG.TextColor=aD.
ESP_TEXT_COLOR aG.TextSize=aD.ESP_TEXT_SIZE aG.ShowDistance=aD.ESP_DISTANCE aG.
UseOffscreenPoint=aD.ESP_OFFSCREEN_POINT aG.OffscreenMaxDistance=aD.
ESP_OFFSCREEN_MAX_DISTANCE aG.FilterLocalCharacter=aD.ESP_FILTER_LOCAL aG.
TextResolver=aD.ESP_TEXT_RESOLVER or self._defaultTextResolver aG.CanDraw=aD.
ESP_CAN_DRAW aG.HealthResolver=aD.ESP_HEALTH_RESOLVER aG.SkeletonResolver=aD.
ESP_SKELETON_RESOLVER aG.BBoxResolver=aD.ESP_BBOX_RESOLVER aG.RootResolver=aD.
ESP_ROOT_RESOLVER aG.LimbBoundsResolver=aD.ESP_LIMB_BOUNDS_RESOLVER aG.
TracerOrigin=aD.ESP_TRACER_ORIGIN local aH=aG.LOD aH.MaxDistance=aD.
ESP_MAX_DISTANCE aH.NearDistance=aD.ESP_NEAR_DISTANCE aH.MediumDistance=aD.
ESP_MEDIUM_DISTANCE aH.OcclusionEnabled=aD.ESP_OCCLUSION aH.OcclusionFrequency=
aD.ESP_OCCLUSION_FREQUENCY syncTogglesInto(aG.Flags.Near,aD,aD.ESP_NEAR_FLAGS)
syncTogglesInto(aG.Flags.Medium,aD,aD.ESP_MEDIUM_FLAGS)syncTogglesInto(aG.Flags.
Far,aD,aD.ESP_FAR_FLAGS)return aG end function aC:_buildChamsConfig()local aD=
self._settings return{FillColor=aD.CHAMS_FILL_COLOR,OutlineColor=aD.
CHAMS_OUTLINE_COLOR,FillTransparency=aD.CHAMS_FILL_TRANSPARENCY,
OutlineTransparency=aD.CHAMS_OUTLINE_TRANSPARENCY,DepthMode=aD.
CHAMS_ALWAYS_ON_TOP and Enum.HighlightDepthMode.AlwaysOnTop or Enum.
HighlightDepthMode.Occluded}end function aC:_buildManagerConfig()local aD=self.
_settings local aG={ON_CHARACTER_ADDED=function(aG,aH,aI,aJ)self:_onTargetAdded(
aG,aH,aI,aJ)end,ON_CHARACTER_REMOVING=function(aG,aH)self:_onTargetRemoved(aH)
end,ON_NPC_ADDED=function(aG,aH,aI)self:_onTargetAdded(nil,aG,aH,aI)end,
ON_NPC_REMOVING=function(aG)self:_onTargetRemoved(aG)end,ON_LIMB_READY=function(
aG,aH,aI)self:_applyLimbs(aG,aH,aI)end,ON_LIMB_LOST=function(aG,aH,aI)self:
_removeLimbs(aG,aH,aI)end,ON_TARGET_REVIVED=function(aG,aH,aI,aJ)self:
_onTargetRevived(aG,aH,aI,aJ)end}for aH,aI in ag do if aI.manager then aG[aI.
manager]=aD[aH]end end return aG end function aC:_syncDirectoriesFromManager()
local aD=self._manager:GetDirectories()if type(aD)=='table'then self._settings.
NPC_DIRECTORIES=table.clone(aD)end end function aC.new(aD)local aG=
beginElevated()local aH=(g._createEpoch or 0)+1 g._createEpoch=aH
terminateExisting()local aI=mergeSettings(aD)local aJ=prefetchRemoteModules()if
aG==nil then aG=beginElevated()end if g._createEpoch~=aH then endElevated(aG)
return false end local aK=ensureBundledModule('MANAGER')if g._createEpoch~=aH or
not aK or not aK.Manager then endElevated(aG)return false end terminateExisting(
)local aL={}g.playerCache=aL g.targetLimbName=aI.TARGET_LIMB local aM local aN=
setmetatable({_settings=aI,_limbSizeVec=resolveSizeVector(aI.LIMB_SIZE),
_dynamicInterval=resolveUpdateInterval(aI.DYNAMIC_SCALE_UPDATE_RATE),
_playerCache=aL,_trackedTargets={},_targetAnchors={},_targetHumanoids={},
_cacheCount=0,_cacheList={},_cacheIndex={},_manager=nil,_managerModule=aK,_conns
=aK.ConnectionManager.new(),_ESP=nil,_espConfigCache=nil,_CHAMS=nil,_chamsActive
=false,_cachedChamsConfig=nil,_originProviderFn=nil,_running=false,_destroyed=
false,_runId=0,_dirtyCosmetic=false,_dirtyESP=false,_dirtyCHAMS=false,
_suppressOnLimbLost=false,_dirtyFlushAt=0,_cosmeticCursor=0,_nextChamsBudgetAt=0
,_nextManagerStepAt=0,_pendingReenables={},_hbActive=false,_wakeHeartbeatFn=nil,
_gameScriptFetched=false,_fetchingGameScript=false,_runningCustomSetup=false,
_customSetup=nil,_customCleanup=nil,_customDestroy=nil,_customHitboxMode=false,
_customHitboxSync=nil,_nextDynamicUpdate=0,_scaleCursor=1,_espRetryConns={},
_customLocalChar=nil,_sampleChar=nil,_fallbackRefBindable=nil,
ReferenceCharacterChanged=nil,_localChar=nil,_localHRP=nil,_chamsSourceKey=
nextChamsSourceKey(),_defaultTextResolver=nil,_terminateFn=nil},aC)aN.
_defaultTextResolver=function(aO)return aN:_resolveTargetLabel(aO)end aN.
_originProviderFn=function()return aN:_getLocalPosition()end aN._wakeHeartbeatFn
=function()aN:_syncHeartbeat()end local aO=aK.Manager.new(aN:
_buildManagerConfig())aN._manager=aO if type(aO.SetExternalPoller)=='function'
then aO:SetExternalPoller(true,aN._wakeHeartbeatFn)end local aP=function()aN:
Destroy()end aN._terminateFn=aP g.terminate=aP if type(aO.
OnReferenceCharacterChanged)=='function'then aN.ReferenceCharacterChanged=aO.
ReferenceCharacterChanged aN._conns:Connect(aO.ReferenceCharacterChanged,
function()aN:_updateLocalCharacter()end,'MgrRef')else aM=Instance.new(
'BindableEvent')aN._fallbackRefBindable=aM aN.ReferenceCharacterChanged=aM.Event
end aN:_updateLocalCharacter()aN:_initGameScript(aJ)if aN._settings.ESP or aN.
_settings.CHAMS then task.spawn(function()task.wait()if aN._destroyed or g.
_createEpoch~=aH then return end local aQ=beginElevated()if aN._settings.ESP
then aN:_syncESP(aJ)end if not aN._destroyed and g._createEpoch==aH and aN.
_settings.CHAMS then task.wait()if not aN._destroyed and g._createEpoch==aH then
aN:_syncChams(aJ)end end endElevated(aQ)end)end endElevated(aG)return aN end
function aC:IsRunning()return self._running and not self._destroyed end function
aC:SetLocalCharacter(aD)if self._destroyed then return end if aD~=nil and(
typeof(aD)~='Instance'or not aD.Parent)then aD=nil end self._customLocalChar=aD
if self._manager and type(self._manager.SetLocalCharacter)=='function'then local
aG=beginElevated()self._manager:SetLocalCharacter(aD)endElevated(aG)end self:
_updateLocalCharacter()if self._fallbackRefBindable and aD then self.
_fallbackRefBindable:Fire(aD)end end function aC:GetLocalCharacter()if self.
_destroyed then return nil end local aD=self._localChar if aD and aD.Parent then
return aD end self:_updateLocalCharacter()return self._localChar end function aC
:SetSampleCharacter(aD)if self._destroyed then return end if aD~=nil and(typeof(
aD)~='Instance'or not aD.Parent)then aD=nil end self._sampleChar=aD if self.
_manager and type(self._manager.SetSampleCharacter)=='function'then local aG=
beginElevated()self._manager:SetSampleCharacter(aD)endElevated(aG)elseif self.
_fallbackRefBindable and not self._localChar and aD then self.
_fallbackRefBindable:Fire(aD)end end function aC:GetReferenceCharacter()if self.
_destroyed then return nil end if self._manager and type(self._manager.
GetReferenceCharacter)=='function'then local aD=self._manager:
GetReferenceCharacter()if aD and aD.Parent then return aD end end local aD=self:
GetLocalCharacter()if aD and aD.Parent then return aD end if self._sampleChar
and self._sampleChar.Parent then return self._sampleChar end for aG in self.
_trackedTargets do if aG and aG.Parent then return aG end end return nil end
function aC:OnReferenceCharacterChanged(aD)if self._destroyed or type(aD)~=
'function'then return nil end if self._manager and type(self._manager.
OnReferenceCharacterChanged)=='function'then return self._manager:
OnReferenceCharacterChanged(aD)end if self._fallbackRefBindable then return self
._fallbackRefBindable.Event:Connect(aD)end return nil end function aC:Start()if
self._destroyed or self._running then return end local aD=beginElevated()self.
_running=true self._runId=self._runId+1 self._dirtyCosmetic=false self:
_updateLocalCharacter()if self._dirtyESP then self._dirtyESP=false self:
_syncESP()end if self._dirtyCHAMS then self._dirtyCHAMS=false self:_syncChams()
end if not self._running or self._destroyed then endElevated(aD)return end self.
_manager:Start()if self._ESP and self._settings.ESP then self._ESP:Start()end
self._nextDynamicUpdate=self._dynamicInterval if self._settings.CHAMS and self.
_CHAMS and type(self._CHAMS.SetOriginProvider)=='function'then self._CHAMS.
SetOriginProvider(self._originProviderFn)end if self._settings.CHAMS and self.
_CHAMS and type(self._CHAMS.SetExternalTicker)=='function'then self._CHAMS.
SetExternalTicker(true,self._wakeHeartbeatFn)end self:_runGameScriptIfNeeded()if
self._dirtyCosmetic or self._dirtyESP or self._dirtyCHAMS then self:
_scheduleDirtyWork()else self:_syncHeartbeat()end endElevated(aD)end function aC
:Stop()if self._destroyed or not self._running then return end self._running=
false self._runId=self._runId+1 local aD=beginElevated()if type(self.
_customCleanup)=='function'then pcall(self._customCleanup,self)end self.
_dirtyFlushAt=0 self._cosmeticCursor=0 self._scaleCursor=1 self:_stopAuxQueues()
self._suppressOnLimbLost=true self._manager:Stop()self._suppressOnLimbLost=false
if self._ESP then self._ESP:Stop()end self:_teardownAllTargets()if self._CHAMS
then if type(self._CHAMS.SetExternalTicker)=='function'then self._CHAMS.
SetExternalTicker(false)end if type(self._CHAMS.SetOriginProvider)=='function'
then self._CHAMS.SetOriginProvider(nil)end end self:_syncHeartbeat()endElevated(
aD)end function aC:Toggle(aD)if self._destroyed then return end if type(aD)==
'boolean'then if aD then self:Start()else self:Stop()end else if self._running
then self:Stop()else self:Start()end end end function aC:SetDynamicScale(aD,aG)
if self._destroyed then return end local aH=beginElevated()aD=not not aD local
aI=self._settings local aJ=aI.DYNAMIC_SCALE_ENABLED aI.DYNAMIC_SCALE_ENABLED=aD
if aG~=nil then aI.DYNAMIC_SCALE_RANGE_MULT=tonumber(aG)or aI.
DYNAMIC_SCALE_RANGE_MULT end self._scaleCursor=1 self._nextDynamicUpdate=self.
_dynamicInterval if aD then local aK=aI.DYNAMIC_SCALE_RANGE_MULT or 1 local aL=
self._cacheList for aM=1,self._cacheCount do recalcEntryDistFields(aL[aM],aK)end
else local aK=self._cacheList for aL=1,self._cacheCount do local aM=aK[aL]local
aN=aM.Limb local aO=aM.BaseTargetSize if aN and aN.Parent and aO then
writeLimbSize(aM,aN,aO,'max',G)end aM._maxDistSq=nil aM._minDistSq=nil aM.
_rangeInvSq=nil aM._scaleStep=nil end end if aD~=aJ then self:
_syncAllSizeWatchdogs(aD)end self:_syncHeartbeat()endElevated(aH)end function aC
:_syncCustomHitboxState()if not self._customHitboxMode then return end if type(
self._customHitboxSync)=='function'then pcall(self._customHitboxSync,self)end if
self._ESP and type(self._ESP._resetBoundsCache)=='function'then self._ESP:
_resetBoundsCache()end end function aC:Set(aD,aG)if self._destroyed then return
end local aH=ag[aD]if not aH then return end local aI=self._settings if aD==
'DYNAMIC_SCALE_ENABLED'then local aJ=not not aG if aI.DYNAMIC_SCALE_ENABLED==aJ
then return end self:SetDynamicScale(aJ)return end if aD=='LIMB_SIZE'then local
aJ=resolveSizeVector(aG)aI[aD]=aG if aJ==self._limbSizeVec then return end self.
_limbSizeVec=aJ if self._customHitboxMode then local aK=beginElevated()self:
_syncCustomHitboxState()endElevated(aK)return end self._dirtyCosmetic=true self:
_scheduleDirtyWork()return end if V[aD]and type(aG)=='number'then aG=math.clamp(
aG,0,1)end if aH.merge then if type(aG)~='table'then return end if type(aI[aD])
~='table'then aI[aD]={}end local aJ=false for aK,aL in aG do if aI[aD][aK]~=aL
then aI[aD][aK]=aL aJ=true end end if not aJ then return end elseif type(aG)==
'table'then if tablesShallowEqual(aI[aD],aG)then return end aI[aD]=t(aG)else if
aI[aD]==aG then return end aI[aD]=aG end local aJ=aH.kind if aJ=='manager'then
local aK=beginElevated()if aD=='TARGET_LIMB'then g.targetLimbName=aG if self.
_running and self._cacheCount>0 then self:_restoreAllCachedLimbs()end self:
_syncCustomHitboxState()end self._manager:Set(aH.manager,aI[aD])if aD==
'PLAYER_ENABLED'then self:_syncCustomHitboxState()end if(aD=='PLAYER_ENABLED'or
aD=='NPC_ENABLED')and not aI[aD]then local aL=(aD=='PLAYER_ENABLED')local aM for
aN,aO in self._trackedTargets do local aP=(aO~=false)if aP==aL then if not aM
then aM={}end aM[#aM+1]=aN end end if aM then for aN=1,#aM do self:
_onTargetRemoved(aM[aN])end end end endElevated(aK)return elseif aJ=='dynamic'
then if aD=='DYNAMIC_SCALE_RANGE_MULT'then local aK=tonumber(aG)or 1 aI[aD]=aK
if aI.DYNAMIC_SCALE_ENABLED then local aL=self._cacheList for aM=1,self.
_cacheCount do recalcEntryDistFields(aL[aM],aK)end self._nextDynamicUpdate=self.
_dynamicInterval end elseif aD=='DYNAMIC_SCALE_UPDATE_RATE'then self.
_dynamicInterval=resolveUpdateInterval(aG)end return elseif aJ=='esp'then local
aK=W[aD]if aK and self._ESP and aI.ESP then self._ESP:Set(aK,aI[aD])return end
self._dirtyESP=true elseif aJ=='chams'then self._dirtyCHAMS=true else self.
_dirtyCosmetic=true end self:_scheduleDirtyWork()end function aC:Get(aD)local aG
=self._settings[aD]return type(aG)=='table'and t(aG)or aG end function aC:
_callManager(aD,...)if self._destroyed or not self._manager then return nil end
local aG=self._manager[aD]if type(aG)~='function'then return nil end local aH=
beginElevated()local aI=aG(self._manager,...)endElevated(aH)return aI end
function aC:AddDirectory(aD)self:_callManager('AddDirectory',aD)if not self.
_destroyed then local aG=beginElevated()self:_syncDirectoriesFromManager()
endElevated(aG)end end function aC:RemoveDirectory(aD)self:_callManager(
'RemoveDirectory',aD)if not self._destroyed then local aG=beginElevated()self:
_syncDirectoriesFromManager()endElevated(aG)end end function aC:GetDirectories()
local aD=self:_callManager('GetDirectories')return type(aD)=='table'and table.
clone(aD)or{}end function aC:RegisterPlayerCharacter(aD,aG)self:_callManager(
'RegisterPlayerCharacter',aD,aG)end function aC:UnregisterPlayerCharacter(aD,aG)
self:_callManager('UnregisterPlayerCharacter',aD,aG)end function aC:
SetTargetDead(aD,aG)self:_callManager('SetTargetDead',aD,aG)end function aC:
ReevaluateNPC(aD)self:_callManager('ReevaluateNPC',aD)end function aC:
ReevaluatePlayerFilters()self:_callManager('ReevaluatePlayerFilters')end
function aC:NewConnectionManager()local aD=self._managerModule return aD and aD.
ConnectionManager.new()or nil end function aC:NormalizeDirectoryPath(aD)local aG
=self._managerModule return aG and aG.NormalizeDirectoryPath(aD)or tostring(aD
or'')end function aC:IsLiveInstance(aD)local aG=self._managerModule if aG and aG
.IsLiveInstance then return aG.IsLiveInstance(aD)end return typeof(aD)==
'Instance'and aD.Parent~=nil and aD:IsDescendantOf(game)end function aC:Destroy(
)if self._destroyed then return end self:Stop()self._destroyed=true local aD=
beginElevated()if type(self._customDestroy)=='function'then pcall(self.
_customDestroy,self)end if self._conns then self._conns:Destroy()end self.
_hbActive=false if#self._pendingReenables>0 then local aG=table.clone(self.
_pendingReenables)table.clear(self._pendingReenables)if task.delay then task.
delay(O,flushReenableBatches,aG)else flushReenableBatches(aG)end end if self.
_fallbackRefBindable then self._fallbackRefBindable:Destroy()self.
_fallbackRefBindable=nil end self.ReferenceCharacterChanged=nil self:
_detachAllChams(true)self._cachedChamsConfig=nil self._CHAMS=nil if self._ESP
then self._ESP:Destroy()self._ESP=nil end if self._manager then if type(self.
_manager.SetExternalPoller)=='function'then self._manager:SetExternalPoller(
false)end if type(self._manager.Destroy)=='function'then self._manager:Destroy()
end self._manager=nil end if g.playerCache==self._playerCache then g.playerCache
=nil g.targetLimbName=nil end if g.terminate==self._terminateFn then g.terminate
=nil end endElevated(aD)end if g._lpWaitConn and g._lpWaitConn.Connected then g.
_lpWaitConn:Disconnect()end g._lpWaitConn=nil if not f then local aD aD=c:
GetPropertyChangedSignal('LocalPlayer'):Connect(function()f=c.LocalPlayer if f
and aD then aD:Disconnect()if g._lpWaitConn==aD then g._lpWaitConn=nil end aD=
nil end end)g._lpWaitConn=aD end return setmetatable(aC,{__call=function(aD,aG)
return aC.new(aG)end})