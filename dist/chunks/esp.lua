local require=...;local a=type(cloneref)=='function'and cloneref or function(a)return a end local
b=type(getgenv)=='function'and getgenv()or _G local c=a(game:GetService(
'Players'))local d=a(game:GetService('RunService'))local e=a(game:GetService(
'UserInputService'))local f=a(game:GetService('Workspace'))local g=require(
'util')local h={{-1,-1,-1},{-1,1,-1},{-1,1,1},{-1,-1,1},{1,-1,-1},{1,1,-1},{1,1,
1},{1,-1,1}}local i=c.LocalPlayer local j local function getLimbBlockedMap()if j
then return j end local k=b.limbExtenderData local l=k and k.limbBlocked if l
then j=l end return l end local function getPlayerCache()local k=b.
limbExtenderData return k and k.playerCache or nil end local k=Color3.fromRGB(0,
0,0)local l=Color3.fromRGB(15,15,15)local m=Vector3.new(4,5.5,2)local n=0.48
local o=90 local p=320 local q=13 local r=6 local s=1 local t=2 local u=3 local
v=120 local w=1.6666666666666665E-2 local x=0.011 local y=0.0055 local z=0.0095
local A=0.019 local B={'Head','Torso','UpperTorso','LowerTorso',
'HumanoidRootPart'}local C=(function()local C,D=pcall(function()return Drawing.
Fonts end)if C and type(D)=='table'then return D.Plex or D.UI or 2 end return 2
end)()local D={MaxDistance=500,NearDistance=100,MediumDistance=250,
OcclusionEnabled=true,OcclusionFrequency=4}local E={Near={Box=true,Tracer=true,
Skeleton=true,Health=true,Label=true,Box3D=false},Medium={Box=true,Tracer=true,
Skeleton=false,Health=true,Label=true,Box3D=false},Far={Box=true,Tracer=true,
Skeleton=false,Health=false,Label=false,Box3D=false}}local F={R15={{'Head',
'UpperTorso'},{'UpperTorso','LowerTorso'},{'UpperTorso','LeftUpperArm'},{
'LeftUpperArm','LeftLowerArm'},{'LeftLowerArm','LeftHand'},{'UpperTorso',
'RightUpperArm'},{'RightUpperArm','RightLowerArm'},{'RightLowerArm','RightHand'}
,{'LowerTorso','LeftUpperLeg'},{'LeftUpperLeg','LeftLowerLeg'},{'LeftLowerLeg',
'LeftFoot'},{'LowerTorso','RightUpperLeg'},{'RightUpperLeg','RightLowerLeg'},{
'RightLowerLeg','RightFoot'}},R6={{'Head','Torso'},{'Torso','Left Arm'},{'Torso'
,'Right Arm'},{'Torso','Left Leg'},{'Torso','Right Leg'}}}local G={Enabled=true,
Color=Color3.fromRGB(255,50,50),Box3DColor=Color3.fromRGB(255,50,50),HealthColor
=Color3.fromRGB(9,255,0),EmptyColor=Color3.fromRGB(255,0,0),SkeletonColor=Color3
.fromRGB(255,157,0),TextColor=Color3.fromRGB(255,255,255),TextSize=16,
ShowDistance=false,UseOffscreenPoint=true,OffscreenMaxDistance=500,
FilterLocalCharacter=true,AutoUntrackMissing=true,LOD=D,Flags=E,SkeletonMaps=F,
CanDraw=nil,HealthResolver=nil,SkeletonResolver=nil,BBoxResolver=nil,
RootResolver=nil,LimbBoundsResolver=nil,TracerOrigin=nil,MaxInitPerFrame=10,
MaxOcclusionChecksPerFrame=15,TracerOnOffscreen=false,TextResolver=function(G)
return G.Name end}local H=g.CloneDeep local I=g.ResolveCharacterRoot local 
function mergeDeep(J,K)for L,M in K do if type(M)=='table'and type(J[L])==
'table'then mergeDeep(J[L],M)else J[L]=M end end return J end local function 
computeUnextendedBBoxSize(J,K)for L=1,#B do local M=J:FindFirstChild(B[L])if M
and M:IsA('BasePart')then return m end end local L=getLimbBlockedMap()if not L
then local M,N=J:GetBoundingBox()if N and N.Magnitude>0.1 and N.Magnitude<60
then return N end return m end local M=K and K.CFrame or J:GetPivot()if not M or
type(M.PointToObjectSpace)~='function'then return m end local N=J:
GetDescendants()local O=false local P,Q,R=math.huge,math.huge,math.huge local S,
T,U=-math.huge,-math.huge,-math.huge local V=0 for W=1,#N do local X=N[W]if X:
IsA('BasePart')then local Y=L[X]if Y then O=true end if not X:
FindFirstAncestorWhichIsA('Accoutrement')and not X:FindFirstAncestorWhichIsA(
'Tool')then local Z=(Y and Y.OriginalSize)or X.Size local _=M:
PointToObjectSpace(X.Position)local aa,ab,ac=Z.X*0.5,Z.Y*0.5,Z.Z*0.5 if _.X-aa<P
then P=_.X-aa end if _.Y-ab<Q then Q=_.Y-ab end if _.Z-ac<R then R=_.Z-ac end if
_.X+aa>S then S=_.X+aa end if _.Y+ab>T then T=_.Y+ab end if _.Z+ac>U then U=_.Z+
ac end V=V+1 end end end if not O then local aa,ab=J:GetBoundingBox()if ab and
ab.Magnitude>0.1 and ab.Magnitude<60 then return ab end return m end if V>0 then
local aa=Vector3.new(math.clamp(S-P,0.5,40),math.clamp(T-Q,0.5,40),math.clamp(U-
R,0.5,40))if aa.Magnitude>0.1 and aa.Magnitude<60 then return aa end end return
m end local aa={Line='Line',HealthBg='Line',HealthFill='Line',Text='Text',
BoxOutline='Square',BoxInline='Square',Triangle='Triangle',ArrowOutline=
'Triangle'}local function setDrawingZIndex(ab,ac)ab.ZIndex=ac end local function 
setDrawingFont(ab,ac)ab.Font=ac end local function removeDrawingRaw(ab)ab:
Remove()end local function destroyDrawingRaw(ab)ab:Destroy()end local function 
setZIndexSafe(ab,ac)pcall(setDrawingZIndex,ab,ac)end local function 
createDrawingSlot(ab)local ac=aa[ab]or ab local J,K=pcall(Drawing.new,ac)if not
J or not K then return nil end local L if ab=='Text'then K.Center=true K.Outline
=true pcall(setDrawingFont,K,C)setZIndexSafe(K,u)elseif ab=='Line'then K.
Thickness=1 setZIndexSafe(K,t)elseif ab=='HealthBg'then K.Thickness=3 K.Color=l
L=l setZIndexSafe(K,s)elseif ab=='HealthFill'then K.Thickness=1 setZIndexSafe(K,
t)elseif ab=='BoxOutline'then K.Filled=false K.Thickness=3 K.Color=k L=k
setZIndexSafe(K,s)elseif ab=='BoxInline'then K.Filled=false K.Thickness=1
setZIndexSafe(K,t)elseif ab=='Triangle'then K.Filled=true K.Thickness=1
setZIndexSafe(K,t)elseif ab=='ArrowOutline'then K.Filled=false K.Thickness=2 K.
Color=k L=k setZIndexSafe(K,s)end K.Visible=false return{raw=K,vis=false,col=L,
x1=-999999,y1=-999999,x2=-999999,y2=-999999,x3=-999999,y3=-999999,size=-1,txt=
nil}end local function setSlotLine(ab,ac,J,K,L,M,N,O)local P=ab.raw if ab.x1~=ac
or ab.y1~=J then ab.x1=ac ab.y1=J P.From=K or Vector2.new(ac,J)end if ab.x2~=L
or ab.y2~=M then ab.x2=L ab.y2=M P.To=N or Vector2.new(L,M)end if O and ab.col~=
O then ab.col=O P.Color=O end if not ab.vis then ab.vis=true P.Visible=true end
end local function setSlotLineCached(ab,ac,J,K,L,M,N,O,P)local Q=ab.raw if ab.x1
~=ac or ab.y1~=J then local R=K[L]if not R then R=Vector2.new(ac,J)K[L]=R end ab
.x1=ac ab.y1=J Q.From=R end if ab.x2~=M or ab.y2~=N then local R=K[O]if not R
then R=Vector2.new(M,N)K[O]=R end ab.x2=M ab.y2=N Q.To=R end if P and ab.col~=P
then ab.col=P Q.Color=P end if not ab.vis then ab.vis=true Q.Visible=true end
end local function setSlotSquare(ab,ac,J,K,L,M,N,O)local P=ab.raw if ab.x1~=ac
or ab.y1~=J then ab.x1=ac ab.y1=J P.Position=K or Vector2.new(ac,J)end if ab.x2
~=L or ab.y2~=M then ab.x2=L ab.y2=M P.Size=N or Vector2.new(L,M)end if O and ab
.col~=O then ab.col=O P.Color=O end if not ab.vis then ab.vis=true P.Visible=
true end end local function setSlotTriangle(ab,ac,J,K,L,M,N,O,P,Q,R)local S=ab.
raw if ab.x1~=ac or ab.y1~=J then ab.x1=ac ab.y1=J S.PointA=K or Vector2.new(ac,
J)end if ab.x2~=L or ab.y2~=M then ab.x2=L ab.y2=M S.PointB=N or Vector2.new(L,M
)end if ab.x3~=O or ab.y3~=P then ab.x3=O ab.y3=P S.PointC=Q or Vector2.new(O,P)
end if R and ab.col~=R then ab.col=R S.Color=R end if not ab.vis then ab.vis=
true S.Visible=true end end local function setSlotText(ab,ac,J,K,L,M)local N=ab.
raw if ab.txt~=ac then ab.txt=ac N.Text=ac end if M and ab.col~=M then ab.col=M
N.Color=M end if ab.size~=L then ab.size=L N.Size=L end if ab.x1~=J or ab.y1~=K
then ab.x1=J ab.y1=K N.Position=Vector2.new(J,K)end if not ab.vis then ab.vis=
true N.Visible=true end end local function destroyDrawingObject(ab)if not ab
then return end local ac=pcall(removeDrawingRaw,ab)if not ac then pcall(
destroyDrawingRaw,ab)end end local ab={'Line','HealthBg','HealthFill','Text',
'BoxOutline','BoxInline','Triangle','ArrowOutline'}local ac={}ac.__index=ac
function ac.new()local J={}for K=1,#ab do J[ab[K] ]={}end return setmetatable({
_free=J},ac)end function ac:Acquire(J)local K=self._free[J]local L=K and#K or 0
if L>0 then local M=K[L]K[L]=nil return M end return createDrawingSlot(J)end
function ac:Release(J,K)if not K then return end if K.vis then K.vis=false K.raw
.Visible=false end local L=self._free[J]if L then L[#L+1]=K end end function ac:
Destroy()local J=self._free for K=1,#ab do local L=J[ab[K] ]if L then for M=1,#L
do local N=L[M]if N then destroyDrawingObject(N.raw)end end table.clear(L)end
end end local function newTargetDraw()return{visible=false,boxOutline=nil,
boxInline=nil,box3DLines=nil,box3DUsed=0,tracer=nil,healthBg=nil,healthFill=nil,
label=nil,distLabel=nil,arrowOutline=nil,arrowFill=nil,skelLines=nil,skelUsed=0}
end local function hideSlot(J)if J and J.vis then J.vis=false J.raw.Visible=
false end end local function hide2DBox(J)hideSlot(J.boxOutline)hideSlot(J.
boxInline)end local function hide3DBox(J)local K=J.box3DLines local L=J.
box3DUsed if K and L>0 then for M=1,L do hideSlot(K[M])end end J.box3DUsed=0 end
local function hideArrow(J)hideSlot(J.arrowOutline)hideSlot(J.arrowFill)end
local function hideSkeleton(J)local K=J.skelLines local L=J.skelUsed if K and L>
0 then for M=1,L do hideSlot(K[M])end end J.skelUsed=0 end local function 
hideTargetDraw(J)if not J or not J.visible then return end J.visible=false
hide2DBox(J)hide3DBox(J)hideSlot(J.tracer)hideSlot(J.healthBg)hideSlot(J.
healthFill)hideSlot(J.label)hideSlot(J.distLabel)hideArrow(J)hideSkeleton(J)end
local function releaseTargetDraw(J,K)if not K then return end K.visible=false if
K.boxOutline then J:Release('BoxOutline',K.boxOutline)K.boxOutline=nil end if K.
boxInline then J:Release('BoxInline',K.boxInline)K.boxInline=nil end if K.
box3DLines then local L=K.box3DLines for M=1,#L do J:Release('Line',L[M])end K.
box3DLines=nil end K.box3DUsed=0 if K.tracer then J:Release('Line',K.tracer)K.
tracer=nil end if K.healthBg then J:Release('HealthBg',K.healthBg)K.healthBg=nil
end if K.healthFill then J:Release('HealthFill',K.healthFill)K.healthFill=nil
end if K.label then J:Release('Text',K.label)K.label=nil end if K.distLabel then
J:Release('Text',K.distLabel)K.distLabel=nil end if K.arrowOutline then J:
Release('ArrowOutline',K.arrowOutline)K.arrowOutline=nil end if K.arrowFill then
J:Release('Triangle',K.arrowFill)K.arrowFill=nil end if K.skelLines then local L
=K.skelLines for M=1,#L do J:Release('Line',L[M])end K.skelLines=nil end K.
skelUsed=0 end local J={}local K={}local function buildBoneGraphFromMap(L,M,N)
local O={}local P={}if not M then return O,P end if not N then table.clear(J)
local Q=L:GetChildren()for R=1,#Q do local S=Q[R]if S:IsA('BasePart')then J[S.
Name]=S end end end table.clear(K)local Q=0 local R=0 for S=1,#M do local T=M[S]
local U=T[1]local V=T[2]local W=J[U]if not W then local X=L:FindFirstChild(U,
true)if X and X:IsA('BasePart')then W=X J[U]=X end end local X=J[V]if not X then
local Y=L:FindFirstChild(V,true)if Y and Y:IsA('BasePart')then X=Y J[V]=Y end
end if W and X then local Y=K[W]if not Y then R=R+1 Y=R O[R]=W K[W]=Y end local
Z=K[X]if not Z then R=R+1 Z=R O[R]=X K[X]=Z end P[Q+1]=Y P[Q+2]=Z Q=Q+2 end end
table.clear(K)return O,P end local function resolveBoneGraphForModel(L,M,N,O)if
type(O)=='function'then local P,Q,R=pcall(O,L,M)if P and type(Q)=='table'and
type(R)=='table'and#Q>0 then return Q,R end end if not N then return{},{}end
table.clear(J)local P=L:GetChildren()for Q=1,#P do local R=P[Q]if R:IsA(
'BasePart')then J[R.Name]=R end end local Q,R if M and N[M.RigType.Name]then Q,R
=buildBoneGraphFromMap(L,N[M.RigType.Name],true)table.clear(J)return Q,R end Q,R
=buildBoneGraphFromMap(L,N.R15,true)if#R==0 then Q,R=buildBoneGraphFromMap(L,N.
R6,true)end table.clear(J)return Q,R end local L={0,0,0,0,0,0,0,0}local M={0,0,0
,0,0,0,0,0}local N={false,false,false,false,false,false,false,false}local O={
false,false,false,false,false,false,false,false}local P={}local Q={}local R={}
local S={}local T=0 local U=vector.zero local V=vector.create(1,0,0)local W=
vector.create(0,1,0)local X=vector.create(0,0,-1)local Y,Z=0,0 local _,ad=0,0
local ae=500 local af={}af.__index=af local function isCharacterModel(ag)if
typeof(ag)~='Instance'or not ag:IsA('Model')then return false end return I(ag,
true)~=nil end function af.new(ag)local ah=setmetatable({},af)ah.Config=H(G)if
type(ag)=='table'then mergeDeep(ah.Config,ag)end ah.Enabled=ah.Config.Enabled~=
false ah._models={}ah._metas={}ah._index={}ah._count=0 ah._hadTargets=false ah.
_meta={}ah._hintRoot=setmetatable({},{__mode='ks'})ah._hintHum=setmetatable({},{
__mode='ks'})ah._toUntrack={}ah._customLocalChar=nil ah._pool=ac.new()ah.
_connections={}ah._running=false ah._destroyed=false ah._frameCount=0 ah.
_labelEpoch=1 ah._emaDt=1.6666666666666665E-2 ah._stationaryAccum=0 ah.
_lastRenderedCamCF=nil ah._lastRenderedVP=nil ah._lastRenderedFOV=nil ah.
_forceNextFrame=true ah._cachedVPX=-1 ah._cachedVPY=-1 ah._cachedFOV=-1 ah.
_cachedFOVMode=nil ah._cachedFocalLen=500 ah._cachedTracerBottom=Vector2.new(0,0
)ah._cachedTracerCenter=Vector2.new(0,0)ah._cachedTracerTop=Vector2.new(0,10)ah.
_cachedTracerTopX=0 ah._worldStride=1 ah._boneStride=1 ah._effectiveOccFreq=4 ah
._effectiveMaxOcclusion=15 ah._initDoneThisFrame=0 ah._occlusionDoneThisFrame=0
return ah end function af:SetLocalCharacter(ag)self._customLocalChar=ag self.
_forceNextFrame=true end function af:GetLocalCharacter()local ag=self.
_customLocalChar if ag and ag.Parent then return ag end return i and i.Character
or nil end function af:_resetHealthCache()local ag=self._metas for ah=1,self.
_count do local ai=ag[ah]if ai then ai._healthPctInt=-1 end end end function af:
_resetSkeletonCache()local ag=self._metas for ah=1,self._count do local ai=ag[ah
]if ai then ai.boneParts={}ai.boneLinks={}ai.boneRetries=0 ai.boneRetryFrame=-
100 ai.boneWorldFrame=-100 end end end function af:_resetBBoxCache()local ag=
self.Config.BBoxResolver local ah=self._metas local ai=self._models for aj=1,
self._count do local ak=ah[aj]local al=ai[aj]if ak and al then local am if type(
ag)=='function'then local an,ao=pcall(ag,al,ak.root)if an and typeof(ao)==
'Vector3'then am=ao end end ak.staticBBoxSize=am or(ak.hum and m or
computeUnextendedBBoxSize(al,ak.root))ak.bboxDirty=true end end end function af:
_resetBoundsCache()local ag=self._metas for ah=1,self._count do local ai=ag[ah]
if ai then ai.rootWorldFrame=-100 ai.hasResizedLimb=false end end self.
_forceNextFrame=true end function af:_resetRootCache()local ag=self.Config.
RootResolver local ah=type(ag)=='function'local ai=self._metas local aj=self.
_models for ak=1,self._count do local al=ai[ak]local am=aj[ak]if al and am then
local an if ah then local ao,ap=pcall(ag,am)if ao and typeof(ap)=='Instance'and
ap:IsA('BasePart')and ap.Parent~=nil then an=ap end end al.root=an or I(am,true)
al.rootCF=nil al.rootWorldFrame=-100 end end self._forceNextFrame=true end
function af:_hideAllDraws()local ag=self._metas for ah=1,self._count do local ai
=ag[ah]if ai and ai.draw then hideTargetDraw(ai.draw)end end end function af:
SetOptions(ag)if self._destroyed or type(ag)~='table'then return end local ah=
self.Enabled if ag.TextResolver~=nil and ag.TextResolver~=self.Config.
TextResolver then self._labelEpoch=self._labelEpoch+1 end local ai=ag.
HealthResolver~=nil and ag.HealthResolver~=self.Config.HealthResolver local aj=
ag.SkeletonResolver~=self.Config.SkeletonResolver local ak=ag.BBoxResolver~=self
.Config.BBoxResolver local al=ag.RootResolver~=self.Config.RootResolver local am
=ag.LimbBoundsResolver~=self.Config.LimbBoundsResolver mergeDeep(self.Config,ag)
if ai then self:_resetHealthCache()end if aj then self:_resetSkeletonCache()end
if al then self:_resetRootCache()end if ak then self:_resetBBoxCache()end if am
or al then self:_resetBoundsCache()end self.Enabled=self.Config.Enabled~=false
self._forceNextFrame=true if ah and not self.Enabled then self:_hideAllDraws()
end end function af:Set(ag,ah)if self._destroyed or type(ag)~='string'then
return end if ag=='TextResolver'and ah~=self.Config.TextResolver then self.
_labelEpoch=self._labelEpoch+1 elseif ag=='HealthResolver'and ah~=self.Config.
HealthResolver then self:_resetHealthCache()end local ai=ag=='SkeletonResolver'
and ah~=self.Config.SkeletonResolver local aj=ag=='BBoxResolver'and ah~=self.
Config.BBoxResolver local ak=ag=='RootResolver'and ah~=self.Config.RootResolver
local al=ag=='LimbBoundsResolver'and ah~=self.Config.LimbBoundsResolver if type(
ah)=='table'and type(self.Config[ag])=='table'then mergeDeep(self.Config[ag],ah)
else self.Config[ag]=ah end if ai then self:_resetSkeletonCache()end if ak then
self:_resetRootCache()end if aj then self:_resetBBoxCache()end if al or ak then
self:_resetBoundsCache()end self._forceNextFrame=true if ag=='Enabled'then local
am=self.Enabled self.Enabled=self.Config.Enabled~=false if am and not self.
Enabled then self:_hideAllDraws()end end end function af:Track(ag,ah,ai)if self.
_destroyed then return false,'ESP instance is destroyed'end if typeof(ag)~=
'Instance'or not ag:IsA('Model')or not ag.Parent then return false,
'Model is not in Workspace'end if self.Config.AutoUntrackMissing and not ag:
IsDescendantOf(f)then return false,'Model is not in Workspace'end local aj local
ak if type(ah)=='table'then aj=ah.root ak=ah.hum else aj=ah ak=ai end local al=
typeof(aj)=='Instance'and aj:IsA('BasePart')and aj.Parent~=nil if not al then if
not isCharacterModel(ag)then return false,'Model is not a valid character rig'
end else self._hintRoot[ag]=aj local am=self._meta[ag]if am and(not am.root or
am.root.Parent==nil)then am.root=aj end end if typeof(ak)=='Instance'and ak.
ClassName=='Humanoid'and ak.Parent~=nil then self._hintHum[ag]=ak local am=self.
_meta[ag]if am and(not am.hum or am.hum.Parent==nil)then am.hum=ak end end if
not self._index[ag]then local am=self._count+1 self._count=am self._models[am]=
ag self._metas[am]=self._meta[ag]or false self._index[ag]=am end self.
_forceNextFrame=true return true end function af:Untrack(ag)local ah=self._meta[
ag]if ah then if ah._ancestryConn then ah._ancestryConn:Disconnect()ah.
_ancestryConn=nil end if ah._destroyingConn then ah._destroyingConn:Disconnect()
ah._destroyingConn=nil end if ah.draw then releaseTargetDraw(self._pool,ah.draw)
end end local ai=self._index[ag]if ai then self._index[ag]=nil local aj=self.
_count local ak=self._models local al=self._metas if ai~=aj then local am=ak[aj]
ak[ai]=am al[ai]=al[aj]self._index[am]=ai end ak[aj]=nil al[aj]=nil self._count=
aj-1 self._forceNextFrame=true end self._meta[ag]=nil self._hintRoot[ag]=nil
self._hintHum[ag]=nil end function af:ClearCharacters()local ag=self._pool for
ah,ai in self._meta do if ai._ancestryConn then ai._ancestryConn:Disconnect()end
if ai._destroyingConn then ai._destroyingConn:Disconnect()end if ai.draw then
releaseTargetDraw(ag,ai.draw)end end table.clear(self._models)table.clear(self.
_metas)table.clear(self._index)self._count=0 table.clear(self._meta)table.clear(
self._hintRoot)table.clear(self._hintHum)self._forceNextFrame=true end function
af:GetMeta(ag)local ah=self._meta[ag]if ah then return ah end local ai=self.
_hintRoot[ag]local aj=self._hintHum[ag]self._hintRoot[ag]=nil self._hintHum[ag]=
nil local ak if type(self.Config.RootResolver)=='function'then local al,am=
pcall(self.Config.RootResolver,ag)if al and typeof(am)=='Instance'and am:IsA(
'BasePart')and am.Parent~=nil then ak=am end end local al=ak or((ai and ai.
Parent~=nil)and ai or I(ag,true))if not al then return nil end local am=(aj and
aj.Parent~=nil)and aj or ag:FindFirstChildOfClass('Humanoid')local an,ao=
resolveBoneGraphForModel(ag,am,self.Config.SkeletonMaps,self.Config.
SkeletonResolver)local ap=math.max(1,self.Config.LOD.OcclusionFrequency or 4)
local aq if type(self.Config.BBoxResolver)=='function'then local ar,as=pcall(
self.Config.BBoxResolver,ag,al)if ar and typeof(as)=='Vector3'then aq=as end end
local ar=aq or(am and m or computeUnextendedBBoxSize(ag,al))local as=#an T=(T+1)
%12 ah={draw=newTargetDraw(),hum=am,humCheckFrame=0,boneParts=an,boneLinks=ao,
bonePos=as>0 and table.create(as)or{},boneAlive=as>0 and table.create(as)or{},
boneWorldFrame=-100,boneRetryFrame=0,boneRetries=0,maxBoneRetries=#an>0 and 4 or
1,stagger=T,root=al,rootCF=nil,rootPos=vector.zero,rootRight=vector.create(1,0,0
),rootUp=vector.create(0,1,0),rootLook=vector.create(0,0,-1),rootWorldFrame=-100
,noFallbackRootAt=0,staticBBoxSize=ar,hasResizedLimb=false,boxOffX=0,boxOffY=0,
boxOffZ=0,boxSizeX=ar.X,boxSizeY=ar.Y,boxSizeZ=ar.Z,occluded=false,occludeAt=-ap
+math.random(0,ap-1),ignoreList={ag,nil},_lastIgnoredLocal=false,_maxHealth=100,
_maxHealthFrame=-100,_healthPctInt=-1,_healthColor=nil,_lastFullCol=nil,
_lastEmptyCol=nil,_baseLabel=nil,_labelFrame=-1E3,_labelEpoch=0,_fmtDist=-1,
_fmtDistStr=nil}self._meta[ag]=ah local at=self._index[ag]if at then self._metas
[at]=ah end if self.Config.AutoUntrackMissing then ah._ancestryConn=ag.
AncestryChanged:Connect(function()if self.Config.AutoUntrackMissing and(ag.
Parent==nil or not ag:IsDescendantOf(f))then self:Untrack(ag)end end)if ag.
Destroying then ah._destroyingConn=ag.Destroying:Connect(function()if self.
Config.AutoUntrackMissing then self:Untrack(ag)end end)end end return ah end
local function projectVec(ag)local ah=ag-U local ai=vector.dot(ah,X)if ai<=0
then return 0,0,ai,false end local aj=ae/ai local ak=_+vector.dot(ah,V)*aj local
al=ad-vector.dot(ah,W)*aj local am=ak>=0 and ak<=Y and al>=0 and al<=Z return ak
,al,ai,am end local function computeScreenDirection(ag)local ah=ag-U local ai=
vector.dot(ah,V)local aj=-vector.dot(ah,W)local ak=math.sqrt(ai*ai+aj*aj)if ak==
0 then return _,ad,0,-1 end local al=1/ak return _,ad,ai*al,aj*al end local 
function compute2DBoxBounds(ag,ah,ai,aj,ak)if not ak or aj<=0 then return false,
0,0,0,0 end local al=ai*(ag.Y*0.5)local am,an,ao=projectVec(ah+al)local ap,aq,ar
=projectVec(ah-al)if ao<=0 or ar<=0 then return false,0,0,0,0 end local as=math.
abs(an-aq)local at=(ag.X*0.5)*ae/aj if as<at then as=at end local au=(am+ap)*0.5
local av=(an+aq)*0.5 local aw,ax=as*0.325,as*0.5 local ay=(au-aw)//1 local az=(
av-ax)//1 local aA=(au+aw)//1 local aB=(av+ax)//1 if aA<ay+2 then aA=ay+2 end if
aB<az+2 then aB=az+2 end return true,ay,az,aA,aB end local function 
compute3DBoxScalarCorners(ag,ah,ai,aj,ak)local al=ah*(ak.X*0.5)local am=ai*(ak.Y
*0.5)local an=aj*(ak.Z*0.5)local ao=false for ap=1,8 do local aq=h[ap]local ar,
as,at,au=projectVec(ag+al*aq[1]+am*aq[2]+an*aq[3])local av=au and at>0 L[ap]=ar
//1 M[ap]=as//1 O[ap]=av if av then ao=true end end if not ao then return nil
end return L,M,O end local function updateUnionOBB(ag,ah,ai,aj,ak,al,am,an)local
ao,ap local aq=am and am[ah]if aq then ao=aq.Limb ap=aq._appliedSize or aq.
TargetSize or(ao and ao.Size)elseif type(an)=='function'then local ar,as,at=
pcall(an,ah)if ar then ao=as ap=at end end if not(ao and ao.Parent~=nil and
typeof(ap)=='Vector3')then ag.hasResizedLimb=false return end local ar=ao.CFrame
local as=ar.Position-ai local at=vector.dot(as,aj)local au=vector.dot(as,ak)
local av=vector.dot(as,al)local aw=ar.RightVector local ax=ar.UpVector local ay=
ar.LookVector local az,aA,aB=ap.X*0.5,ap.Y*0.5,ap.Z*0.5 local aC=math.abs(vector
.dot(aj,aw))*az+math.abs(vector.dot(aj,ax))*aA+math.abs(vector.dot(aj,ay))*aB
local aD=math.abs(vector.dot(ak,aw))*az+math.abs(vector.dot(ak,ax))*aA+math.abs(
vector.dot(ak,ay))*aB local aE=math.abs(vector.dot(al,aw))*az+math.abs(vector.
dot(al,ax))*aA+math.abs(vector.dot(al,ay))*aB local aF=ag.staticBBoxSize or m
local aG,aH,aI=aF.X*0.5,aF.Y*0.5,aF.Z*0.5 local aJ=math.min(-aG,at-aC)local aK=
math.max(aG,at+aC)local aL=math.min(-aH,au-aD)local aM=math.max(aH,au+aD)local
aN=math.min(-aI,av-aE)local aO=math.max(aI,av+aE)ag.boxOffX=(aJ+aK)*0.5 ag.
boxOffY=(aL+aM)*0.5 ag.boxOffZ=(aN+aO)*0.5 ag.boxSizeX=aK-aJ ag.boxSizeY=aM-aL
ag.boxSizeZ=aO-aN ag.hasResizedLimb=true end local function projectOBBCorners(ag
,ah,ai,aj,ak,al,am,an,ao,ap)local aq=ag+ah*ak+ai*al+aj*am local ar=ah*(an*0.5)
local as=ai*(ao*0.5)local at=aj*(ap*0.5)local au=false local av=0 local aw,ax=
math.huge,-math.huge local ay,az=math.huge,-math.huge for aA=1,8 do local aB=h[
aA]local aC,aD,aE,aF=projectVec(aq+ar*aB[1]+as*aB[2]+at*aB[3])local aG=aF and aE
>0 L[aA]=aC//1 M[aA]=aD//1 O[aA]=aG if aG then au=true end if aE>0 then av=av+1
if aC<aw then aw=aC end if aC>ax then ax=aC end if aD<ay then ay=aD end if aD>az
then az=aD end end end local aA=false local aB,aC,aD,aE=0,0,0,0 if av>0 then aB=
math.clamp(aw,-Y,Y*2)//1 aC=math.clamp(ay,-Z,Z*2)//1 aD=math.clamp(ax,-Y,Y*2)//1
aE=math.clamp(az,-Z,Z*2)//1 if aD>=0 and aB<=Y and aE>=0 and aC<=Z then if aD<aB
+2 then aD=aB+2 end if aE<aC+2 then aE=aC+2 end aA=true end end return aA,aB,aC,
aD,aE,au end function af:IsObstructedThrottled(ag,ah,ai,aj,ak,al)if self.Config.
LOD.OcclusionEnabled==false then ak.occluded=false return false end if al-ak.
occludeAt<self._effectiveOccFreq then return ak.occluded end if self.
_occlusionDoneThisFrame>=self._effectiveMaxOcclusion then return ak.occluded end
ak.occludeAt=al self._occlusionDoneThisFrame=self._occlusionDoneThisFrame+1 if
ah<0.000001 then ak.occluded=false return false end local am=ak.rayParams if not
am then am=RaycastParams.new()am.FilterType=Enum.RaycastFilterType.Exclude am.
IgnoreWater=true ak.rayParams=am ak._lastIgnoredLocal=nil end if ak.
_lastIgnoredLocal~=aj then ak._lastIgnoredLocal=aj local an=ak.ignoreList if aj
then an[1]=aj an[2]=ai else an[1]=ai an[2]=nil end am.FilterDescendantsInstances
=an end local an=f:Raycast(U,ag,am)local ao=false if an then local ap=an.
Instance if ap then local aq=getLimbBlockedMap()if not(aq and aq[ap])then ao=ap.
Transparency<0.7 end end end ak.occluded=ao return ao end function af:
_drawOffscreenArrowFast(ag,ah,ai)local aj,ak,al,am=computeScreenDirection(ah)if
not aj then return end local an=math.clamp(math.min(aj,ak)*n,o,p)local ao=(aj+al
*an)//1 local ap=(ak+am*an)//1 local aq=aj+al*(an-q)local ar=ak+am*(an-q)local
as=-am*r local at=al*r local au=(aq+as)//1 local av=(ar+at)//1 local aw=(aq-as)
//1 local ax=(ar-at)//1 local ay=self._pool local az=ag.arrowFill if not az then
az=ay:Acquire('Triangle')if not az then return end ag.arrowFill=az end local aA=
ag.arrowOutline if not aA then aA=ay:Acquire('ArrowOutline')ag.arrowOutline=aA
end local aB,aC,aD if(aA and(aA.x1~=ao or aA.y1~=ap))or(az.x1~=ao or az.y1~=ap)
then aB=Vector2.new(ao,ap)end if(aA and(aA.x2~=au or aA.y2~=av))or(az.x2~=au or
az.y2~=av)then aC=Vector2.new(au,av)end if(aA and(aA.x3~=aw or aA.y3~=ax))or(az.
x3~=aw or az.y3~=ax)then aD=Vector2.new(aw,ax)end if aA then setSlotTriangle(aA,
ao,ap,aB,au,av,aC,aw,ax,aD,nil)end setSlotTriangle(az,ao,ap,aB,au,av,aC,aw,ax,aD
,ai)end function af:_draw2DBoxFast(ag,ah,ai,aj,ak,al)local am=self._pool local
an=ag.boxInline if not an then an=am:Acquire('BoxInline')if not an then return
end ag.boxInline=an end local ao=ag.boxOutline if not ao then ao=am:Acquire(
'BoxOutline')ag.boxOutline=ao end local ap=aj-ah local aq=ak-ai local ar,as if(
ao and(ao.x1~=ah or ao.y1~=ai))or(an.x1~=ah or an.y1~=ai)then ar=Vector2.new(ah,
ai)end if(ao and(ao.x2~=ap or ao.y2~=aq))or(an.x2~=ap or an.y2~=aq)then as=
Vector2.new(ap,aq)end if ao then setSlotSquare(ao,ah,ai,ar,ap,aq,as,nil)end
setSlotSquare(an,ah,ai,ar,ap,aq,as,al)end function af:_draw3DBoxFast(ag,ah,ai,aj
,ak)local al=self._pool local am=ag.box3DLines if not am then am={}ag.box3DLines
=am end local an=N for ao=1,8 do an[ao]=false end local ao=0 local function 
pushEdge(ap,aq)ao=ao+1 local ar=am[ao]if not ar then ar=al:Acquire('Line')if not
ar then ao=ao-1 return end am[ao]=ar end setSlotLineCached(ar,ah[ap],ai[ap],an,
ap,ah[aq],ai[aq],aq,ak)end for ap=1,4 do local aq=ap==4 and 1 or ap+1 local ar=
ap+4 local as=aq+4 if aj[ap]and aj[aq]then pushEdge(ap,aq)end if aj[ap]and aj[ar
]then pushEdge(ap,ar)end if aj[ar]and aj[as]then pushEdge(ar,as)end end local ap
=ag.box3DUsed for aq=ao+1,ap do hideSlot(am[aq])end ag.box3DUsed=ao end function
af:_resolveTracerOriginFrame(ag)if ag==nil or ag=='Bottom'then local ah=self.
_cachedTracerBottom return ah.X,ah.Y,ah elseif ag=='Center'then local ah=self.
_cachedTracerCenter return ah.X,ah.Y,ah elseif ag=='Mouse'then local ah=e:
GetMouseLocation()local ai,aj=ah.X//1,ah.Y//1 return ai,aj,Vector2.new(ai,aj)
elseif ag=='Top'then local ah=self._cachedTracerTop return ah.X,ah.Y,ah elseif
type(ag)=='function'then local ah=ag()if ah then local ai,aj=ah.X//1,ah.Y//1
return ai,aj,Vector2.new(ai,aj)end return nil,nil,nil elseif typeof(ag)==
'Vector2'then return ag.X//1,ag.Y//1,ag end return nil,nil,nil end function af:
_drawTracerFast(ag,ah,ai,aj,ak,al,am,an,ao,ap)if not am then hideSlot(ag.tracer)
return end local aq,ar if ah then aq=((ai+aj)*0.5)//1 ar=ak elseif self.Config.
TracerOnOffscreen then local as,at,au,av=projectVec(al)if not av and self.Config
.UseOffscreenPoint then local aw,ax,ay,az=computeScreenDirection(al)if aw then
local aA=ay~=0 and math.abs(math.max(1,aw)/ay)or math.huge local aB=az~=0 and
math.abs(math.max(1,ax)/az)or math.huge local aC=math.min(aA,aB)aq=(aw+ay*aC)//1
ar=(ax+az*aC)//1 end end if not aq then aq,ar=as//1,at//1 end else hideSlot(ag.
tracer)return end local as=ag.tracer if not as then as=self._pool:Acquire('Line'
)ag.tracer=as end if as then setSlotLine(as,am,an,ao,aq,ar,nil,ap)end end
function af:_drawSkeletonFast(ag,ah,ai,aj,ak)local al=ai.boneParts local am=ai.
boneLinks local an=#al if an==0 then if ai.boneRetries<ai.maxBoneRetries and(ak-
ai.boneRetryFrame)>=45 then ai.boneRetryFrame=ak ai.boneRetries=ai.boneRetries+1
al,am=resolveBoneGraphForModel(ah,ai.hum,self.Config.SkeletonMaps,self.Config.
SkeletonResolver)ai.boneParts=al ai.boneLinks=am ai.boneWorldFrame=-100 an=#al
if an>0 then ai.maxBoneRetries=4 ai.bonePos=table.create(an)ai.boneAlive=table.
create(an)end end if an==0 then hideSkeleton(ag)return end end local ao=ai.
bonePos local ap=ai.boneAlive local aq=self._boneStride local ar=ai.
boneWorldFrame<0 or aq<=1 or((ak+ai.stagger)%aq==0)if ar then ai.boneWorldFrame=
ak local as=false for at=1,an do local au=al[at]if au.Parent~=nil then ao[at]=au
.Position ap[at]=true else ap[at]=false as=true end end if as and ai.boneRetries
<ai.maxBoneRetries and(ak-ai.boneRetryFrame)>=30 then ai.boneRetryFrame=ak ai.
boneRetries=ai.boneRetries+1 al,am=resolveBoneGraphForModel(ah,ai.hum,self.
Config.SkeletonMaps,self.Config.SkeletonResolver)ai.boneParts=al ai.boneLinks=am
an=#al for at=1,an do local au=al[at]if au.Parent~=nil then ao[at]=au.Position
ap[at]=true else ap[at]=false end end end end local as=P local at=Q local au=R
local av=S for aw=1,an do av[aw]=false if ap[aw]then local ax,ay,az,aA=
projectVec(ao[aw])if az>0 then as[aw]=ax//1 at[aw]=ay//1 au[aw]=aA and 2 or 1
else au[aw]=0 end else au[aw]=0 end end local aw=self._pool local ax=ag.
skelLines if not ax then ax={}ag.skelLines=ax end local ay=0 local az=#am for aA
=1,az,2 do local aB=am[aA]local aC=am[aA+1]local aD=au[aB]local aE=au[aC]if aD>0
and aE>0 and(aD==2 or aE==2)then ay=ay+1 local aF=ax[ay]if not aF then aF=aw:
Acquire('Line')if not aF then ay=ay-1 break end ax[ay]=aF end setSlotLineCached(
aF,as[aB],at[aB],av,aB,as[aC],at[aC],aC,aj)end end local aA=ag.skelUsed for aB=
ay+1,aA do hideSlot(ax[aB])end ag.skelUsed=ay end function af:_drawHealthFast(ag
,ah,ai,aj,ak,al,am,an,ao)local ap=self.Config.HealthResolver local aq=type(ap)==
'function'local ar=am.hum local as=ar~=nil and ar.Parent~=nil if not aq and not
as then hideSlot(ag.healthBg)hideSlot(ag.healthFill)return end local at=aj-ai if
at<=0 then hideSlot(ag.healthBg)hideSlot(ag.healthFill)return end local au=self.
_boneStride local av=am._healthPctInt if av<0 or au<=1 or((an+am.stagger)%au==0)
then local aw,ax if aq then local ay,az,aA=pcall(ap,ao,am)if ay and type(az)==
'number'and type(aA)=='number'and aA>0 then aw,ax=az,aA end end if not aw and as
then aw=ar.Health ax=am._maxHealth if(an-am._maxHealthFrame)>=30 or aw>ax or ax
<=0 then ax=ar.MaxHealth am._maxHealth=ax am._maxHealthFrame=an end end if type(
aw)~='number'or type(ax)~='number'or ax<=0 then am._healthPctInt=-1 hideSlot(ag.
healthBg)hideSlot(ag.healthFill)return end local ay=math.clamp(aw/ax,0,1)av=(ay*
100+0.5)//1 if av~=am._healthPctInt or am._lastFullCol~=ak or am._lastEmptyCol~=
al then am._healthPctInt=av am._lastFullCol=ak am._lastEmptyCol=al am.
_healthColor=(al and ak and type(al.Lerp)=='function')and al:Lerp(ak,av*0.01)or
ak end end local aw=ah-5 local ax=self._pool local ay=ag.healthBg if not ay then
ay=ax:Acquire('HealthBg')ag.healthBg=ay end if ay then setSlotLine(ay,aw,ai-1,
nil,aw,aj+1,nil,nil)end if av>0 then local az=ag.healthFill if not az then az=ax
:Acquire('HealthFill')ag.healthFill=az end if az then local aA=(aj-at*(av*0.01))
//1 setSlotLine(az,aw,aA,nil,aw,aj,nil,am._healthColor or ak)end else hideSlot(
ag.healthFill)end end function af:_drawLabelFast(ag,ah,ai,aj,ak,al,am,an,ao)
local ap=ag.label if not ap then ap=self._pool:Acquire('Text')ag.label=ap end if
not ap then return end local aq=((ai+ak)*0.5)//1 local ar=(aj-al-3)//1 local as=
an._baseLabel if not as or an._labelEpoch~=self._labelEpoch or(ao-an._labelFrame
)>=v then local at=self.Config.TextResolver as=(at and at(ah,an))or ah.Name or
'?'an._baseLabel=as an._labelFrame=ao an._labelEpoch=self._labelEpoch end
setSlotText(ap,as,aq,ar,al,am)end function af:_drawDistanceFast(ag,ah,ai,aj,ak,
al,am,an)local ao=ag.distLabel if not ao then ao=self._pool:Acquire('Text')ag.
distLabel=ao end if not ao then return end local ap=((ah+aj)*0.5)//1 local aq=(
ai+3)//1 if an._fmtDist~=am or not an._fmtDistStr then an._fmtDist=am an.
_fmtDistStr=string.format('[%dst]',am)end setSlotText(ao,an._fmtDistStr,ap,aq,ak
,al)end function af:RenderStep(ag)local ah=self._count if ah==0 then if self.
_hadTargets then self._hadTargets=false self:_hideAllDraws()end return end self.
_hadTargets=true local ai=f.CurrentCamera if not ai then self:_hideAllDraws()
return end local aj=ai.CFrame local ak=ai.ViewportSize local al=ai.FieldOfView
or 70 if type(ag)=='number'and ag>0 and ag<0.5 then local am=self._emaDt am=am+(
ag-am)*0.12 self._emaDt=am if not self._forceNextFrame and am<x and aj==self.
_lastRenderedCamCF and ak==self._lastRenderedVP and al==self._lastRenderedFOV
then local an=self._stationaryAccum+ag if an<w then self._stationaryAccum=an
return end end end self._stationaryAccum=0 self._forceNextFrame=false self.
_lastRenderedCamCF=aj self._lastRenderedVP=ak self._lastRenderedFOV=al local am=
self._frameCount+1 self._frameCount=am self._initDoneThisFrame=0 self.
_occlusionDoneThisFrame=0 local an,ao=ak.X,ak.Y local ap=ai.FieldOfViewMode if
an~=self._cachedVPX or ao~=self._cachedVPY or al~=self._cachedFOV or ap~=self.
_cachedFOVMode then self._cachedVPX=an self._cachedVPY=ao self._cachedFOV=al
self._cachedFOVMode=ap self._cachedFocalLen=g.ComputeFocalLength(an,ao,al,ap)
self._cachedTracerTopX=(an*0.5)//1 self._cachedTracerBottom=Vector2.new(self.
_cachedTracerTopX,(ao-10)//1)self._cachedTracerCenter=Vector2.new(self.
_cachedTracerTopX,(ao*0.5)//1)self._cachedTracerTop=Vector2.new(self.
_cachedTracerTopX,10)end U=aj.Position V=aj.RightVector W=aj.UpVector X=aj.
LookVector Y,Z=an,ao _,ad=an*0.5,ao*0.5 ae=self._cachedFocalLen local aq=self.
Config local ar=aq.LOD local as=math.max(1,ar.OcclusionFrequency or 4)local at=
aq.MaxOcclusionChecksPerFrame or 15 local au=self._emaDt local av,aw if au<y
then av=2 aw=3 self._effectiveOccFreq=as*2 self._effectiveMaxOcclusion=at elseif
au<z then av=1 aw=2 self._effectiveOccFreq=as self._effectiveMaxOcclusion=at
elseif au<=A then av=1 aw=1 self._effectiveOccFreq=as self.
_effectiveMaxOcclusion=at else av=2 aw=2 self._effectiveOccFreq=as*2 self.
_effectiveMaxOcclusion=math.max(4,at//2)end self._worldStride=av self.
_boneStride=aw local ax=self:GetLocalCharacter()local ay=aq.FilterLocalCharacter
local az=aq.AutoUntrackMissing local aA=aq.MaxInitPerFrame local aB=aq.CanDraw
local aC=aq.UseOffscreenPoint local aD=aq.TracerOnOffscreen local aE=aq.
ShowDistance local aF=aq.Color local aG=aq.Box3DColor local aH=aq.SkeletonColor
local aI=aq.HealthColor local aJ=aq.EmptyColor local aK=aq.TextColor local aL=aq
.TextSize local aM,aN,aO=self:_resolveTracerOriginFrame(aq.TracerOrigin)local aP
=ar.MaxDistance*ar.MaxDistance local aQ=aq.OffscreenMaxDistance local aR=(type(
aQ)=='number'and aQ>0)and(aQ*aQ)or aP local aS=ar.NearDistance*ar.NearDistance
local aT=ar.MediumDistance*ar.MediumDistance local aU=aq.Flags local aV=aU.Near
local aW=aU.Medium local aX=aU.Far local aY=self._toUntrack local aZ=0 local a_=
self._models local a0=self._metas local a1=getPlayerCache()for a2=1,ah do local
a3=a_[a2]local a4=a0[a2]if az and(not a3 or a3.Parent==nil)then aZ=aZ+1 aY[aZ]=
a3 elseif ay and a3==ax then if a4 and a4.draw then hideTargetDraw(a4.draw)end
else if not a4 then if self._initDoneThisFrame<aA then a4=self:GetMeta(a3)if a4
then self._initDoneThisFrame=self._initDoneThisFrame+1 end end end if a4 then
local a5=a4.draw local a6=(a4.rootWorldFrame<0)or av<=1 or((am+a4.stagger)%av==0
)local a7=a4.root if not a7 or(a6 and a7.Parent==nil)then local a8=(am-a4.
noFallbackRootAt)>=60 local a9 if type(aq.RootResolver)=='function'then local ba
,bb=pcall(aq.RootResolver,a3)if ba and typeof(bb)=='Instance'and bb:IsA(
'BasePart')and bb.Parent~=nil then a9=bb end end a7=a9 or I(a3,a8)if not a7 and
a8 then a4.noFallbackRootAt=am end a4.root=a7 a4.rootWorldFrame=-100 a6=true end
local a8=false if a7 and(not aB or aB(a3)~=false)then local a9=a4.rootCF if a6
or not a9 then a9=a7.CFrame a4.rootCF=a9 a4.rootPos=a9.Position a4.rootRight=a9.
RightVector a4.rootUp=a9.UpVector a4.rootLook=a9.LookVector a4.rootWorldFrame=am
updateUnionOBB(a4,a3,a4.rootPos,a4.rootRight,a4.rootUp,a4.rootLook,a1,aq.
LimbBoundsResolver)end local ba=a4.rootPos local bb=ba-U local bc=vector.dot(bb,
bb)if bc<=aP then local bd if bc<=aS then bd=aV elseif bc<=aT then bd=aW else bd
=aX end if bd.Health and(not a4.hum or a4.hum.Parent==nil)then if am-a4.
humCheckFrame>=45 then a4.humCheckFrame=am a4.hum=a3:FindFirstChildOfClass(
'Humanoid')end end local be,bf,bg,bh=projectVec(ba)local bi=(bh and bg>0)or bd.
Box3D or a4.hasResizedLimb local bj=false if bi then bj=self:
IsObstructedThrottled(bb,bc,a3,ax,a4,am)end local bk=aC and bc<=aR if not bj and
(bi or bk or(bd.Tracer and aD))then a8=true a5.visible=true local bl=false local
bm=false local bn,bo,bp,bq,br if a4.hasResizedLimb then local bs bn,bo,bp,bq,br,
bs=projectOBBCorners(ba,a4.rootRight,a4.rootUp,a4.rootLook,a4.boxOffX,a4.boxOffY
,a4.boxOffZ,a4.boxSizeX,a4.boxSizeY,a4.boxSizeZ)if bd.Box and bn then self:
_draw2DBoxFast(a5,bo,bp,bq,br,aF)bl=true end if bd.Box3D and bs then self:
_draw3DBoxFast(a5,L,M,O,aG)bm=true end else local bs=a4.staticBBoxSize or m bn,
bo,bp,bq,br=compute2DBoxBounds(bs,ba,a4.rootUp,bg,bh)if bd.Box and bn then self:
_draw2DBoxFast(a5,bo,bp,bq,br,aF)bl=true end if bd.Box3D then local bt,bu,bv=
compute3DBoxScalarCorners(ba,a4.rootRight,a4.rootUp,a4.rootLook,bs)if bt then
self:_draw3DBoxFast(a5,bt,bu,bv,aG)bm=true end end end if not bl then hide2DBox(
a5)end if not bm then hide3DBox(a5)end if bd.Tracer then self:_drawTracerFast(a5
,bn,bo,bq,br,ba,aM,aN,aO,aF)else hideSlot(a5.tracer)end if not bn then
hideSkeleton(a5)hideSlot(a5.healthBg)hideSlot(a5.healthFill)hideSlot(a5.label)
hideSlot(a5.distLabel)if bk then self:_drawOffscreenArrowFast(a5,ba,aF)else
hideArrow(a5)end else hideArrow(a5)if bd.Skeleton then self:_drawSkeletonFast(a5
,a3,a4,aH,am)else hideSkeleton(a5)end if bd.Health then self:_drawHealthFast(a5,
bo,bp,br,aI,aJ,a4,am,a3)else hideSlot(a5.healthBg)hideSlot(a5.healthFill)end if
bd.Label then self:_drawLabelFast(a5,a3,bo,bp,bq,aL,aK,a4,am)else hideSlot(a5.
label)end if aE then local bs=(math.sqrt(bc)+0.5)//1 self:_drawDistanceFast(a5,
bo,br,bq,aL,aK,bs,a4)else hideSlot(a5.distLabel)end end end end end if not a8
then hideTargetDraw(a5)end end end end if aZ>0 then for a2=1,aZ do self:Untrack(
aY[a2])end table.clear(aY)end end function af:Start()if self._destroyed or self.
_running then return end self._running=true self._forceNextFrame=true self.
_stationaryAccum=0 local ag=d.PreRender or d.RenderStepped self._connections.
Render=ag:Connect(function(ah)if self.Enabled and not self._destroyed then self:
RenderStep(ah)end end)end function af:Stop()if not self._running then self:
_hideAllDraws()return end self._running=false for ag,ah in self._connections do
if ah and ah.Connected then ah:Disconnect()end end table.clear(self._connections
)self:_hideAllDraws()end function af:Destroy()if self._destroyed then return end
self:Stop()self._destroyed=true self:ClearCharacters()self._pool:Destroy()end if
not i then local ag ag=c:GetPropertyChangedSignal('LocalPlayer'):Connect(
function()i=c.LocalPlayer if i and ag then ag:Disconnect()ag=nil end end)end
return setmetatable(af,{__call=function(ag,ah)return af.new(ah)end})