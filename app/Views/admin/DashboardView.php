<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard | Equilibra</title>
    <link rel="stylesheet" href="../public/assets/css/admin.css">
</head>
<body class="cuerpo-panel">
    <?php require __DIR__ . '/Sidebar.php'; ?>
    <main class="contenido-panel">
        <header class="cabecera-panel">
            <div>
                <p class="subtitulo-login">PANEL PRINCIPAL</p>
                <h1>Hola, <?= htmlspecialchars($usuario['nombre_usuario'], ENT_QUOTES, 'UTF-8') ?>.</h1>
                <p>El sistema está listo para crecer contigo.</p>
            </div>
            <span class="estado-sistema"><i></i> Sistema activo</span>
        </header>

        <section class="tarjetas-resumen">
            <article><span>◈</span><strong><?= count($modulos) - 1 ?></strong><small>Módulos disponibles</small></article>
            <article><span>◷</span><strong>0</strong><small>Pedidos por gestionar</small></article>
            <article><span>▤</span><strong>0</strong><small>Productos registrados</small></article>
        </section>

        <section class="panel-estrategia">
            <div class="mision">
                <p class="subtitulo-login">NUESTRA MISIÓN</p>
                <h2>Facilitar comidas deliciosas y equilibradas en cada momento del día.</h2>
                <p>Con organización, cercanía y una operación que permita servir mejor a cada cliente.</p>
            </div>
            <div class="vision">
                <p class="subtitulo-login">NUESTRA VISIÓN</p>
                <h2>Ser el aliado de confianza para alimentación práctica y de calidad en Santa Cruz.</h2>
                <p>Este sistema será el motor para administrar cada detalle del crecimiento de Equilibra.</p>
            </div>
        </section>

        <section class="proximos-pasos">
            <div>
                <p class="subtitulo-login">CONSTRUCCIÓN DEL SISTEMA</p>
                <h2>Próximo módulo recomendado</h2>
                <p>Productos e inventario: será la base para poder registrar ventas y pedidos reales.</p>
            </div>
            <a href="modulo.php?modulo=productos">Ver módulo de productos →</a>
        </section>
    </main>
</body>
</html>
