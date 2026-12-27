((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,D,A={
bdj(d,e,f){return new A.YH(d,e,null,f.h("YH<0>"))},
uI:function uI(){},
a5_:function a5_(d){var _=this
_.d=null
_.e=$
_.c=_.a=null
_.$ti=d},
bNc:function bNc(d){this.a=d},
bNb:function bNb(d,e){this.a=d
this.b=e},
bNe:function bNe(d){this.a=d},
bN9:function bN9(d,e,f){this.a=d
this.b=e
this.c=f},
bNd:function bNd(d){this.a=d},
bNa:function bNa(d){this.a=d},
YH:function YH(d,e,f,g){var _=this
_.e=d
_.c=e
_.a=f
_.$ti=g},
c1y(d,e){var x,w,v,u,t,s,r="createdAt",q="updatedAt",p=J.aa(d),o=p.i(d,"customerId")
if(o==null)o=""
x=p.i(d,"customerName")
if(x==null)x=""
w=p.i(d,"customerPhone")
if(w==null)w=""
v=p.i(d,"category")
if(v==null)v="\u0627\u0633\u062a\u0641\u0633\u0627\u0631 \u0639\u0627\u0645"
u=J.f(p.i(d,"status"),"closed")?C.nv:C.ik
t=p.i(d,r) instanceof B.hq?B.lL(y.F.a(p.i(d,r)).gkC()):new B.bh(Date.now(),0,!1)
s=p.i(d,q) instanceof B.hq?B.lL(y.F.a(p.i(d,q)).gkC()):new B.bh(Date.now(),0,!1)
p=y.d.a(p.i(d,"messages"))
if(p==null)p=[]
return new A.dU(e,o,x,w,v,u,t,s,J.d9(p,new A.be9(),y.v).dc(0))},
amR:function amR(d,e){this.a=d
this.b=e},
amP:function amP(d,e){this.a=d
this.b=e},
q1:function q1(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
dU:function dU(d,e,f,g,h,i,j,k,l){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k
_.x=l},
be9:function be9(){},
bea:function bea(){}},C
J=c[1]
B=c[0]
D=c[2]
A=a.updateHolder(c[19],A)
C=c[31]
A.uI.prototype={
T(){return new A.a5_(this.$ti.h("a5_<uI.T,uI.S>"))}}
A.a5_.prototype={
aj(){var x,w=this
w.aA()
x=w.a
x.toString
x=B.c64(x.$ti.c)
w.e=x
w.Dw()},
aO(d){var x,w=this
w.bq(d)
if(d.c!==w.a.c){if(w.d!=null){w.a6C()
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fX(D.yb,x.b,x.c,x.d,x.$ti)}w.Dw()}},
A(d){var x,w=this.a
w.toString
x=this.e
x===$&&B.b()
return w.q2(d,x)},
l(){this.a6C()
this.ai()},
Dw(){var x,w=this
w.d=w.a.c.js(new A.bNc(w),new A.bNd(w),new A.bNe(w))
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fX(D.Fh,x.b,x.c,x.d,x.$ti)},
a6C(){var x=this.d
if(x!=null){x.av(0)
this.d=null}}}
A.YH.prototype={
q2(d,e){return this.e.$2(d,e)}}
A.amR.prototype={
L(){return"SupportTicketStatus."+this.b}}
A.amP.prototype={
L(){return"SupportSenderRole."+this.b}}
A.q1.prototype={
eP(){var x=this,w=x.d
return B.af(["senderRole",x.a.b,"senderName",x.b,"text",x.c,"createdAt",B.i9(1000*w.a+w.b)],y.w,y.b)}}
A.dU.prototype={
eP(){var x,w,v,u=this,t=u.r
t=B.i9(1000*t.a+t.b)
x=u.w
x=B.i9(1000*x.a+x.b)
w=u.x
v=B.U(w).h("J<1,a4<c,@>>")
w=B.P(new B.J(w,new A.bea(),v),v.h("aD.E"))
return B.af(["customerId",u.b,"customerName",u.c,"customerPhone",u.d,"category",u.e,"status",u.f.b,"createdAt",t,"updatedAt",x,"messages",w],y.w,y.b)}}
var z=a.updateTypes(["q1(@)","a4<c,@>(q1)"])
A.bNc.prototype={
$1(d){var x=this.a
x.u(new A.bNb(x,d))},
$S(){return this.a.$ti.h("~(1)")}}
A.bNb.prototype={
$0(){var x=this.a,w=x.a
w.toString
x.e===$&&B.b()
x.e=new B.fX(C.Fi,this.b,null,null,w.$ti.h("fX<1>"))},
$S:0}
A.bNe.prototype={
$2(d,e){var x=this.a
x.u(new A.bN9(x,d,e))},
$S:13}
A.bN9.prototype={
$0(){var x=this.a,w=x.a
w.toString
x.e===$&&B.b()
x.e=new B.fX(C.Fi,null,this.b,this.c,w.$ti.h("fX<1>"))},
$S:0}
A.bNd.prototype={
$0(){var x=this.a
x.u(new A.bNa(x))},
$S:0}
A.bNa.prototype={
$0(){var x,w=this.a
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fX(D.m2,x.b,x.c,x.d,x.$ti)},
$S:0}
A.be9.prototype={
$1(d){var x,w="createdAt",v=B.fo(y.B.a(d),y.w,y.b),u=J.f(v.i(0,"senderRole"),"admin")?C.lm:C.wD,t=v.i(0,"senderName")
if(t==null)t=""
x=v.i(0,"text")
if(x==null)x=""
return new A.q1(u,t,x,v.i(0,w) instanceof B.hq?B.lL(y.F.a(v.i(0,w)).gkC()):new B.bh(Date.now(),0,!1))},
$S:z+0}
A.bea.prototype={
$1(d){return d.eP()},
$S:z+1};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.uI,B.H)
x(A.a5_,B.T)
w(B.jT,[A.bNc,A.be9,A.bea])
w(B.lJ,[A.bNb,A.bN9,A.bNd,A.bNa])
x(A.bNe,B.lK)
x(A.YH,A.uI)
w(B.ta,[A.amR,A.amP])
w(B.B,[A.q1,A.dU])})()
B.p1(b.typeUniverse,JSON.parse('{"uI":{"H":[],"d":[]},"a5_":{"T":["uI<1,2>"]},"YH":{"uI":["1","fX<1>"],"H":[],"d":[],"uI.T":"1","uI.S":"fX<1>"}}'))
var y={B:B.ag("a4<@,@>"),w:B.ag("c"),v:B.ag("q1"),F:B.ag("hq"),b:B.ag("@"),d:B.ag("m<@>?")};(function constants(){C.Fi=new B.IR(2,"active")
C.H9=new B.am(58737,"MaterialIcons",null,!0)
C.wD=new A.amP(0,"customer")
C.lm=new A.amP(1,"admin")
C.ik=new A.amR(0,"open")
C.nv=new A.amR(1,"closed")})();(function lazyInitializers(){var x=a.lazyFinal
x($,"cKY","PY",()=>B.r5())})()};
(a=>{a["TyaszBUZkmTZOFcgZmez7HXCjJU="]=a.current})($__dart_deferred_initializers__);