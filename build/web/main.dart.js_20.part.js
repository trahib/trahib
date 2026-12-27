((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,C,A={bJd:function bJd(){},bJf:function bJf(d,e){this.a=d
this.b=e},bJg:function bJg(d,e){this.a=d
this.b=e},bJe:function bJe(d,e){this.a=d
this.b=e},
cpa(d){return new A.uc(d,!1,!1,null)},
cpb(){return new A.uc("",!0,!1,null)},
cpc(){return new A.uc("",!1,!0,null)},
csE(){var x=$.c8i
return x==null?$.c8i=new A.bHe().$0():x},
uc:function uc(d,e,f,g){var _=this
_.d=d
_.e=e
_.f=f
_.a=g},
ayk:function ayk(){var _=this
_.x=_.w=null
_.y=""
_.Q=_.z=null
_.as=0
_.d=$
_.c=_.a=null},
bHe:function bHe(){},
bHo:function bHo(d){this.a=d},
bHp:function bHp(d){this.a=d},
bHn:function bHn(d){this.a=d},
bHc:function bHc(d){this.a=d},
bHd:function bHd(){},
bHf:function bHf(){},
bHg:function bHg(d){this.a=d},
bHh:function bHh(){},
bHi:function bHi(){},
bHj:function bHj(){},
bHk:function bHk(){},
bHl:function bHl(){},
bHm:function bHm(){},
bVA(d){var x,w,v=!0,u=!0,t=null,s=document.createEvent("CustomEvent")
s.toString
x=y.h.a(s)
x._dartDetail=t
if(y.j.b(t)||y.f.b(t)||typeof t=="string"||typeof t=="number")try{t=new A.bJe([],[]).Qn(t)
J.bUU(x,d,v,u,t)}catch(w){J.bUU(x,d,v,u,null)}else J.bUU(x,d,v,u,null)
return x}},D,E
J=c[1]
B=c[0]
C=c[2]
A=a.updateHolder(c[6],A)
D=c[40]
E=c[13]
A.bJd.prototype={
Zi(d){var x,w=this.a,v=w.length
for(x=0;x<v;++x)if(w[x]===d)return x
w.push(d)
this.b.push(null)
return v},
Qn(d){var x,w,v,u,t,s=this
if(d==null)return d
if(B.oM(d))return d
if(typeof d=="number")return d
if(typeof d=="string")return d
if(d instanceof B.bh)return new Date(d.a)
if(d instanceof B.qV)throw B.e(B.f6("structured clone of RegExp"))
if(y.L.b(d))return d
if(y.d.b(d))return d
if(y.I.b(d))return d
if(y.s.b(d))return d
if(y.o.b(d)||y.t.b(d)||y.p.b(d)||y.R.b(d))return d
if(y.f.b(d)){x={}
w=s.Zi(d)
v=s.b
u=x.a=v[w]
if(u!=null)return u
u={}
x.a=u
v[w]=u
J.fI(d,new A.bJf(x,s))
return x.a}if(y.j.b(d)){w=s.Zi(d)
u=s.b[w]
if(u!=null)return u
return s.aZn(d,w)}if(y.m.b(d)){x={}
w=s.Zi(d)
v=s.b
u=x.a=v[w]
if(u!=null)return u
t={}
t.toString
x.a=t
v[w]=t
s.b2W(d,new A.bJg(x,s))
return x.a}throw B.e(B.f6("structured clone of other type"))},
aZn(d,e){var x,w=J.ab(d),v=w.gD(d),u=new Array(v)
u.toString
this.b[e]=u
for(x=0;x<v;++x)u[x]=this.Qn(w.i(d,x))
return u}}
A.bJe.prototype={
b2W(d,e){var x,w,v,u
for(x=Object.keys(d),w=x.length,v=0;v<x.length;x.length===w||(0,B.K)(x),++v){u=x[v]
e.$2(u,d[u])}}}
A.uc.prototype={
U(){return new A.ayk()}}
A.ayk.prototype={
aq(){var x,w=this
w.az()
x=window
x.toString
w.z=B.c7K(x,"app-runner-back",new A.bHo(w),!1,y.z)
if(w.a.e)w.Q=B.mG(D.a9w,new A.bHp(w))},
l(){var x=this.z
if(x!=null)x.av(0)
x=this.Q
if(x!=null)x.av(0)
x=window
x.toString
x.dispatchEvent(A.bVA("app-runner-stop")).toString
this.am()},
aDo(d,e,f,g){var x,w,v
if(this.w!=null)return
x=$.c8j
$.c8j=x+1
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
v.setAttribute("data-"+new B.xb(new B.xf(v)).nw("appRunner"),d)
v.setAttribute("data-"+new B.xb(new B.xf(v)).nw("logo"),e)
x=C.b.aQ(f,"|")
v.setAttribute("data-"+new B.xb(new B.xf(v)).nw("images"),x)
x=C.b.aQ(g,"|")
v.setAttribute("data-"+new B.xb(new B.xf(v)).nw("banners"),x)
this.x=v
$.bUt()
$.xT().Hj(w,new A.bHc(v),!0)
this.w=w
A.csE().cF(new A.bHd(),y.y)},
ae_(d,e){var x,w,v,u,t=this.x
if(t==null)return
if(d===C.bG){x="\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0637\u0644\u0628"
w=-1}else{v=B.a([D.axS,D.axW,D.axQ],y.v)
if(e===C.c7)v.push(D.axx)
v.push(D.axC)
x=new B.H(v,new A.bHf(),y.A).aQ(0,"|")
w=C.b.xw(v,new A.bHg(d))}v=""+w
u=x+"#"+v
if(u===this.y)return
this.y=u
t.setAttribute("data-"+new B.xb(new B.xf(t)).nw("steps"),x)
t.setAttribute("data-"+new B.xb(new B.xf(t)).nw("step"),v)
v=window
v.toString
v.dispatchEvent(A.bVA("app-runner-status")).toString},
v(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="/upload/",l=o.a,k=l.e||l.f?n:B.cT(o.gcE().aE($.bUT().$1(o.a.d),y.x))
l=o.gcE()
x=l.aE($.hP(),y.e)
w=l.aE($.qp().$1(n),y.Y)
v=l.aE($.c0i(),y.b)
if(!w.glA()&&!v.glA()){l=B.cT(w)
if(l==null)l=C.mw
u=y.N
l=J.d7(l,new A.bHh(),u).fg(0,new A.bHi())
l=B.XL(l,8,l.$ti.h("x.E"))
l=B.hx(l,new A.bHj(),B.j(l).h("x.E"),u)
t=B.Q(l,B.j(l).h("x.E"))
l=B.br("\\s*\\(.*?\\)\\s*",!0,!1,!1)
s=C.c.b7(B.c1(x.a,l,""))
r=x.b
if(r==null)r=""
if(!C.c.bG(r,"https://"))q="icons/Icon-512.png"
else q=C.c.p(r,"res.cloudinary.com")&&C.c.p(r,m)?C.c.hC(r,m,"/upload/w_256,f_png/"):r
l=B.cT(v)
if(l==null)l=D.aok
l=J.d7(l,new A.bHk(),u).fg(0,new A.bHl())
l=B.XL(l,6,l.$ti.h("x.E"))
u=B.hx(l,new A.bHm(),B.j(l).h("x.E"),u)
p=B.Q(u,B.j(u).h("x.E"))
o.aDo(s,q,t,p)}if(o.a.e)o.ae_(C.Nk[o.as],C.c7)
else if(k!=null)o.ae_(k.y,k.CW)
l=o.w
return B.dm(n,D.a7n,l==null?D.a60:B.c3n(n,C.Zz,l),n,!1,n)}}
var z=a.updateTypes([])
A.bJf.prototype={
$2(d,e){this.a.a[d]=this.b.Qn(e)},
$S:104}
A.bJg.prototype={
$2(d,e){this.a.a[d]=this.b.Qn(e)},
$S:1102}
A.bHe.prototype={
$0(){var x=0,w=B.t(y.P),v,u,t,s,r,q,p,o
var $async$$0=B.o(function(d,e){if(d===1)return B.p(e,w)
for(;;)switch(x){case 0:v=["games/runner/three.min.js","games/runner/runner.js"],u=v.length,t=y.E,s=0
case 2:if(!(s<u)){x=4
break}r=v[s]
q=document
p=q.createElement("script")
p.src=r
o=new B.a00(p,"load",!1,t).gV(0)
q.head.appendChild(p).toString
x=5
return B.i(o,$async$$0)
case 5:case 3:++s
x=2
break
case 4:return B.q(null,w)}})
return B.r($async$$0,w)},
$S:289}
A.bHo.prototype={
$1(d){var x,w=this.a,v=w.c
if(v==null)return
v=B.d9(v).c
v===$&&B.b()
v=v.mK()
x=w.c
if(v){x.toString
w=B.d9(x).c
w===$&&B.b()
w.aC(null)}else{x.toString
w=w.a
if(w.e)w="/admin/settings"
else w=w.f?"/home":"/track/"+w.d
B.d9(x).eX(0,w,null)}},
$S:176}
A.bHp.prototype={
$1(d){var x=this.a
if(x.c==null)return
x.u(new A.bHn(x))
if(x.as>=3)d.av(0)},
$S:38}
A.bHn.prototype={
$0(){return this.a.as++},
$S:0}
A.bHc.prototype={
$1(d){return this.a},
$S:1103}
A.bHd.prototype={
$1(d){var x=window
x.toString
x=x.dispatchEvent(A.bVA("app-runner-mount"))
x.toString
return x},
$S:148}
A.bHf.prototype={
$1(d){return d.b},
$S:1104}
A.bHg.prototype={
$1(d){return E.UK(d.a)===E.UK(this.a)},
$S:1105}
A.bHh.prototype={
$1(d){var x=d.r
return x==null?"":x},
$S:1106}
A.bHi.prototype={
$1(d){return C.c.bG(d,"https://")},
$S:9}
A.bHj.prototype={
$1(d){var x="/upload/"
return C.c.p(d,"res.cloudinary.com")&&C.c.p(d,x)?C.c.hC(d,x,"/upload/w_256,h_256,c_pad,b_transparent,f_png/"):d},
$S:32}
A.bHk.prototype={
$1(d){return d.b},
$S:1107}
A.bHl.prototype={
$1(d){return C.c.bG(d,"https://")},
$S:9}
A.bHm.prototype={
$1(d){var x="/upload/"
return C.c.p(d,"res.cloudinary.com")&&C.c.p(d,x)?C.c.hC(d,x,"/upload/w_768,c_limit,f_jpg,q_80/"):d},
$S:32};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.bJd,B.B)
w(B.l1,[A.bJf,A.bJg])
x(A.bJe,A.bJd)
x(A.uc,B.vm)
x(A.ayk,B.tg)
w(B.l0,[A.bHe,A.bHn])
w(B.iS,[A.bHo,A.bHp,A.bHc,A.bHd,A.bHf,A.bHg,A.bHh,A.bHi,A.bHj,A.bHk,A.bHl,A.bHm])})()
B.nE(b.typeUniverse,JSON.parse('{"uc":{"M":[],"d":[]},"ayk":{"U":["uc"]}}'))
var y=(function rtii(){var x=B.a9
return{Y:x("bc<n<bS>>"),b:x("bc<n<eJ>>"),x:x("bc<bd?>"),d:x("v7"),h:x("In"),z:x("by"),L:x("mm"),I:x("IR"),s:x("Dw"),v:x("z<+(h3,c)>"),m:x("ax"),j:x("n<@>"),f:x("a2<@,@>"),A:x("H<+(h3,c),c>"),p:x("JO"),o:x("zx"),t:x("jX"),P:x("bs"),e:x("fh"),R:x("c69"),N:x("c"),E:x("a00<by>"),y:x("A")}})();(function constants(){var x=a.makeConstList
D.a65=new B.o3(null,null,null,null,null,C.n,null,null,null,null)
D.a60=new B.hQ(C.E,null,null,D.a65,null)
D.a7n=new B.F(1,0.10196078431372549,0.06274509803921569,0.18823529411764706,C.m)
D.a9w=new B.bC(6e7)
D.aok=x([],B.a9("z<eJ>"))
D.axx=new B.at(C.fo,"\u062a\u0648\u0635\u064a\u0644")
D.axC=new B.at(C.cd,"\u062a\u0633\u0644\u064a\u0645")
D.axQ=new B.at(C.eo,"\u062c\u0627\u0647\u0632")
D.axS=new B.at(C.je,"\u0627\u0646\u062a\u0638\u0627\u0631")
D.axW=new B.at(C.i3,"\u062a\u062d\u0636\u064a\u0631")})();(function staticFields(){$.c8j=0
$.c8i=null})()};
(a=>{a["WJcKXYe1279Bb9YOpX799j3pb5E="]=a.current})($__dart_deferred_initializers__);