<?php
declare(strict_types=1);

require_once __DIR__ . '/app/Controllers/RegisterUserController.php';

$controlador = new RegisterUserController();
$datosVista = $controlador->procesarSolicitud();

extract($datosVista, EXTR_SKIP);

require __DIR__ . '/app/Views/RegisterUserView.php';
