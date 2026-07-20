<?php
declare(strict_types=1);

require_once __DIR__ . '/../Config/Conexion.php';

class HomeModel
{
    public function obtenerProductosPublicos(): array
    {
        $conexion = Conexion::obtenerConexion();

        $consulta = $conexion->query(
            "SELECT
                p.id_producto,
                p.nombre,
                p.descripcion,
                p.ruta_imagen,
                MIN(ps.precio_venta) AS precio
             FROM productos p
             INNER JOIN producto_sucursal ps ON ps.id_producto = p.id_producto
             WHERE p.estado = 1
               AND ps.disponible = 1
               AND (ps.stock_actual - ps.stock_reservado) > 0
             GROUP BY p.id_producto, p.nombre, p.descripcion, p.ruta_imagen
             ORDER BY p.creado_en DESC"
        );

        return $consulta->fetchAll();
    }
}
