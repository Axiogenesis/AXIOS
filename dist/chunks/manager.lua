local require=...;local a=type(cloneref)=='function'and cloneref or function(a)return a end local
b=a(game:GetService('Players'))local c=a(game:GetService('Workspace'))local d=c.
Terrain local e=128 local f=24 local g=250 local h=Enum.HumanoidStateType.Dead
local i=require('util')local j={Part=true,MeshPart=true,WedgePart=true,
CornerWedgePart=true,TrussPart=true,UnionOperation=true,Seat=true,VehicleSeat=
true,SpawnLocation=true,Decal=true,Texture=true,Attachment=true,Motor6D=true,
Weld=true,WeldConstraint=true,Sound=true,ParticleEmitter=true,PointLight=true,
SpotLight=true,SurfaceLight=true,Script=true,LocalScript=true,ModuleScript=true,
NumberValue=true,StringValue=true,BoolValue=true,ObjectValue=true,IntValue=true,
SpecialMesh=true,SurfaceGui=true,BillboardGui=true,Beam=true,Trail=true}local k=
b.LocalPlayer local function isLiveInstance(l)if typeof(l)~='Instance'then
return false end local m=l.Parent if m==nil then return false end if m==game
then return true end local n=m.ClassName if n=='Workspace'or n=='Players'then
return true end return l:IsDescendantOf(game)end local function isParented(l)
return l~=nil and l.Parent~=nil end local l=i.ResolveCharacterRoot local m=i.
IsEmptyList local function normalizeNPCDetectionMode(n)if n=='Smart'or n=='All'
then return n end return'Humanoid'end local function hasBasePartChild(n,o)local
p=n:FindFirstChild(o)return p~=nil and p:IsA('BasePart')end local function 
hasHealthMarker(n)if type(n:GetAttribute('Health'))=='number'or type(n:
GetAttribute('HP'))=='number'or type(n:GetAttribute('MaxHealth'))=='number'then
return true end local o=n:FindFirstChild('Health')or n:FindFirstChild('HP')
return o~=nil and(o.ClassName=='NumberValue'or o.ClassName=='IntValue')end local 
function matchesHeuristicNPC(n,o,p)local q=hasBasePartChild(n,'Head')local r=
hasBasePartChild(n,'HumanoidRootPart')if q and(r or hasBasePartChild(n,
'UpperTorso')or hasBasePartChild(n,'Torso')or hasBasePartChild(n,'LowerTorso'))
then return true end if r and(hasBasePartChild(n,'UpperTorso')or
hasBasePartChild(n,'Torso'))then return true end if n:FindFirstChildOfClass(
'AnimationController')~=nil then if not o then return true end if q or r or(p
and hasBasePartChild(n,p))or hasHealthMarker(n)then return true end end return
false end local function disconnectConn(n)if n and n.Connected then n:
Disconnect()end return nil end local n={}n.__index=n function n.new()return
setmetatable({_conns={}},n)end function n:Track(o,p)if not o then return nil end
local q=self._conns if p~=nil then local r=q[p]if r and r~=o and r.Connected
then r:Disconnect()end q[p]=o else q[o]=o end return o end function n:Connect(o,
p,q)if not o or not p then return nil end return self:Track(o:Connect(p),q)end
function n:Disconnect(o)if o==nil then return end local p=self._conns[o]if not p
then return end self._conns[o]=nil if p.Connected then p:Disconnect()end end
function n:DisconnectAll()local o=self._conns for p,q in o do if q.Connected
then q:Disconnect()end end table.clear(o)end function n:Destroy()self:
DisconnectAll()end local o={PLAYER_ENABLED=true,NPC_ENABLED=false,NPC_FILTER=nil
,NPC_DIRECTORIES={},ON_CHARACTER_ADDED=nil,ON_CHARACTER_REMOVING=nil,
ON_NPC_ADDED=nil,ON_NPC_REMOVING=nil,TARGET_LIMB=nil,FORCEFIELD_CHECK=false,
STOP_TRACKING_ON_DEATH=true,DEATH_DETECT_METHOD='Health',NPC_DETECTION_MODE=
'Humanoid',CUSTOM_HEALTH_CHECK=nil,CUSTOM_DEATH_EVENTS=false,ON_LIMB_READY=nil,
ON_LIMB_LOST=nil,ON_TARGET_REVIVED=nil,NPC_SPAWN_WAIT_TIMEOUT=5,
GET_PLAYER_FROM_CHARACTER=nil,CUSTOM_CHARACTER_SYSTEM=false,TEAM_MODE='none',
CUSTOM_TEAM_RESOLVER=nil,TEAM_WHITELIST=nil,TEAM_BLACKLIST=nil,PLAYER_WHITELIST=
nil,PLAYER_BLACKLIST=nil}local p={TEAM_WHITELIST=true,TEAM_BLACKLIST=true,
PLAYER_WHITELIST=true,PLAYER_BLACKLIST=true,NPC_DIRECTORIES=true}local function 
normalizeDirectoryPath(q)q=tostring(q or'')q=string.gsub(q,'^%s+','')q=string.
gsub(q,'%s+$','')q=string.gsub(q,'^game:GetService%(%s*[\'"]([^\'"]+)[\'"]%s*%)'
,'%1')q=string.gsub(q,'^game%.','')if string.lower(string.sub(q,1,9))==
'workspace'then local r=string.sub(q,10,10)if r==''or r=='.'or r==':'or r=='['
then q='Workspace'..string.sub(q,10)end end q=string.gsub(q,
':%s*WaitForChild%(%s*[\'"]([^\'"]+)[\'"]%s*%)','.%1')q=string.gsub(q,
':%s*FindFirstChild%(%s*[\'"]([^\'"]+)[\'"]%s*%)','.%1')q=string.gsub(q,
'%[%s*[\'"]([^\'"]+)[\'"]%s*%]','.%1')q=string.gsub(q,'%.+','.')q=string.gsub(q,
'^%.','')q=string.gsub(q,'%.$','')return q end local function 
sanitizeDirectoryList(q)if type(q)~='table'then return{}end local r={}local s={}
for t=1,#q do local u=q[t]if type(u)=='string'then local v=
normalizeDirectoryPath(u)if v~=''and not s[v]then s[v]=true r[#r+1]=v end elseif
typeof(u)=='Instance'and not s[u]then s[u]=true r[#r+1]=u end end return r end
local function areListsEqual(q,r)if q==r then return true end if m(q)and m(r)
then return true end if type(q)~='table'or type(r)~='table'then return false end
local s=#q if s~=#r then return false end for t=1,s do if q[t]~=r[t]then return
false end end return true end local function mergeSettings(q)local r=table.
clone(o)if type(q)=='table'then for s,t in q do if s=='NPC_DIRECTORIES'then r[s]
=sanitizeDirectoryList(t)elseif p[s]and type(t)=='table'then r[s]=table.clone(t)
else r[s]=t end end end if type(r.NPC_DIRECTORIES)~='table'then r.
NPC_DIRECTORIES={}elseif not(type(q)=='table'and type(q.NPC_DIRECTORIES)==
'table')then r.NPC_DIRECTORIES=table.clone(r.NPC_DIRECTORIES)end r.
NPC_DETECTION_MODE=normalizeNPCDetectionMode(r.NPC_DETECTION_MODE)return r end
local function compilePlayerList(q)if type(q)~='table'or#q==0 then return nil
end local r,s,t={},{},{}for u=1,#q do local v=q[u]local w=type(v)if w=='number'
then r[v]=true elseif w=='string'then s[v]=true elseif typeof(v)=='Instance'and
v.ClassName=='Player'then t[v]=true end end return{byId=r,byName=s,byInst=t}end
local function compileTeamList(q)if type(q)~='table'or#q==0 then return nil end
local r,s={},{}for t=1,#q do local u=q[t]if type(u)=='string'then r[u]=true
elseif typeof(u)=='Instance'and u.ClassName=='Team'then s[u]=true end end return
{byName=r,byInst=s}end local function matchCompiledPlayer(q,r)return q.byInst[r]
==true or q.byId[r.UserId]==true or q.byName[r.Name]==true end local function 
matchCompiledTeam(q,r)if r==nil then return false end if typeof(r)=='Instance'
then return q.byInst[r]==true or q.byName[r.Name]==true end return q.byInst[r]==
true or q.byName[tostring(r)]==true end local function getPlayerFromCharacter(q,
r)local s=q.GET_PLAYER_FROM_CHARACTER if s then local t,u=pcall(s,r)if t and u~=
nil then return u end return nil end return b:GetPlayerFromCharacter(r)end local 
function parseLimbPath(q)if type(q)~='string'or q==''then return nil end local r
={}local s={}local t={}for u in string.gmatch(q,'[^%.]+')do local v=string.
match(u,'^%s*(.-)%s*$')if v~=''then local w=#r+1 r[w]=v s[w]='Step'..w t[w]=
'Int'..w end end if#r==0 then return nil end return{segs=r,stepKeys=s,intKeys=t}
end local function splitNormalizedRoot(q)if type(q)~='string'or q==''then return
nil,nil,true end local r=normalizeDirectoryPath(q)if r==''then return nil,nil,
true end local s=string.split(r,'.')if#s==0 then return nil,nil,true end local t
=s[1]local u=string.lower(t)local v if u=='game'then v=game elseif u==
'workspace'then v=c else local w,x=pcall(game.GetService,game,t)if not w or not
x then return nil,nil,true end v=a(x)end return v,s,false end local function 
resolvePathImmediate(q)local r,s=splitNormalizedRoot(q)if not r then return nil
end for t=2,#s do local u=s[t]if u~=''then r=r:FindFirstChild(u)if not r then
return nil end end end return r end local q={}local function disconnectList(r)if
not r then return end for s,t in r do if t and t.Connected then t:Disconnect()
end end table.clear(r)end local function findMatchingChild(r,s,t)local u=r:
FindFirstChild(s)if not u then return nil end if not t or u:IsA('BasePart')then
return u end local v=r:GetChildren()for w=1,#v do local x=v[w]if x.Name==s and x
:IsA('BasePart')then return x end end return nil end local r={}r.__index=r
function r.new(s,t,u,v,w,x)local y=setmetatable({_manager=s,model=t,player=u,
_dir=v,_humanoid=w,_destroyed=false,_ready=false,_eligible=u~=nil,_tracked=false
,_died=false,_ffCount=0,_customPolled=false,_anchor=nil,_limb=nil,_limbReady=
false,_pathData=nil,_ancestryConn=nil,_anchorConn=nil,_waitDescConn=nil,
_waitPrimConn=nil,_deathConn=nil,_ffAddConn=nil,_ffRemConn=nil,_humWaitConn=nil,
_limbConn=nil,_limbWaitConn=nil,_pathConns=nil,_filterAttrConn=nil,
_filterChildConn=nil,_filterReevalQueued=false},r)if u~=nil then y:
_bindAncestry()y:_refreshStream()else y:EvaluateFilter(x)end return y end
function r:IsBlocked()return self._died or self._ffCount>0 end function r:IsDead
()return self._died end function r:GetAnchor()if self._destroyed then return nil
end local s=self._anchor if s and s.Parent~=nil and(s.Parent==self.model or s:
IsDescendantOf(self.model))then return s end return nil end function r:
GetHumanoid()local s=self._humanoid if s and s.Parent==self.model then return s
end s=self.model and self.model:FindFirstChildOfClass('Humanoid')or nil self.
_humanoid=s return s end function r:_bindAncestry()if self._ancestryConn or
typeof(self.model)~='Instance'then return end self._ancestryConn=self.model.
AncestryChanged:Connect(function()if not self._destroyed then self:
_refreshStream()end end)end function r:_disconnectWaitSignals()self.
_waitDescConn=disconnectConn(self._waitDescConn)self._waitPrimConn=
disconnectConn(self._waitPrimConn)end function r:_ensureWaitSignals()local s=
self.model if not self._waitDescConn then self._waitDescConn=s.DescendantAdded:
Connect(function(t)if not self._destroyed and t:IsA('BasePart')then self:
_refreshStream()end end)end if not self._waitPrimConn then self._waitPrimConn=s:
GetPropertyChangedSignal('PrimaryPart'):Connect(function()if not self._destroyed
then self:_refreshStream()end end)end end function r:_bindAnchor(s)if self.
_anchor==s then return end self._anchor=s self._anchorConn=disconnectConn(self.
_anchorConn)if not s then return end self._anchorConn=s.AncestryChanged:Connect(
function()if not self._destroyed then self:_refreshStream()end end)end function
r:_teardownGuard()self._deathConn=disconnectConn(self._deathConn)self._ffAddConn
=disconnectConn(self._ffAddConn)self._ffRemConn=disconnectConn(self._ffRemConn)
self._humWaitConn=disconnectConn(self._humWaitConn)if self._customPolled then
self._customPolled=false self._manager:_unregisterCustomHealthGuard(self)end
self._died=false self._ffCount=0 end function r:_bindForceField()local s=self.
model local t=0 if s:FindFirstChildWhichIsA('ForceField')then local u=s:
GetChildren()for v=1,#u do if u[v].ClassName=='ForceField'then t=t+1 end end end
self._ffCount=t self._ffAddConn=s.ChildAdded:Connect(function(u)if self.
_destroyed or u.ClassName~='ForceField'then return end local v=self:IsBlocked()
self._ffCount=self._ffCount+1 if not v and self:IsBlocked()then self:
_updateTrackedState(false,false)end end)self._ffRemConn=s.ChildRemoved:Connect(
function(u)if self._destroyed or u.ClassName~='ForceField'then return end local
v=self:IsBlocked()self._ffCount=math.max(0,self._ffCount-1)if v and not self:
IsBlocked()then self:_updateTrackedState(false,false)end end)end function r:
_connectReviveSignal(s)if self._destroyed or not s or not isLiveInstance(self.
model)then return end self._deathConn=disconnectConn(self._deathConn)local t=
self._manager._settings.DEATH_DETECT_METHOD if t=='Health'then self._deathConn=s
:GetPropertyChangedSignal('Health'):Connect(function()if not self._destroyed and
s.Health>0 then self:_onRevived(s)end end)elseif s.StateChanged then self.
_deathConn=s.StateChanged:Connect(function(u,v)if not self._destroyed and v~=h
and s.Health>0 then self:_onRevived(s)end end)end end function r:
_connectDeathSignal(s)if self._destroyed then return end self._humanoid=s self.
_deathConn=disconnectConn(self._deathConn)local t=self._manager._settings.
DEATH_DETECT_METHOD if t=='Health'then if s.Health<=0 then self:_onDied(s,true)
return end self._deathConn=s:GetPropertyChangedSignal('Health'):Connect(function
()if not self._destroyed and s.Health<=0 then self:_onDied(s,false)end end)else
if s.GetState and s:GetState()==h then self:_onDied(s,true)return end self.
_deathConn=s.Died:Connect(function()if not self._destroyed then self:_onDied(s,
false)end end)end end function r:_onDied(s,t)if self._destroyed or self._died
then return end self._died=true self._deathConn=disconnectConn(self._deathConn)
if s then self:_connectReviveSignal(s)end if not t then self:
_updateTrackedState(true,false)end end function r:_onRevived(s)if self.
_destroyed or not self._died then return end self._died=false self._deathConn=
disconnectConn(self._deathConn)if s and s.Parent==self.model then self:
_connectDeathSignal(s)end self:_updateTrackedState(false,true)end function r:
_evaluateCustomHealth(s)if self._destroyed then return end local t=self._manager
._settings.CUSTOM_HEALTH_CHECK if type(t)~='function'then return end local u,v=
pcall(t,self.model,self.player)if not u then return end local w=(v==false)if w~=
self._died then self._died=w if not s then self:_updateTrackedState(w,not w)end
end end function r:PollCustomHealth()if self._destroyed or not self.
_customPolled then return end self:_evaluateCustomHealth(false)end function r:
SetDead(s)if self._destroyed then return end if not self._manager._settings.
STOP_TRACKING_ON_DEATH then return end local t=s==true if t~=self._died then
self._died=t self:_updateTrackedState(t,not t)end end function r:RefreshGuard(s)
if self._destroyed then return end local t=self:IsBlocked()local u=self._died
self:_teardownGuard()local v=self.model if not isParented(v)then return end
local w=self._manager._settings if w.FORCEFIELD_CHECK then self:_bindForceField(
)end if w.STOP_TRACKING_ON_DEATH then if type(w.CUSTOM_HEALTH_CHECK)=='function'
then if not w.CUSTOM_DEATH_EVENTS then self._customPolled=true self._manager:
_registerCustomHealthGuard(self)end self:_evaluateCustomHealth(true)else local x
=self._humanoid local y=(x and x.Parent==v)and x or v:FindFirstChildOfClass(
'Humanoid')self._humanoid=y if y then self:_connectDeathSignal(y)elseif self.
_manager:_isHumanoidRequired()or self.player~=nil then self._humWaitConn=v.
ChildAdded:Connect(function(z)if not self._destroyed and z.ClassName=='Humanoid'
then self._humWaitConn=disconnectConn(self._humWaitConn)self:
_connectDeathSignal(z)if self._died~=u then self:_updateTrackedState(self._died,
not self._died)end end end)end end end if s then local x=self:IsBlocked()if t~=x
then self:_updateTrackedState(self._died and not u,u and not self._died)else
self:_updateTrackedState(self._died,false)end end end function r:_setReady(s)if
self._ready==s then return end self._ready=s if s then self:RefreshGuard(false)
self:_updateTrackedState(false,false)else self:_teardownGuard()self:
_updateTrackedState(false,false)end end function r:_refreshStream()if self.
_destroyed then return end local s=self.model if not isLiveInstance(s)then self:
_bindAnchor(nil)self:_disconnectWaitSignals()self:_setReady(false)return end
local t=self._anchor if t and t.Parent~=nil and(t.Parent==s or t:IsDescendantOf(
s))then self:_disconnectWaitSignals()self:_setReady(true)return end local u=l(s)
if u then self:_disconnectWaitSignals()self:_bindAnchor(u)self:_setReady(true)
else self:_bindAnchor(nil)self:_ensureWaitSignals()self:_setReady(false)end end
function r:_clearPathConns()if self._pathConns then disconnectList(self.
_pathConns)end end function r:_resolveMultiStep(s,t,u)if self._destroyed or self
._limbReady or not isParented(s)then return end local v=t.segs local w=t.
stepKeys local x=t.intKeys local y=v[u]local z=u==#v local A=w[u]local B=self.
_pathConns if not B then B={}self._pathConns=B end local function proceed(C)if
self._destroyed or self._limbReady then return end if z then for D=1,u-1 do
local E=x[D]B[E]=disconnectConn(B[E])end self:_onLimbFound(C)else local D=x[u]B[
D]=disconnectConn(B[D])B[D]=C.AncestryChanged:Connect(function()if self.
_destroyed then return end if C.Parent==nil or not C:IsDescendantOf(self.model)
then for E=u,#v do B[w[E] ]=disconnectConn(B[w[E] ])B[x[E] ]=disconnectConn(B[x[
E] ])end if self._limbReady then self:_onLimbStreamLost()else self:
_resolveMultiStep(s,t,u)end end end)self:_resolveMultiStep(C,t,u+1)end end local
C=findMatchingChild(s,y,z)if C then proceed(C)else B[A]=disconnectConn(B[A])B[A]
=s.ChildAdded:Connect(function(D)if D.Name==y and(not z or D:IsA('BasePart'))
then B[A]=disconnectConn(B[A])proceed(D)end end)end end function r:
_startLimbTracking()if self._destroyed or self._limbReady or not isParented(self
.model)then return end local s=self._manager._limbPath self._pathData=s if not s
then return end local t=s.segs if#t==1 then local u=t[1]local v=
findMatchingChild(self.model,u,true)if v then self:_onLimbFound(v)else self.
_limbWaitConn=disconnectConn(self._limbWaitConn)self._limbWaitConn=self.model.
ChildAdded:Connect(function(w)if not self._destroyed and not self._limbReady and
w.Name==u and w:IsA('BasePart')then self._limbWaitConn=disconnectConn(self.
_limbWaitConn)self:_onLimbFound(w)end end)end else self:_resolveMultiStep(self.
model,s,1)end end function r:_onLimbFound(s)self._limbWaitConn=disconnectConn(
self._limbWaitConn)self:_clearPathConns()self._limb=s self._limbReady=true self.
_limbConn=disconnectConn(self._limbConn)self._limbConn=s.AncestryChanged:
Connect(function()if self._destroyed then return end if s.Parent==nil or not
isParented(self.model)or not s:IsDescendantOf(self.model)then self:
_onLimbStreamLost()end end)self._manager:_onLimbReady(self.player,self.model,s)
end function r:_onLimbStreamLost()if self._destroyed or not self._limbReady then
return end self._limbReady=false local s=self._limb self._limb=nil self.
_limbConn=disconnectConn(self._limbConn)self:_clearPathConns()self._manager:
_onLimbLost(self.player,self.model,s,false)if not self._destroyed and self.
_tracked and not self._limbReady and isParented(self.model)and self._manager.
_limbPath then self:_startLimbTracking()end end function r:_teardownLimbTracking
(s)self._limbConn=disconnectConn(self._limbConn)self._limbWaitConn=
disconnectConn(self._limbWaitConn)self:_clearPathConns()local t=self._limbReady
local u=self._limb self._limbReady=false self._limb=nil if t or s then self.
_manager:_onLimbLost(self.player,self.model,u,s==true)end end function r:
RefreshLimb()if self._destroyed then return end self:_teardownLimbTracking(false
)if not self._destroyed and self._tracked and self._manager._limbPath then self:
_startLimbTracking()end end function r:_updateTrackedState(s,t)if self.
_destroyed then return end local u=self._manager local v=self.model local w=self
._ready and self._eligible and not self:IsBlocked()if w and not self._tracked
then self._tracked=true u:_onTargetTracked(v)local x=self:GetAnchor()or l(v)
local y=self:GetHumanoid()if self.player then u:_fireCallback(
'ON_CHARACTER_ADDED',u._settings.ON_CHARACTER_ADDED,self.player,v,x,y)else u:
_fireCallback('ON_NPC_ADDED',u._settings.ON_NPC_ADDED,v,x,y)end if t and not
self._destroyed and self._tracked then u:_onTargetRevived(self.player,v,x,y)end
if not self._destroyed and self._tracked and u._limbPath then self:
_startLimbTracking()end elseif not w and self._tracked then self._tracked=false
local x=s==true or self._died self:_teardownLimbTracking(x)if not self.
_destroyed then u:_onTargetUntracked(v)if self.player then u:_fireCallback(
'ON_CHARACTER_REMOVING',u._settings.ON_CHARACTER_REMOVING,self.player,v)else u:
_fireCallback('ON_NPC_REMOVING',u._settings.ON_NPC_REMOVING,v)end end end end
function r:_disconnectFilterWatch()self._filterAttrConn=disconnectConn(self.
_filterAttrConn)self._filterChildConn=disconnectConn(self._filterChildConn)self.
_filterReevalQueued=false end function r:_bindFilterWatch()if self._destroyed or
self._eligible or self._filterAttrConn then return end local s=self.model if not
isLiveInstance(s)then return end local t=self._manager if not t:
_isHumanoidRequired()or type(t._settings.NPC_FILTER)~='function'then return end
local u=t._generation local function queueReeval()if self._destroyed or self.
_eligible or self._filterReevalQueued then return end self._filterReevalQueued=
true task.defer(function()self._filterReevalQueued=false if self._destroyed or
self._eligible or not t._running or not t._npcConnsStarted or t._generation~=u
or t._npcSet[s]~=self then return end if not self:IsStructurallyValid()then t:
_unregisterNPC(s)return end self:EvaluateFilter(false)end)end self.
_filterAttrConn=s.AttributeChanged:Connect(queueReeval)self._filterChildConn=s.
ChildAdded:Connect(queueReeval)end function r:EvaluateFilter(s)if self.
_destroyed or self.player~=nil then return end local t=true if not s then local
u=self._manager._settings.NPC_FILTER if type(u)=='function'then local v,w=pcall(
u,self.model)t=(v and w)and true or false end end self._eligible=t if t then
self:_disconnectFilterWatch()if not self._ancestryConn then self:_bindAncestry()
self:_refreshStream()return end else self:_teardownGuard()self._ancestryConn=
disconnectConn(self._ancestryConn)self:_bindAnchor(nil)self:
_disconnectWaitSignals()self._ready=false end self:_updateTrackedState(false,
false)if not t and not self._destroyed and self._manager:_isHumanoidRequired()
and type(self._manager._settings.NPC_FILTER)=='function'then self:
_bindFilterWatch()else self:_disconnectFilterWatch()end end function r:
IsStructurallyValid()local s=self._manager local t=self.model if not isParented(
t)or not t:IsA('Model')then return false end if t==s:GetLocalCharacter()then
return false end local u=t:FindFirstChildOfClass('Humanoid')if not u then if s:
_isHumanoidRequired()then return false end if type(s._settings.NPC_FILTER)~=
'function'then local v=(self._dir==c)and s._usingFallbackWorkspace local w=s.
_settings.NPC_DETECTION_MODE if w=='Smart'and not matchesHeuristicNPC(t,v,s:
_getTargetLimbFirstSeg())then return false elseif w=='All'and(v or t:
FindFirstChildWhichIsA('BasePart')==nil)then return false end end end if s:
GetPlayerFromCharacter(t)then return false end return true end function r:
Destroy()if self._destroyed then return end local s=self._tracked local t=self.
model local u=self.player self._tracked=false self._destroyed=true self:
_disconnectFilterWatch()self:_teardownLimbTracking(false)self:_teardownGuard()
self._ancestryConn=disconnectConn(self._ancestryConn)self:_bindAnchor(nil)self:
_disconnectWaitSignals()self._ready=false self._humanoid=nil if s then self.
_manager:_onTargetUntracked(t)if u then self._manager:_fireCallback(
'ON_CHARACTER_REMOVING',self._manager._settings.ON_CHARACTER_REMOVING,u,t)else
self._manager:_fireCallback('ON_NPC_REMOVING',self._manager._settings.
ON_NPC_REMOVING,t)end end end local s={}s.__index=s function s.new(t,u,v)local w
=setmetatable({_parent=t,player=u,_destroyed=false,_character=nil,_entry=nil,
_eligible=false,_charAddConn=nil,_charRemConn=nil,_teamConn=nil},s)w:
UpdateCharacterModeSignals()w:UpdateTeamSignal()w._eligible=t:
_evaluatePlayerFilter(u)local x=v if not x and not t._settings.
CUSTOM_CHARACTER_SYSTEM then x=u.Character end if x then w:_onCharacterAdded(x)
end return w end function s:UpdateCharacterModeSignals()if self._destroyed then
return end if not self._parent._settings.CUSTOM_CHARACTER_SYSTEM then if not
self._charAddConn then self._charAddConn=self.player.CharacterAdded:Connect(
function(t)self:_onCharacterAdded(t)end)end if not self._charRemConn then self.
_charRemConn=self.player.CharacterRemoving:Connect(function(t)self:
_onCharacterRemoving(t)end)end else self._charAddConn=disconnectConn(self.
_charAddConn)self._charRemConn=disconnectConn(self._charRemConn)end end function
s:UpdateTeamSignal()local t=self._parent._settings if t.TEAM_MODE~='none'then if
not self._teamConn then self._teamConn=self.player:GetPropertyChangedSignal(
'Team'):Connect(function()self:EvaluateFilter()end)end else self._teamConn=
disconnectConn(self._teamConn)end end function s:EvaluateFilter()if self.
_destroyed then return end local t=self._parent:_evaluatePlayerFilter(self.
player)self._eligible=t if t then if self._character and not self._entry then
local u=r.new(self._parent,self._character,self.player)if self._destroyed or
self._character~=u.model or not self._eligible then u:Destroy()else self._entry=
u end end elseif self._entry then local u=self._entry self._entry=nil u:Destroy(
)end end function s:_onCharacterAdded(t)if self._destroyed or typeof(t)~=
'Instance'or not t:IsA('Model')then return end self._parent:_unregisterNPC(t)if
self._character==t then if self._eligible and not self._entry then self:
EvaluateFilter()end return end if self._character~=nil then self:
_onCharacterRemoving(self._character)if self._destroyed then return end end self
._character=t self._parent._playerCharSet[t]=true if type(self._parent._settings
.CUSTOM_TEAM_RESOLVER)=='function'then self._eligible=self._parent:
_evaluatePlayerFilter(self.player)end if self._eligible then local u=r.new(self.
_parent,t,self.player)if self._destroyed or self._character~=t or not self.
_eligible then u:Destroy()else self._entry=u end end end function s:
_onCharacterRemoving(t)if self._destroyed then return end if t~=nil and self.
_character~=t then return end local u=self._character if not u then return end
if self._entry then local v=self._entry self._entry=nil v:Destroy()end if self.
_character==u then self._character=nil end self._parent._playerCharSet[u]=nil
end function s:Destroy()if self._destroyed then return end self._destroyed=true
self._charAddConn=disconnectConn(self._charAddConn)self._charRemConn=
disconnectConn(self._charRemConn)self._teamConn=disconnectConn(self._teamConn)if
self._entry then local t=self._entry self._entry=nil t:Destroy()end local t=self
._character if t then self._parent._playerCharSet[t]=nil end self._character=nil
end local t={}t.__index=t function t:_fireCallback(u,v,...)if type(v)~=
'function'then return true end return(pcall(v,...))end function t:
_recompileFilters()local u=self._settings self._compiledPlayerWhitelist=
compilePlayerList(u.PLAYER_WHITELIST)self._compiledPlayerBlacklist=
compilePlayerList(u.PLAYER_BLACKLIST)self._compiledTeamWhitelist=
compileTeamList(u.TEAM_WHITELIST)self._compiledTeamBlacklist=compileTeamList(u.
TEAM_BLACKLIST)end function t:_evaluatePlayerFilter(u)local v=self._settings
local w=self._compiledPlayerWhitelist if w then if not matchCompiledPlayer(w,u)
then return false end end local x=self._compiledPlayerBlacklist if x then if
matchCompiledPlayer(x,u)then return false end end local y=v.TEAM_MODE if y==
'none'then return true end local z=k local A=v.CUSTOM_TEAM_RESOLVER local B,C if
type(A)=='function'then local D,E=pcall(A,z)local F,G=pcall(A,u)B=D and E or nil
C=F and G or nil else B=z and z.Team or nil C=u.Team end if y=='same'then if B==
nil or C==nil then return false end return B==C elseif y=='different'then if B~=
nil then return C~=B end return true elseif y=='whitelist'then local D=self.
_compiledTeamWhitelist if not D then return false end return matchCompiledTeam(D
,C)elseif y=='blacklist'then local D=self._compiledTeamBlacklist if not D then
return true end return not matchCompiledTeam(D,C)end return true end function t.
new(u)local v=mergeSettings(u)local w=Instance.new('BindableEvent')local x=
setmetatable({_settings=v,_limbPath=parseLimbPath(v.TARGET_LIMB),
_compiledPlayerWhitelist=nil,_compiledPlayerBlacklist=nil,_compiledTeamWhitelist
=nil,_compiledTeamBlacklist=nil,_playerTable={},_playerCharSet={},
_playerRescanTimer=nil,_customPlayerChars={},_customCharToPlayer={},_npcSet={},
_customHealthGuards={},_customHealthPoller=false,_externalPoller=false,
_externalWakeFn=nil,_pendingWatchConns={},_pendingWatchAncestry={},
_pendingWatchTimers={},_pendingWatchDeadlines={},_pendingWatchDirs={},
_pendingWatchCount=0,_limbRefreshToken=nil,_connections=nil,_npcConnections=nil,
_localConns=n.new(),_playerConnsStarted=false,_npcConnsStarted=false,
_usingFallbackWorkspace=false,_running=false,_destroyed=false,_generation=0,
_playerGeneration=0,_runGeneration=0,_dirIdCounter=0,_dirUidMap={},_dirRefCount=
{},_stringDirMap={},_stringWatchTokens={},_stringWatchConns={},_npcDirOwners={},
_customLocalChar=nil,_localAnchor=nil,_localAnchorChar=nil,_sampleChar=nil,
_lastEmittedRefChar=nil,_refCharBindable=w,ReferenceCharacterChanged=w.Event},t)
x:_recompileFilters()x:_bindLocalPlayerSignals()return x end function t:
_isHumanoidRequired()return self._settings.NPC_DETECTION_MODE=='Humanoid'end
function t:_getTargetLimbFirstSeg()return self._limbPath and self._limbPath.segs
[1]or nil end function t:IsRunning()return self._running and not self._destroyed
end function t:GetPlayerFromCharacter(u)if not u then return nil end local v=
self._customCharToPlayer[u]if v then if isLiveInstance(v)then return v end self.
_customCharToPlayer[u]=nil self._customPlayerChars[v]=nil end return
getPlayerFromCharacter(self._settings,u)end function t:
_emitReferenceCharIfChanged()if self._destroyed or not self._refCharBindable
then return end local u=self:GetReferenceCharacter()if u and u~=self.
_lastEmittedRefChar then self._lastEmittedRefChar=u self._refCharBindable:Fire(u
)elseif not u then self._lastEmittedRefChar=nil end end function t:
_onTargetTracked(u)if not u or self._destroyed then return end if not self:
GetLocalCharacter()and not isLiveInstance(self._sampleChar)then self._sampleChar
=u self:_emitReferenceCharIfChanged()end end function t:_onTargetUntracked(u)if
not u or self._destroyed then return end if self._sampleChar==u or self.
_lastEmittedRefChar==u then if self._sampleChar==u then self._sampleChar=nil end
self:_emitReferenceCharIfChanged()end end function t:_bindLocalPlayerSignals()if
self._destroyed then return end local u=k if u then self._localConns:Disconnect(
'WaitLocalPlayer')local v=self._playerTable[u]if v then self._playerTable[u]=nil
v:Destroy()end if u.Character then self:_unregisterNPC(u.Character)end self.
_localConns:Connect(u:GetPropertyChangedSignal('Character'),function()if self.
_destroyed then return end local w=u.Character if w then self:_unregisterNPC(w)
end self:_emitReferenceCharIfChanged()end,'LocalCharChanged')self:
_emitReferenceCharIfChanged()else self._localConns:Connect(b:
GetPropertyChangedSignal('LocalPlayer'),function()k=b.LocalPlayer if not self.
_destroyed then self:_bindLocalPlayerSignals()if self._running and self.
_playerConnsStarted then self:_bindLocalTeamSignal()end end end,
'WaitLocalPlayer')end end function t:_bindLocalTeamSignal()if not self.
_connections then return end local u=k if not u then return end self.
_connections:Connect(u:GetPropertyChangedSignal('Team'),function()if not self.
_running or self._destroyed then return end local v=self._settings.TEAM_MODE if
v=='none'or v=='whitelist'or v=='blacklist'then return end for w,x in self.
_playerTable do if not self._running or self._destroyed then break end x:
EvaluateFilter()end end,'LocalTeamChanged')end function t:SetLocalCharacter(u)if
self._destroyed then return end if u~=nil and not isLiveInstance(u)then u=nil
end if self._customLocalChar==u then return end self._customLocalChar=u if u
then self:_unregisterNPC(u)local v=k if v and self._playerTable[v]then local w=
self._playerTable[v]self._playerTable[v]=nil w:Destroy()end end self:
_emitReferenceCharIfChanged()end function t:GetLocalCharacter()if self.
_destroyed then return nil end local u=self._customLocalChar if u then if
isLiveInstance(u)then return u end self._customLocalChar=nil end local v=k local
w=v and v.Character or nil return isLiveInstance(w)and w or nil end function t:
GetLocalAnchor()if self._destroyed then return nil end local u=self:
GetLocalCharacter()if not u then self._localAnchor=nil self._localAnchorChar=nil
return nil end local v=self._localAnchor if self._localAnchorChar==u and v and v
.Parent~=nil and(v.Parent==u or v:IsDescendantOf(u))then return v end local w=l(
u)self._localAnchorChar=u self._localAnchor=w return w end function t:
GetTargetContext(u)if self._destroyed or not u then return nil,nil,nil end local
v=self:GetPlayerFromCharacter(u)if v then local w=self._playerTable[v]if w and w
._entry and w._character==u then local x=w._entry local y=x:GetAnchor()or l(u)
local z=x:GetHumanoid()return y,z,v end end local w=self._npcSet[u]if w then
local x=w:GetAnchor()or l(u)local y=w:GetHumanoid()return x,y,nil end return l(u
),u:FindFirstChildOfClass('Humanoid'),v end function t:SetSampleCharacter(u)if
self._destroyed then return end if u~=nil and not isLiveInstance(u)then u=nil
end self._sampleChar=u self:_emitReferenceCharIfChanged()end function t:
GetReferenceCharacter()if self._destroyed then return nil end local u=self:
GetLocalCharacter()if u then return u end if isLiveInstance(self._sampleChar)
then return self._sampleChar end for v,w in self._customPlayerChars do if
isLiveInstance(w)then self._sampleChar=w return w end end for v,w in self.
_playerTable do if isLiveInstance(w._character)then self._sampleChar=w.
_character return w._character end end for v in self._npcSet do if
isLiveInstance(v)then self._sampleChar=v return v end end return nil end
function t:OnReferenceCharacterChanged(u)if self._destroyed or type(u)~=
'function'or not self._refCharBindable then return nil end return self.
_refCharBindable.Event:Connect(u)end function t:_onLimbReady(u,v,w)local x=self.
_settings.ON_LIMB_READY self:_fireCallback('ON_LIMB_READY',x,u,v,w)end function
t:_onLimbLost(u,v,w,x)local y=self._settings.ON_LIMB_LOST self:_fireCallback(
'ON_LIMB_LOST',y,u,v,w,x==true)end function t:_onTargetRevived(u,v,w,x)local y=
self._settings.ON_TARGET_REVIVED self:_fireCallback('ON_TARGET_REVIVED',y,u,v,w,
x)end local function pollCustomHealthGuards(u,v)if next(u._customHealthGuards)==
nil or not u._settings.STOP_TRACKING_ON_DEATH or type(u._settings.
CUSTOM_HEALTH_CHECK)~='function'then return false end local w=0 for x in u.
_customHealthGuards do w=w+1 q[w]=x end for x=1,w do local y=q[x]q[x]=nil if u.
_running and not u._destroyed and u._runGeneration==v and u._customHealthGuards[
y]and not y._destroyed then y:PollCustomHealth()end end return true end function
t:_startCustomHealthPoller()if self._externalPoller or self._customHealthPoller
or not self._running or self._destroyed then return end if next(self.
_customHealthGuards)==nil then return end self._customHealthPoller=true local u=
self._runGeneration task.spawn(function()while self._running and not self.
_destroyed and self._runGeneration==u and not self._externalPoller do task.wait(
0.25)if not self._running or self._destroyed or self._runGeneration~=u or self.
_externalPoller then break end if not pollCustomHealthGuards(self,u)then break
end end if self._runGeneration==u then self._customHealthPoller=false end end)
end function t:SetExternalPoller(u,v)self._externalPoller=u==true self.
_externalWakeFn=type(v)=='function'and v or nil if self._externalPoller then
self._customHealthPoller=false local w=os.clock()local x=coroutine.running()for
y,z in self._pendingWatchTimers do if z~=x then pcall(task.cancel,z)end self.
_pendingWatchTimers[y]=nil if self._pendingWatchConns[y]then local A=self.
_settings.NPC_SPAWN_WAIT_TIMEOUT or 5 if self._usingFallbackWorkspace and A>2
then A=2 end self._pendingWatchDeadlines[y]=w+A end end if self:
HasPendingTickWork()and self._externalWakeFn then self._externalWakeFn()end
elseif self._running and not self._destroyed then self:_startCustomHealthPoller(
)end end function t:HasPendingTickWork()return self._running and not self.
_destroyed and(next(self._customHealthGuards)~=nil or self._pendingWatchCount>0)
end function t:Step(u)if not self._running or self._destroyed then return end u=
u or os.clock()if self._pendingWatchCount>0 then local v for w,x in self.
_pendingWatchDeadlines do if u>=x then if not v then v={}end v[#v+1]=w end end
if v then for w=1,#v do self:_cancelPendingNPCWatch(v[w])end end end
pollCustomHealthGuards(self,self._runGeneration)end function t:
_registerCustomHealthGuard(u)self._customHealthGuards[u]=true if not self.
_running or self._destroyed then return end if self._externalPoller then if self
._externalWakeFn then self._externalWakeFn()end return end self:
_startCustomHealthPoller()end function t:_unregisterCustomHealthGuard(u)self.
_customHealthGuards[u]=nil end function t:_refreshAllTargetGuards()for u,v in
self._playerTable do if self._destroyed or not self._running then return end if
v._entry then v._entry:RefreshGuard(true)end end for u,v in self._npcSet do if
self._destroyed or not self._running then return end v:RefreshGuard(true)end end
function t:_isIgnoredNPCAncestry(u,v)local w=self._customLocalChar or(k and k.
Character)if u==w then return true end local x=c.CurrentCamera local y=u.Parent
while y and y~=v and y~=c and y~=game do if y==x or y==d or y==w then return
true end if self._npcSet[y]or self._customCharToPlayer[y]or self._playerCharSet[
y]then return true end local z=y.ClassName if j[z]or z=='Tool'or z=='Accessory'
or z=='Hat'then return true end if y:IsA('Tool')or y:IsA('Accoutrement')or y:
IsA('BasePart')then return true end y=y.Parent end return false end function t:
_checkNPCStructural(u,v,w)if not u or not u:IsA('Model')then return false,false,
nil end if u==self:GetLocalCharacter()then return false,false,nil end local x=u:
FindFirstChildOfClass('Humanoid')if x then if self:GetPlayerFromCharacter(u)then
return false,false,nil end return true,false,x end if self:_isHumanoidRequired()
then if not v then return false,false,nil end if self:GetPlayerFromCharacter(u)
then return false,false,nil end return false,true,nil end if self:
GetPlayerFromCharacter(u)then return false,false,nil end if type(self._settings.
NPC_FILTER)=='function'then return true,false,nil end local y=self._settings.
NPC_DETECTION_MODE if y=='Smart'then return matchesHeuristicNPC(u,w==true,self:
_getTargetLimbFirstSeg()),false,nil elseif y=='All'then return(not w)and(u:
FindFirstChildWhichIsA('BasePart')~=nil),false,nil end return false,false,nil
end function t:_registerNPC(u,v,w,x,y)if self._destroyed or not u then return
false end if not isParented(u)then return false end if self._npcSet[u]or self.
_pendingWatchConns[u]then return false end if not w and not isLiveInstance(u)
then return false end if y==nil then y=(v==c and self._usingFallbackWorkspace)
end local z=(not w)and(not x)local A,B,C=self:_checkNPCStructural(u,z,y)if not A
then if z and B then self:_watchForHumanoid(u,v)end return false end local D=
false if not self:_isHumanoidRequired()then local E=self._settings.NPC_FILTER if
type(E)=='function'then local F,G=pcall(E,u)if not(F and G)then return false end
D=true end end self:_finishRegisterNPC(u,v,C,D)return true end function t:
_finishRegisterNPC(u,v,w,x)if self._destroyed or not self._running or not self.
_npcConnsStarted or not self._settings.NPC_ENABLED then return end if not
isParented(u)then return end if self._npcSet[u]then return end if u==self:
GetLocalCharacter()or self._playerCharSet[u]or self:GetPlayerFromCharacter(u)
then return end local y=r.new(self,u,nil,v,w,x)if self._destroyed or not self.
_running or not self._npcConnsStarted or not self._settings.NPC_ENABLED then y:
Destroy()return end self._npcSet[u]=y if v then self._npcDirOwners[u]=v end end
function t:_watchForHumanoid(u,v)if self._pendingWatchConns[u]then return end if
self._pendingWatchCount>=e then return end local w=self._settings.
NPC_SPAWN_WAIT_TIMEOUT or 5 if w<=0 then return end if self.
_usingFallbackWorkspace and w>2 then w=2 end local x=self._generation self.
_pendingWatchCount=self._pendingWatchCount+1 if v then self._pendingWatchDirs[u]
=v end self._pendingWatchConns[u]=u.ChildAdded:Connect(function(y)if y.ClassName
~='Humanoid'then return end local z=self._pendingWatchDirs[u]or v self:
_cancelPendingNPCWatch(u)if self._running and self._npcConnsStarted and not self
._destroyed and self._generation==x and isLiveInstance(u)then if not z or self.
_dirUidMap[z]~=nil then self:_registerNPC(u,z,false)end end end)self.
_pendingWatchAncestry[u]=u.AncestryChanged:Connect(function()if u.Parent==nil
then self:_cancelPendingNPCWatch(u)end end)if self._externalPoller then self.
_pendingWatchDeadlines[u]=os.clock()+w if self._externalWakeFn then self.
_externalWakeFn()end else self._pendingWatchTimers[u]=task.delay(w,function()
self._pendingWatchTimers[u]=nil self:_cancelPendingNPCWatch(u)end)end end
function t:_cancelPendingNPCWatch(u)local v=self._pendingWatchConns[u]if v then
self._pendingWatchConns[u]=nil if self._pendingWatchCount>0 then self.
_pendingWatchCount=self._pendingWatchCount-1 end if v.Connected then v:
Disconnect()end end local w=self._pendingWatchAncestry[u]if w then self.
_pendingWatchAncestry[u]=nil if w.Connected then w:Disconnect()end end local x=
self._pendingWatchTimers[u]if x then self._pendingWatchTimers[u]=nil if x~=
coroutine.running()then pcall(task.cancel,x)end end self._pendingWatchDeadlines[
u]=nil self._pendingWatchDirs[u]=nil end function t:_clearAllPendingNPCWatches()
for u,v in self._pendingWatchConns do if v.Connected then v:Disconnect()end end
for u,v in self._pendingWatchAncestry do if v.Connected then v:Disconnect()end
end local u=coroutine.running()for v,w in self._pendingWatchTimers do if w~=u
then pcall(task.cancel,w)end end table.clear(self._pendingWatchConns)table.
clear(self._pendingWatchAncestry)table.clear(self._pendingWatchTimers)table.
clear(self._pendingWatchDeadlines)table.clear(self._pendingWatchDirs)self.
_pendingWatchCount=0 end function t:_unregisterNPC(u)if not u then return end
self:_cancelPendingNPCWatch(u)local v=self._npcSet[u]if v then self._npcSet[u]=
nil self._npcDirOwners[u]=nil v:Destroy()else self._npcDirOwners[u]=nil end end
function t:_hasStringDir(u)local v=self._settings.NPC_DIRECTORIES if type(v)~=
'table'then return false end for w=1,#v do if v[w]==u then return true end end
return false end function t:_activateAndWatchStringDir(u,v,w,x)self.
_stringDirMap[u]=v local y=self:_activateDirectory(v,false)if y and self.
_npcConnections then local z=false self._npcConnections:Connect(v.
AncestryChanged,function()if z or self._destroyed or not self._running or not
self._npcConnsStarted then return end if self._generation~=w or self.
_stringWatchTokens[u]~=x then return end if not isLiveInstance(v)then z=true if
self._stringDirMap[u]==v then self._stringDirMap[u]=nil end self:
_deactivateDirectoryInstance(v)if self:_hasStringDir(u)then self:
_bindStringDirectoryAsync(u)end end end,y..'_StringDirAncestry_'..tostring(x))
end end function t:_clearStringDirWatch(u)local v=self._stringWatchConns[u]if v
then self._stringWatchConns[u]=nil disconnectList(v)end end function t:
_bindStringDirectoryAsync(u)self:_clearStringDirWatch(u)local v,w,x=
splitNormalizedRoot(u)if x or not v then return end local y={}for z=2,#w do
local A=w[z]if A~=''then y[#y+1]=A end end local z=self._generation local A={}
self._stringWatchTokens[u]=A if#y==0 then if isLiveInstance(v)then self:
_activateAndWatchStringDir(u,v,z,A)end return end local B={}self.
_stringWatchConns[u]=B local function isStillValid()return self._running and
self._npcConnsStarted and not self._destroyed and self._generation==z and self.
_stringWatchTokens[u]==A and self:_hasStringDir(u)end local C local function 
advance(D,E)if not isStillValid()then self:_clearStringDirWatch(u)return end if
E==#y then self:_clearStringDirWatch(u)if isLiveInstance(D)then self:
_activateAndWatchStringDir(u,D,z,A)else self:_bindStringDirectoryAsync(u)end
return end local F F=D.AncestryChanged:Connect(function()if not isStillValid()
then self:_clearStringDirWatch(u)return end if D.Parent==nil then self:
_bindStringDirectoryAsync(u)end end)B[#B+1]=F C(D,E+1)end C=function(D,E)if not
isStillValid()then self:_clearStringDirWatch(u)return end local F=y[E]local G=D:
FindFirstChild(F)if G then advance(G,E)return end local H H=D.ChildAdded:
Connect(function(I)if not isStillValid()then self:_clearStringDirWatch(u)return
end if I.Name==F then if H and H.Connected then H:Disconnect()end advance(I,E)
end end)B[#B+1]=H end C(v,1)end function t:_bindDirectoryEntry(u)if
isLiveInstance(u)then self:_activateDirectory(u,false)elseif type(u)=='string'
then local v=resolvePathImmediate(u)if v and isLiveInstance(v)then local w={}
self._stringWatchTokens[u]=w self:_activateAndWatchStringDir(u,v,self.
_generation,w)else self:_bindStringDirectoryAsync(u)end end end function t:
_scanDirectoryTree(u,v,w,x)task.spawn(function()local y={u}local z=1 local A=0
local B=c.CurrentCamera local C=self:GetLocalCharacter()while z>0 do if not self
._running or self._destroyed or self._generation~=w or self._dirUidMap[u]~=v
then return end local D=y[z]y[z]=nil z=z-1 if isParented(D)or D==c then local E=
D:GetChildren()for F=1,#E do local G=E[F]if G~=d and G~=B and G~=C then local H=
G.ClassName if j[H]then A=A+1 elseif H=='Model'or G:IsA('Model')then if not self
._npcSet[G]and not self._customCharToPlayer[G]then local I=G:
FindFirstChildOfClass('Humanoid')if I then if not self:GetPlayerFromCharacter(G)
then self:_finishRegisterNPC(G,u,I)end A=A+8 elseif not self:
_isHumanoidRequired()then local J=self._settings.NPC_FILTER local K=type(J)==
'function'local L=false if K then local M,N=pcall(J,G)L=M and N==true else local
M=self._settings.NPC_DETECTION_MODE if M=='Smart'then L=matchesHeuristicNPC(G,x,
self:_getTargetLimbFirstSeg())elseif M=='All'then L=(not x)and(G:
FindFirstChildWhichIsA('BasePart')~=nil)end end if L and not self:
GetPlayerFromCharacter(G)then self:_finishRegisterNPC(G,u,nil,K)A=A+8 else z=z+1
y[z]=G A=A+1 end else z=z+1 y[z]=G A=A+1 end end elseif H=='Folder'then z=z+1 y[
z]=G A=A+1 elseif not G:IsA('BasePart')and not G:IsA('Tool')and not G:IsA(
'Accoutrement')then z=z+1 y[z]=G A=A+1 else A=A+1 end end end if A>=g and z>0
then A=0 task.wait()B=c.CurrentCamera C=self:GetLocalCharacter()end end end end)
end function t:_activateDirectory(u,v)if not u or not self._npcConnections then
return nil end local w=self._dirUidMap[u]if w then self._dirRefCount[u]=(self.
_dirRefCount[u]or 1)+1 return w end self._dirIdCounter=self._dirIdCounter+1
local x=tostring(self._dirIdCounter)self._dirUidMap[u]=x self._dirRefCount[u]=1
local y=self._generation local z=v==true self._npcConnections:Connect(u.
DescendantAdded,function(A)local B if A.ClassName=='Humanoid'then local C=A.
Parent if not C or not C:IsA('Model')or self._npcSet[C]then return end B=C
elseif A:IsA('Model')then if self._npcSet[A]then return end B=A elseif not self:
_isHumanoidRequired()then if A.ClassName=='AnimationController'or((A.Name==
'Head'or A.Name=='HumanoidRootPart')and A:IsA('BasePart'))then local C=A.Parent
if not C or not C:IsA('Model')or self._npcSet[C]then return end B=C else return
end else return end if self:_isIgnoredNPCAncestry(B,u)then return end task.
defer(function()if self._running and self._npcConnsStarted and not self.
_destroyed and self._generation==y and self._dirUidMap[u]==x and isParented(B)
and not self._npcSet[B]and not self:_isIgnoredNPCAncestry(B,u)then self:
_registerNPC(B,u,false,true,z)end end)end,x..'_DescendantAdded')self.
_npcConnections:Connect(u.DescendantRemoving,function(A)if not A:IsA('Model')
then return end if self._npcSet[A]or self._pendingWatchConns[A]then self:
_unregisterNPC(A)end end,x..'_DescendantRemoving')self:_scanDirectoryTree(u,x,y,
z)return x end function t:_deactivateDirectoryInstance(u)if not u then return
end local v=self._dirUidMap[u]if not v then return end local w=(self.
_dirRefCount[u]or 1)-1 if w>0 then self._dirRefCount[u]=w return end self.
_dirRefCount[u]=nil self._dirUidMap[u]=nil if self._npcConnections then self.
_npcConnections:Disconnect(v..'_DescendantAdded')self._npcConnections:
Disconnect(v..'_DescendantRemoving')self._npcConnections:Disconnect(v..
'_ChildAdded')self._npcConnections:Disconnect(v..'_ChildRemoved')end local x={}
for y,z in self._pendingWatchDirs do if z==u then x[#x+1]=y end end for y=1,#x
do self:_cancelPendingNPCWatch(x[y])end local y={}for z,A in self._npcDirOwners
do if A==u then y[#y+1]=z end end for z=1,#y do self:_unregisterNPC(y[z])end end
local function refreshSingleEntryLimb(u,v)if not u or u._destroyed then return
end if u._tracked then if v then u:RefreshLimb()else u:_teardownLimbTracking(
false)end elseif u._limbReady then u:_teardownLimbTracking(false)end end
function t:_refreshAllLimbObservers()local u=self._limbPath~=nil local v={}self.
_limbRefreshToken=v local w=0 local x local y for z,A in self._playerTable do if
self._destroyed or not self._running or self._limbRefreshToken~=v then return
end local B=A._entry if B and(B._tracked or B._limbReady)then if w<f then w=w+1
refreshSingleEntryLimb(B,u)else if not x then x={}end x[#x+1]=A end end end for
z,A in self._npcSet do if self._destroyed or not self._running or self.
_limbRefreshToken~=v then return end if A._tracked or A._limbReady then if w<f
then w=w+1 refreshSingleEntryLimb(A,u)else if not y then y={}end y[#y+1]=A end
end end if not x and not y then return end task.spawn(function()task.wait()local
z=0 if x then for A=1,#x do if self._destroyed or not self._running or self.
_limbRefreshToken~=v then return end local B=x[A]if not B._destroyed and self.
_playerTable[B.player]==B then refreshSingleEntryLimb(B._entry,self._limbPath~=
nil)z=z+1 if z>=f then z=0 task.wait()end end end end if y then for A=1,#y do if
self._destroyed or not self._running or self._limbRefreshToken~=v then return
end local B=y[A]if not B._destroyed and self._npcSet[B.model]==B then
refreshSingleEntryLimb(B,self._limbPath~=nil)z=z+1 if z>=f then z=0 task.wait()
end end end end end)end function t:_rescanAllNPCDirectories()local u=self.
_settings.NPC_DETECTION_MODE local v=self._generation for w,x in self._dirUidMap
do if isLiveInstance(w)and(w~=c or u=='Smart'or type(self._settings.NPC_FILTER)
=='function')then self:_scanDirectoryTree(w,x,v,w==c)end end end function t:
_rescanNPCFilter()if self._destroyed or not self._running or not self.
_npcConnsStarted then return end local u={}for v in self._npcSet do u[#u+1]=v
end local v=self._generation for w=1,#u do if not self._running or self.
_destroyed or not self._npcConnsStarted or self._generation~=v then return end
local x=u[w]local y=self._npcSet[x]if y then if not y:IsStructurallyValid()then
self:_unregisterNPC(x)else y:EvaluateFilter(false)end end end end function t:
_setCustomCharMapping(u,v)local w=self._customPlayerChars[u]if w and w~=v then
if self._customCharToPlayer[w]==u then self._customCharToPlayer[w]=nil end end
if v then local x=self._customCharToPlayer[v]if x and x~=u then self.
_customPlayerChars[x]=nil local y=self._playerTable[x]if y then y:
_onCharacterRemoving(v)end end self._customPlayerChars[u]=v self.
_customCharToPlayer[v]=u else self._customPlayerChars[u]=nil end end function t:
_applyStoredCustomCharacters()if not self._running or not self.
_playerConnsStarted or not self._settings.PLAYER_ENABLED then return end local u
=k for v,w in self._customPlayerChars do if not self._running or not self.
_playerConnsStarted or not self._settings.PLAYER_ENABLED or self._destroyed then
return end if not isLiveInstance(v)or not isLiveInstance(w)then self.
_customPlayerChars[v]=nil if w and self._customCharToPlayer[w]==v then self.
_customCharToPlayer[w]=nil end elseif v~=u then local x=self._playerTable[v]if
not x then x=s.new(self,v,w)if self._destroyed or not self._running or not self.
_playerConnsStarted or not self._settings.PLAYER_ENABLED or self._playerTable[v]
then x:Destroy()else self._playerTable[v]=x end else x:_onCharacterAdded(w)end
end end end function t:_rescanCustomPlayers()if not self._running or not self.
_settings.CUSTOM_CHARACTER_SYSTEM then return end self:
_applyStoredCustomCharacters()local u=self._settings.GET_PLAYER_FROM_CHARACTER
if type(u)~='function'then return end local v=self._settings.NPC_DIRECTORIES
local w=type(v)=='table'and#v>0 if not w then return end for x=1,#v do local y=v
[x]local z=isLiveInstance(y)and y or self._stringDirMap[y]if not z and type(y)==
'string'then z=resolvePathImmediate(y)end if z and isLiveInstance(z)then local A
=z:GetChildren()for B=1,#A do local C=A[B]if C:IsA('Model')then local D,E=pcall(
u,C)if D and E then self:RegisterPlayerCharacter(E,C)end end end end end end
function t:_createPlayerSlot(u,v)if self._destroyed or not self._running or not
self._playerConnsStarted or not self._settings.PLAYER_ENABLED then return nil
end local w=v and self._customPlayerChars[u]or u.Character if w and not
isLiveInstance(w)then w=nil end local x=s.new(self,u,w)if self._destroyed or not
self._running or not self._playerConnsStarted or not self._settings.
PLAYER_ENABLED or self._playerTable[u]then x:Destroy()return nil end self.
_playerTable[u]=x return x end function t:_rescanPlayers()if self._destroyed or
not self._running or not self._playerConnsStarted then return false end local u=
false local v=self._settings.CUSTOM_CHARACTER_SYSTEM local w=k local x=b:
GetPlayers()for y=1,#x do if not self._running or self._destroyed or not self.
_playerConnsStarted then break end local z=x[y]if z~=w and isLiveInstance(z)then
local A=self._playerTable[z]if not A then self:_createPlayerSlot(z,v)u=true else
local B=A._entry~=nil and A._entry._tracked==true if not v and z.Character then
A:_onCharacterAdded(z.Character)elseif v then local C=self._customPlayerChars[z]
if C and isLiveInstance(C)then A:_onCharacterAdded(C)end end A:EvaluateFilter()
local C=A._entry~=nil and A._entry._tracked==true if C~=B then u=true end end
end end return u end function t:_startPlayerTracking()if self._destroyed or not
self._running or self._playerConnsStarted then return end self.
_playerConnsStarted=true local u=self._playerGeneration self._connections:
Connect(b.PlayerAdded,function(v)if self._destroyed or not self._running or not
self._playerConnsStarted then return end if v~=k and not self._playerTable[v]
then self:_createPlayerSlot(v,self._settings.CUSTOM_CHARACTER_SYSTEM)end end,
'PlayerAdded')self._connections:Connect(b.PlayerRemoving,function(v)self:
_setCustomCharMapping(v,nil)local w=self._playerTable[v]if w then self.
_playerTable[v]=nil w:Destroy()end end,'PlayerRemoving')self:
_bindLocalTeamSignal()local v=b:GetPlayers()local w=self._settings.
CUSTOM_CHARACTER_SYSTEM local x=k for y=1,#v do if not self._running or self.
_destroyed or not self._playerConnsStarted or not self._settings.PLAYER_ENABLED
then return end local z=v[y]if z~=x and not self._playerTable[z]and
isLiveInstance(z)then self:_createPlayerSlot(z,w)end end if w then self:
_applyStoredCustomCharacters()end self._playerRescanTimer=task.delay(2,function(
)self._playerRescanTimer=nil if not self._destroyed and self._running and self.
_playerConnsStarted and self._playerGeneration==u then self:_rescanPlayers()end
end)end function t:_bindNPCDedup()if not self._npcConnections or self._settings.
CUSTOM_CHARACTER_SYSTEM then return end local u=self._npcConnections local v=k
local function bindPlayer(w)if not w or w==v then return end if w.Character then
self:_unregisterNPC(w.Character)end u:Connect(w:GetPropertyChangedSignal(
'Character'),function()if self._destroyed or not self._running or not self.
_npcConnsStarted then return end if w.Character then self:_unregisterNPC(w.
Character)end end,w)end u:Connect(b.PlayerAdded,function(w)if self._destroyed or
not self._running or not self._npcConnsStarted then return end bindPlayer(w)end,
'NPCDedupPlayerAdded')u:Connect(b.PlayerRemoving,function(w)u:Disconnect(w)end,
'NPCDedupPlayerRemoving')local w=b:GetPlayers()for x=1,#w do if not self.
_running or self._destroyed or not self._npcConnsStarted then return end
bindPlayer(w[x])end end function t:_startNPCTracking()if self._destroyed or not
self._running or self._npcConnsStarted then return end self._npcConnsStarted=
true self._npcConnections=n.new()self:_bindNPCDedup()if not self._running or
self._destroyed or not self._npcConnsStarted then return end local u=self.
_settings.NPC_DIRECTORIES local v=type(u)=='table'and#u>0 if not v then self.
_usingFallbackWorkspace=true self:_activateDirectory(c,true)return end self.
_usingFallbackWorkspace=false for w=1,#u do if not self._running or self.
_destroyed or not self._npcConnsStarted then return end self:
_bindDirectoryEntry(u[w])end end function t:_stopPlayerTracking()if not self.
_playerConnsStarted and next(self._playerTable)==nil then return end self.
_playerConnsStarted=false self._playerGeneration=self._playerGeneration+1 local
u=self._playerRescanTimer if u then self._playerRescanTimer=nil if u~=coroutine.
running()then pcall(task.cancel,u)end end if self._connections then self.
_connections:Disconnect('PlayerAdded')self._connections:Disconnect(
'PlayerRemoving')self._connections:Disconnect('LocalTeamChanged')end local v={}
for w,x in self._playerTable do v[#v+1]=x end table.clear(self._playerTable)
table.clear(self._playerCharSet)for w=1,#v do v[w]:Destroy()end end function t:
_stopNPCTracking()if not self._npcConnsStarted and next(self._npcSet)==nil then
return end self._npcConnsStarted=false self._usingFallbackWorkspace=false self.
_generation=self._generation+1 if self._npcConnections then self._npcConnections
:Destroy()self._npcConnections=nil end self:_clearAllPendingNPCWatches()local u=
{}for v,w in self._npcSet do if w then u[#u+1]=w end end table.clear(self.
_npcSet)table.clear(self._dirUidMap)table.clear(self._dirRefCount)table.clear(
self._stringDirMap)table.clear(self._stringWatchTokens)for v,w in self.
_stringWatchConns do disconnectList(w)end table.clear(self._stringWatchConns)
table.clear(self._npcDirOwners)for v=1,#u do u[v]:Destroy()end end function t:
Start()if self._destroyed or self._running then return end self._running=true
self._runGeneration=self._runGeneration+1 self._connections=n.new()if self.
_settings.PLAYER_ENABLED then self:_startPlayerTracking()end if self._settings.
NPC_ENABLED and self._running and not self._destroyed then self:
_startNPCTracking()end end function t:Stop()if self._destroyed or not self.
_running then return end self._running=false self._runGeneration=self.
_runGeneration+1 self._limbRefreshToken=nil self._customHealthPoller=false self:
_stopNPCTracking()self:_stopPlayerTracking()table.clear(self._customHealthGuards
)if self._connections then self._connections:Destroy()self._connections=nil end
end function t:AddDirectory(u)if self._destroyed then return end if type(u)==
'string'then u=normalizeDirectoryPath(u)if u==''then return end elseif not
isLiveInstance(u)then return end local v=self._settings.NPC_DIRECTORIES if type(
v)~='table'then v={}self._settings.NPC_DIRECTORIES=v end for w=1,#v do if v[w]==
u then return end end table.insert(v,u)if self._running and self._settings.
NPC_ENABLED and self._npcConnsStarted then if self._usingFallbackWorkspace then
self._usingFallbackWorkspace=false self:_deactivateDirectoryInstance(c)end self:
_bindDirectoryEntry(u)end end function t:RemoveDirectory(u)if self._destroyed
then return end if type(u)=='string'then u=normalizeDirectoryPath(u)if u==''then
return end end local v=self._settings.NPC_DIRECTORIES if type(v)~='table'then
return end for w=1,#v do if v[w]==u then table.remove(v,w)if type(u)=='string'
then self._stringWatchTokens[u]=nil self:_clearStringDirWatch(u)end if self.
_running and self._settings.NPC_ENABLED and self._npcConnsStarted then local x
if isLiveInstance(u)then x=u elseif type(u)=='string'then x=self._stringDirMap[u
]self._stringDirMap[u]=nil end if x then self:_deactivateDirectoryInstance(x)end
if#v==0 and not self._usingFallbackWorkspace then self._usingFallbackWorkspace=
true self:_activateDirectory(c,true)end end return end end end function t:
GetDirectories()local u=self._settings.NPC_DIRECTORIES if type(u)~='table'then
return{}end return table.clone(u)end function t:Set(u,v)if self._destroyed then
return end if u=='NPC_DIRECTORIES'then local w=sanitizeDirectoryList(v)if
areListsEqual(self._settings[u],w)then return end self._settings[u]=w elseif u==
'NPC_DETECTION_MODE'then local w=normalizeNPCDetectionMode(v)if self._settings[u
]==w then return end self._settings[u]=w if self._running and self.
_npcConnsStarted then self:_rescanNPCFilter()if w~='Humanoid'then self:
_rescanAllNPCDirectories()end end return elseif p[u]then local w=type(v)==
'table'and table.clone(v)or nil if areListsEqual(self._settings[u],w)then return
end self._settings[u]=w else if self._settings[u]==v then return end self.
_settings[u]=v end if u=='TARGET_LIMB'then self._limbPath=parseLimbPath(v)if
self._running then self:_refreshAllLimbObservers()end return end if u==
'FORCEFIELD_CHECK'or u=='STOP_TRACKING_ON_DEATH'or u=='DEATH_DETECT_METHOD'or u
=='CUSTOM_HEALTH_CHECK'or u=='CUSTOM_DEATH_EVENTS'then if self._running then
self:_refreshAllTargetGuards()end return end if u=='CUSTOM_CHARACTER_SYSTEM'then
if self._running and self._playerConnsStarted then for w,x in self._playerTable
do if not self._running or self._destroyed then break end x:
UpdateCharacterModeSignals()if not v then if w.Character then x:
_onCharacterAdded(w.Character)elseif x._character then x:_onCharacterRemoving(x.
_character)end else local y=self._customPlayerChars[w]if y and isLiveInstance(y)
then x:_onCharacterAdded(y)elseif x._character then x:_onCharacterRemoving(x.
_character)end end end if v then self:_rescanCustomPlayers()elseif self.
_npcConnsStarted then self:_bindNPCDedup()end end return end if u==
'GET_PLAYER_FROM_CHARACTER'then if self._running and self._npcConnsStarted then
self:_rescanNPCFilter()end if self._running and self._settings.
CUSTOM_CHARACTER_SYSTEM and self._settings.PLAYER_ENABLED then self:
_rescanCustomPlayers()end return end if u=='PLAYER_WHITELIST'or u==
'PLAYER_BLACKLIST'or u=='TEAM_WHITELIST'or u=='TEAM_BLACKLIST'then self:
_recompileFilters()end if u=='TEAM_MODE'and self._running then for w,x in self.
_playerTable do if not self._running or self._destroyed then break end x:
UpdateTeamSignal()end end if u=='TEAM_MODE'or u=='CUSTOM_TEAM_RESOLVER'or u==
'TEAM_WHITELIST'or u=='TEAM_BLACKLIST'or u=='PLAYER_WHITELIST'or u==
'PLAYER_BLACKLIST'then self:ReevaluatePlayerFilters()return end if u==
'NPC_FILTER'then self:_rescanNPCFilter()if self._running and self.
_npcConnsStarted and not self:_isHumanoidRequired()then self:
_rescanAllNPCDirectories()end return end if u=='PLAYER_ENABLED'and self._running
then if v then self:_startPlayerTracking()if self._settings.
CUSTOM_CHARACTER_SYSTEM then self:_rescanCustomPlayers()end else self:
_stopPlayerTracking()end return end if u=='NPC_ENABLED'and self._running then if
v then self:_startNPCTracking()else self:_stopNPCTracking()end return end if u==
'NPC_DIRECTORIES'and self._running and self._settings.NPC_ENABLED then self:
_stopNPCTracking()self:_startNPCTracking()end end function t:Get(u)local v=self.
_settings[u]if p[u]and type(v)=='table'then return table.clone(v)end return v
end function t:RegisterPlayerCharacter(u,v)if self._destroyed then return end if
not u or not v or typeof(v)~='Instance'or not v:IsA('Model')then return end if u
==k then self:SetLocalCharacter(v)return end self:_unregisterNPC(v)self:
_setCustomCharMapping(u,v)if not isLiveInstance(self._sampleChar)then self.
_sampleChar=v self:_emitReferenceCharIfChanged()end if not self._running or not
self._playerConnsStarted or not self._settings.PLAYER_ENABLED then return end
local w=self._playerTable[u]if not w then w=s.new(self,u,v)if self._destroyed or
not self._running or not self._playerConnsStarted or not self._settings.
PLAYER_ENABLED or self._playerTable[u]then w:Destroy()else self._playerTable[u]=
w end else w:_onCharacterAdded(v)end end function t:UnregisterPlayerCharacter(u,
v)if self._destroyed or not u then return end if v==nil or self.
_customPlayerChars[u]==v then self:_setCustomCharMapping(u,nil)end local w=self.
_playerTable[u]if w then w:_onCharacterRemoving(v)end end function t:
ReevaluatePlayerFilters()if not self._running or self._destroyed then return end
for u,v in self._playerTable do if not self._running or self._destroyed then
break end v:EvaluateFilter()end end function t:SetTargetDead(u,v)if self.
_destroyed or not self._running or not u then return end local w=self._npcSet[u]
if w then w:SetDead(v)return end local x=self:GetPlayerFromCharacter(u)if x then
local y=self._playerTable[x]if y and y._entry and y._character==u then y._entry:
SetDead(v)end end end function t:ReevaluateNPC(u)if self._destroyed or not self.
_running or not self._npcConnsStarted then return end if typeof(u)~='Instance'or
not u:IsA('Model')or not isLiveInstance(u)then return end local v=self._npcSet[u
]if v then if not v:IsStructurallyValid()then self:_unregisterNPC(u)else v:
EvaluateFilter(false)end return end local w for x in self._dirUidMap do if
isLiveInstance(x)and u:IsDescendantOf(x)then w=x break end end if w and not self
:_isIgnoredNPCAncestry(u,w)then self:_registerNPC(u,w,false,true)end end
function t:Destroy()if self._destroyed then return end self:Stop()self.
_destroyed=true self._localConns:Destroy()table.clear(self._customPlayerChars)
table.clear(self._customCharToPlayer)table.clear(self._playerCharSet)table.
clear(self._customHealthGuards)self._customLocalChar=nil self._localAnchor=nil
self._localAnchorChar=nil self._sampleChar=nil self._lastEmittedRefChar=nil if
self._refCharBindable then self._refCharBindable:Destroy()self._refCharBindable=
nil self.ReferenceCharacterChanged=nil end end setmetatable(t,{__call=function(u
,v)return t.new(v)end})return{Manager=t,ConnectionManager=n,
NormalizeDirectoryPath=normalizeDirectoryPath,ResolveCharacterRoot=l,
IsLiveInstance=isLiveInstance}