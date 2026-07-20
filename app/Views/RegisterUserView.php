<?php
declare(strict_types=1);

function escapar(string $valor): string
{
    return htmlspecialchars($valor, ENT_QUOTES, 'UTF-8');
}
?>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Registro temporal | Equilibra</title>
    <style>
        body { margin: 0; font-family: Arial, sans-serif; background: #f3f6f4; color: #173b2a; }
        main { width: min(430px, calc(100% - 32px)); margin: 48px auto; background: #fff; padding: 28px; border-radius: 12px; box-shadow: 0 8px 25px #0002; }
        h1 { margin-top: 0; font-size: 24px; }
        p { line-height: 1.45; color: #52645a; }
        label { display: block; margin-top: 16px; font-weight: bold; }
        input, select { box-sizing: border-box; width: 100%; padding: 10px; margin-top: 6px; border: 1px solid #b9c8bd; border-radius: 6px; }
        button { width: 100%; margin-top: 24px; padding: 11px; border: 0; border-radius: 6px; background: #237a4b; color: #fff; cursor: pointer; font-weight: bold; }
        .mensaje { padding: 12px; border-radius: 6px; margin: 16px 0; }
        .exito { background: #dcf5e4; color: #176534; }
        .error { background: #fde1e1; color: #9a2020; }
    </style>
</head>
<body>
<main>
    <h1>Crear usuario temporal</h1>
    <p>Utilízalo solo durante el desarrollo. Luego debe eliminarse o restringirse.</p>

    <?php if ($mensaje !== ''): ?>
        <div class="mensaje <?= escapar($tipoMensaje) ?>"><?= escapar($mensaje) ?></div>
    <?php endif; ?>

    <form method="post" autocomplete="off">
        <label for="nombre_usuario">Usuario</label>
        <input id="nombre_usuario" name="nombre_usuario" maxlength="60" required
               value="<?= escapar($nombreUsuario) ?>">

        <label for="id_rol">Rol</label>
        <select id="id_rol" name="id_rol" required>
            <option value="">Selecciona un rol</option>
            <?php foreach ($roles as $rol): ?>
                <option value="<?= (int) $rol['id_rol'] ?>"
                    <?= $idRolSeleccionado === (string) $rol['id_rol'] ? 'selected' : '' ?>>
                    <?= escapar($rol['nombre']) ?>
                </option>
            <?php endforeach; ?>
        </select>

        <label for="password">Contraseña</label>
        <input id="password" name="password" type="password" minlength="8" required>

        <label for="confirmar_password">Confirmar contraseña</label>
        <input id="confirmar_password" name="confirmar_password" type="password" minlength="8" required>

        <button type="submit">Crear usuario</button>
    </form>
</main>
</body>
</html>
