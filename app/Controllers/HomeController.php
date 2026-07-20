<?php
declare(strict_types=1);

require_once __DIR__ . '/../Models/HomeModel.php';

class HomeController
{
    public function mostrarInicio(): array
    {
        try {
            $productos = (new HomeModel())->obtenerProductosPublicos();
        } catch (PDOException $e) {
            // La página pública sigue disponible aun si la base está temporalmente inaccesible.
            $productos = [];
        }

        if ($productos === []) {
            $productos = [
                [
                    'nombre' => 'Desayuno Equilibra',
                    'descripcion' => 'Una opción práctica y nutritiva para comenzar el día.',
                    'precio' => 25.00,
                    'ruta_imagen' => null,
                ],
                [
                    'nombre' => 'Jugo Natural',
                    'descripcion' => 'Bebida fresca elaborada para acompañar tus comidas.',
                    'precio' => 12.00,
                    'ruta_imagen' => null,
                ],
                [
                    'nombre' => 'Postre Casero',
                    'descripcion' => 'Un toque dulce preparado con dedicación.',
                    'precio' => 15.00,
                    'ruta_imagen' => null,
                ],
            ];
        }

        return ['productos' => $productos];
    }
}
