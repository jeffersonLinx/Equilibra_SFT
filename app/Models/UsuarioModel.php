<?php
declare(strict_types=1);

require_once __DIR__ . '/../Config/Conexion.php';

class UsuarioModel
{
    private PDO $conexion;

    public function __construct()
    {
        $this->conexion = Conexion::obtenerConexion();
    }

    public function obtenerRolesActivos(): array
    {
        $consulta = $this->conexion->query(
            'SELECT id_rol, nombre FROM roles WHERE estado = 1 ORDER BY nombre'
        );

        return $consulta->fetchAll();
    }

    public function crearUsuario(string $nombreUsuario, string $passwordHash, int $idRol): int
    {
        $consultaRol = $this->conexion->prepare(
            'SELECT COUNT(*) FROM roles WHERE id_rol = :id_rol AND estado = 1'
        );
        $consultaRol->execute(['id_rol' => $idRol]);

        if ((int) $consultaRol->fetchColumn() !== 1) {
            throw new RuntimeException('El rol seleccionado no es válido.');
        }

        $this->conexion->beginTransaction();

        try {
            $crearUsuario = $this->conexion->prepare(
                'INSERT INTO usuarios (nombre_usuario, password_hash)
                 VALUES (:nombre_usuario, :password_hash)'
            );
            $crearUsuario->execute([
                'nombre_usuario' => $nombreUsuario,
                'password_hash' => $passwordHash,
            ]);

            $idUsuario = (int) $this->conexion->lastInsertId();

            $asignarRol = $this->conexion->prepare(
                'INSERT INTO usuario_roles (id_usuario, id_rol)
                 VALUES (:id_usuario, :id_rol)'
            );
            $asignarRol->execute([
                'id_usuario' => $idUsuario,
                'id_rol' => $idRol,
            ]);

            $this->conexion->commit();
            return $idUsuario;
        } catch (Throwable $e) {
            if ($this->conexion->inTransaction()) {
                $this->conexion->rollBack();
            }

            throw $e;
        }
    }
}
