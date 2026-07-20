<?php
declare(strict_types=1);

require_once __DIR__ . '/../app/Controllers/AdminAuthController.php';

$controlador = new AdminAuthController();
$datosVista = $controlador->procesarLogin();
extract($datosVista, EXTR_SKIP);

require __DIR__ . '/../app/Views/admin/LoginView.php';
