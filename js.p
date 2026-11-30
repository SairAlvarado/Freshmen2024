// Año automático en el pie de página
document.getElementById('anio').textContent = new Date().getFullYear();

// Menú móvil
const btn = document.getElementById('menu-btn');
const menu = document.getElementById('menu');
btn.addEventListener('click', () => {
  const abierto = menu.classList.toggle('abierto');
  btn.setAttribute('aria-expanded', abierto);
});
menu.querySelectorAll('a').forEach(a => a.addEventListener('click', () => {
  menu.classList.remove('abierto');
  btn.setAttribute('aria-expanded', 'false');
}));

// Resalta en el menú la sección visible
const enlaces = [...menu.querySelectorAll('a')];
const secciones = enlaces.map(a => document.querySelector(a.getAttribute('href')));
const obsMenu = new IntersectionObserver(entradas => {
  entradas.forEach(e => {
    if (e.isIntersecting) {
      enlaces.forEach(a => a.classList.toggle('activo', a.getAttribute('href') === '#' + e.target.id));
    }
  });
}, { rootMargin: '-45% 0px -50% 0px' });
secciones.forEach(s => s && obsMenu.observe(s));

// Aparición suave al hacer scroll
const obsReveal = new IntersectionObserver(entradas => {
  entradas.forEach(e => { if (e.isIntersecting) { e.target.classList.add('visible'); obsReveal.unobserve(e.target); } });
}, { threshold: 0.12 });
document.querySelectorAll('.card, .puesto, .dato, .texto, .grupos > div').forEach(el => {
  el.classList.add('reveal');
  obsReveal.observe(el);
});
