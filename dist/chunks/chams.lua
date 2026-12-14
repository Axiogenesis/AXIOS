local require=...;local a=type(cloneref)=='function'and cloneref or function(a)return a end local
b=type(gethui)=='function'and gethui or nil local c=type(compareinstances)==
'function'and compareinstances or nil local d=require('util')local e=a(game:
GetService('CoreGui'))local f=a(game:GetService('Players'))local g=a(game:
GetService('Workspace'))local h={}local i=240 local j=64 local k=0.15 local l=
0.08 local m=0.15 local n={'FillColor','OutlineColor','FillTransparency',
'OutlineTransparency'}local o={FillColor=true,OutlineColor=true,FillTransparency
=true,OutlineTransparency=true,DepthMode=true,Enabled=true,Adornee=true}h.
VERSION='2.5.0'h.MAX_ACTIVE_HIGHLIGHTS=i h.Defaults={FillColor=Color3.fromRGB(
255,255,0),OutlineColor=Color3.new(1,1,1),FillTransparency=0.5,
OutlineTransparency=0.5}local p local q={}local r={}local s=0 local t={}local u=
0 local v=setmetatable({},{__mode='k'})local w=0 local x=0 local y=0 local z
local A=false local B local C=-1 local D local E={}local F={}local G={}local H={
}local I={}local J={}local K=0 local function getOrCreatePlayerGuiContainer()
local L=f.LocalPlayer local M=L and L:FindFirstChildOfClass('PlayerGui')if not M
then return nil end local N=M:FindFirstChild('_ChamsContainer')if N and N:IsA(
'ScreenGui')then N.ResetOnSpawn=false return N end local O,P=pcall(function()
local O=Instance.new('ScreenGui')O.Name='_ChamsContainer'O.ResetOnSpawn=false O.
IgnoreGuiInset=true O.Parent=M return O end)if O and P and P.Parent==M then
return P end return M end local function sameInstance(L,M)if L==M then return
true end if L==nil or M==nil then return false end if c then local N,O=pcall(c,L
,M)if N then return O==true end end return false end local function 
isRenderableCoreContainer(L)if typeof(L)~='Instance'then return false end if
sameInstance(L,e)then return true end local M,N=pcall(L.IsDescendantOf,L,e)
return M and N==true end local function getHighlightContainer()if p then if
isRenderableCoreContainer(p)then return p end p=nil end if b then local L,M=
pcall(b)if L and isRenderableCoreContainer(M)then p=M return M end end p=e
return e end local function didParentTo(L,M)local N=L.Parent if N==nil then
return false end if sameInstance(N,M)then return true end if not c and N.
ClassName==M.ClassName and N.Name==M.Name then return true end return false end
local function parentHighlightSafe(L)local M=getHighlightContainer()local N=
pcall(function()L.Parent=M end)if N and didParentTo(L,M)then return true end if
not sameInstance(M,e)then local O=pcall(function()L.Parent=e end)if O and
didParentTo(L,e)then p=e return true end end local O=
getOrCreatePlayerGuiContainer()if O then local P=pcall(function()L.Parent=O end)
if P and didParentTo(L,O)then return true end end return false end local 
function rawSetHighlightProp(L,M,N)if L[M]~=N then L[M]=N end end local function 
setHighlightPropCached(L,M,N,O)if M[N]==O then return end if o[N]then L[N]=O M[N
]=O else local P=pcall(rawSetHighlightProp,L,N,O)if P then M[N]=O end end end
local function applyMergedProperties(L,M)local N=v[L]if not N then N={}v[L]=N
end local O=h.Defaults for P=1,4 do local Q=n[P]local R=(M and M[Q]~=nil)and M[Q
]or O[Q]setHighlightPropCached(L,N,Q,R)end if type(M)=='table'then for P,Q in M
do if O[P]==nil then setHighlightPropCached(L,N,P,Q)end end end end local 
function applyPartialProperties(L,M)if type(M)~='table'then return end local N=v
[L]if not N then N={}v[L]=N end for O,P in M do setHighlightPropCached(L,N,O,P)
end end local function nextOrder()w=w+1 return w end local function 
parkHighlightRaw(L)L.Enabled=false L.Adornee=nil L.Parent=nil end local function 
destroyHighlightRaw(L)L.Enabled=false L.Adornee=nil L.Parent=nil L:Destroy()end
local function drainHighlightPool()for L=K,1,-1 do local M=J[L]J[L]=nil if M
then v[M]=nil pcall(destroyHighlightRaw,M)end end K=0 end local function 
acquireHighlight(L,M)local N local O while K>0 do local P=J[K]J[K]=nil K=K-1 if
P then local Q=pcall(function()P.Enabled=false P.Adornee=nil end)if Q and
parentHighlightSafe(P)then N=P O=v[N]if not O then O={}v[N]=O end O.Enabled=
false O.Adornee=nil break else v[P]=nil pcall(destroyHighlightRaw,P)end end end
if not N then N=Instance.new('Highlight')N.Enabled=false N.Adornee=nil O={
Enabled=false,Adornee=nil}v[N]=O if not parentHighlightSafe(N)then v[N]=nil
pcall(destroyHighlightRaw,N)return nil end end setHighlightPropCached(N,O,
'Adornee',L)applyMergedProperties(N,M)setHighlightPropCached(N,O,'Enabled',true)
y=y+1 return N end local function releaseHighlight(L)if not L then return end if
y>0 then y=y-1 end if K<j then local M=pcall(parkHighlightRaw,L)if M then local
N=v[L]if N then N.Enabled=false N.Adornee=nil end K=K+1 J[K]=L return end end v[
L]=nil pcall(destroyHighlightRaw,L)end local function getBestSource(L)local M
local N for O,P in L do if not M or P.priority>M.priority or(P.priority==M.
priority and P.order>M.order)then M=P N=O end end return M,N end local function 
resolveModelRootPos(L,M)local N=M.cachedRoot if N and N.Parent~=nil and(N.Parent
==L or N:IsDescendantOf(L))then return N.Position end N=d.ResolveCharacterRoot(L
,false)if N then M.cachedRoot=N return N.Position end M.cachedRoot=nil local O=L
:GetPivot()return O and O.Position or nil end local function addEntryToList(L)if
L._idx then return end s=s+1 r[s]=L L._idx=s end local function 
removeEntryFromList(L)local M=L._idx if not M then return end L._idx=nil if M~=s
then local N=r[s]r[M]=N N._idx=M end r[s]=nil s=s-1 end local function 
setInBudget(L,M)if M then if not L.inBudget then L.inBudget=true u=u+1 t[u]=L L.
_budgetIdx=u end else if L.inBudget then L.inBudget=false local N=L._budgetIdx
if N then L._budgetIdx=nil if N~=u then local O=t[u]t[N]=O O._budgetIdx=N end t[
u]=nil u=u-1 end end end end local function disconnectDataAuxConns(L)local M=L.
hlConn if M then L.hlConn=nil if M.Connected then M:Disconnect()end end local N=
L.partConn if N then L.partConn=nil if N.Connected then N:Disconnect()end end
end local function syncCharacterHighlightInstance(L,M)local N=M.bestSource if
not N or not M.inBudget or L.Parent==nil or not L:IsDescendantOf(g)then
disconnectDataAuxConns(M)if M.highlight then local O=M.highlight M.highlight=nil
M.appliedSource=nil releaseHighlight(O)end return end local O=M.highlight if not
O or O.Parent==nil then disconnectDataAuxConns(M)if O then v[O]=nil if y>0 then
y=y-1 end M.highlight=nil pcall(destroyHighlightRaw,O)end if y>=i then
setInBudget(M,false)return end local P=acquireHighlight(L,N.props)M.highlight=P
M.appliedSource=P and N or nil if P then M.hlConn=P.AncestryChanged:Connect(
function()if M.highlight==P and P.Parent==nil then task.defer(function()if q[L]
==M and M.highlight==P and P.Parent==nil then syncCharacterHighlightInstance(L,M
)end end)end end)if not L:FindFirstChildWhichIsA('BasePart',true)then M.partConn
=L.DescendantAdded:Connect(function(Q)if Q:IsA('BasePart')then local R=M.
partConn if R then M.partConn=nil if R.Connected then R:Disconnect()end end if q
[L]==M and M.highlight==P and P.Parent~=nil then local S=v[P]pcall(function()P.
Adornee=nil P.Adornee=L end)if S then S.Adornee=L end end end end)end end else
local P=v[O]if not P then P={}v[O]=P end setHighlightPropCached(O,P,'Adornee',L)
if M.appliedSource~=N then applyMergedProperties(O,N.props)M.appliedSource=N end
setHighlightPropCached(O,P,'Enabled',true)end end local function 
stopBudgetTicker()z=nil end local function ensureBudgetTicker()if A then if B
then B()end return end if z then return end local L={}z=L task.spawn(function()
while z==L and x>i do task.wait(k)if z~=L or x<=i then break end h.StepBudget(
nil,false)end if z==L then z=nil end end)end local function promoteAllWithinCap(
)stopBudgetTicker()for L=1,s do local M=r[L]if M.wanted and not M.inBudget then
setInBudget(M,true)syncCharacterHighlightInstance(M.character,M)end end end
local function recomputeVisibility(L)local M=q[L]if not M then return end local
N,O if M.sourceCount==1 then local P=M.singleSource if P then N=P O=M.singleKey
end else N,O=getBestSource(M.sources)end local P=M.wanted local Q=M.inBudget
local R=N~=nil M.bestSource=N M.bestKey=O M.wanted=R if not P and R then x=x+1
if x<=i and y<i then setInBudget(M,true)else setInBudget(M,false)
ensureBudgetTicker()end elseif P and not R then if x>0 then x=x-1 end
setInBudget(M,false)end syncCharacterHighlightInstance(L,M)if P and not R then
if x<=i then promoteAllWithinCap()elseif Q then h.StepBudget(nil,false)end
elseif not P and R and x>i then h.StepBudget(nil,false)end end local function 
watchCharacter(L,M)local N={}if L.Destroying then N[#N+1]=L.Destroying:Connect(
function()h.RemoveAllHighlights(L)end)end if not M then N[#N+1]=L.
AncestryChanged:Connect(function()if not L.Parent or not L:IsDescendantOf(g)then
h.RemoveAllHighlights(L)end end)else N[#N+1]=L.AncestryChanged:Connect(function(
)local O=q[L]if O then syncCharacterHighlightInstance(L,O)end end)end return N
end local function teardownEntry(L,M,N)local O=M.inBudget if M.wanted and x>0
then x=x-1 end setInBudget(M,false)disconnectDataAuxConns(M)if M.highlight then
local P=M.highlight M.highlight=nil releaseHighlight(P)end table.clear(M.sources
)M.sourceCount=0 M.singleSource=nil M.singleKey=nil d.DisconnectList(M.
connections)removeEntryFromList(M)q[L]=nil if not N then if x<=i then
promoteAllWithinCap()elseif O then h.StepBudget(nil,false)end end return O end
local function removeHighlightInternal(L,M,N)local O=q[L]if not O then return
false,false end local P=O.sources[M]if not P then return false,false end O.
sources[M]=nil if O.appliedSource==P then O.appliedSource=nil end local Q=O.
sourceCount-1 O.sourceCount=Q if Q<=0 then local R=teardownEntry(L,O,N)return
true,R end if Q==1 then local R,S=next(O.sources)O.singleKey=R O.singleSource=S
end recomputeVisibility(L)return true,false end function h.SetOriginProvider(L)D
=type(L)=='function'and L or nil end function h.StepBudget(L,M)if x<=i then
promoteAllWithinCap()return end local N=os.clock()if not M and(N-C)<l then
return end C=N local O=g.CurrentCamera if not L and D then local P,Q=pcall(D)if
P and typeof(Q)=='Vector3'then L=Q end end if not L then L=O and O.CFrame.
Position or nil end if not L then return end local P,Q,R,S local T,U,V,W,X,Y,Z
if O then local _=O.CFrame P=_.Position Q=_.RightVector R=_.UpVector S=_.
LookVector local aa=O.ViewportSize local ab=aa.X local ac=aa.Y T=ab*0.5 U=ac*0.5
V=d.ComputeFocalLength(ab,ac,O.FieldOfView,O.FieldOfViewMode)local ad=ab*m local
ae=ac*m W,X=-ad,ab+ad Y,Z=-ae,ac+ae end local aa=E local ab=F local ac=G local
ad=0 local ae=1 local _=-1 local af=-1 for ag=1,s do local ah=r[ag]local ai=ah.
character if ah.wanted and ai.Parent~=nil and ai:IsDescendantOf(g)then local aj=
resolveModelRootPos(ai,ah)local ak,al if aj then local am=aj-L ak=vector.dot(am,
am)if O then local an=aj-P local ao=vector.dot(an,S)if ao>0 then local ap=V/ao
local aq=T+vector.dot(an,Q)*ap local ar=U-vector.dot(an,R)*ap al=(aq>=W and aq<=
X and ar>=Y and ar<=Z)and 0 or 1 else al=1 end else al=0 end else ak=math.huge
al=1 end if ad<i then ad=ad+1 aa[ad]=ah ab[ad]=ak ac[ad]=al if al>_ or(al==_ and
ak>af)then _=al af=ak ae=ad end elseif al<_ or(al==_ and ak<af)then aa[ae]=ah ab
[ae]=ak ac[ae]=al _=ac[1]af=ab[1]ae=1 for am=2,i do local an=ac[am]local ao=ab[
am]if an>_ or(an==_ and ao>af)then _=an af=ao ae=am end end end end end for ag=1
,ad do aa[ag]._markKeep=true end local ag=0 for ah=u,1,-1 do local ai=t[ah]if
not ai._markKeep then setInBudget(ai,false)if ai.highlight then ag=ag+1 H[ag]=ai
end end end for ah=1,ag do local ai=H[ah]H[ah]=nil disconnectDataAuxConns(ai)if
ai.highlight then local aj=ai.highlight ai.highlight=nil ai.appliedSource=nil
releaseHighlight(aj)end end for ah=1,ad do local ai=aa[ah]aa[ah]=nil ab[ah]=nil
ac[ah]=nil ai._markKeep=nil if ai.wanted then if not(ai.inBudget and ai.
highlight and ai.highlight.Parent~=nil and ai.appliedSource==ai.bestSource)then
setInBudget(ai,true)syncCharacterHighlightInstance(ai.character,ai)end end end
end function h.AddHighlight(aa,ab,ac,ad,ae,af)if typeof(aa)~='Instance'or not aa
:IsA('Model')or aa==g then return nil end if type(ab)~='string'then return nil
end if not ae and(not aa.Parent or not aa:IsDescendantOf(g))then return nil end
local ag=typeof(af)=='Instance'and af:IsA('BasePart')and af.Parent~=nil and af
or nil local ah=q[aa]if not ah then ah={character=aa,sources={},sourceCount=0,
singleSource=nil,singleKey=nil,connections=watchCharacter(aa,ae),watchFull=not
ae,bestSource=nil,bestKey=nil,appliedSource=nil,highlight=nil,wanted=false,
inBudget=false,cachedRoot=ag,_idx=nil,_budgetIdx=nil}q[aa]=ah addEntryToList(ah)
else if ag and not(ah.cachedRoot and ah.cachedRoot.Parent~=nil)then ah.
cachedRoot=ag end if not ae and not ah.watchFull then d.DisconnectList(ah.
connections)ah.connections=watchCharacter(aa,false)ah.watchFull=true end end
local ai=ah.sources[ab]if ai then ai.order=nextOrder()if ad~=nil then ai.
priority=ad end if type(ac)=='table'then local aj=ai.props for ak,al in ac do aj
[ak]=al end if ah.appliedSource==ai and ah.highlight and ah.highlight.Parent~=
nil then applyPartialProperties(ah.highlight,ac)end end else local aj={props=
type(ac)=='table'and table.clone(ac)or{},priority=ad or 0,order=nextOrder()}ah.
sources[ab]=aj local ak=ah.sourceCount+1 ah.sourceCount=ak if ak==1 then ah.
singleSource=aj ah.singleKey=ab else ah.singleSource=nil ah.singleKey=nil end
end recomputeVisibility(aa)return ah.highlight end function h.RemoveHighlight(aa
,ab)if type(ab)~='string'then return end removeHighlightInternal(aa,ab,false)end
function h.RemoveAllHighlights(aa)local ab=q[aa]if not ab then return end
teardownEntry(aa,ab,false)end function h.IsHighlighted(aa,ab)local ac=q[aa]if
not ac then return false end if ab==nil then return next(ac.sources)~=nil end
return ac.sources[ab]~=nil end function h.UpdateHighlight(aa,ab,ac)local ad=q[aa
]if not ad then return false end local ae=ad.sources[ab]if not ae then return
false end if type(ac)=='table'then local af=ae.props for ag,ah in ac do af[ag]=
ah end if ad.bestSource==ae then if ad.highlight and ad.highlight.Parent~=nil
then applyPartialProperties(ad.highlight,ac)elseif ad.inBudget and aa.Parent~=
nil and aa:IsDescendantOf(g)then syncCharacterHighlightInstance(aa,ad)end end
end return true end function h.UpdateSource(aa,ab)if type(aa)~='string'or type(
ab)~='table'then return 0 end local ac=0 for ad=1,s do local ae=r[ad]local af=ae
.sources[aa]if af then local ag=af.props for ah,ai in ab do ag[ah]=ai end if ae.
bestSource==af then if ae.highlight and ae.highlight.Parent~=nil then
applyPartialProperties(ae.highlight,ab)elseif ae.inBudget and ae.character.
Parent~=nil and ae.character:IsDescendantOf(g)then
syncCharacterHighlightInstance(ae.character,ae)end end ac=ac+1 end end return ac
end function h.RemoveSource(aa)if type(aa)~='string'then return 0 end local ab=I
local ac=0 for ad=1,s do local ae=r[ad]if ae.sources[aa]then ac=ac+1 ab[ac]=ae.
character end end if ac==0 then return 0 end local ad=false for ae=1,ac do local
af=ab[ae]ab[ae]=nil local ag,ah=removeHighlightInternal(af,aa,true)if ah then ad
=true end end if x<=i then promoteAllWithinCap()elseif ad then h.StepBudget(nil,
false)end return ac end function h.ClearAllHighlights()stopBudgetTicker()for aa=
1,s do local ab=r[aa]ab._idx=nil ab._budgetIdx=nil ab.inBudget=false
disconnectDataAuxConns(ab)if ab.highlight then local ac=ab.highlight ab.
highlight=nil releaseHighlight(ac)end table.clear(ab.sources)d.DisconnectList(ab
.connections)end table.clear(r)table.clear(t)table.clear(q)s=0 u=0 x=0 y=0 end
function h.SetExternalTicker(aa,ab)A=aa==true B=type(ab)=='function'and ab or
nil if A then stopBudgetTicker()if x>i and B then B()end elseif x>i then
ensureBudgetTicker()end end function h.NeedsBudgetStep()return x>i end function
h.RefreshAll(aa)for ab=1,s do local ac=r[ab]local ad=ac.character if ac.wanted
and ac.inBudget and ad.Parent~=nil and ad:IsDescendantOf(g)then local ae=ac.
highlight if not ae or ae.Parent==nil then syncCharacterHighlightInstance(ad,ac)
elseif aa then local af=v[ae]pcall(function()ae.Enabled=false ae.Adornee=ad ae.
Enabled=true end)if af then af.Adornee=ad af.Enabled=true end end end end end
function h.Destroy()D=nil A=false B=nil h.ClearAllHighlights()
drainHighlightPool()end return h