((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,C,A={bNe:function bNe(){},bNg:function bNg(d,e){this.a=d
this.b=e},bNh:function bNh(d,e){this.a=d
this.b=e},bNf:function bNf(d,e){this.a=d
this.b=e},
cuN(d){return new A.uz(d,!1,!1,null)},
cuO(){return new A.uz("",!0,!1,null)},
cuP(){return new A.uz("",!1,!0,null)},
cyq(){var x=$.cdl
return x==null?$.cdl=new A.bLf().$0():x},
uz:function uz(d,e,f,g){var _=this
_.d=d
_.e=e
_.f=f
_.a=g},
azV:function azV(){var _=this
_.x=_.w=null
_.y=""
_.Q=_.z=null
_.as=0
_.d=$
_.c=_.a=null},
bLf:function bLf(){},
bLp:function bLp(d){this.a=d},
bLq:function bLq(d){this.a=d},
bLo:function bLo(d){this.a=d},
bLd:function bLd(d){this.a=d},
bLe:function bLe(){},
bLg:function bLg(){},
bLh:function bLh(d){this.a=d},
bLi:function bLi(){},
bLj:function bLj(){},
bLk:function bLk(){},
bLl:function bLl(){},
bLm:function bLm(){},
bLn:function bLn(){},
c_8(d){var x,w,v=!0,u=!0,t=null,s=document.createEvent("CustomEvent")
s.toString
x=y.h.a(s)
x._dartDetail=t
if(y.j.b(t)||y.f.b(t)||typeof t=="string"||typeof t=="number")try{t=new A.bNf([],[]).Rl(t)
J.bZs(x,d,v,u,t)}catch(w){J.bZs(x,d,v,u,null)}else J.bZs(x,d,v,u,null)
return x}},D,E
J=c[1]
B=c[0]
C=c[2]
A=a.updateHolder(c[6],A)
D=c[40]
E=c[14]
A.bNe.prototype={
a_m(d){var x,w=this.a,v=w.length
for(x=0;x<v;++x)if(w[x]===d)return x
w.push(d)
this.b.push(null)
return v},
Rl(d){var x,w,v,u,t,s=this
if(d==null)return d
if(B.p5(d))return d
if(typeof d=="number")return d
if(typeof d=="string")return d
if(d instanceof B.bh)return new Date(d.a)
if(d instanceof B.ri)throw B.e(B.fb("structured clone of RegExp"))
if(y.L.b(d))return d
if(y.d.b(d))return d
if(y.I.b(d))return d
if(y.s.b(d))return d
if(y.o.b(d)||y.t.b(d)||y.p.b(d)||y.R.b(d))return d
if(y.f.b(d)){x={}
w=s.a_m(d)
v=s.b
u=x.a=v[w]
if(u!=null)return u
u={}
x.a=u
v[w]=u
J.fI(d,new A.bNg(x,s))
return x.a}if(y.j.b(d)){w=s.a_m(d)
u=s.b[w]
if(u!=null)return u
return s.b1t(d,w)}if(y.m.b(d)){x={}
w=s.a_m(d)
v=s.b
u=x.a=v[w]
if(u!=null)return u
t={}
t.toString
x.a=t
v[w]=t
s.b6e(d,new A.bNh(x,s))
return x.a}throw B.e(B.fb("structured clone of other type"))},
b1t(d,e){var x,w=J.aa(d),v=w.gC(d),u=new Array(v)
u.toString
this.b[e]=u
for(x=0;x<v;++x)u[x]=this.Rl(w.i(d,x))
return u}}
A.bNf.prototype={
b6e(d,e){var x,w,v,u
for(x=Object.keys(d),w=x.length,v=0;v<x.length;x.length===w||(0,B.K)(x),++v){u=x[v]
e.$2(u,d[u])}}}
A.uz.prototype={
T(){return new A.azV()}}
A.azV.prototype={
aj(){var x,w=this
w.aA()
x=window
x.toString
w.z=B.ccN(x,"app-runner-back",new A.bLp(w),!1,y.z)
if(w.a.e)w.Q=B.mQ(D.aa5,new A.bLq(w))},
l(){var x=this.z
if(x!=null)x.av(0)
x=this.Q
if(x!=null)x.av(0)
x=window
x.toString
x.dispatchEvent(A.c_8("app-runner-stop")).toString
this.ai()},
aFJ(d,e,f,g){var x,w,v
if(this.w!=null)return
x=$.cdm
$.cdm=x+1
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
v.setAttribute("data-"+new B.xE(new B.xI(v)).nL("appRunner"),d)
v.setAttribute("data-"+new B.xE(new B.xI(v)).nL("logo"),e)
x=C.b.aQ(f,"|")
v.setAttribute("data-"+new B.xE(new B.xI(v)).nL("images"),x)
x=C.b.aQ(g,"|")
v.setAttribute("data-"+new B.xE(new B.xI(v)).nL("banners"),x)
this.x=v
$.bYY()
$.yk().I7(w,new A.bLd(v),!0)
this.w=w
A.cyq().cb(new A.bLe(),y.y)},
afv(d,e){var x,w,v,u,t=this.x
if(t==null)return
if(d===C.bO){x="\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0637\u0644\u0628"
w=-1}else{v=B.a([D.ayR,D.ayV,D.ayP],y.v)
if(e===C.d8)v.push(D.ayw)
v.push(D.ayB)
x=new B.J(v,new A.bLg(),y.A).aQ(0,"|")
w=C.b.y0(v,new A.bLh(d))}v=""+w
u=x+"#"+v
if(u===this.y)return
this.y=u
t.setAttribute("data-"+new B.xE(new B.xI(t)).nL("steps"),x)
t.setAttribute("data-"+new B.xE(new B.xI(t)).nL("step"),v)
v=window
v.toString
v.dispatchEvent(A.c_8("app-runner-status")).toString},
A(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="/upload/",l=o.a,k=l.e||l.f?n:B.cA(o.gct().ar($.bZr().$1(o.a.d),y.x))
l=o.gct()
x=l.ar($.fW(),y.e)
w=l.ar($.o7().$1(n),y.Y)
v=l.ar($.bZ6(),y.b)
if(!w.gkB()&&!v.gkB()){l=B.cA(w)
if(l==null)l=C.j4
u=y.N
l=J.d9(l,new A.bLi(),u).fl(0,new A.bLj())
l=B.YU(l,8,l.$ti.h("x.E"))
l=B.hF(l,new A.bLk(),B.j(l).h("x.E"),u)
t=B.P(l,B.j(l).h("x.E"))
l=B.bt("\\s*\\(.*?\\)\\s*",!0,!1,!1)
s=C.c.aR(B.c5(x.a,l,""))
r=x.b
if(r==null)r=""
if(!C.c.bG(r,"https://"))q="icons/Icon-512.png"
else q=C.c.p(r,"res.cloudinary.com")&&C.c.p(r,m)?C.c.hI(r,m,"/upload/w_256,f_png/"):r
l=B.cA(v)
if(l==null)l=C.Ns
l=J.d9(l,new A.bLl(),u).fl(0,new A.bLm())
l=B.YU(l,6,l.$ti.h("x.E"))
u=B.hF(l,new A.bLn(),B.j(l).h("x.E"),u)
p=B.P(u,B.j(u).h("x.E"))
o.aFJ(s,q,t,p)}if(o.a.e)o.afv(C.NH[o.as],C.d8)
else if(k!=null)o.afv(k.y,k.CW)
l=o.w
return B.da(n,D.a7Q,l==null?D.a6t:B.c8k(n,C.ZX,l),n,!1,n)}}
var z=a.updateTypes([])
A.bNg.prototype={
$2(d,e){this.a.a[d]=this.b.Rl(e)},
$S:111}
A.bNh.prototype={
$2(d,e){this.a.a[d]=this.b.Rl(e)},
$S:282}
A.bLf.prototype={
$0(){var x=0,w=B.t(y.P),v,u,t,s,r,q,p,o
var $async$$0=B.o(function(d,e){if(d===1)return B.p(e,w)
for(;;)switch(x){case 0:v=["games/runner/three.min.js","games/runner/runner.js"],u=v.length,t=y.E,s=0
case 2:if(!(s<u)){x=4
break}r=v[s]
q=document
p=q.createElement("script")
p.src=r
o=new B.a19(p,"load",!1,t).gW(0)
q.head.appendChild(p).toString
x=5
return B.i(o,$async$$0)
case 5:case 3:++s
x=2
break
case 4:return B.q(null,w)}})
return B.r($async$$0,w)},
$S:229}
A.bLp.prototype={
$1(d){var x,w=this.a,v=w.c
if(v==null)return
v=B.cI(v).c
v===$&&B.b()
v=v.mh()
x=w.c
if(v){x.toString
w=B.cI(x).c
w===$&&B.b()
w.aD(null)}else{x.toString
w=w.a
if(w.e)w="/admin/settings"
else w=w.f?"/home":"/track/"+w.d
B.cI(x).ep(0,w,null)}},
$S:193}
A.bLq.prototype={
$1(d){var x=this.a
if(x.c==null)return
x.u(new A.bLo(x))
if(x.as>=3)d.av(0)},
$S:42}
A.bLo.prototype={
$0(){return this.a.as++},
$S:0}
A.bLd.prototype={
$1(d){return this.a},
$S:1148}
A.bLe.prototype={
$1(d){var x=window
x.toString
x=x.dispatchEvent(A.c_8("app-runner-mount"))
x.toString
return x},
$S:139}
A.bLg.prototype={
$1(d){return d.b},
$S:1149}
A.bLh.prototype={
$1(d){return E.VQ(d.a)===E.VQ(this.a)},
$S:1150}
A.bLi.prototype={
$1(d){var x=d.r
return x==null?"":x},
$S:1151}
A.bLj.prototype={
$1(d){return C.c.bG(d,"https://")},
$S:9}
A.bLk.prototype={
$1(d){var x="/upload/"
return C.c.p(d,"res.cloudinary.com")&&C.c.p(d,x)?C.c.hI(d,x,"/upload/w_256,h_256,c_pad,b_transparent,f_png/"):d},
$S:36}
A.bLl.prototype={
$1(d){return d.b},
$S:1152}
A.bLm.prototype={
$1(d){return C.c.bG(d,"https://")},
$S:9}
A.bLn.prototype={
$1(d){var x="/upload/"
return C.c.p(d,"res.cloudinary.com")&&C.c.p(d,x)?C.c.hI(d,x,"/upload/w_768,c_limit,f_jpg,q_80/"):d},
$S:36};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.bNe,B.B)
w(B.ld,[A.bNg,A.bNh])
x(A.bNf,A.bNe)
x(A.uz,B.vN)
x(A.azV,B.tF)
w(B.lc,[A.bLf,A.bLo])
w(B.iZ,[A.bLp,A.bLq,A.bLd,A.bLe,A.bLg,A.bLh,A.bLi,A.bLj,A.bLk,A.bLl,A.bLm,A.bLn])})()
B.mY(b.typeUniverse,JSON.parse('{"uz":{"G":[],"d":[]},"azV":{"T":["uz"]}}'))
var y=(function rtii(){var x=B.ac
return{Y:x("b9<m<bU>>"),b:x("b9<m<eX>>"),x:x("b9<bf?>"),d:x("vv"),h:x("J_"),z:x("bD"),L:x("mz"),I:x("Jt"),s:x("E7"),v:x("A<+(hd,c)>"),m:x("ax"),j:x("m<@>"),f:x("a4<@,@>"),A:x("J<+(hd,c),c>"),p:x("Kq"),o:x("zY"),t:x("k1"),P:x("bk"),e:x("fo"),R:x("cb7"),N:x("c"),E:x("a19<bD>"),y:x("y")}})();(function constants(){D.a6y=new B.oh(null,null,null,null,null,C.n,null,null,null,null)
D.a6t=new B.hV(C.G,null,null,D.a6y,null)
D.a7Q=new B.H(1,0.10196078431372549,0.06274509803921569,0.18823529411764706,C.m)
D.aa5=new B.bB(6e7)
D.ayw=new B.au(C.fq,"\u062a\u0648\u0635\u064a\u0644")
D.ayB=new B.au(C.cg,"\u062a\u0633\u0644\u064a\u0645")
D.ayP=new B.au(C.es,"\u062c\u0627\u0647\u0632")
D.ayR=new B.au(C.jl,"\u0627\u0646\u062a\u0638\u0627\u0631")
D.ayV=new B.au(C.id,"\u062a\u062d\u0636\u064a\u0631")})();(function staticFields(){$.cdm=0
$.cdl=null})()};
(a=>{a["0IaWQt4ahds6PAdpZAUFRyzIuxg="]=a.current})($__dart_deferred_initializers__);