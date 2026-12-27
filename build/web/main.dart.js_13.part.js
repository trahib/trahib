((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,D,A={
ba0(d,e,f){return new A.Xs(d,e,null,f.h("Xs<0>"))},
ui:function ui(){},
a3F:function a3F(d){var _=this
_.d=null
_.e=$
_.c=_.a=null
_.$ti=d},
bIK:function bIK(d){this.a=d},
bIJ:function bIJ(d,e){this.a=d
this.b=e},
bIM:function bIM(d){this.a=d},
bIH:function bIH(d,e,f){this.a=d
this.b=e
this.c=f},
bIL:function bIL(d){this.a=d},
bII:function bII(d){this.a=d},
Xs:function Xs(d,e,f,g){var _=this
_.e=d
_.c=e
_.a=f
_.$ti=g},
bXs(d,e){var x,w,v,u,t,s,r="createdAt",q="updatedAt",p=J.ab(d),o=p.i(d,"customerId")
if(o==null)o=""
x=p.i(d,"customerName")
if(x==null)x=""
w=p.i(d,"customerPhone")
if(w==null)w=""
v=p.i(d,"category")
if(v==null)v="\u0627\u0633\u062a\u0641\u0633\u0627\u0631 \u0639\u0627\u0645"
u=J.f(p.i(d,"status"),"closed")?C.nj:C.ia
t=p.i(d,r) instanceof B.hi?B.lz(y.F.a(p.i(d,r)).gks()):new B.bh(Date.now(),0,!1)
s=p.i(d,q) instanceof B.hi?B.lz(y.F.a(p.i(d,q)).gks()):new B.bh(Date.now(),0,!1)
p=y.d.a(p.i(d,"messages"))
if(p==null)p=[]
return new A.dP(e,o,x,w,v,u,t,s,J.d5(p,new A.baL(),y.v).d9(0))},
alh:function alh(d,e){this.a=d
this.b=e},
alf:function alf(d,e){this.a=d
this.b=e},
pL:function pL(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
dP:function dP(d,e,f,g,h,i,j,k,l){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k
_.x=l},
baL:function baL(){},
baM:function baM(){}},C
J=c[1]
B=c[0]
D=c[2]
A=a.updateHolder(c[19],A)
C=c[34]
A.ui.prototype={
U(){return new A.a3F(this.$ti.h("a3F<ui.T,ui.S>"))}}
A.a3F.prototype={
aq(){var x,w=this
w.az()
x=w.a
x.toString
x=B.c0P(x.$ti.c)
w.e=x
w.CQ()},
aO(d){var x,w=this
w.bz(d)
if(d.c!==w.a.c){if(w.d!=null){w.a57()
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fJ(D.xV,x.b,x.c,x.d,x.$ti)}w.CQ()}},
v(d){var x,w=this.a
w.toString
x=this.e
x===$&&B.b()
return w.uf(d,x)},
l(){this.a57()
this.am()},
CQ(){var x,w=this
w.d=w.a.c.lB(new A.bIK(w),new A.bIL(w),new A.bIM(w))
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fJ(D.EV,x.b,x.c,x.d,x.$ti)},
a57(){var x=this.d
if(x!=null){x.av(0)
this.d=null}}}
A.Xs.prototype={
uf(d,e){return this.e.$2(d,e)}}
A.alh.prototype={
L(){return"SupportTicketStatus."+this.b}}
A.alf.prototype={
L(){return"SupportSenderRole."+this.b}}
A.pL.prototype={
eW(){var x=this,w=x.d
return B.ac(["senderRole",x.a.b,"senderName",x.b,"text",x.c,"createdAt",B.i3(1000*w.a+w.b)],y.w,y.b)}}
A.dP.prototype={
eW(){var x,w,v,u=this,t=u.r
t=B.i3(1000*t.a+t.b)
x=u.w
x=B.i3(1000*x.a+x.b)
w=u.x
v=B.T(w).h("H<1,a3<c,@>>")
w=B.Q(new B.H(w,new A.baM(),v),v.h("aA.E"))
return B.ac(["customerId",u.b,"customerName",u.c,"customerPhone",u.d,"category",u.e,"status",u.f.b,"createdAt",t,"updatedAt",x,"messages",w],y.w,y.b)}}
var z=a.updateTypes(["pL(@)","a3<c,@>(pL)"])
A.bIK.prototype={
$1(d){var x=this.a
x.u(new A.bIJ(x,d))},
$S(){return this.a.$ti.h("~(1)")}}
A.bIJ.prototype={
$0(){var x=this.a,w=x.a
w.toString
x.e===$&&B.b()
x.e=new B.fJ(C.EW,this.b,null,null,w.$ti.h("fJ<1>"))},
$S:0}
A.bIM.prototype={
$2(d,e){var x=this.a
x.u(new A.bIH(x,d,e))},
$S:15}
A.bIH.prototype={
$0(){var x=this.a,w=x.a
w.toString
x.e===$&&B.b()
x.e=new B.fJ(C.EW,null,this.b,this.c,w.$ti.h("fJ<1>"))},
$S:0}
A.bIL.prototype={
$0(){var x=this.a
x.u(new A.bII(x))},
$S:0}
A.bII.prototype={
$0(){var x,w=this.a
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fJ(D.lU,x.b,x.c,x.d,x.$ti)},
$S:0}
A.baL.prototype={
$1(d){var x,w="createdAt",v=B.fe(y.B.a(d),y.w,y.b),u=J.f(v.i(0,"senderRole"),"admin")?C.ld:C.wn,t=v.i(0,"senderName")
if(t==null)t=""
x=v.i(0,"text")
if(x==null)x=""
return new A.pL(u,t,x,v.i(0,w) instanceof B.hi?B.lz(y.F.a(v.i(0,w)).gks()):new B.bh(Date.now(),0,!1))},
$S:z+0}
A.baM.prototype={
$1(d){return d.eW()},
$S:z+1};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.ui,B.M)
x(A.a3F,B.U)
w(B.iR,[A.bIK,A.baL,A.baM])
w(B.l_,[A.bIJ,A.bIH,A.bIL,A.bII])
x(A.bIM,B.l0)
x(A.Xs,A.ui)
w(B.q6,[A.alh,A.alf])
w(B.B,[A.pL,A.dP])})()
B.nC(b.typeUniverse,JSON.parse('{"ui":{"M":[],"d":[]},"a3F":{"U":["ui<1,2>"]},"Xs":{"ui":["1","fJ<1>"],"M":[],"d":[],"ui.T":"1","ui.S":"fJ<1>"}}'))
var y={B:B.a8("a3<@,@>"),w:B.a8("c"),v:B.a8("pL"),F:B.a8("hi"),b:B.a8("@"),d:B.a8("n<@>?")};(function constants(){C.EW=new B.Id(2,"active")
C.GM=new B.as(58737,"MaterialIcons",null,!0)
C.wn=new A.alf(0,"customer")
C.ld=new A.alf(1,"admin")
C.ia=new A.alh(0,"open")
C.nj=new A.alh(1,"closed")})();(function lazyInitializers(){var x=a.lazyFinal
x($,"cEp","P3",()=>B.ts())})()};
(a=>{a["gNLk6QW3HzomsoZEoUBiMWZSJEo="]=a.current})($__dart_deferred_initializers__);