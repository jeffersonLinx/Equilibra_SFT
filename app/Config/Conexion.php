<?php
declare(strict_types=1);

class Conexion
{
    private const HOST = '127.0.0.1';
    private const BASE_DATOS = 'equilibra_db';
    private const USUARIO = 'root';
    private const CLAVE = '';

    private static ?PDO $conexion = null;

    public static function obtenerConexion(): PDO
    {
        if (self::$conexion === null) {
            self::$conexion = new PDO(
                'mysql:host=' . self::HOST . ';dbname=' . self::BASE_DATOS . ';charset=utf8mb4',
                self::USUARIO,
                self::CLAVE,
                [
                    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                    PDO::ATTR_EMULATE_PREPARES => false,
                ]
            );
        }

        return self::$conexion;
    }
}
