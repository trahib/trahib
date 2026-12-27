((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,D,A={
bac(d,e,f){return new A.Xz(d,e,null,f.h("Xz<0>"))},
ul:function ul(){},
a3M:function a3M(d){var _=this
_.d=null
_.e=$
_.c=_.a=null
_.$ti=d},
bJ_:function bJ_(d){this.a=d},
bIZ:function bIZ(d,e){this.a=d
this.b=e},
bJ1:function bJ1(d){this.a=d},
bIX:function bIX(d,e,f){this.a=d
this.b=e
this.c=f},
bJ0:function bJ0(d){this.a=d},
bIY:function bIY(d){this.a=d},
Xz:function Xz(d,e,f,g){var _=this
_.e=d
_.c=e
_.a=f
_.$ti=g},
bXP(d,e){var x,w,v,u,t,s,r="createdAt",q="updatedAt",p=J.ab(d),o=p.i(d,"customerId")
if(o==null)o=""
x=p.i(d,"customerName")
if(x==null)x=""
w=p.i(d,"customerPhone")
if(w==null)w=""
v=p.i(d,"category")
if(v==null)v="\u0627\u0633\u062a\u0641\u0633\u0627\u0631 \u0639\u0627\u0645"
u=J.f(p.i(d,"status"),"closed")?C.nj:C.ia
t=p.i(d,r) instanceof B.hj?B.lA(y.F.a(p.i(d,r)).gkt()):new B.bh(Date.now(),0,!1)
s=p.i(d,q) instanceof B.hj?B.lA(y.F.a(p.i(d,q)).gkt()):new B.bh(Date.now(),0,!1)
p=y.d.a(p.i(d,"messages"))
if(p==null)p=[]
return new A.dP(e,o,x,w,v,u,t,s,J.d7(p,new A.bb_(),y.v).da(0))},
alo:function alo(d,e){this.a=d
this.b=e},
alm:function alm(d,e){this.a=d
this.b=e},
pM:function pM(d,e,f,g){var _=this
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
bb_:function bb_(){},
bb0:function bb0(){}},C
J=c[1]
B=c[0]
D=c[2]
A=a.updateHolder(c[19],A)
C=c[34]
A.ul.prototype={
U(){return new A.a3M(this.$ti.h("a3M<ul.T,ul.S>"))}}
A.a3M.prototype={
aq(){var x,w=this
w.az()
x=w.a
x.toString
x=B.c19(x.$ti.c)
w.e=x
w.CS()},
aO(d){var x,w=this
w.bz(d)
if(d.c!==w.a.c){if(w.d!=null){w.a5e()
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fK(D.xV,x.b,x.c,x.d,x.$ti)}w.CS()}},
v(d){var x,w=this.a
w.toString
x=this.e
x===$&&B.b()
return w.ui(d,x)},
l(){this.a5e()
this.am()},
CS(){var x,w=this
w.d=w.a.c.lB(new A.bJ_(w),new A.bJ0(w),new A.bJ1(w))
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fK(D.EW,x.b,x.c,x.d,x.$ti)},
a5e(){var x=this.d
if(x!=null){x.av(0)
this.d=null}}}
A.Xz.prototype={
ui(d,e){return this.e.$2(d,e)}}
A.alo.prototype={
L(){return"SupportTicketStatus."+this.b}}
A.alm.prototype={
L(){return"SupportSenderRole."+this.b}}
A.pM.prototype={
eW(){var x=this,w=x.d
return B.ac(["senderRole",x.a.b,"senderName",x.b,"text",x.c,"createdAt",B.i4(1000*w.a+w.b)],y.w,y.b)}}
A.dP.prototype={
eW(){var x,w,v,u=this,t=u.r
t=B.i4(1000*t.a+t.b)
x=u.w
x=B.i4(1000*x.a+x.b)
w=u.x
v=B.T(w).h("H<1,a3<c,@>>")
w=B.Q(new B.H(w,new A.bb0(),v),v.h("aA.E"))
return B.ac(["customerId",u.b,"customerName",u.c,"customerPhone",u.d,"category",u.e,"status",u.f.b,"createdAt",t,"updatedAt",x,"messages",w],y.w,y.b)}}
var z=a.updateTypes(["pM(@)","a3<c,@>(pM)"])
A.bJ_.prototype={
$1(d){var x=this.a
x.u(new A.bIZ(x,d))},
$S(){return this.a.$ti.h("~(1)")}}
A.bIZ.prototype={
$0(){var x=this.a,w=x.a
w.toString
x.e===$&&B.b()
x.e=new B.fK(C.EX,this.b,null,null,w.$ti.h("fK<1>"))},
$S:0}
A.bJ1.prototype={
$2(d,e){var x=this.a
x.u(new A.bIX(x,d,e))},
$S:16}
A.bIX.prototype={
$0(){var x=this.a,w=x.a
w.toString
x.e===$&&B.b()
x.e=new B.fK(C.EX,null,this.b,this.c,w.$ti.h("fK<1>"))},
$S:0}
A.bJ0.prototype={
$0(){var x=this.a
x.u(new A.bIY(x))},
$S:0}
A.bIY.prototype={
$0(){var x,w=this.a
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fK(D.lU,x.b,x.c,x.d,x.$ti)},
$S:0}
A.bb_.prototype={
$1(d){var x,w="createdAt",v=B.ff(y.B.a(d),y.w,y.b),u=J.f(v.i(0,"senderRole"),"admin")?C.ld:C.wn,t=v.i(0,"senderName")
if(t==null)t=""
x=v.i(0,"text")
if(x==null)x=""
return new A.pM(u,t,x,v.i(0,w) instanceof B.hj?B.lA(y.F.a(v.i(0,w)).gkt()):new B.bh(Date.now(),0,!1))},
$S:z+0}
A.bb0.prototype={
$1(d){return d.eW()},
$S:z+1};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.ul,B.M)
x(A.a3M,B.U)
w(B.iS,[A.bJ_,A.bb_,A.bb0])
w(B.l0,[A.bIZ,A.bIX,A.bJ0,A.bIY])
x(A.bJ1,B.l1)
x(A.Xz,A.ul)
w(B.q7,[A.alo,A.alm])
w(B.B,[A.pM,A.dP])})()
B.nE(b.typeUniverse,JSON.parse('{"ul":{"M":[],"d":[]},"a3M":{"U":["ul<1,2>"]},"Xz":{"ul":["1","fK<1>"],"M":[],"d":[],"ul.T":"1","ul.S":"fK<1>"}}'))
var y={B:B.a9("a3<@,@>"),w:B.a9("c"),v:B.a9("pM"),F:B.a9("hj"),b:B.a9("@"),d:B.a9("n<@>?")};(function constants(){C.EX=new B.Ih(2,"active")
C.GN=new B.as(58737,"MaterialIcons",null,!0)
C.wn=new A.alm(0,"customer")
C.ld=new A.alm(1,"admin")
C.ia=new A.alo(0,"open")
C.nj=new A.alo(1,"closed")})();(function lazyInitializers(){var x=a.lazyFinal
x($,"cES","P7",()=>B.tv())})()};
(a=>{a["wFGm+Q+AZ7baartltWt3iHF/3NM="]=a.current})($__dart_deferred_initializers__);