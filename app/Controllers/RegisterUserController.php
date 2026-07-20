<?php
declare(strict_types=1);

require_once __DIR__ . '/../Models/UsuarioModel.php';

class RegisterUserController
{
    private UsuarioModel $usuarioModel;

    public function __construct()
    {
        $this->usuarioModel = new UsuarioModel();
    }

    public function procesarSolicitud(): array
    {
        $respuesta = [
            'roles' => $this->usuarioModel->obtenerRolesActivos(),
            'mensaje' => '',
            'tipoMensaje' => '',
            'nombreUsuario' => '',
            'idRolSeleccionado' => '',
        ];

        if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
            return $respuesta;
        }

        $nombreUsuario = trim($_POST['nombre_usuario'] ?? '');
        $password = $_POST['password'] ?? '';
        $confirmacion = $_POST['confirmar_password'] ?? '';
        $idRol = filter_input(INPUT_POST, 'id_rol', FILTER_VALIDATE_INT);

        $respuesta['nombreUsuario'] = $nombreUsuario;
        $respuesta['idRolSeleccionado'] = (string) ($idRol ?: '');

        try {
            if ($nombreUsuario === '' || $password === '' || $confirmacion === '' || !$idRol) {
                throw new RuntimeException('Completa todos los campos.');
            }

            if (mb_strlen($nombreUsuario) > 60) {
                throw new RuntimeException('El usuario puede tener hasta 60 caracteres.');
            }

            if (strlen($password) < 8) {
                throw new RuntimeException('La contraseña debe tener al menos 8 caracteres.');
            }

            if ($password !== $confirmacion) {
                throw new RuntimeException('Las contraseñas no coinciden.');
            }

            // PASSWORD_DEFAULT crea y almacena un salt seguro dentro del hash.
            $passwordHash = password_hash($password, PASSWORD_DEFAULT);

            if ($passwordHash === false) {
                throw new RuntimeException('No se pudo proteger la contraseña.');
            }

            $idUsuario = $this->usuarioModel->crearUsuario(
                $nombreUsuario,
                $passwordHash,
                $idRol
            );

            $respuesta['mensaje'] = 'Usuario creado correctamente. ID asignado: ' . $idUsuario;
            $respuesta['tipoMensaje'] = 'exito';
            $respuesta['nombreUsuario'] = '';
            $respuesta['idRolSeleccionado'] = '';
        } catch (PDOException $e) {
            $respuesta['mensaje'] = $e->getCode() === '23000'
                ? 'Ese nombre de usuario ya existe.'
                : 'No se pudo guardar el usuario: ' . $e->getMessage();
            $respuesta['tipoMensaje'] = 'error';
        } catch (RuntimeException $e) {
            $respuesta['mensaje'] = $e->getMessage();
            $respuesta['tipoMensaje'] = 'error';
        }

        return $respuesta;
    }
}
