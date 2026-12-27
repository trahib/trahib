((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,D,A={
bde(d,e,f){return new A.YG(d,e,null,f.h("YG<0>"))},
uI:function uI(){},
a4Z:function a4Z(d){var _=this
_.d=null
_.e=$
_.c=_.a=null
_.$ti=d},
bN_:function bN_(d){this.a=d},
bMZ:function bMZ(d,e){this.a=d
this.b=e},
bN1:function bN1(d){this.a=d},
bMX:function bMX(d,e,f){this.a=d
this.b=e
this.c=f},
bN0:function bN0(d){this.a=d},
bMY:function bMY(d){this.a=d},
YG:function YG(d,e,f,g){var _=this
_.e=d
_.c=e
_.a=f
_.$ti=g},
c1o(d,e){var x,w,v,u,t,s,r="createdAt",q="updatedAt",p=J.aa(d),o=p.i(d,"customerId")
if(o==null)o=""
x=p.i(d,"customerName")
if(x==null)x=""
w=p.i(d,"customerPhone")
if(w==null)w=""
v=p.i(d,"category")
if(v==null)v="\u0627\u0633\u062a\u0641\u0633\u0627\u0631 \u0639\u0627\u0645"
u=J.f(p.i(d,"status"),"closed")?C.nt:C.ik
t=p.i(d,r) instanceof B.hq?B.lP(y.F.a(p.i(d,r)).gkC()):new B.bh(Date.now(),0,!1)
s=p.i(d,q) instanceof B.hq?B.lP(y.F.a(p.i(d,q)).gkC()):new B.bh(Date.now(),0,!1)
p=y.d.a(p.i(d,"messages"))
if(p==null)p=[]
return new A.dU(e,o,x,w,v,u,t,s,J.d9(p,new A.be4(),y.v).dc(0))},
amQ:function amQ(d,e){this.a=d
this.b=e},
amO:function amO(d,e){this.a=d
this.b=e},
q5:function q5(d,e,f,g){var _=this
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
be4:function be4(){},
be5:function be5(){}},C
J=c[1]
B=c[0]
D=c[2]
A=a.updateHolder(c[20],A)
C=c[33]
A.uI.prototype={
T(){return new A.a4Z(this.$ti.h("a4Z<uI.T,uI.S>"))}}
A.a4Z.prototype={
aj(){var x,w=this
w.aA()
x=w.a
x.toString
x=B.c5V(x.$ti.c)
w.e=x
w.Dw()},
aO(d){var x,w=this
w.bq(d)
if(d.c!==w.a.c){if(w.d!=null){w.a6A()
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fX(D.ya,x.b,x.c,x.d,x.$ti)}w.Dw()}},
A(d){var x,w=this.a
w.toString
x=this.e
x===$&&B.b()
return w.q2(d,x)},
l(){this.a6A()
this.ai()},
Dw(){var x,w=this
w.d=w.a.c.js(new A.bN_(w),new A.bN0(w),new A.bN1(w))
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fX(D.Fh,x.b,x.c,x.d,x.$ti)},
a6A(){var x=this.d
if(x!=null){x.av(0)
this.d=null}}}
A.YG.prototype={
q2(d,e){return this.e.$2(d,e)}}
A.amQ.prototype={
L(){return"SupportTicketStatus."+this.b}}
A.amO.prototype={
L(){return"SupportSenderRole."+this.b}}
A.q5.prototype={
eP(){var x=this,w=x.d
return B.af(["senderRole",x.a.b,"senderName",x.b,"text",x.c,"createdAt",B.i9(1000*w.a+w.b)],y.w,y.b)}}
A.dU.prototype={
eP(){var x,w,v,u=this,t=u.r
t=B.i9(1000*t.a+t.b)
x=u.w
x=B.i9(1000*x.a+x.b)
w=u.x
v=B.U(w).h("J<1,a4<c,@>>")
w=B.P(new B.J(w,new A.be5(),v),v.h("aD.E"))
return B.af(["customerId",u.b,"customerName",u.c,"customerPhone",u.d,"category",u.e,"status",u.f.b,"createdAt",t,"updatedAt",x,"messages",w],y.w,y.b)}}
var z=a.updateTypes(["q5(@)","a4<c,@>(q5)"])
A.bN_.prototype={
$1(d){var x=this.a
x.u(new A.bMZ(x,d))},
$S(){return this.a.$ti.h("~(1)")}}
A.bMZ.prototype={
$0(){var x=this.a,w=x.a
w.toString
x.e===$&&B.b()
x.e=new B.fX(C.Fi,this.b,null,null,w.$ti.h("fX<1>"))},
$S:0}
A.bN1.prototype={
$2(d,e){var x=this.a
x.u(new A.bMX(x,d,e))},
$S:12}
A.bMX.prototype={
$0(){var x=this.a,w=x.a
w.toString
x.e===$&&B.b()
x.e=new B.fX(C.Fi,null,this.b,this.c,w.$ti.h("fX<1>"))},
$S:0}
A.bN0.prototype={
$0(){var x=this.a
x.u(new A.bMY(x))},
$S:0}
A.bMY.prototype={
$0(){var x,w=this.a
w.a.toString
x=w.e
x===$&&B.b()
w.e=new B.fX(D.m3,x.b,x.c,x.d,x.$ti)},
$S:0}
A.be4.prototype={
$1(d){var x,w="createdAt",v=B.fm(y.B.a(d),y.w,y.b),u=J.f(v.i(0,"senderRole"),"admin")?C.lm:C.wC,t=v.i(0,"senderName")
if(t==null)t=""
x=v.i(0,"text")
if(x==null)x=""
return new A.q5(u,t,x,v.i(0,w) instanceof B.hq?B.lP(y.F.a(v.i(0,w)).gkC()):new B.bh(Date.now(),0,!1))},
$S:z+0}
A.be5.prototype={
$1(d){return d.eP()},
$S:z+1};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.uI,B.G)
x(A.a4Z,B.T)
w(B.iZ,[A.bN_,A.be4,A.be5])
w(B.lc,[A.bMZ,A.bMX,A.bN0,A.bMY])
x(A.bN1,B.ld)
x(A.YG,A.uI)
w(B.qr,[A.amQ,A.amO])
w(B.B,[A.q5,A.dU])})()
B.mY(b.typeUniverse,JSON.parse('{"uI":{"G":[],"d":[]},"a4Z":{"T":["uI<1,2>"]},"YG":{"uI":["1","fX<1>"],"G":[],"d":[],"uI.T":"1","uI.S":"fX<1>"}}'))
var y={B:B.ac("a4<@,@>"),w:B.ac("c"),v:B.ac("q5"),F:B.ac("hq"),b:B.ac("@"),d:B.ac("m<@>?")};(function constants(){C.Fi=new B.IR(2,"active")
C.H7=new B.am(58737,"MaterialIcons",null,!0)
C.wC=new A.amO(0,"customer")
C.lm=new A.amO(1,"admin")
C.ik=new A.amQ(0,"open")
C.nt=new A.amQ(1,"closed")})();(function lazyInitializers(){var x=a.lazyFinal
x($,"cKQ","PX",()=>B.rb())})()};
(a=>{a["jFdBoWx20dsvx3JMX3SGwEK5spw="]=a.current})($__dart_deferred_initializers__);