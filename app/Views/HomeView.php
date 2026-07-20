<?php
declare(strict_types=1);

function h(string $valor): string
{
    return htmlspecialchars($valor, ENT_QUOTES, 'UTF-8');
}
?>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="Equilibra: comida saludable, desayunos, postres y entregas a domicilio.">
    <title>Equilibra | Comida hecha para ti</title>
    <link rel="stylesheet" href="public/assets/css/home.css">
</head>
<body>
    <header class="encabezado">
        <a class="marca" href="#inicio" aria-label="Equilibra, inicio">
            <span class="marca-icono">E</span>
            <span>Equilibra</span>
        </a>

        <button class="menu-boton" type="button" aria-label="Abrir menú" aria-expanded="false">☰</button>

        <nav class="navegacion" aria-label="Navegación principal">
            <a href="#inicio">Inicio</a>
            <a href="#productos">Productos</a>
            <a href="#nosotros">Nosotros</a>
            <a href="#contacto">Contacto</a>
        </nav>

        <a class="boton boton-pequeno" href="#productos">Haz tu pedido</a>
    </header>

    <main>
        <section class="hero" id="inicio">
            <div class="hero-contenido">
                <p class="etiqueta">COMIDA QUE TE HACE BIEN</p>
                <h1>Sabor casero, energía para tu día.</h1>
                <p class="hero-texto">Preparamos desayunos, viandas, postres y bebidas para que disfrutes más y te preocupes menos.</p>
                <div class="hero-acciones">
                    <a class="boton" href="#productos">Ver productos</a>
                    <a class="enlace-flecha" href="#contacto">Contáctanos <span>→</span></a>
                </div>
            </div>
            <div class="hero-ilustracion" aria-hidden="true">
                <span class="hoja hoja-uno"></span>
                <span class="hoja hoja-dos"></span>
                <div class="plato">
                    <span></span><span></span><span></span>
                </div>
            </div>
        </section>

        <section class="seccion productos" id="productos">
            <div class="titulo-seccion">
                <div>
                    <p class="etiqueta">NUESTRO MENÚ</p>
                    <h2>Productos para disfrutar</h2>
                </div>
                <div class="controles-carrusel">
                    <button type="button" class="control-carrusel anterior" aria-label="Productos anteriores">←</button>
                    <button type="button" class="control-carrusel siguiente" aria-label="Productos siguientes">→</button>
                </div>
            </div>

            <div class="ventana-carrusel">
                <div class="carrusel-productos">
                    <?php foreach ($productos as $indice => $producto): ?>
                        <article class="tarjeta-producto">
                            <?php if (!empty($producto['ruta_imagen'])): ?>
                                <img class="imagen-producto" src="<?= h($producto['ruta_imagen']) ?>" alt="<?= h($producto['nombre']) ?>">
                            <?php else: ?>
                                <div class="imagen-producto imagen-sin-foto color-<?= ($indice % 4) + 1 ?>" aria-label="Imagen pendiente de <?= h($producto['nombre']) ?>">
                                    <span>Equilibra</span>
                                </div>
                            <?php endif; ?>
                            <div class="tarjeta-contenido">
                                <h3><?= h($producto['nombre']) ?></h3>
                                <p><?= h($producto['descripcion'] ?? 'Producto preparado por Equilibra.') ?></p>
                                <div class="tarjeta-pie">
                                    <strong>Bs <?= number_format((float) $producto['precio'], 2) ?></strong>
                                    <a href="#contacto" aria-label="Pedir <?= h($producto['nombre']) ?>">Pedir →</a>
                                </div>
                            </div>
                        </article>
                    <?php endforeach; ?>
                </div>
            </div>
        </section>

        <section class="seccion nosotros" id="nosotros">
            <div class="bloque-color"></div>
            <div class="texto-nosotros">
                <p class="etiqueta">SOBRE NOSOTROS</p>
                <h2>Alimentamos momentos que importan.</h2>
                <p>Equilibra es una empresa de Santa Cruz dedicada a preparar alimentos, desayunos, masitas, postres y bebidas con sabor, dedicación y cercanía.</p>
                <p>También acompañamos a empresas y eventos con viandas, almuerzos y servicios de catering.</p>
            </div>
        </section>

        <section class="seccion contacto" id="contacto">
            <div>
                <p class="etiqueta">HABLEMOS</p>
                <h2>¿Listo para pedir?</h2>
                <p>Escríbenos para conocer el menú del día, cotizar un evento o programar una entrega.</p>
            </div>
            <div class="datos-contacto">
                <a href="tel:+59170000000">+591 700 000 00</a>
                <a href="mailto:hola@equilibra.bo">hola@equilibra.bo</a>
                <span>Santa Cruz de la Sierra, Bolivia</span>
            </div>
        </section>
    </main>

    <footer>
        <span>© <?= date('Y') ?> Equilibra</span>
        <span>Hecho con sabor y equilibrio.</span>
    </footer>

    <script src="public/assets/js/home.js"></script>
</body>
</html>
