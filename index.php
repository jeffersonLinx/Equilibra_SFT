<?php
declare(strict_types=1);

require_once __DIR__ . '/app/Controllers/HomeController.php';

$controlador = new HomeController();
$datosVista = $controlador->mostrarInicio();

extract($datosVista, EXTR_SKIP);

require __DIR__ . '/app/Views/HomeView.php';
