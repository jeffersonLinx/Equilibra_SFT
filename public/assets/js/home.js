document.addEventListener('DOMContentLoaded', () => {
    const menuBoton = document.querySelector('.menu-boton');
    const navegacion = document.querySelector('.navegacion');
    const carrusel = document.querySelector('.carrusel-productos');
    const tarjetas = carrusel ? [...carrusel.querySelectorAll('.tarjeta-producto')] : [];
    let posicion = 0;

    menuBoton?.addEventListener('click', () => {
        const abierto = navegacion.classList.toggle('abierta');
        menuBoton.setAttribute('aria-expanded', String(abierto));
    });

    const moverCarrusel = (direccion) => {
        if (!carrusel || tarjetas.length < 2) return;

        const visibles = window.innerWidth <= 760 ? 1 : 3;
        const maximo = Math.max(0, tarjetas.length - visibles);
        posicion = Math.min(maximo, Math.max(0, posicion + direccion));

        const anchoTarjeta = tarjetas[0].getBoundingClientRect().width;
        const separacion = 22;
        carrusel.style.transform = `translateX(-${posicion * (anchoTarjeta + separacion)}px)`;
    };

    document.querySelector('.anterior')?.addEventListener('click', () => moverCarrusel(-1));
    document.querySelector('.siguiente')?.addEventListener('click', () => moverCarrusel(1));

    window.addEventListener('resize', () => moverCarrusel(0));
});
