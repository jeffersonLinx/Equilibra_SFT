<?php
declare(strict_types=1);

require_once __DIR__ . '/../app/Controllers/AdminPanelController.php';

$controlador = new AdminPanelController();
$codigoModulo = $_GET['modulo'] ?? '';
$datosVista = $controlador->datosModulo($codigoModulo);
extract($datosVista, EXTR_SKIP);

require __DIR__ . '/../app/Views/admin/ModuleView.php';
