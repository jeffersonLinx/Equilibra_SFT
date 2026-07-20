<?php
declare(strict_types=1);

require_once __DIR__ . '/../Models/AutenticacionModel.php';

class AdminAuthController
{
    private AutenticacionModel $autenticacionModel;

    public function __construct()
    {
        $this->autenticacionModel = new AutenticacionModel();
    }

    public function mostrarLogin(): array
    {
        $this->iniciarSesion();

        if (isset($_SESSION['admin_usuario'])) {
            header('Location: dashboard.php');
            exit;
        }

        return ['mensaje' => '', 'nombreUsuario' => ''];
    }

    public function procesarLogin(): array
    {
        $this->iniciarSesion();

        if (isset($_SESSION['admin_usuario'])) {
            header('Location: dashboard.php');
            exit;
        }

        $respuesta = ['mensaje' => '', 'nombreUsuario' => ''];

        if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
            return $respuesta;
        }

        $nombreUsuario = trim($_POST['nombre_usuario'] ?? '');
        $password = $_POST['password'] ?? '';
        $respuesta['nombreUsuario'] = $nombreUsuario;

        if ($nombreUsuario === '' || $password === '') {
            $respuesta['mensaje'] = 'Ingresa tu usuario y contraseña.';
            return $respuesta;
        }

        try {
            $usuario = $this->autenticacionModel->buscarPorNombreUsuario($nombreUsuario);

            if ($usuario === null || !password_verify($password, $usuario['password_hash'])) {
                $respuesta['mensaje'] = 'Usuario o contraseña incorrectos.';
                return $respuesta;
            }

            $roles = array_filter(explode(',', $usuario['roles']));

            if (in_array('CLIENTE', $roles, true)) {
                $respuesta['mensaje'] = 'Esta cuenta no tiene acceso al panel interno.';
                return $respuesta;
            }

            session_regenerate_id(true);
            $_SESSION['admin_usuario'] = [
                'id_usuario' => (int) $usuario['id_usuario'],
                'nombre_usuario' => $usuario['nombre_usuario'],
                'roles' => $roles,
            ];

            $this->autenticacionModel->actualizarUltimoAcceso((int) $usuario['id_usuario']);

            header('Location: dashboard.php');
            exit;
        } catch (PDOException $e) {
            $respuesta['mensaje'] = 'No se pudo conectar con la base de datos.';
            return $respuesta;
        }
    }

    public function cerrarSesion(): void
    {
        $this->iniciarSesion();
        $_SESSION = [];

        if (ini_get('session.use_cookies')) {
            $parametros = session_get_cookie_params();
            setcookie(session_name(), '', time() - 42000, $parametros['path'], $parametros['domain'], $parametros['secure'], $parametros['httponly']);
        }

        session_destroy();
        header('Location: index.php');
        exit;
    }

    private function iniciarSesion(): void
    {
        if (session_status() !== PHP_SESSION_ACTIVE) {
            session_start();
        }
    }
}
