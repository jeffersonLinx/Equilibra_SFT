<?php
declare(strict_types=1);

class AdminPanelController
{
    private array $usuario;

    public function __construct()
    {
        if (session_status() !== PHP_SESSION_ACTIVE) {
            session_start();
        }

        if (!isset($_SESSION['admin_usuario'])) {
            header('Location: index.php');
            exit;
        }

        $this->usuario = $_SESSION['admin_usuario'];
    }

    public function datosDashboard(): array
    {
        return [
            'usuario' => $this->usuario,
            'modulos' => $this->modulosDisponibles(),
            'moduloActual' => 'dashboard',
        ];
    }

    public function datosModulo(string $codigo): array
    {
        $todosLosModulos = $this->definicionModulos();

        if (!isset($todosLosModulos[$codigo])) {
            http_response_code(404);
            return [
                'usuario' => $this->usuario,
                'modulos' => $this->modulosDisponibles(),
                'moduloActual' => '',
                'tituloModulo' => 'Módulo no encontrado',
                'tieneAcceso' => false,
            ];
        }

        $tieneAcceso = $this->puedeAcceder($todosLosModulos[$codigo]['roles']);

        if (!$tieneAcceso) {
            http_response_code(403);
        }

        return [
            'usuario' => $this->usuario,
            'modulos' => $this->modulosDisponibles(),
            'moduloActual' => $codigo,
            'tituloModulo' => $todosLosModulos[$codigo]['titulo'],
            'tieneAcceso' => $tieneAcceso,
        ];
    }

    private function modulosDisponibles(): array
    {
        return array_filter(
            $this->definicionModulos(),
            fn (array $modulo): bool => $this->puedeAcceder($modulo['roles'])
        );
    }

    private function puedeAcceder(array $rolesPermitidos): bool
    {
        if (in_array('ADMINISTRADOR', $this->usuario['roles'], true)) {
            return true;
        }

        return count(array_intersect($this->usuario['roles'], $rolesPermitidos)) > 0;
    }

    private function definicionModulos(): array
    {
        return [
            'dashboard' => ['titulo' => 'Dashboard', 'icono' => '▦', 'roles' => ['VENTAS', 'ALMACEN', 'REPARTIDOR']],
            'usuarios' => ['titulo' => 'Usuarios', 'icono' => '♙', 'roles' => []],
            'productos' => ['titulo' => 'Productos', 'icono' => '◈', 'roles' => ['ALMACEN', 'VENTAS']],
            'inventario' => ['titulo' => 'Inventario', 'icono' => '▤', 'roles' => ['ALMACEN']],
            'compras' => ['titulo' => 'Compras', 'icono' => '⌑', 'roles' => ['ALMACEN']],
            'ventas' => ['titulo' => 'Ventas', 'icono' => '◫', 'roles' => ['VENTAS']],
            'reservas' => ['titulo' => 'Reservas', 'icono' => '◷', 'roles' => ['VENTAS', 'ALMACEN']],
            'envios' => ['titulo' => 'Envíos', 'icono' => '➜', 'roles' => ['VENTAS', 'REPARTIDOR']],
            'clientes' => ['titulo' => 'Clientes', 'icono' => '♧', 'roles' => ['VENTAS']],
            'contactos' => ['titulo' => 'Contactos', 'icono' => '✉', 'roles' => ['VENTAS']],
            'reportes' => ['titulo' => 'Reportes', 'icono' => '▥', 'roles' => ['VENTAS', 'ALMACEN']],
            'configuracion' => ['titulo' => 'Configuración', 'icono' => '⚙', 'roles' => []],
        ];
    }
}
