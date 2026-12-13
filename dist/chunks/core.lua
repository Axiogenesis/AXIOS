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
=0.05 local O=0.15 local P=3 local Q={'Mass','AssemblyMass','CenterOfMass',
'AssemblyCenterOfMass'}local R=3 local S={'HumanoidRootPart','Root','UpperTorso'
,'Torso','Head'}local T={Size={writable=true,staticWatch=false,valType='Vector3'
},Transparency={writable=true,staticWatch=true,valType='number'},CanTouch={
writable=true,staticWatch=true,valType='boolean'},CastShadow={writable=true,
staticWatch=true,valType='boolean'},Massless={writable=true,staticWatch=true,
valType='boolean'},RootPriority={writable=true,staticWatch=true,valType='int8'},
Mass={writable=false,staticWatch=false},AssemblyMass={writable=false,staticWatch
=false},CenterOfMass={writable=false,staticWatch=false},AssemblyCenterOfMass={
writable=false,staticWatch=false}}local U={size='Size',transparency=
'Transparency',canTouch='CanTouch',castShadow='CastShadow',massless='Massless',
rootPriority='RootPriority',mass='Mass',assemblyMass='AssemblyMass',centerOfMass
='CenterOfMass',assemblyCenterOfMass='AssemblyCenterOfMass'}local V={
LIMB_TRANSPARENCY=true,CHAMS_FILL_TRANSPARENCY=true,CHAMS_OUTLINE_TRANSPARENCY=
true}local W={ESP_COLOR='Color',ESP_BOX3D_COLOR='Box3DColor',ESP_HEALTH_COLOR=
'HealthColor',ESP_EMPTY_COLOR='EmptyColor',ESP_SKELETON_COLOR='SkeletonColor',
ESP_TEXT_COLOR='TextColor',ESP_TEXT_SIZE='TextSize',ESP_DISTANCE='ShowDistance',
ESP_OFFSCREEN_POINT='UseOffscreenPoint',ESP_OFFSCREEN_MAX_DISTANCE=
'OffscreenMaxDistance',ESP_FILTER_LOCAL='FilterLocalCharacter',ESP_TRACER_ORIGIN
='TracerOrigin',ESP_CAN_DRAW='CanDraw',ESP_HEALTH_RESOLVER='HealthResolver',
ESP_SKELETON_RESOLVER='SkeletonResolver',ESP_BBOX_RESOLVER='BBoxResolver',
ESP_ROOT_RESOLVER='RootResolver',ESP_LIMB_BOUNDS_RESOLVER='LimbBoundsResolver'}
local X={}local Y={}local Z=g._spoofReadKeys local _=g._spoofWriteKeys local aa=
g._spoofFirstByte table.clear(Z)table.clear(_)table.clear(aa)g._readNegCount=0 g
._writeNegCount=0 for ab,ac in T do local ad='Original'..ab Z[ab]=ad if ac.
writable then X[#X+1]=ab _[ab]=ad end if ac.staticWatch then Y[ab]='Target'..ab
end end for ab,ac in U do Z[ab]=Z[ac]if _[ac]then _[ab]=_[ac]end end if g.
_hooksV2DynamicCOM then Z.AssemblyCenterOfMass=R Z.assemblyCenterOfMass=R end
for ab in Z do local ac=string.byte(ab,1)if ac then aa[ac]=true end end local ab
={'CFrame','Position','Parent','Name','ClassName','AssemblyLinearVelocity',
'AssemblyAngularVelocity','Velocity','RotVelocity','CanCollide','Anchored',
'Color','BrickColor','Material','Orientation','Rotation','Changed',
'GetPropertyChangedSignal','IsA','FindFirstChild','IsDescendantOf',
'GetAttribute'}for ac=1,#ab do local ad=ab[ac]if Z[ad]==nil then Z[ad]=false end
if _[ad]==nil then _[ad]=false end end local function normalizeSpoofKey(ac)if
type(ac)=='string'and aa[string.byte(ac,1)]then local ad=string.find(ac,'\0',1,
true)if ad then return ad>1 and string.sub(ac,1,ad-1)or ac end end return ac end
local ac={Vector3=function(ac)if typeof(ac)~='Vector3'then return false,nil end
return true,Vector3.new(math.max(0.001,ac.X),math.max(0.001,ac.Y),math.max(0.001
,ac.Z))end,boolean=function(ac)if type(ac)~='boolean'then return false,nil end
return true,ac end,number=function(ac)if type(ac)~='number'or ac~=ac then return
false,nil end return true,ac end,int8=function(ac)if type(ac)~='number'or ac~=ac
or ac<-127 or ac>127 then return false,nil end return true,ac>=0 and math.floor(
ac)or math.ceil(ac)end}local ad={}for ae,af in T do if af.writable then ad[ae]={
orig='Original'..ae,canon=ae,validate=ac[af.valType]}end end for ae,af in U do
if ad[af]then ad[ae]=ad[af]end end local ae={MANAGER=function()return require(
'manager')end,ESP=function()return require('esp')end,CHAMS=function()return
require('chams')end}local af={[1054526971]=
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
local am=i.FetchFn(al)if am then ai[aj]=am end end end)return ai[aj]end
local function prefetchRemoteModules()local aj={}local ak=game.GameId if af[ak]
and not ai[ak]then if not ensureGameScriptFn(ak)then aj[ak]=true end end return
aj end local function nextChamsSourceKey()g.chamsIdCounter=g.chamsIdCounter+1
return'LimbExtender_'..g.chamsIdCounter end local aj=g.limbBlocked local ak=g.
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
_internalWrite=true rawWriteProp(am,an,ao)al._internalWrite=false end
local function runSuppressedMultiWrite(al,am,an)beginSuppressedWrite(al,am,nil)
al._internalWrite=true an(al,am)al._internalWrite=false end local function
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
string.sub local as=aa local at=256 local au=s(function(au,av,aw,ax)if aw==R
then local ay=g._readSpoof if ay then return ay(au,av,aw,ax)end return false,nil
end if ao(av)~='string'or au._internalWrite or an()then return false,nil end if
as[ap(av,1)]then local ay=aq(av,'\0',1,true)if ay then if ay>1 then local az=Z[
ar(av,1,ay-1)]if az then if az~=R then return true,au[az]end local aA=g.
_readSpoof if aA then return aA(au,av,az,ax)end end end return false,nil end end
if g._readNegCount<at then Z[av]=false g._readNegCount+=1 end return false,nil
end)local av=s(function(av,aw,ax,ay,az)if aw._internalWrite or an()then return
false end if az then local aA=g._writeSpoof return aA~=nil and aA(av,aw,ax,ay,az
)end if ao(ax)~='string'then return false end if as[ap(ax,1)]then local aA=aq(ax
,'\0',1,true)if aA then if aA>1 then local aB=ar(ax,1,aA-1)local aC=_[aB]if aC
then local aD=g._writeSpoof return aD~=nil and aD(av,aw,aB,ay,aC)end end return
false end end if g._writeNegCount<at then _[ax]=false g._writeNegCount+=1 end
return false end)local aw=
'--!native\n--!optimize 2\nreturn function(activeLimbBlocked, activeSpoofRead, activeSpoofWrite, checkcallerFn, indexSlow, newIndexSlow, specialComTag)\n\tlocal originalIndex, originalNewIndex\n\tlocal function setOriginals(oi, oni)\n\t\toriginalIndex, originalNewIndex = oi, oni\n\tend\n\n\tlocal function rawIndexHook(...)\n\t\tlocal self = ...\n\t\tlocal data = activeLimbBlocked[self]\n\t\tif data then\n\t\t\tlocal _, key = ...\n\t\t\tlocal tag = activeSpoofRead[key]\n\t\t\tif tag ~= false then\n\t\t\t\tif tag then\n\t\t\t\t\tif not data._internalWrite and not checkcallerFn() then\n\t\t\t\t\t\tif tag ~= specialComTag then\n\t\t\t\t\t\t\treturn data[tag]\n\t\t\t\t\t\tend\n\t\t\t\t\t\tlocal hit, val = indexSlow(data, key, tag, originalIndex)\n\t\t\t\t\t\tif hit then\n\t\t\t\t\t\t\treturn val\n\t\t\t\t\t\tend\n\t\t\t\t\tend\n\t\t\t\telse\n\t\t\t\t\tlocal hit, val = indexSlow(data, key, nil, originalIndex)\n\t\t\t\t\tif hit then\n\t\t\t\t\t\treturn val\n\t\t\t\t\tend\n\t\t\t\tend\n\t\t\tend\n\t\tend\n\t\treturn originalIndex(...)\n\tend\n\n\tlocal function rawNewIndexHook(...)\n\t\tlocal self = ...\n\t\tlocal data = activeLimbBlocked[self]\n\t\tif data then\n\t\t\tlocal _, key, value = ...\n\t\t\tlocal orig = activeSpoofWrite[key]\n\t\t\tif orig ~= false then\n\t\t\t\tif newIndexSlow(self, data, key, value, orig) then\n\t\t\t\t\treturn\n\t\t\t\tend\n\t\t\tend\n\t\tend\n\t\treturn originalNewIndex(...)\n\tend\n\n\treturn rawIndexHook, rawNewIndexHook, setOriginals\nend'
local function fallbackHookFactory(ax,ay,az,aA,aB,aC,aD)local aE,aF
local function setOriginals(aG,aH)aE,aF=aG,aH end local function rawIndexHook(
...)local aG=...local aH=ax[aG]if aH then local aI,aJ=...local aK=ay[aJ]if aK~=
false then if aK then if not aH._internalWrite and not aA()then if aK~=aD then
return aH[aK]end local aL,aM=aB(aH,aJ,aK,aE)if aL then return aM end end else
local aL,aM=aB(aH,aJ,nil,aE)if aL then return aM end end end end return aE(...)
end local function rawNewIndexHook(...)local aG=...local aH=ax[aG]if aH then
local aI,aJ,aK=...local aL=az[aJ]if aL~=false then if aC(aG,aH,aJ,aK,aL)then
return end end end return aF(...)end return rawIndexHook,rawNewIndexHook,
setOriginals end local function getOrCreateHookClosures()if g._idxClosure and g.
_newIdxClosure and g._setHookOriginals then return g._idxClosure,g.
_newIdxClosure,g._setHookOriginals end local ax if j then local ay,az=pcall(
loadstring,aw)if ay and type(az)=='function'then local aA,aB=pcall(az)if aA and
type(aB)=='function'then ax=aB end end end if not ax then ax=fallbackHookFactory
end local ay,az,aA=ax(aj,Z,_,an,au,av,R)g._idxClosure=s(ay)g._newIdxClosure=s(az
)g._setHookOriginals=aA return g._idxClosure,g._newIdxClosure,g.
_setHookOriginals end local function ensureHooksArmed()if g._hooksArmed then
return true end if not n then return false end local ax,ay,az=
getOrCreateHookClosures()local aA,aB local aC=false local aD=false local aE if p
then local aF,aG=pcall(hookmetamethod,game,'__index',ax)if aF and aG then aA=aG
aC=true local aH,aI=pcall(hookmetamethod,game,'__newindex',ay)if aH and aI then
aB=aI aD=true aE='hookmetamethod'else pcall(hookmetamethod,game,'__index',aG)aA=
nil aC=false end end end if not(aC and aD)and q and r then local aF=
getrawmetatable(game)setreadonly(aF,false)aA=aF.__index aB=aF.__newindex aF.
__index=ax aF.__newindex=ay setreadonly(aF,true)aC=true aD=true aE='rawmt'end if
aC and aD then az(aA,aB)g._origIndex=aA g._origNewIndex=aB g._hookBackend=aE g.
_hooksArmed=true g._hooksV2Installed=true g._hooksV2DynamicCOM=true Z.
AssemblyCenterOfMass=R Z.assemblyCenterOfMass=R return true end return false end
local function disarmHooks()if not g._hooksArmed then return end local ax=g.
_origIndex local ay=g._origNewIndex local az=g._hookBackend if not(ax and ay)
then return end local aA=false if az=='hookmetamethod'and p then local aB=pcall(
hookmetamethod,game,'__index',ax)local aC=pcall(hookmetamethod,game,'__newindex'
,ay)aA=aB and aC elseif az=='rawmt'and q and r then local aB=getrawmetatable(
game)setreadonly(aB,false)aB.__index=ax aB.__newindex=ay setreadonly(aB,true)aA=
true end if aA then g._hooksArmed=false g._hooksV2Installed=false g._origIndex=
nil g._origNewIndex=nil end end g._disarmHooks=disarmHooks local function
recalcEntryDistFields(ax,ay)local az=ax.LimbRadius if not az then return end ax.
_maxDistSq=(az*ay+L)^2 ax._minDistSq=(az*M)^2 local aA=ax._maxDistSq-ax.
_minDistSq ax._rangeInvSq=(aA>0)and(1/aA)or 0 ax._scaleStep=nil end
local function applyEntryTargets(ax,ay,az,aA)ax.BaseTargetSize=ay ax.TargetSize=
ay ax.TargetTransparency=aA.LIMB_TRANSPARENCY ax.TargetCanTouch=aA.
LIMB_CAN_TOUCH==true ax.TargetCastShadow=false if az then ax.TargetMassless=nil
ax.TargetRootPriority=nil else ax.TargetMassless=true ax.TargetRootPriority=K
end ax.LimbRadius=math.max(ay.X,ay.Y,ay.Z)*0.5 recalcEntryDistFields(ax,aA.
DYNAMIC_SCALE_RANGE_MULT or 1)end local function evalDynamicStep(ax,ay,az)local
aA=ax.BaseTargetSize local aB=ax.OriginalSize local aC=ax._maxDistSq if not aA
or not aB or not aC or not az then return G end local aD=ay-az local aE=vector.
dot(aD,aD)if aE>=aC then return G end local aF=ax._minDistSq local aG=ax.
_rangeInvSq if not aG or aG<=0 then return G end if aE<=aF then return 0 end
local aH=math.sqrt(math.clamp((aE-aF)*aG,0,1))local aI=aH*G local aJ=ax.
_scaleStep if aJ~=nil and aJ>0 and aJ<G then if math.abs(aI-aJ)<I then return aJ
end end local aK=(aI+0.5)//1 if aK<1 then aK=1 elseif aK>=G then aK=G-1 end
return aK end local function stepToSizeAndBound(ax,ay)if ay>=G then return ax.
BaseTargetSize,'max'elseif ay<=0 then return ax.OriginalSize,'min'end return ax.
OriginalSize:Lerp(ax.BaseTargetSize,ay*H),nil end local function writeLimbSize(
ax,ay,az,aA,aB)setLimbPropSuppressed(ax,ay,'Size',az)ax.TargetSize=az ax.
_appliedSize=az ax._scaleBound=aA ax._scaleStep=aB end local function
syncSizeWatchdog(ax,ay,az)ax._watchSize=not az end local function
disconnectEntryWatchdogs(ax)if ax._watchConn then ax._watchConn:Disconnect()ax.
_watchConn=nil end end local function setupLimbWatchdog(ax,ay,az)if not ax or
not ay then return end disconnectEntryWatchdogs(ax)ax._watchSize=not az.
DYNAMIC_SCALE_ENABLED local aA=ax._realChangedSig if not aA then ax.
_internalWrite=true aA=ay.Changed ax._internalWrite=false ax._realChangedSig=aA
end local aB=function(aB)if ax._internalWrite or not ay.Parent then return end
local aC=Y[aB]if not aC then if aB=='Size'and ax._watchSize then aC='TargetSize'
else return end end local aD=ax[aC]if aD~=nil and ay[aB]~=aD then local aE=
beginElevated()setLimbPropSuppressed(ax,ay,aB,aD)endElevated(aE)if aB=='Size'
then ax._appliedSize=aD end end end ak[aB]=true ax._watchConn=aA:Connect(aB)end
local ax={}ax.__index=ax function ax:_saveEntryData(ay,az)local aA=self.
_playerCache local aB=aA[ay]if aB then if aB.Limb==az then return aB end local
aC=aB.Limb if aC then disconnectEntryWatchdogs(aB)local aD=aC.Parent~=nil if aD
then restoreEntryRawProps(aB,aC)end aj[aC]=nil if detachEntrySignals(aB,aD,self.
_pendingReenables,aC)then self:_syncHeartbeat()end end aB._appliedSize=nil aB.
_scaleBound=nil aB._scaleStep=nil else aB={Character=false,Limb=false,
OriginalSize=false,OriginalTransparency=false,OriginalCanTouch=false,
OriginalCastShadow=false,OriginalMassless=false,OriginalRootPriority=false,
OriginalMass=false,OriginalAssemblyMass=false,OriginalCenterOfMass=false,
OriginalAssemblyCenterOfMass=false,OriginalCOMOffset=false,BaseTargetSize=false,
TargetSize=false,TargetTransparency=false,TargetCanTouch=false,TargetCastShadow=
false,TargetMassless=nil,TargetRootPriority=nil,LimbRadius=false,_internalWrite=
false,_appliedSize=nil,_scaleBound=nil,_scaleStep=nil,_maxDistSq=nil,_minDistSq=
nil,_rangeInvSq=nil,_watchSize=false,_watchConn=nil,_realChangedSig=false,
_realPropSigs=nil,_disabledConns=nil,_disabledConnSet=nil,_connEmptyAt=nil}aA[ay
]=aB local aC=self._cacheCount+1 self._cacheCount=aC self._cacheList[aC]=aB self
._cacheIndex[ay]=aC end aB._internalWrite=true aB.Character=ay aB.Limb=az aB.
OriginalSize=az.Size aB.OriginalTransparency=az.Transparency aB.OriginalCanTouch
=az.CanTouch aB.OriginalCastShadow=az.CastShadow aB.OriginalMassless=az.Massless
aB.OriginalRootPriority=az.RootPriority aB._realChangedSig=az.Changed local aC=
ensureHooksArmed()if aC then capturePhysicsSnapshot(aB,az)end aB._internalWrite=
false adoptPendingReenables(self._pendingReenables,az,aB)aj[az]=aB g._active=
true sweepDeadLimbBlocked()return aB end function ax:_syncESPLocalCharacter(ay)
if self._ESP and type(self._ESP.SetLocalCharacter)=='function'then self._ESP:
SetLocalCharacter(ay)end end function ax:_updateLocalCharacter()local ay if self
._manager and type(self._manager.GetLocalCharacter)=='function'then ay=self.
_manager:GetLocalCharacter()end if not ay then local az=self._customLocalChar if
az and az.Parent then ay=az else self._customLocalChar=nil ay=f and f.Character
or nil end end self._localChar=ay if self._manager and type(self._manager.
GetLocalAnchor)=='function'then self._localHRP=self._manager:GetLocalAnchor()
else self._localHRP=w(ay)end self:_syncESPLocalCharacter(ay)if ay and(self.
_playerCache[ay]or self._trackedTargets[ay]~=nil)then local az=beginElevated()
self:_onTargetRemoved(ay)endElevated(az)end end function ax:_getLocalPosition()
local ay=self._localHRP if ay and ay.Parent then return ay.Position end if self.
_manager and type(self._manager.GetLocalAnchor)=='function'then ay=self._manager
:GetLocalAnchor()self._localHRP=ay if ay and ay.Parent then return ay.Position
end end local az=self._localChar if az and az.Parent then ay=w(az)self._localHRP
=ay if ay and ay.Parent then return ay.Position end elseif self._customLocalChar
then self._customLocalChar=nil self._localChar=nil end local aA=e.CurrentCamera
return aA and aA.CFrame.Position or nil end local function rawApplyTargetsBody(
ay,az)local aA=g._origNewIndex if aA then if az.Size~=ay.TargetSize then aA(az,
'Size',ay.TargetSize)end if az.Transparency~=ay.TargetTransparency then aA(az,
'Transparency',ay.TargetTransparency)end if az.CanTouch~=ay.TargetCanTouch then
aA(az,'CanTouch',ay.TargetCanTouch)end if az.CastShadow~=ay.TargetCastShadow
then aA(az,'CastShadow',ay.TargetCastShadow)end if ay.TargetMassless~=nil and az
.Massless~=ay.TargetMassless then aA(az,'Massless',ay.TargetMassless)end if ay.
TargetRootPriority~=nil and az.RootPriority~=ay.TargetRootPriority then aA(az,
'RootPriority',ay.TargetRootPriority)end return end if az.Size~=ay.TargetSize
then az.Size=ay.TargetSize end if az.Transparency~=ay.TargetTransparency then az
.Transparency=ay.TargetTransparency end if az.CanTouch~=ay.TargetCanTouch then
az.CanTouch=ay.TargetCanTouch end if az.CastShadow~=ay.TargetCastShadow then az.
CastShadow=ay.TargetCastShadow end if ay.TargetMassless~=nil and az.Massless~=ay
.TargetMassless then az.Massless=ay.TargetMassless end if ay.TargetRootPriority
~=nil and az.RootPriority~=ay.TargetRootPriority then az.RootPriority=ay.
TargetRootPriority end end function ax:_syncLimbProperties(ay,az,aA,aB)local aC=
self._settings local aD=self._limbSizeVec local aE=az.Name=='HumanoidRootPart'
applyEntryTargets(ay,aD,aE,aC)local aF,aG,aH if aC.DYNAMIC_SCALE_ENABLED then
local aI=aB or self:_getLocalPosition()if aI then aH=evalDynamicStep(ay,az.
Position,aI)else aH=G end aF,aG=stepToSizeAndBound(ay,aH)else aH=G aF,aG=aD,
'max'end ay.TargetSize=aF ay._appliedSize=aF ay._scaleBound=aG ay._scaleStep=aH
runSuppressedMultiWrite(ay,az,rawApplyTargetsBody)if aA or not ay._watchConn
then setupLimbWatchdog(ay,az,aC)end end function ax:_cancelESPRetry(ay)local az=
self._espRetryConns[ay]if az then self._espRetryConns[ay]=nil if az.Connected
then az:Disconnect()end end end function ax:_enqueueESPRetry(ay)if not ay or
self._espRetryConns[ay]then return end if not self._running or self._destroyed
or not self._settings.ESP or not self._ESP then return end if ay.Parent~=nil
then local az=self._targetAnchors[ay]local aA=self._targetHumanoids[ay]if self.
_ESP:Track(ay,az,aA)then return end end local az=self._runId self._espRetryConns
[ay]=ay.AncestryChanged:Connect(function()if self._destroyed or not self.
_running or self._runId~=az or self._trackedTargets[ay]==nil or not self.
_settings.ESP or not self._ESP then self:_cancelESPRetry(ay)return end if ay.
Parent~=nil then local aA=beginElevated()local aB=self._targetAnchors[ay]local
aC=self._targetHumanoids[ay]if(not aB or not aB.Parent)and self._manager and
type(self._manager.GetTargetContext)=='function'then local aD,aE=self._manager:
GetTargetContext(ay)aB=aD or aB aC=aE or aC self._targetAnchors[ay]=aB self.
_targetHumanoids[ay]=aC end if self._ESP:Track(ay,aB,aC)then self:
_cancelESPRetry(ay)end endElevated(aA)end end)end function ax:_attachVisuals(ay,
az,aA)if az==nil and aA==nil and self._manager and type(self._manager.
GetTargetContext)=='function'then az,aA=self._manager:GetTargetContext(ay)end if
az then self._targetAnchors[ay]=az end if aA then self._targetHumanoids[ay]=aA
end if self._settings.ESP and self._ESP then if not self._ESP:Track(ay,az or
self._targetAnchors[ay],aA or self._targetHumanoids[ay])then self:
_enqueueESPRetry(ay)end end if self._settings.CHAMS and self._CHAMS then local
aB=self._cachedChamsConfig if not aB then aB=self:_buildChamsConfig()self.
_cachedChamsConfig=aB end self._chamsActive=true self._CHAMS.AddHighlight(ay,
self._chamsSourceKey,aB,0,true,az or self._targetAnchors[ay])end end function ax
:_detachVisuals(ay)self:_cancelESPRetry(ay)if self._ESP then self._ESP:Untrack(
ay)end if self._CHAMS and self._chamsActive then self._CHAMS.RemoveHighlight(ay,
self._chamsSourceKey)end end function ax:_isLocalChar(ay)return ay==self.
_localChar or ay==self._customLocalChar or(f and f.Character==ay)end function ax
:_markTargetActive(ay,az,aA,aB)if aA then self._targetAnchors[az]=aA end if aB
then self._targetHumanoids[az]=aB end if self._trackedTargets[az]==nil then self
._trackedTargets[az]=ay or false self:_attachVisuals(az,aA,aB)elseif ay then
self._trackedTargets[az]=ay end end function ax:_canTrackCategory(ay)if not self
._running or self._destroyed then return false end if ay~=nil then return self.
_settings.PLAYER_ENABLED==true end return self._settings.NPC_ENABLED==true end
function ax:_onTargetAdded(ay,az,aA,aB)if not az or not self:_canTrackCategory(
ay)or self:_isLocalChar(az)then return end local aC=beginElevated()self:
_markTargetActive(ay,az,aA,aB)endElevated(aC)end function ax:_onTargetRemoved(ay
)if not ay then return end local az=beginElevated()self._trackedTargets[ay]=nil
self._targetAnchors[ay]=nil self._targetHumanoids[ay]=nil self:_restoreLimb(ay)
self:_detachVisuals(ay)endElevated(az)end function ax:_onTargetRevived(ay,az,aA,
aB)if not az or not self:_canTrackCategory(ay)or self:_isLocalChar(az)then
return end local aC=beginElevated()self:_markTargetActive(ay,az,aA,aB)
endElevated(aC)end function ax:_applyLimb(ay,az)local aA=self:_saveEntryData(ay,
az)if not aA then return end self:_syncLimbProperties(aA,az,true)self:
_syncHeartbeat()end function ax:_restoreLimb(ay,az)local aA=self._playerCache
local aB=aA[ay]if not aB then return end disconnectEntryWatchdogs(aB)local aC=az
or aB.Limb local aD=aC~=nil and aC.Parent~=nil if aD then restoreEntryRawProps(
aB,aC)end if aC then aj[aC]=nil end if aB.Limb and aB.Limb~=aC then if aB.Limb.
Parent~=nil then restoreEntryRawProps(aB,aB.Limb)end aj[aB.Limb]=nil end local
aE=detachEntrySignals(aB,aD,self._pendingReenables,aC)aA[ay]=nil local aF=self.
_cacheIndex[ay]local aG=self._cacheCount if aF then self._cacheIndex[ay]=nil
local aH=self._cacheList if aF~=aG then local aI=aH[aG]aH[aF]=aI self.
_cacheIndex[aI.Character]=aF if self._cosmeticCursor>0 and aF<self.
_cosmeticCursor and aG>=self._cosmeticCursor then self._cosmeticCursor=aF end
end aH[aG]=nil if self._scaleCursor>aG-1 then self._scaleCursor=1 end if self.
_cosmeticCursor>aG-1 then self._cosmeticCursor=0 end end if aG>0 then aG=aG-1
self._cacheCount=aG end if aG<=0 then g._active=false self._cosmeticCursor=0
disarmHooks()end if aE or aG<=0 then self:_syncHeartbeat()end
sweepDeadLimbBlocked()table.clear(aB)end function ax:_applyLimbs(ay,az,aA)if not
az or not aA or not self:_canTrackCategory(ay)or self:_isLocalChar(az)then
return end local aB=beginElevated()self:_markTargetActive(ay,az)if self.
_customHitboxMode then if type(self._customHitboxSync)=='function'then pcall(
self._customHitboxSync,self)end else self:_applyLimb(az,aA)end endElevated(aB)
end function ax:_removeLimbs(ay,az,aA)if self._suppressOnLimbLost or not az then
return end local aB=beginElevated()self:_restoreLimb(az,aA)if self.
_trackedTargets[az]==nil or not az.Parent then self._trackedTargets[az]=nil self
._targetAnchors[az]=nil self._targetHumanoids[az]=nil self:_detachVisuals(az)end
endElevated(aB)end function ax:_needsHeartbeat()if self._destroyed then return
false end if#self._pendingReenables>0 then return true end if not self._running
then return false end if self._dirtyESP or self._dirtyCHAMS or self.
_dirtyCosmetic or self._cosmeticCursor>0 then return true end if self._settings.
DYNAMIC_SCALE_ENABLED and self._cacheCount>0 then return true end if self.
_chamsActive and self._CHAMS and type(self._CHAMS.NeedsBudgetStep)=='function'
and self._CHAMS.NeedsBudgetStep()then return true end if self._manager and type(
self._manager.HasPendingTickWork)=='function'and self._manager:
HasPendingTickWork()then return true end return false end function ax:
_syncHeartbeat()if self._destroyed then return end local ay=self:
_needsHeartbeat()if ay and not self._hbActive then self._hbActive=true self.
_conns:Connect(d.Heartbeat,function(az)self:_onHeartbeat(az)end,'MainHeartbeat')
elseif not ay and self._hbActive then self._hbActive=false self._conns:
Disconnect('MainHeartbeat')self._scaleCursor=1 end end function ax:
_stopAuxQueues()for ay,az in self._espRetryConns do if az and az.Connected then
az:Disconnect()end end table.clear(self._espRetryConns)end function ax:_syncESP(
ay)local az=self._settings if az.ESP then local aA=ensureBundledModule('ESP')if
self._destroyed then return end if not az.ESP then if self._ESP then self._ESP:
Destroy()self._ESP=nil end return end if aA then if not self._ESP then self._ESP
=aA.new(self:_buildESPConfig())self:_syncESPLocalCharacter(self._localChar)if
self._running then self._ESP:Start()for aB in self._trackedTargets do if not
self._ESP:Track(aB,self._targetAnchors[aB],self._targetHumanoids[aB])then self:
_enqueueESPRetry(aB)end end end else self._ESP:SetOptions(self:_buildESPConfig()
)end else az.ESP=false end elseif self._ESP then self:_stopAuxQueues()self._ESP:
Destroy()self._ESP=nil end end function ax:_detachAllChams(ay)local az=self.
_CHAMS if not az then self._chamsActive=false return end if ay and type(az.
SetExternalTicker)=='function'then az.SetExternalTicker(false)end if ay and
type(az.SetOriginProvider)=='function'then az.SetOriginProvider(nil)end if self.
_chamsActive then if type(az.RemoveSource)=='function'then az.RemoveSource(self.
_chamsSourceKey)else for aA in self._trackedTargets do az.RemoveHighlight(aA,
self._chamsSourceKey)end end end self._chamsActive=false end function ax:
_syncChams(ay)local az=self._settings self._cachedChamsConfig=nil if az.CHAMS
then local aA=ensureBundledModule('CHAMS')if self._destroyed then return end if
az.CHAMS then if aA then self._CHAMS=aA if type(aA.SetOriginProvider)==
'function'then aA.SetOriginProvider(self._originProviderFn)end if type(aA.
SetExternalTicker)=='function'then aA.SetExternalTicker(true,self.
_wakeHeartbeatFn)end local aB=self:_buildChamsConfig()self._cachedChamsConfig=aB
if self._running and next(self._trackedTargets)~=nil then self._chamsActive=true
for aC in self._trackedTargets do if not aA.UpdateHighlight(aC,self.
_chamsSourceKey,aB)then aA.AddHighlight(aC,self._chamsSourceKey,aB,0,true,self.
_targetAnchors[aC])end end if type(aA.StepBudget)=='function'then aA.StepBudget(
self:_getLocalPosition(),true)end self:_syncHeartbeat()end return else az.CHAMS=
false end end end self:_detachAllChams(true)self:_syncHeartbeat()end function ax
:_restoreAllCachedLimbs()local ay=self._cacheList for az=self._cacheCount,1,-1
do local aA=ay[az]if aA and aA.Character then self:_restoreLimb(aA.Character,aA.
Limb)end end table.clear(self._playerCache)table.clear(ay)table.clear(self.
_cacheIndex)self._cacheCount=0 table.clear(aj)g._active=false disarmHooks()end
function ax:_teardownAllTargets()self:_restoreAllCachedLimbs()self:
_stopAuxQueues()if self._ESP then if type(self._ESP.ClearCharacters)=='function'
then self._ESP:ClearCharacters()else for ay in self._trackedTargets do self._ESP
:Untrack(ay)end end end self:_detachAllChams(false)table.clear(self.
_trackedTargets)table.clear(self._targetAnchors)table.clear(self.
_targetHumanoids)end function ax:_scheduleDirtyWork()if not self._running or
self._destroyed then return end if self._dirtyFlushAt==0 then self._dirtyFlushAt
=os.clock()+J end self:_syncHeartbeat()end function ax:_flushDirtyFlags()self.
_dirtyFlushAt=0 if self._dirtyESP then self._dirtyESP=false if self._settings.
ESP and not g.ESP then task.spawn(function()if not self._running or self.
_destroyed then return end local ay=beginElevated()pcall(self._syncESP,self)
endElevated(ay)self:_syncHeartbeat()end)else local ay=beginElevated()pcall(self.
_syncESP,self)endElevated(ay)end end if self._dirtyCHAMS then self._dirtyCHAMS=
false if self._settings.CHAMS and not g.CHAMS then task.spawn(function()if not
self._running or self._destroyed then return end local ay=beginElevated()pcall(
self._syncChams,self)endElevated(ay)self:_syncHeartbeat()end)else local ay=
beginElevated()pcall(self._syncChams,self)endElevated(ay)end end if self.
_dirtyCosmetic then self._dirtyCosmetic=false if self._cacheCount>0 then self.
_cosmeticCursor=1 else self._cosmeticCursor=0 end end end function ax:
_stepCosmeticSlice()local ay=self._cacheCount local az=self._cosmeticCursor if
az<=0 or ay==0 or az>ay then self._cosmeticCursor=0 return end local aA=self.
_cacheList local aB=self._settings.DYNAMIC_SCALE_ENABLED local aC=aB and self:
_getLocalPosition()or nil local aD=math.min(az+D-1,ay)local aE=beginElevated()
for aF=az,aD do local aG=aA[aF]if aG then local aH=aG.Limb if aH and aH.Parent
then self:_syncLimbProperties(aG,aH,false,aC)end end end endElevated(aE)if aD>=
self._cacheCount then self._cosmeticCursor=0 else self._cosmeticCursor=aD+1 end
end function ax:_drainPendingReenables(ay)local az=self._pendingReenables local
aA=#az if aA==0 then return end local aB=false local aC local aD=1 while aD<=aA
do local aE=az[aD]local aF=aE.limb if aF and aj[aF]then local aG=aj[aF]az[aD]=az
[aA]az[aA]=nil aA=aA-1 if type(aG)=='table'then local aH=aG._disabledConns if
not aH then aH={}aG._disabledConns=aH end local aI=aG._disabledConnSet if not aI
then aI=setmetatable({},{__mode='k'})aG._disabledConnSet=aI end local aJ=aE.
conns for aK=1,#aJ do local aL=aJ[aK]if not aI[aL]then aI[aL]=true aH[#aH+1]=aL
end end end else aE.framesLeft=(aE.framesLeft or 1)-1 if aE.framesLeft<=0 and ay
>=aE.dueAt then az[aD]=az[aA]az[aA]=nil aA=aA-1 if not aB then aB=true aC=
beginElevated()end local aG=aE.conns for aH=1,#aG do pcall(aG[aH].Enable,aG[aH])
end else aD=aD+1 end end end if aB then endElevated(aC)end end function ax:
_onHeartbeat(ay)local az=os.clock()self:_drainPendingReenables(az)if not self.
_running or self._destroyed then self:_syncHeartbeat()return end if self.
_dirtyFlushAt>0 and az>=self._dirtyFlushAt then self:_flushDirtyFlags()end if
self._cosmeticCursor>0 then self:_stepCosmeticSlice()end if self._settings.
DYNAMIC_SCALE_ENABLED and self._cacheCount>0 then self:_stepDynamicScale(ay)end
if self._chamsActive and self._CHAMS and type(self._CHAMS.NeedsBudgetStep)==
'function'and self._CHAMS.NeedsBudgetStep()and az>=self._nextChamsBudgetAt then
self._nextChamsBudgetAt=az+0.15 self._CHAMS.StepBudget(self:_getLocalPosition(),
false)end if self._manager and type(self._manager.HasPendingTickWork)==
'function'and self._manager:HasPendingTickWork()and az>=self._nextManagerStepAt
then self._nextManagerStepAt=az+0.25 local aA=beginElevated()self._manager:Step(
az)endElevated(aA)end self:_syncHeartbeat()end function ax:_initGameScript(ay)
local az=game.GameId local aA=af[az]if not aA or self._gameScriptFetched or self
._fetchingGameScript then return end self._fetchingGameScript=true task.spawn(
function()local aB=beginElevated()local aC=ensureGameScriptFn(az,ay)local aD=
false if type(aC)=='function'and not self._destroyed then aD=pcall(aC,self)end
endElevated(aB)self._fetchingGameScript=false if aD then self._gameScriptFetched
=true if self._destroyed then if type(self._customDestroy)=='function'then
pcall(self._customDestroy,self)end return end if self._running and self.
_customSetup and not self._runningCustomSetup then self._runningCustomSetup=true
local aE=beginElevated()pcall(self._customSetup,self)endElevated(aE)self.
_runningCustomSetup=false end elseif self._destroyed and type(self.
_customDestroy)=='function'then pcall(self._customDestroy,self)end end)end
function ax:_runGameScriptIfNeeded()local ay=game.GameId local az=af[ay]if not
az then return end if self._customSetup then if self._runningCustomSetup or not
self._running or self._destroyed then return end local aA=self._runId task.
spawn(function()if not self._running or self._destroyed or self._runId~=aA or
self._runningCustomSetup then return end self._runningCustomSetup=true local aB=
beginElevated()pcall(self._customSetup,self)endElevated(aB)self.
_runningCustomSetup=false end)return end self:_initGameScript()end function ax:
_syncAllSizeWatchdogs(ay)local az=self._cacheList for aA=1,self._cacheCount do
local aB=az[aA]if aB then local aC=aB.Limb if aC and aC.Parent then
syncSizeWatchdog(aB,aC,ay)end end end end function ax:_stepDynamicScale(ay)if
not self._running or self._destroyed then return end local az=self._cacheCount
if az==0 then return end local aA=self._cacheList local aB=self._dynamicInterval
self._nextDynamicUpdate=self._nextDynamicUpdate+ay local aC=self._scaleCursor
local aD if aC==1 then if self._nextDynamicUpdate<aB then return end self.
_nextDynamicUpdate=aB>0 and(self._nextDynamicUpdate%aB)or 0 aD=self:
_getLocalPosition()if not aD then return end else aD=self:_getLocalPosition()if
not aD then self._scaleCursor=1 return end end local aE=math.min(aC+E-1,az)local
aF=false local aG local aH=0 local aI=aE for aJ=aC,aE do local aK=aA[aJ]local aL
=aK and aK.Limb if aL and aL.Parent and aK._maxDistSq then local aM=aK.
_scaleStep local aN=evalDynamicStep(aK,aL.Position,aD)if aN~=aM then local aO,aP
=stepToSizeAndBound(aK,aN)if aO then if not aF then aF=true aG=beginElevated()
end writeLimbSize(aK,aL,aO,aP,aN)aH=aH+1 if aH>=F then aI=aJ break end end end
end end if aF then endElevated(aG)end self._scaleCursor=aI>=az and 1 or(aI+1)end
function ax:_resolveTargetLabel(ay)local az=self._trackedTargets[ay]if az~=nil
then if az~=false and typeof(az)=='Instance'then return az.Name end return ay.
Name end if self._manager and type(self._manager.GetPlayerFromCharacter)==
'function'then local aA=self._manager:GetPlayerFromCharacter(ay)if aA and
typeof(aA)=='Instance'then return aA.Name end end return ay.Name end
local function syncTogglesInto(ay,az,aA)local aB=type(aA)=='table'ay.Box=aB and(
az.ESP_BOX and aA.Box)or false ay.Box3D=aB and(az.ESP_BOX3D and aA.Box3D)or
false ay.Tracer=aB and(az.ESP_TRACER and aA.Tracer)or false ay.Skeleton=aB and(
az.ESP_SKELETON and aA.Skeleton)or false ay.Health=aB and(az.ESP_HEALTH and aA.
Health)or false ay.Label=aB and(az.ESP_LABEL and aA.Label)or false end function
ax:_buildESPConfig()local ay=self._settings local az=self._espConfigCache if not
az then az={AutoUntrackMissing=false,LOD={},Flags={Near={},Medium={},Far={}}}
self._espConfigCache=az end az.Color=ay.ESP_COLOR az.Box3DColor=ay.
ESP_BOX3D_COLOR az.HealthColor=ay.ESP_HEALTH_COLOR az.EmptyColor=ay.
ESP_EMPTY_COLOR az.SkeletonColor=ay.ESP_SKELETON_COLOR az.TextColor=ay.
ESP_TEXT_COLOR az.TextSize=ay.ESP_TEXT_SIZE az.ShowDistance=ay.ESP_DISTANCE az.
UseOffscreenPoint=ay.ESP_OFFSCREEN_POINT az.OffscreenMaxDistance=ay.
ESP_OFFSCREEN_MAX_DISTANCE az.FilterLocalCharacter=ay.ESP_FILTER_LOCAL az.
TextResolver=ay.ESP_TEXT_RESOLVER or self._defaultTextResolver az.CanDraw=ay.
ESP_CAN_DRAW az.HealthResolver=ay.ESP_HEALTH_RESOLVER az.SkeletonResolver=ay.
ESP_SKELETON_RESOLVER az.BBoxResolver=ay.ESP_BBOX_RESOLVER az.RootResolver=ay.
ESP_ROOT_RESOLVER az.LimbBoundsResolver=ay.ESP_LIMB_BOUNDS_RESOLVER az.
TracerOrigin=ay.ESP_TRACER_ORIGIN local aA=az.LOD aA.MaxDistance=ay.
ESP_MAX_DISTANCE aA.NearDistance=ay.ESP_NEAR_DISTANCE aA.MediumDistance=ay.
ESP_MEDIUM_DISTANCE aA.OcclusionEnabled=ay.ESP_OCCLUSION aA.OcclusionFrequency=
ay.ESP_OCCLUSION_FREQUENCY syncTogglesInto(az.Flags.Near,ay,ay.ESP_NEAR_FLAGS)
syncTogglesInto(az.Flags.Medium,ay,ay.ESP_MEDIUM_FLAGS)syncTogglesInto(az.Flags.
Far,ay,ay.ESP_FAR_FLAGS)return az end function ax:_buildChamsConfig()local ay=
self._settings return{FillColor=ay.CHAMS_FILL_COLOR,OutlineColor=ay.
CHAMS_OUTLINE_COLOR,FillTransparency=ay.CHAMS_FILL_TRANSPARENCY,
OutlineTransparency=ay.CHAMS_OUTLINE_TRANSPARENCY,DepthMode=ay.
CHAMS_ALWAYS_ON_TOP and Enum.HighlightDepthMode.AlwaysOnTop or Enum.
HighlightDepthMode.Occluded}end function ax:_buildManagerConfig()local ay=self.
_settings local az={ON_CHARACTER_ADDED=function(az,aA,aB,aC)self:_onTargetAdded(
az,aA,aB,aC)end,ON_CHARACTER_REMOVING=function(az,aA)self:_onTargetRemoved(aA)
end,ON_NPC_ADDED=function(az,aA,aB)self:_onTargetAdded(nil,az,aA,aB)end,
ON_NPC_REMOVING=function(az)self:_onTargetRemoved(az)end,ON_LIMB_READY=function(
az,aA,aB)self:_applyLimbs(az,aA,aB)end,ON_LIMB_LOST=function(az,aA,aB)self:
_removeLimbs(az,aA,aB)end,ON_TARGET_REVIVED=function(az,aA,aB,aC)self:
_onTargetRevived(az,aA,aB,aC)end}for aA,aB in ag do if aB.manager then az[aB.
manager]=ay[aA]end end return az end function ax:_syncDirectoriesFromManager()
local ay=self._manager:GetDirectories()if type(ay)=='table'then self._settings.
NPC_DIRECTORIES=table.clone(ay)end end function ax.new(ay)local az=
beginElevated()local aA=(g._createEpoch or 0)+1 g._createEpoch=aA
terminateExisting()local aB=mergeSettings(ay)local aC=prefetchRemoteModules()if
az==nil then az=beginElevated()end if g._createEpoch~=aA then endElevated(az)
return false end local aD=ensureBundledModule('MANAGER')if g._createEpoch~=aA or
not aD or not aD.Manager then endElevated(az)return false end terminateExisting(
)local aE={}g.playerCache=aE g.targetLimbName=aB.TARGET_LIMB local aF local aG=
setmetatable({_settings=aB,_limbSizeVec=resolveSizeVector(aB.LIMB_SIZE),
_dynamicInterval=resolveUpdateInterval(aB.DYNAMIC_SCALE_UPDATE_RATE),
_playerCache=aE,_trackedTargets={},_targetAnchors={},_targetHumanoids={},
_cacheCount=0,_cacheList={},_cacheIndex={},_manager=nil,_managerModule=aD,_conns
=aD.ConnectionManager.new(),_ESP=nil,_espConfigCache=nil,_CHAMS=nil,_chamsActive
=false,_cachedChamsConfig=nil,_originProviderFn=nil,_running=false,_destroyed=
false,_runId=0,_dirtyCosmetic=false,_dirtyESP=false,_dirtyCHAMS=false,
_suppressOnLimbLost=false,_dirtyFlushAt=0,_cosmeticCursor=0,_nextChamsBudgetAt=0
,_nextManagerStepAt=0,_pendingReenables={},_hbActive=false,_wakeHeartbeatFn=nil,
_gameScriptFetched=false,_fetchingGameScript=false,_runningCustomSetup=false,
_customSetup=nil,_customCleanup=nil,_customDestroy=nil,_customHitboxMode=false,
_customHitboxSync=nil,_nextDynamicUpdate=0,_scaleCursor=1,_espRetryConns={},
_customLocalChar=nil,_sampleChar=nil,_fallbackRefBindable=nil,
ReferenceCharacterChanged=nil,_localChar=nil,_localHRP=nil,_chamsSourceKey=
nextChamsSourceKey(),_defaultTextResolver=nil,_terminateFn=nil},ax)aG.
_defaultTextResolver=function(aH)return aG:_resolveTargetLabel(aH)end aG.
_originProviderFn=function()return aG:_getLocalPosition()end aG._wakeHeartbeatFn
=function()aG:_syncHeartbeat()end local aH=aD.Manager.new(aG:
_buildManagerConfig())aG._manager=aH if type(aH.SetExternalPoller)=='function'
then aH:SetExternalPoller(true,aG._wakeHeartbeatFn)end local aI=function()aG:
Destroy()end aG._terminateFn=aI g.terminate=aI if type(aH.
OnReferenceCharacterChanged)=='function'then aG.ReferenceCharacterChanged=aH.
ReferenceCharacterChanged aG._conns:Connect(aH.ReferenceCharacterChanged,
function()aG:_updateLocalCharacter()end,'MgrRef')else aF=Instance.new(
'BindableEvent')aG._fallbackRefBindable=aF aG.ReferenceCharacterChanged=aF.Event
end aG:_updateLocalCharacter()aG:_initGameScript(aC)if aG._settings.ESP or aG.
_settings.CHAMS then task.spawn(function()task.wait()if aG._destroyed or g.
_createEpoch~=aA then return end local aJ=beginElevated()if aG._settings.ESP
then aG:_syncESP(aC)end if not aG._destroyed and g._createEpoch==aA and aG.
_settings.CHAMS then task.wait()if not aG._destroyed and g._createEpoch==aA then
aG:_syncChams(aC)end end endElevated(aJ)end)end endElevated(az)return aG end
function ax:IsRunning()return self._running and not self._destroyed end function
ax:SetLocalCharacter(ay)if self._destroyed then return end if ay~=nil and(
typeof(ay)~='Instance'or not ay.Parent)then ay=nil end self._customLocalChar=ay
if self._manager and type(self._manager.SetLocalCharacter)=='function'then local
az=beginElevated()self._manager:SetLocalCharacter(ay)endElevated(az)end self:
_updateLocalCharacter()if self._fallbackRefBindable and ay then self.
_fallbackRefBindable:Fire(ay)end end function ax:GetLocalCharacter()if self.
_destroyed then return nil end local ay=self._localChar if ay and ay.Parent then
return ay end self:_updateLocalCharacter()return self._localChar end function ax
:SetSampleCharacter(ay)if self._destroyed then return end if ay~=nil and(typeof(
ay)~='Instance'or not ay.Parent)then ay=nil end self._sampleChar=ay if self.
_manager and type(self._manager.SetSampleCharacter)=='function'then local az=
beginElevated()self._manager:SetSampleCharacter(ay)endElevated(az)elseif self.
_fallbackRefBindable and not self._localChar and ay then self.
_fallbackRefBindable:Fire(ay)end end function ax:GetReferenceCharacter()if self.
_destroyed then return nil end if self._manager and type(self._manager.
GetReferenceCharacter)=='function'then local ay=self._manager:
GetReferenceCharacter()if ay and ay.Parent then return ay end end local ay=self:
GetLocalCharacter()if ay and ay.Parent then return ay end if self._sampleChar
and self._sampleChar.Parent then return self._sampleChar end for az in self.
_trackedTargets do if az and az.Parent then return az end end return nil end
function ax:OnReferenceCharacterChanged(ay)if self._destroyed or type(ay)~=
'function'then return nil end if self._manager and type(self._manager.
OnReferenceCharacterChanged)=='function'then return self._manager:
OnReferenceCharacterChanged(ay)end if self._fallbackRefBindable then return self
._fallbackRefBindable.Event:Connect(ay)end return nil end function ax:Start()if
self._destroyed or self._running then return end local ay=beginElevated()self.
_running=true self._runId=self._runId+1 self._dirtyCosmetic=false self:
_updateLocalCharacter()if self._dirtyESP then self._dirtyESP=false self:
_syncESP()end if self._dirtyCHAMS then self._dirtyCHAMS=false self:_syncChams()
end if not self._running or self._destroyed then endElevated(ay)return end self.
_manager:Start()if self._ESP and self._settings.ESP then self._ESP:Start()end
self._nextDynamicUpdate=self._dynamicInterval if self._settings.CHAMS and self.
_CHAMS and type(self._CHAMS.SetOriginProvider)=='function'then self._CHAMS.
SetOriginProvider(self._originProviderFn)end if self._settings.CHAMS and self.
_CHAMS and type(self._CHAMS.SetExternalTicker)=='function'then self._CHAMS.
SetExternalTicker(true,self._wakeHeartbeatFn)end self:_runGameScriptIfNeeded()if
self._dirtyCosmetic or self._dirtyESP or self._dirtyCHAMS then self:
_scheduleDirtyWork()else self:_syncHeartbeat()end endElevated(ay)end function ax
:Stop()if self._destroyed or not self._running then return end self._running=
false self._runId=self._runId+1 local ay=beginElevated()if type(self.
_customCleanup)=='function'then pcall(self._customCleanup,self)end self.
_dirtyFlushAt=0 self._cosmeticCursor=0 self._scaleCursor=1 self:_stopAuxQueues()
self._suppressOnLimbLost=true self._manager:Stop()self._suppressOnLimbLost=false
if self._ESP then self._ESP:Stop()end self:_teardownAllTargets()if self._CHAMS
then if type(self._CHAMS.SetExternalTicker)=='function'then self._CHAMS.
SetExternalTicker(false)end if type(self._CHAMS.SetOriginProvider)=='function'
then self._CHAMS.SetOriginProvider(nil)end end self:_syncHeartbeat()endElevated(
ay)end function ax:Toggle(ay)if self._destroyed then return end if type(ay)==
'boolean'then if ay then self:Start()else self:Stop()end else if self._running
then self:Stop()else self:Start()end end end function ax:SetDynamicScale(ay,az)
if self._destroyed then return end local aA=beginElevated()ay=not not ay local
aB=self._settings local aC=aB.DYNAMIC_SCALE_ENABLED aB.DYNAMIC_SCALE_ENABLED=ay
if az~=nil then aB.DYNAMIC_SCALE_RANGE_MULT=tonumber(az)or aB.
DYNAMIC_SCALE_RANGE_MULT end self._scaleCursor=1 self._nextDynamicUpdate=self.
_dynamicInterval if ay then local aD=aB.DYNAMIC_SCALE_RANGE_MULT or 1 local aE=
self._cacheList for aF=1,self._cacheCount do recalcEntryDistFields(aE[aF],aD)end
else local aD=self._cacheList for aE=1,self._cacheCount do local aF=aD[aE]local
aG=aF.Limb local aH=aF.BaseTargetSize if aG and aG.Parent and aH then
writeLimbSize(aF,aG,aH,'max',G)end aF._maxDistSq=nil aF._minDistSq=nil aF.
_rangeInvSq=nil aF._scaleStep=nil end end if ay~=aC then self:
_syncAllSizeWatchdogs(ay)end self:_syncHeartbeat()endElevated(aA)end function ax
:_syncCustomHitboxState()if not self._customHitboxMode then return end if type(
self._customHitboxSync)=='function'then pcall(self._customHitboxSync,self)end if
self._ESP and type(self._ESP._resetBoundsCache)=='function'then self._ESP:
_resetBoundsCache()end end function ax:Set(ay,az)if self._destroyed then return
end local aA=ag[ay]if not aA then return end local aB=self._settings if ay==
'DYNAMIC_SCALE_ENABLED'then local aC=not not az if aB.DYNAMIC_SCALE_ENABLED==aC
then return end self:SetDynamicScale(aC)return end if ay=='LIMB_SIZE'then local
aC=resolveSizeVector(az)aB[ay]=az if aC==self._limbSizeVec then return end self.
_limbSizeVec=aC if self._customHitboxMode then local aD=beginElevated()self:
_syncCustomHitboxState()endElevated(aD)return end self._dirtyCosmetic=true self:
_scheduleDirtyWork()return end if V[ay]and type(az)=='number'then az=math.clamp(
az,0,1)end if aA.merge then if type(az)~='table'then return end if type(aB[ay])
~='table'then aB[ay]={}end local aC=false for aD,aE in az do if aB[ay][aD]~=aE
then aB[ay][aD]=aE aC=true end end if not aC then return end elseif type(az)==
'table'then if tablesShallowEqual(aB[ay],az)then return end aB[ay]=t(az)else if
aB[ay]==az then return end aB[ay]=az end local aC=aA.kind if aC=='manager'then
local aD=beginElevated()if ay=='TARGET_LIMB'then g.targetLimbName=az if self.
_running and self._cacheCount>0 then self:_restoreAllCachedLimbs()end self:
_syncCustomHitboxState()end self._manager:Set(aA.manager,aB[ay])if ay==
'PLAYER_ENABLED'then self:_syncCustomHitboxState()end if(ay=='PLAYER_ENABLED'or
ay=='NPC_ENABLED')and not aB[ay]then local aE=(ay=='PLAYER_ENABLED')local aF for
aG,aH in self._trackedTargets do local aI=(aH~=false)if aI==aE then if not aF
then aF={}end aF[#aF+1]=aG end end if aF then for aG=1,#aF do self:
_onTargetRemoved(aF[aG])end end end endElevated(aD)return elseif aC=='dynamic'
then if ay=='DYNAMIC_SCALE_RANGE_MULT'then local aD=tonumber(az)or 1 aB[ay]=aD
if aB.DYNAMIC_SCALE_ENABLED then local aE=self._cacheList for aF=1,self.
_cacheCount do recalcEntryDistFields(aE[aF],aD)end self._nextDynamicUpdate=self.
_dynamicInterval end elseif ay=='DYNAMIC_SCALE_UPDATE_RATE'then self.
_dynamicInterval=resolveUpdateInterval(az)end return elseif aC=='esp'then local
aD=W[ay]if aD and self._ESP and aB.ESP then self._ESP:Set(aD,aB[ay])return end
self._dirtyESP=true elseif aC=='chams'then self._dirtyCHAMS=true else self.
_dirtyCosmetic=true end self:_scheduleDirtyWork()end function ax:Get(ay)local az
=self._settings[ay]return type(az)=='table'and t(az)or az end function ax:
_callManager(ay,...)if self._destroyed or not self._manager then return nil end
local az=self._manager[ay]if type(az)~='function'then return nil end local aA=
beginElevated()local aB=az(self._manager,...)endElevated(aA)return aB end
function ax:AddDirectory(ay)self:_callManager('AddDirectory',ay)if not self.
_destroyed then local az=beginElevated()self:_syncDirectoriesFromManager()
endElevated(az)end end function ax:RemoveDirectory(ay)self:_callManager(
'RemoveDirectory',ay)if not self._destroyed then local az=beginElevated()self:
_syncDirectoriesFromManager()endElevated(az)end end function ax:GetDirectories()
local ay=self:_callManager('GetDirectories')return type(ay)=='table'and table.
clone(ay)or{}end function ax:RegisterPlayerCharacter(ay,az)self:_callManager(
'RegisterPlayerCharacter',ay,az)end function ax:UnregisterPlayerCharacter(ay,az)
self:_callManager('UnregisterPlayerCharacter',ay,az)end function ax:
SetTargetDead(ay,az)self:_callManager('SetTargetDead',ay,az)end function ax:
ReevaluateNPC(ay)self:_callManager('ReevaluateNPC',ay)end function ax:
ReevaluatePlayerFilters()self:_callManager('ReevaluatePlayerFilters')end
function ax:NewConnectionManager()local ay=self._managerModule return ay and ay.
ConnectionManager.new()or nil end function ax:NormalizeDirectoryPath(ay)local az
=self._managerModule return az and az.NormalizeDirectoryPath(ay)or tostring(ay
or'')end function ax:IsLiveInstance(ay)local az=self._managerModule if az and az
.IsLiveInstance then return az.IsLiveInstance(ay)end return typeof(ay)==
'Instance'and ay.Parent~=nil and ay:IsDescendantOf(game)end function ax:Destroy(
)if self._destroyed then return end self:Stop()self._destroyed=true local ay=
beginElevated()if type(self._customDestroy)=='function'then pcall(self.
_customDestroy,self)end if self._conns then self._conns:Destroy()end self.
_hbActive=false if#self._pendingReenables>0 then local az=table.clone(self.
_pendingReenables)table.clear(self._pendingReenables)if task.delay then task.
delay(O,flushReenableBatches,az)else flushReenableBatches(az)end end if self.
_fallbackRefBindable then self._fallbackRefBindable:Destroy()self.
_fallbackRefBindable=nil end self.ReferenceCharacterChanged=nil self:
_detachAllChams(true)self._cachedChamsConfig=nil self._CHAMS=nil if self._ESP
then self._ESP:Destroy()self._ESP=nil end if self._manager then if type(self.
_manager.SetExternalPoller)=='function'then self._manager:SetExternalPoller(
false)end if type(self._manager.Destroy)=='function'then self._manager:Destroy()
end self._manager=nil end if g.playerCache==self._playerCache then g.playerCache
=nil g.targetLimbName=nil end if g.terminate==self._terminateFn then g.terminate
=nil end endElevated(ay)end if g._lpWaitConn and g._lpWaitConn.Connected then g.
_lpWaitConn:Disconnect()end g._lpWaitConn=nil if not f then local ay ay=c:
GetPropertyChangedSignal('LocalPlayer'):Connect(function()f=c.LocalPlayer if f
and ay then ay:Disconnect()if g._lpWaitConn==ay then g._lpWaitConn=nil end ay=
nil end end)g._lpWaitConn=ay end return setmetatable(ax,{__call=function(ay,az)
return ax.new(az)end})