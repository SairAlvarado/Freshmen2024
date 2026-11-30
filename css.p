:root{--vino:#7a1f33;--vino-osc:#5a1424;--gris:#f1f1f3;--gris2:#e4e4e8;--blanco:#fff;--texto:#2b2b30;--suave:#6b6b75}
*{box-sizing:border-box;margin:0;padding:0}
html{scroll-behavior:smooth;scroll-padding-top:72px}
body{font-family:'Inter',sans-serif;color:var(--texto);background:var(--blanco);line-height:1.7}
h1,h2,h3,.logo{font-family:'Playfair Display',serif}
a{color:var(--vino);text-decoration:none}
.contenedor{width:min(1080px,92%);margin:0 auto}
section{padding:5.5rem 0}
section.alt{background:var(--gris)}
header{position:sticky;top:0;z-index:10;background:rgba(241,241,243,.92);backdrop-filter:blur(8px);border-bottom:1px solid var(--gris2)}
nav{display:flex;justify-content:space-between;align-items:center;height:68px;position:relative}
.logo{font-size:1.5rem;font-weight:700;color:var(--vino-osc)}
.logo span{color:var(--vino)}
#menu{display:flex;gap:1.6rem;list-style:none}
#menu a{color:var(--texto);font-size:.88rem;font-weight:500;padding-bottom:4px;border-bottom:2px solid transparent;transition:.2s}
#menu a:hover,#menu a.activo{color:var(--vino);border-color:var(--vino)}
#menu-btn{display:none;background:none;border:0;font-size:1.6rem;color:var(--vino);cursor:pointer}
.etiqueta{text-transform:uppercase;letter-spacing:.18em;font-size:.75rem;font-weight:600;color:var(--vino);margin-bottom:.6rem}
h1{font-size:clamp(2.2rem,5vw,3.4rem);line-height:1.15;color:var(--vino-osc)}
h2{font-size:clamp(1.7rem,3.5vw,2.3rem);color:var(--vino-osc);margin-bottom:2rem;position:relative;padding-bottom:.9rem}
h2::after{content:"";position:absolute;left:0;bottom:0;width:56px;height:3px;background:var(--vino)}
h3{font-size:1.15rem;color:var(--texto);margin-bottom:.3rem}
#inicio{background:linear-gradient(135deg,var(--gris) 60%,var(--gris2));padding:6rem 0}
.home{display:flex;align-items:center;gap:3.5rem}
.foto{width:240px;height:240px;border-radius:50%;object-fit:cover;border:6px solid var(--blanco);box-shadow:0 0 0 4px var(--vino),0 18px 40px rgba(90,20,36,.25);flex-shrink:0}
.rol{color:var(--suave);font-size:1.1rem;margin:.8rem 0 1.8rem}
.botones{display:flex;gap:.8rem;flex-wrap:wrap}
.btn{display:inline-block;padding:.75rem 1.6rem;border-radius:999px;background:var(--vino);color:#fff;font-weight:600;font-size:.9rem;border:2px solid var(--vino);transition:.2s}
.btn:hover{background:var(--vino-osc);border-color:var(--vino-osc);transform:translateY(-2px)}
.btn.borde{background:transparent;color:var(--vino)}
.btn.borde:hover{background:var(--vino);color:#fff}
.texto{max-width:70ch}
.texto p{margin-bottom:1rem}
.linea{border-left:3px solid var(--vino);padding-left:2rem;display:grid;gap:2rem}
.puesto{position:relative}
.puesto::before{content:"";position:absolute;left:-2.6rem;top:.45rem;width:14px;height:14px;border-radius:50%;background:var(--vino);border:3px solid var(--blanco);box-shadow:0 0 0 1px var(--vino)}
.fecha,.tipo{font-size:.78rem;font-weight:600;letter-spacing:.1em;text-transform:uppercase;color:var(--vino)}
.puesto p,.card p{color:var(--suave)}
ul{padding-left:1.2rem}
li{margin:.35rem 0;color:var(--suave)}
.grupos{display:grid;grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:2rem}
.grupos h3{margin-bottom:.9rem}
.chips{list-style:none;padding:0;display:flex;flex-wrap:wrap;gap:.5rem}
.chips li{margin:0;background:var(--blanco);color:var(--vino-osc);border:1px solid var(--vino);padding:.35rem .9rem;border-radius:999px;font-size:.85rem;font-weight:500}
.rejilla{display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:1.5rem}
.card{background:var(--blanco);border:1px solid var(--gris2);border-top:4px solid var(--vino);border-radius:12px;padding:1.6rem;box-shadow:0 6px 20px rgba(0,0,0,.05);transition:.25s}
.card:hover{transform:translateY(-4px);box-shadow:0 14px 30px rgba(90,20,36,.14)}
.card.ancha{max-width:760px}
.entidad{font-weight:600;color:var(--texto)!important;margin-bottom:.6rem}
.contacto{display:grid;gap:.8rem;max-width:560px}
.dato{display:flex;justify-content:space-between;gap:1rem;flex-wrap:wrap;background:var(--blanco);padding:1rem 1.4rem;border-radius:10px;border-left:4px solid var(--vino)}
.dato span:first-child{font-weight:600;color:var(--vino-osc)}
footer{background:var(--vino-osc);color:#f1f1f3;text-align:center;padding:2.2rem 1rem;font-size:.88rem}
.lema{font-family:'Playfair Display',serif;font-style:italic;opacity:.8;margin-top:.3rem}
.reveal{opacity:0;transform:translateY(24px);transition:opacity .7s,transform .7s}
.reveal.visible{opacity:1;transform:none}
@media(max-width:860px){
  #menu-btn{display:block}
  #menu{display:none;position:absolute;top:68px;left:-4%;right:-4%;flex-direction:column;gap:0;background:var(--gris);border-bottom:1px solid var(--gris2)}
  #menu.abierto{display:flex}
  #menu a{display:block;padding:.9rem 1.5rem;border:0}
  .home{flex-direction:column;text-align:center;gap:2rem}
  .botones{justify-content:center}
  .foto{width:200px;height:200px}
  section{padding:4rem 0}
}
@media(prefers-reduced-motion:reduce){*{transition:none!important;scroll-behavior:auto!important}.reveal{opacity:1;transform:none}}
