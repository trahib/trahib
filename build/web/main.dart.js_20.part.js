((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,C,A={bIZ:function bIZ(){},bJ0:function bJ0(d,e){this.a=d
this.b=e},bJ1:function bJ1(d,e){this.a=d
this.b=e},bJ_:function bJ_(d,e){this.a=d
this.b=e},
coM(d){return new A.u9(d,!1,!1,null)},
coN(){return new A.u9("",!0,!1,null)},
coO(){return new A.u9("",!1,!0,null)},
csf(){var x=$.c7X
return x==null?$.c7X=new A.bH_().$0():x},
u9:function u9(d,e,f,g){var _=this
_.d=d
_.e=e
_.f=f
_.a=g},
aye:function aye(){var _=this
_.x=_.w=null
_.y=""
_.Q=_.z=null
_.as=0
_.d=$
_.c=_.a=null},
bH_:function bH_(){},
bH9:function bH9(d){this.a=d},
bHa:function bHa(d){this.a=d},
bH8:function bH8(d){this.a=d},
bGY:function bGY(d){this.a=d},
bGZ:function bGZ(){},
bH0:function bH0(){},
bH1:function bH1(d){this.a=d},
bH2:function bH2(){},
bH3:function bH3(){},
bH4:function bH4(){},
bH5:function bH5(){},
bH6:function bH6(){},
bH7:function bH7(){},
bVe(d){var x,w,v=!0,u=!0,t=null,s=document.createEvent("CustomEvent")
s.toString
x=y.h.a(s)
x._dartDetail=t
if(y.j.b(t)||y.f.b(t)||typeof t=="string"||typeof t=="number")try{t=new A.bJ_([],[]).Qk(t)
J.bUy(x,d,v,u,t)}catch(w){J.bUy(x,d,v,u,null)}else J.bUy(x,d,v,u,null)
return x}},D,E
J=c[1]
B=c[0]
C=c[2]
A=a.updateHolder(c[6],A)
D=c[40]
E=c[13]
A.bIZ.prototype={
Zc(d){var x,w=this.a,v=w.length
for(x=0;x<v;++x)if(w[x]===d)return x
w.push(d)
this.b.push(null)
return v},
Qk(d){var x,w,v,u,t,s=this
if(d==null)return d
if(B.oK(d))return d
if(typeof d=="number")return d
if(typeof d=="string")return d
if(d instanceof B.bh)return new Date(d.a)
if(d instanceof B.qT)throw B.e(B.f5("structured clone of RegExp"))
if(y.L.b(d))return d
if(y.d.b(d))return d
if(y.I.b(d))return d
if(y.s.b(d))return d
if(y.o.b(d)||y.t.b(d)||y.p.b(d)||y.R.b(d))return d
if(y.f.b(d)){x={}
w=s.Zc(d)
v=s.b
u=x.a=v[w]
if(u!=null)return u
u={}
x.a=u
v[w]=u
J.fI(d,new A.bJ0(x,s))
return x.a}if(y.j.b(d)){w=s.Zc(d)
u=s.b[w]
if(u!=null)return u
return s.aZg(d,w)}if(y.m.b(d)){x={}
w=s.Zc(d)
v=s.b
u=x.a=v[w]
if(u!=null)return u
t={}
t.toString
x.a=t
v[w]=t
s.b2O(d,new A.bJ1(x,s))
return x.a}throw B.e(B.f5("structured clone of other type"))},
aZg(d,e){var x,w=J.ab(d),v=w.gD(d),u=new Array(v)
u.toString
this.b[e]=u
for(x=0;x<v;++x)u[x]=this.Qk(w.i(d,x))
return u}}
A.bJ_.prototype={
b2O(d,e){var x,w,v,u
for(x=Object.keys(d),w=x.length,v=0;v<x.length;x.length===w||(0,B.L)(x),++v){u=x[v]
e.$2(u,d[u])}}}
A.u9.prototype={
U(){return new A.aye()}}
A.aye.prototype={
aq(){var x,w=this
w.az()
x=window
x.toString
w.z=B.c7o(x,"app-runner-back",new A.bH9(w),!1,y.z)
if(w.a.e)w.Q=B.mF(D.a9u,new A.bHa(w))},
l(){var x=this.z
if(x!=null)x.av(0)
x=this.Q
if(x!=null)x.av(0)
x=window
x.toString
x.dispatchEvent(A.bVe("app-runner-stop")).toString
this.am()},
aDi(d,e,f,g){var x,w,v
if(this.w!=null)return
x=$.c7Y
$.c7Y=x+1
w="runner-game-"+x
v=document.createElement("div")
x=v.style
x.width="100%"
x=v.style
x.height="100%"
x=v.style
x.position="relative"
x=v.style
x.background="#1a1030"
v.setAttribute("data-"+new B.xa(new B.xe(v)).nu("appRunner"),d)
v.setAttribute("data-"+new B.xa(new B.xe(v)).nu("logo"),e)
x=C.b.aQ(f,"|")
v.setAttribute("data-"+new B.xa(new B.xe(v)).nu("images"),x)
x=C.b.aQ(g,"|")
v.setAttribute("data-"+new B.xa(new B.xe(v)).nu("banners"),x)
this.x=v
$.bU8()
$.xR().Hh(w,new A.bGY(v),!0)
this.w=w
A.csf().cJ(new A.bGZ(),y.y)},
adT(d,e){var x,w,v,u,t=this.x
if(t==null)return
if(d===C.bG){x="\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0637\u0644\u0628"
w=-1}else{v=B.a([D.axQ,D.axU,D.axO],y.v)
if(e===C.c6)v.push(D.axv)
v.push(D.axA)
x=new B.H(v,new A.bH0(),y.A).aQ(0,"|")
w=C.b.xu(v,new A.bH1(d))}v=""+w
u=x+"#"+v
if(u===this.y)return
this.y=u
t.setAttribute("data-"+new B.xa(new B.xe(t)).nu("steps"),x)
t.setAttribute("data-"+new B.xa(new B.xe(t)).nu("step"),v)
v=window
v.toString
v.dispatchEvent(A.bVe("app-runner-status")).toString},
v(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="/upload/",l=o.a,k=l.e||l.f?n:B.cT(o.gcE().aE($.bUx().$1(o.a.d),y.x))
l=o.gcE()
x=l.aE($.hN(),y.e)
w=l.aE($.qo().$1(n),y.Y)
v=l.aE($.c_Z(),y.b)
if(!w.glA()&&!v.glA()){l=B.cT(w)
if(l==null)l=C.mw
u=y.N
l=J.d5(l,new A.bH2(),u).ff(0,new A.bH3())
l=B.XF(l,8,l.$ti.h("x.E"))
l=B.hv(l,new A.bH4(),B.j(l).h("x.E"),u)
t=B.Q(l,B.j(l).h("x.E"))
l=B.bs("\\s*\\(.*?\\)\\s*",!0,!1,!1)
s=C.c.b7(B.cg(x.a,l,""))
r=x.b
if(r==null)r=""
if(!C.c.bG(r,"https://"))q="icons/Icon-512.png"
else q=C.c.p(r,"res.cloudinary.com")&&C.c.p(r,m)?C.c.hz(r,m,"/upload/w_256,f_png/"):r
l=B.cT(v)
if(l==null)l=D.aoj
l=J.d5(l,new A.bH5(),u).ff(0,new A.bH6())
l=B.XF(l,6,l.$ti.h("x.E"))
u=B.hv(l,new A.bH7(),B.j(l).h("x.E"),u)
p=B.Q(u,B.j(u).h("x.E"))
o.aDi(s,q,t,p)}if(o.a.e)o.adT(C.Nh[o.as],C.c6)
else if(k!=null)o.adT(k.y,k.CW)
l=o.w
return B.dl(n,D.a7l,l==null?D.a5Z:B.c33(n,C.Zw,l),n,!1,n)}}
var z=a.updateTypes([])
A.bJ0.prototype={
$2(d,e){this.a.a[d]=this.b.Qk(e)},
$S:112}
A.bJ1.prototype={
$2(d,e){this.a.a[d]=this.b.Qk(e)},
$S:1098}
A.bH_.prototype={
$0(){var x=0,w=B.u(y.P),v,u,t,s,r,q,p,o
var $async$$0=B.o(function(d,e){if(d===1)return B.q(e,w)
for(;;)switch(x){case 0:v=["games/runner/three.min.js","games/runner/runner.js"],u=v.length,t=y.E,s=0
case 2:if(!(s<u)){x=4
break}r=v[s]
q=document
p=q.createElement("script")
p.src=r
o=new B.a_W(p,"load",!1,t).gW(0)
q.head.appendChild(p).toString
x=5
return B.i(o,$async$$0)
case 5:case 3:++s
x=2
break
case 4:return B.r(null,w)}})
return B.t($async$$0,w)},
$S:368}
A.bH9.prototype={
$1(d){var x,w=this.a,v=w.c
if(v==null)return
v=B.d7(v).c
v===$&&B.b()
v=v.mK()
x=w.c
if(v){x.toString
w=B.d7(x).c
w===$&&B.b()
w.aC(null)}else{x.toString
w=w.a
if(w.e)w="/admin/settings"
else w=w.f?"/home":"/track/"+w.d
B.d7(x).eX(0,w,null)}},
$S:194}
A.bHa.prototype={
$1(d){var x=this.a
if(x.c==null)return
x.u(new A.bH8(x))
if(x.as>=3)d.av(0)},
$S:38}
A.bH8.prototype={
$0(){return this.a.as++},
$S:0}
A.bGY.prototype={
$1(d){return this.a},
$S:1099}
A.bGZ.prototype={
$1(d){var x=window
x.toString
x=x.dispatchEvent(A.bVe("app-runner-mount"))
x.toString
return x},
$S:128}
A.bH0.prototype={
$1(d){return d.b},
$S:1100}
A.bH1.prototype={
$1(d){return E.UF(d.a)===E.UF(this.a)},
$S:1101}
A.bH2.prototype={
$1(d){var x=d.r
return x==null?"":x},
$S:1102}
A.bH3.prototype={
$1(d){return C.c.bG(d,"https://")},
$S:9}
A.bH4.prototype={
$1(d){var x="/upload/"
return C.c.p(d,"res.cloudinary.com")&&C.c.p(d,x)?C.c.hz(d,x,"/upload/w_256,h_256,c_pad,b_transparent,f_png/"):d},
$S:33}
A.bH5.prototype={
$1(d){return d.b},
$S:1103}
A.bH6.prototype={
$1(d){return C.c.bG(d,"https://")},
$S:9}
A.bH7.prototype={
$1(d){var x="/upload/"
return C.c.p(d,"res.cloudinary.com")&&C.c.p(d,x)?C.c.hz(d,x,"/upload/w_768,c_limit,f_jpg,q_80/"):d},
$S:33};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.bIZ,B.B)
w(B.l0,[A.bJ0,A.bJ1])
x(A.bJ_,A.bIZ)
x(A.u9,B.vl)
x(A.aye,B.td)
w(B.l_,[A.bH_,A.bH8])
w(B.iR,[A.bH9,A.bHa,A.bGY,A.bGZ,A.bH0,A.bH1,A.bH2,A.bH3,A.bH4,A.bH5,A.bH6,A.bH7])})()
B.nC(b.typeUniverse,JSON.parse('{"u9":{"M":[],"d":[]},"aye":{"U":["u9"]}}'))
var y=(function rtii(){var x=B.a8
return{Y:x("bc<n<bT>>"),b:x("bc<n<eI>>"),x:x("bc<be?>"),d:x("v5"),h:x("Im"),z:x("by"),L:x("ml"),I:x("IP"),s:x("Du"),v:x("z<+(h1,c)>"),m:x("ax"),j:x("n<@>"),f:x("a3<@,@>"),A:x("H<+(h1,c),c>"),p:x("JM"),o:x("zv"),t:x("jX"),P:x("br"),e:x("fg"),R:x("c5P"),N:x("c"),E:x("a_W<by>"),y:x("A")}})();(function constants(){var x=a.makeConstList
D.a63=new B.o_(null,null,null,null,null,C.n,null,null,null,null)
D.a5Z=new B.hP(C.F,null,null,D.a63,null)
D.a7l=new B.F(1,0.10196078431372549,0.06274509803921569,0.18823529411764706,C.m)
D.a9u=new B.bC(6e7)
D.aoj=x([],B.a8("z<eI>"))
D.axv=new B.at(C.fo,"\u062a\u0648\u0635\u064a\u0644")
D.axA=new B.at(C.cc,"\u062a\u0633\u0644\u064a\u0645")
D.axO=new B.at(C.eo,"\u062c\u0627\u0647\u0632")
D.axQ=new B.at(C.je,"\u0627\u0646\u062a\u0638\u0627\u0631")
D.axU=new B.at(C.i4,"\u062a\u062d\u0636\u064a\u0631")})();(function staticFields(){$.c7Y=0
$.c7X=null})()};
(a=>{a["YAU78chuJVRbINOFB1LzclO3rKE="]=a.current})($__dart_deferred_initializers__);