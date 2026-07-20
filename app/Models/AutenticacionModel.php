<?php
declare(strict_types=1);

require_once __DIR__ . '/../Config/Conexion.php';

class AutenticacionModel
{
    public function buscarPorNombreUsuario(string $nombreUsuario): ?array
    {
        $conexion = Conexion::obtenerConexion();
        $consulta = $conexion->prepare(
            "SELECT
                u.id_usuario,
                u.nombre_usuario,
                u.password_hash,
                GROUP_CONCAT(r.nombre ORDER BY r.nombre SEPARATOR ',') AS roles
             FROM usuarios u
             INNER JOIN usuario_roles ur ON ur.id_usuario = u.id_usuario
             INNER JOIN roles r ON r.id_rol = ur.id_rol AND r.estado = 1
             WHERE u.nombre_usuario = :nombre_usuario
               AND u.estado = 1
             GROUP BY u.id_usuario, u.nombre_usuario, u.password_hash"
        );
        $consulta->execute(['nombre_usuario' => $nombreUsuario]);
        $usuario = $consulta->fetch();

        return $usuario ?: null;
    }

    public function actualizarUltimoAcceso(int $idUsuario): void
    {
        $conexion = Conexion::obtenerConexion();
        $consulta = $conexion->prepare(
            'UPDATE usuarios SET ultimo_acceso = NOW() WHERE id_usuario = :id_usuario'
        );
        $consulta->execute(['id_usuario' => $idUsuario]);
    }
}
