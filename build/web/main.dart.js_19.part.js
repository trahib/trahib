((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,C,A={bNr:function bNr(){},bNt:function bNt(d,e){this.a=d
this.b=e},bNu:function bNu(d,e){this.a=d
this.b=e},bNs:function bNs(d,e){this.a=d
this.b=e},
cuW(d){return new A.uz(d,!1,!1,null)},
cuX(){return new A.uz("",!0,!1,null)},
cuY(){return new A.uz("",!1,!0,null)},
cyz(){var x=$.cdv
return x==null?$.cdv=new A.bLs().$0():x},
uz:function uz(d,e,f,g){var _=this
_.d=d
_.e=e
_.f=f
_.a=g},
azY:function azY(){var _=this
_.x=_.w=null
_.y=""
_.Q=_.z=null
_.as=0
_.d=$
_.c=_.a=null},
bLs:function bLs(){},
bLC:function bLC(d){this.a=d},
bLD:function bLD(d){this.a=d},
bLB:function bLB(d){this.a=d},
bLq:function bLq(d){this.a=d},
bLr:function bLr(){},
bLt:function bLt(){},
bLu:function bLu(d){this.a=d},
bLv:function bLv(){},
bLw:function bLw(){},
bLx:function bLx(){},
bLy:function bLy(){},
bLz:function bLz(){},
bLA:function bLA(){},
c_k(d){var x,w,v=!0,u=!0,t=null,s=document.createEvent("CustomEvent")
s.toString
x=y.h.a(s)
x._dartDetail=t
if(y.j.b(t)||y.f.b(t)||typeof t=="string"||typeof t=="number")try{t=new A.bNs([],[]).Rl(t)
J.bZE(x,d,v,u,t)}catch(w){J.bZE(x,d,v,u,null)}else J.bZE(x,d,v,u,null)
return x}},D,E
J=c[1]
B=c[0]
C=c[2]
A=a.updateHolder(c[6],A)
D=c[39]
E=c[14]
A.bNr.prototype={
a_n(d){var x,w=this.a,v=w.length
for(x=0;x<v;++x)if(w[x]===d)return x
w.push(d)
this.b.push(null)
return v},
Rl(d){var x,w,v,u,t,s=this
if(d==null)return d
if(B.p4(d))return d
if(typeof d=="number")return d
if(typeof d=="string")return d
if(d instanceof B.bh)return new Date(d.a)
if(d instanceof B.rc)throw B.e(B.fd("structured clone of RegExp"))
if(y.L.b(d))return d
if(y.d.b(d))return d
if(y.I.b(d))return d
if(y.s.b(d))return d
if(y.o.b(d)||y.t.b(d)||y.p.b(d)||y.R.b(d))return d
if(y.f.b(d)){x={}
w=s.a_n(d)
v=s.b
u=x.a=v[w]
if(u!=null)return u
u={}
x.a=u
v[w]=u
J.fJ(d,new A.bNt(x,s))
return x.a}if(y.j.b(d)){w=s.a_n(d)
u=s.b[w]
if(u!=null)return u
return s.b1v(d,w)}if(y.m.b(d)){x={}
w=s.a_n(d)
v=s.b
u=x.a=v[w]
if(u!=null)return u
t={}
t.toString
x.a=t
v[w]=t
s.b6g(d,new A.bNu(x,s))
return x.a}throw B.e(B.fd("structured clone of other type"))},
b1v(d,e){var x,w=J.aa(d),v=w.gC(d),u=new Array(v)
u.toString
this.b[e]=u
for(x=0;x<v;++x)u[x]=this.Rl(w.i(d,x))
return u}}
A.bNs.prototype={
b6g(d,e){var x,w,v,u
for(x=Object.keys(d),w=x.length,v=0;v<x.length;x.length===w||(0,B.K)(x),++v){u=x[v]
e.$2(u,d[u])}}}
A.uz.prototype={
T(){return new A.azY()}}
A.azY.prototype={
aj(){var x,w=this
w.aA()
x=window
x.toString
w.z=B.ccX(x,"app-runner-back",new A.bLC(w),!1,y.z)
if(w.a.e)w.Q=B.mN(D.aab,new A.bLD(w))},
l(){var x=this.z
if(x!=null)x.av(0)
x=this.Q
if(x!=null)x.av(0)
x=window
x.toString
x.dispatchEvent(A.c_k("app-runner-stop")).toString
this.ai()},
aFK(d,e,f,g){var x,w,v
if(this.w!=null)return
x=$.cdw
$.cdw=x+1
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
v.setAttribute("data-"+new B.xD(new B.xH(v)).nL("appRunner"),d)
v.setAttribute("data-"+new B.xD(new B.xH(v)).nL("logo"),e)
x=C.b.aQ(f,"|")
v.setAttribute("data-"+new B.xD(new B.xH(v)).nL("images"),x)
x=C.b.aQ(g,"|")
v.setAttribute("data-"+new B.xD(new B.xH(v)).nL("banners"),x)
this.x=v
$.bZa()
$.yj().I7(w,new A.bLq(v),!0)
this.w=w
A.cyz().cb(new A.bLr(),y.y)},
afx(d,e){var x,w,v,u,t=this.x
if(t==null)return
if(d===C.bO){x="\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0637\u0644\u0628"
w=-1}else{v=B.a([D.ayZ,D.az2,D.ayX],y.v)
if(e===C.d8)v.push(D.ayE)
v.push(D.ayJ)
x=new B.J(v,new A.bLt(),y.A).aQ(0,"|")
w=C.b.y0(v,new A.bLu(d))}v=""+w
u=x+"#"+v
if(u===this.y)return
this.y=u
t.setAttribute("data-"+new B.xD(new B.xH(t)).nL("steps"),x)
t.setAttribute("data-"+new B.xD(new B.xH(t)).nL("step"),v)
v=window
v.toString
v.dispatchEvent(A.c_k("app-runner-status")).toString},
A(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="/upload/",l=o.a,k=l.e||l.f?n:B.cx(o.gct().ar($.bZD().$1(o.a.d),y.x))
l=o.gct()
x=l.ar($.fW(),y.e)
w=l.ar($.o3().$1(n),y.Y)
v=l.ar($.bZj(),y.b)
if(!w.gkB()&&!v.gkB()){l=B.cx(w)
if(l==null)l=C.j4
u=y.N
l=J.d9(l,new A.bLv(),u).fl(0,new A.bLw())
l=B.YV(l,8,l.$ti.h("x.E"))
l=B.hF(l,new A.bLx(),B.j(l).h("x.E"),u)
t=B.P(l,B.j(l).h("x.E"))
l=B.bt("\\s*\\(.*?\\)\\s*",!0,!1,!1)
s=C.c.aR(B.c5(x.a,l,""))
r=x.b
if(r==null)r=""
if(!C.c.bG(r,"https://"))q="icons/Icon-512.png"
else q=C.c.p(r,"res.cloudinary.com")&&C.c.p(r,m)?C.c.hI(r,m,"/upload/w_256,f_png/"):r
l=B.cx(v)
if(l==null)l=C.Nu
l=J.d9(l,new A.bLy(),u).fl(0,new A.bLz())
l=B.YV(l,6,l.$ti.h("x.E"))
u=B.hF(l,new A.bLA(),B.j(l).h("x.E"),u)
p=B.P(u,B.j(u).h("x.E"))
o.aFK(s,q,t,p)}if(o.a.e)o.afx(C.NJ[o.as],C.d8)
else if(k!=null)o.afx(k.y,k.CW)
l=o.w
return B.da(n,D.a7V,l==null?D.a6x:B.c8u(n,C.ZZ,l),n,!1,n)}}
var z=a.updateTypes([])
A.bNt.prototype={
$2(d,e){this.a.a[d]=this.b.Rl(e)},
$S:107}
A.bNu.prototype={
$2(d,e){this.a.a[d]=this.b.Rl(e)},
$S:356}
A.bLs.prototype={
$0(){var x=0,w=B.t(y.P),v,u,t,s,r,q,p,o
var $async$$0=B.o(function(d,e){if(d===1)return B.p(e,w)
for(;;)switch(x){case 0:v=["games/runner/three.min.js","games/runner/runner.js"],u=v.length,t=y.E,s=0
case 2:if(!(s<u)){x=4
break}r=v[s]
q=document
p=q.createElement("script")
p.src=r
o=new B.a1a(p,"load",!1,t).gU(0)
q.head.appendChild(p).toString
x=5
return B.i(o,$async$$0)
case 5:case 3:++s
x=2
break
case 4:return B.q(null,w)}})
return B.r($async$$0,w)},
$S:213}
A.bLC.prototype={
$1(d){var x,w=this.a,v=w.c
if(v==null)return
v=B.cH(v).c
v===$&&B.b()
v=v.mh()
x=w.c
if(v){x.toString
w=B.cH(x).c
w===$&&B.b()
w.aD(null)}else{x.toString
w=w.a
if(w.e)w="/admin/settings"
else w=w.f?"/home":"/track/"+w.d
B.cH(x).ep(0,w,null)}},
$S:242}
A.bLD.prototype={
$1(d){var x=this.a
if(x.c==null)return
x.u(new A.bLB(x))
if(x.as>=3)d.av(0)},
$S:43}
A.bLB.prototype={
$0(){return this.a.as++},
$S:0}
A.bLq.prototype={
$1(d){return this.a},
$S:1182}
A.bLr.prototype={
$1(d){var x=window
x.toString
x=x.dispatchEvent(A.c_k("app-runner-mount"))
x.toString
return x},
$S:152}
A.bLt.prototype={
$1(d){return d.b},
$S:1183}
A.bLu.prototype={
$1(d){return E.VR(d.a)===E.VR(this.a)},
$S:1184}
A.bLv.prototype={
$1(d){var x=d.r
return x==null?"":x},
$S:1185}
A.bLw.prototype={
$1(d){return C.c.bG(d,"https://")},
$S:9}
A.bLx.prototype={
$1(d){var x="/upload/"
return C.c.p(d,"res.cloudinary.com")&&C.c.p(d,x)?C.c.hI(d,x,"/upload/w_256,h_256,c_pad,b_transparent,f_png/"):d},
$S:36}
A.bLy.prototype={
$1(d){return d.b},
$S:1186}
A.bLz.prototype={
$1(d){return C.c.bG(d,"https://")},
$S:9}
A.bLA.prototype={
$1(d){var x="/upload/"
return C.c.p(d,"res.cloudinary.com")&&C.c.p(d,x)?C.c.hI(d,x,"/upload/w_768,c_limit,f_jpg,q_80/"):d},
$S:36};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.bNr,B.B)
w(B.lK,[A.bNt,A.bNu])
x(A.bNs,A.bNr)
x(A.uz,B.vO)
x(A.azY,B.tC)
w(B.lJ,[A.bLs,A.bLB])
w(B.jT,[A.bLC,A.bLD,A.bLq,A.bLr,A.bLt,A.bLu,A.bLv,A.bLw,A.bLx,A.bLy,A.bLz,A.bLA])})()
B.p1(b.typeUniverse,JSON.parse('{"uz":{"H":[],"d":[]},"azY":{"T":["uz"]}}'))
var y=(function rtii(){var x=B.ag
return{Y:x("b8<m<bT>>"),b:x("b8<m<eZ>>"),x:x("b8<be?>"),d:x("vw"),h:x("J_"),z:x("bD"),L:x("my"),I:x("Jt"),s:x("E5"),v:x("A<+(hd,c)>"),m:x("ax"),j:x("m<@>"),f:x("a4<@,@>"),A:x("J<+(hd,c),c>"),p:x("Kq"),o:x("zY"),t:x("k0"),P:x("bl"),e:x("fq"),R:x("cbh"),N:x("c"),E:x("a1a<bD>"),y:x("y")}})();(function constants(){D.a6C=new B.od(null,null,null,null,null,C.n,null,null,null,null)
D.a6x=new B.hV(C.G,null,null,D.a6C,null)
D.a7V=new B.G(1,0.10196078431372549,0.06274509803921569,0.18823529411764706,C.m)
D.aab=new B.bB(6e7)
D.ayE=new B.au(C.fq,"\u062a\u0648\u0635\u064a\u0644")
D.ayJ=new B.au(C.cg,"\u062a\u0633\u0644\u064a\u0645")
D.ayX=new B.au(C.es,"\u062c\u0627\u0647\u0632")
D.ayZ=new B.au(C.jl,"\u0627\u0646\u062a\u0638\u0627\u0631")
D.az2=new B.au(C.id,"\u062a\u062d\u0636\u064a\u0631")})();(function staticFields(){$.cdw=0
$.cdv=null})()};
(a=>{a["rsjWxuPyxSgjbeU76JU10Gea24E="]=a.current})($__dart_deferred_initializers__);