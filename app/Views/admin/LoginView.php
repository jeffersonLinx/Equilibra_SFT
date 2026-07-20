<?php
function escaparAdmin(string $valor): string { return htmlspecialchars($valor, ENT_QUOTES, 'UTF-8'); }
?>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Panel interno | Equilibra</title>
    <link rel="stylesheet" href="../public/assets/css/admin.css">
</head>
<body class="cuerpo-login">
    <section class="presentacion-login">
        <a href="../index.php" class="logo-admin"><span>E</span> Equilibra</a>
        <p class="subtitulo-login">GESTIÓN INTELIGENTE</p>
        <h1>Todo Equilibra, bajo control.</h1>
        <p>Administra pedidos, productos, inventario y entregas desde un solo lugar.</p>
        <div class="figuras-login"><i></i><i></i><i></i></div>
    </section>
    <main class="tarjeta-login">
        <p class="subtitulo-login">ACCESO INTERNO</p>
        <h2>Bienvenido de nuevo</h2>
        <p>Ingresa con la cuenta asignada por Equilibra.</p>

        <?php if ($mensaje !== ''): ?>
            <div class="alerta-login"><?= escaparAdmin($mensaje) ?></div>
        <?php endif; ?>

        <form method="post" autocomplete="off">
            <label for="nombre_usuario">Usuario</label>
            <input id="nombre_usuario" name="nombre_usuario" required autofocus value="<?= escaparAdmin($nombreUsuario) ?>">

            <label for="password">Contraseña</label>
            <input id="password" name="password" type="password" required>

            <button type="submit">Ingresar al panel <span>→</span></button>
        </form>
        <a class="volver-web" href="../index.php">← Volver al sitio público</a>
    </main>
</body>
</html>
