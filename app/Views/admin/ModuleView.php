<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= htmlspecialchars($tituloModulo, ENT_QUOTES, 'UTF-8') ?> | Equilibra</title>
    <link rel="stylesheet" href="../public/assets/css/admin.css">
</head>
<body class="cuerpo-panel">
    <?php require __DIR__ . '/Sidebar.php'; ?>
    <main class="contenido-panel modulo-contenido">
        <?php if ($tieneAcceso): ?>
            <p class="subtitulo-login">MÓDULO INTERNO</p>
            <h1><?= htmlspecialchars($tituloModulo, ENT_QUOTES, 'UTF-8') ?></h1>
            <section class="en-desarrollo">
                <span>✦</span>
                <h2>Módulo en desarrollo</h2>
                <p>La estructura, permisos y acceso ya están listos. Construiremos las funciones de este módulo paso a paso.</p>
                <a href="dashboard.php">← Volver al dashboard</a>
            </section>
        <?php else: ?>
            <p class="subtitulo-login">ACCESO RESTRINGIDO</p>
            <h1>No tienes permiso para este módulo.</h1>
            <a class="boton-volver" href="dashboard.php">Volver al dashboard</a>
        <?php endif; ?>
    </main>
</body>
</html>
