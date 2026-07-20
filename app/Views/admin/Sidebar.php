<aside class="sidebar">
    <a class="logo-admin" href="dashboard.php"><span>E</span> Equilibra</a>
    <p class="panel-titulo">PANEL DE CONTROL</p>

    <nav class="menu-admin">
        <?php foreach ($modulos as $codigo => $modulo): ?>
            <a class="<?= $moduloActual === $codigo ? 'activo' : '' ?>"
               href="<?= $codigo === 'dashboard' ? 'dashboard.php' : 'modulo.php?modulo=' . urlencode($codigo) ?>">
                <span><?= $modulo['icono'] ?></span><?= htmlspecialchars($modulo['titulo'], ENT_QUOTES, 'UTF-8') ?>
            </a>
        <?php endforeach; ?>
    </nav>

    <div class="sidebar-pie">
        <strong><?= htmlspecialchars($usuario['nombre_usuario'], ENT_QUOTES, 'UTF-8') ?></strong>
        <small><?= htmlspecialchars(implode(' · ', $usuario['roles']), ENT_QUOTES, 'UTF-8') ?></small>
        <a href="logout.php">Cerrar sesión</a>
    </div>
</aside>
