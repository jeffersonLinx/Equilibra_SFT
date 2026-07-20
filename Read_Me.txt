__
Usuario de prueba
- SuperAdmin
- Administrador
- Admin123##
- Admin123##
__

software para la empresa Equilibra 
empresa de comida, envio a casa 
personal a cargo , transporte , entrega diaria

__ Aque se dedica 
SNACK EQUILIBRE, una empresa unipersonal dedicada a la venta de alimentos, desayunos, productos horneados,
 masitas, postres y bebidas. Está registrada en Santa Cruz y su actividad principal es el expendio de comidas y bebidas.
__ Crear un software web para Equilibra, 
Detalles de la empresa

SNACK EQUILIBRE, una empresa unipersonal dedicada a la venta de alimentos, desayunos, productos horneados, masitas, postres y bebidas.
 Está registrada en Santa Cruz y su actividad principal es el expendio de comidas y bebidas.    
-- Equilibra que ofrece catering, viandas, almuerzos empresariales o comida saludable,
--
El docente nos dio esa premisa hacerle a esta empresa un sistema para gestionar sus envios que tenga , 
Facturacion, personal, stock , la posibilidad de crear sucursales, ventas , detalle de ventas, productos 
 atencion al cliente, sobre sonosotros ect, 
 
 Lista
    Paso1.- diseñar la db y cuantas tablas tendra
    Paso2.- Crear el sistema paso a paso no de gole, modulo por modulo  
    El sistema debe verse profecional, con modelo de capas MVC y en la base de datos una tabla bitacora que registre todas las accioens realidas por el operador
    . seguridad. 
    --

    Público
├─ Ve productos, servicios, promociones y contacto
├─ Puede navegar sin iniciar sesión
└─ Para pedir: se registra con celular y contraseña

Logística / Administración
├─ Gestiona productos, precios, ofertas y sucursales
├─ Ve pedidos nuevos, reservados, en preparación y enviados
├─ Controla stock, compras, facturación y clientes
├─ Asigna repartidores y vehículos
└─ Accede según rol y permisos
--
______________________________________________________

ESTADO DEL DESARROLLO
Leyenda: [DESARROLLADO] = existe y funciona en una primera version.
         [PENDIENTE] = definido, pero aun no se desarrollo su funcionalidad.

1. BASE DEL SISTEMA
[DESARROLLADO] Base de datos equilibra_db y archivo Equilibra.sql.
[DESARROLLADO] Tablas de roles, usuarios, clientes, productos, ventas, inventario,
               compras, entregas, facturas, promociones, bitacora y sucursales.
[DESARROLLADO] Triggers para reservar stock, liberar reservas, descontar al entregar
               y aumentar stock al recibir una compra.
[DESARROLLADO] Estructura MVC inicial: Config, Models, Controllers y Views.
[PENDIENTE] Registro automatico de acciones del operador en bitacora desde cada modulo.

2. MODULO ADM_EQUILIBRA (PANEL INTERNO)
[DESARROLLADO] Login interno con usuario, password_hash, password_verify y sesiones.
[DESARROLLADO] Validacion de acceso segun el rol asignado.
[DESARROLLADO] Dashboard administrativo con mision, vision y resumen inicial.
[DESARROLLADO] Menu lateral que oculta modulos sin permiso para el rol actual.
[DESARROLLADO] Pagina temporal "Modulo en desarrollo" para los enlaces pendientes.

[PENDIENTE] Usuarios: lista, crear, editar, desactivar y asignar roles.
[PENDIENTE] Productos: categorias, crear, editar, desactivar, precio e imagen.
[PENDIENTE] Inventario: stock por sucursal, ajustes, mermas y movimientos.
[PENDIENTE] Compras y proveedores.
[PENDIENTE] Ventas y detalle de ventas.
[PENDIENTE] Reservas y preparacion de pedidos.
[PENDIENTE] Envios: asignacion de repartidor, vehiculo y seguimiento.
[PENDIENTE] Clientes y direcciones.
[PENDIENTE] Contactos y atencion al cliente.
[PENDIENTE] Reportes de ventas, stock, entregas y clientes.
[PENDIENTE] Configuracion de sucursales, datos de empresa y parametros.

3. MODULO USUARIOS Y PERSONAL
[DESARROLLADO] Registro temporal de usuario interno y asignacion de un rol.
[DESARROLLADO] Contraseñas protegidas automaticamente con password_hash.
[DESARROLLADO] Roles iniciales: ADMINISTRADOR, VENTAS, ALMACEN, REPARTIDOR y CLIENTE.
[PENDIENTE] CRUD visual de usuarios desde el panel administrativo.
[PENDIENTE] Registro y gestion del perfil de empleados.
[PENDIENTE] Recuperacion o cambio de contrasena.
[PENDIENTE] Bitacora visible de accesos y acciones por usuario.

4. MODULO CLIENTE Y SITIO PUBLICO
[DESARROLLADO] Pagina publica principal: index.php.
[DESARROLLADO] Secciones Inicio, Productos, Nosotros y Contacto.
[DESARROLLADO] Carrusel de productos con tres tarjetas de ejemplo si no existen productos.
[DESARROLLADO] Lectura automatica de productos activos con stock disponible desde la base.
[DESARROLLADO] Imagen real del producto mediante ruta_imagen o color temporal sin imagen.

[PENDIENTE] Registro de clientes con numero de celular y contrasena.
[PENDIENTE] Login y perfil del cliente.
[PENDIENTE] Catalogo completo con categorias, busqueda y detalle del producto.
[PENDIENTE] Carrito de compras.
[PENDIENTE] Crear pedido, elegir direccion y programar fecha de entrega.
[PENDIENTE] Reservas de catering, viandas y almuerzos empresariales.
[PENDIENTE] Pago por QR, efectivo, transferencia o tarjeta.
[PENDIENTE] Historial y seguimiento de pedidos del cliente.
[PENDIENTE] Formulario de contacto conectado a la base de datos.
[PENDIENTE] Enlaces reales a WhatsApp y redes sociales.

5. ROLES Y ACCESO A MODULOS

ADMINISTRADOR
- Acceso total a todos los modulos del panel ADM_equilibra.
- Usuarios, Productos, Inventario, Compras, Ventas, Reservas, Envios,
  Clientes, Contactos, Reportes y Configuracion.

VENTAS
- Dashboard.
- Productos: consulta de productos para registrar ventas.
- Ventas y detalle de ventas.
- Reservas.
- Envios: consulta y seguimiento de pedidos.
- Clientes, Contactos y Reportes comerciales.

ALMACEN
- Dashboard.
- Productos y categorias.
- Inventario y movimientos de stock.
- Compras y proveedores.
- Reservas: consulta para preparar pedidos.
- Reportes de productos, compras y stock.

REPARTIDOR
- Dashboard.
- Envios: consulta de entregas asignadas y actualizacion de estado.

CLIENTE
- No tiene acceso al panel ADM_equilibra.
- Acceso al sitio publico.
- Cuando se desarrolle su modulo: registro, login, productos, carrito,
  pedidos, pagos, direcciones e historial de pedidos.

MATRIZ RESUMIDA DE PERMISOS
Modulo          | Administrador | Ventas | Almacen | Repartidor | Cliente
Dashboard       | Si            | Si     | Si      | Si         | No
Usuarios        | Si            | No     | No      | No         | No
Productos       | Si            | Si     | Si      | No         | Solo catalogo publico
Inventario      | Si            | No     | Si      | No         | No
Compras         | Si            | No     | Si      | No         | No
Ventas          | Si            | Si     | No      | No         | Pedido propio pendiente
Reservas        | Si            | Si     | Si      | No         | Crear reserva pendiente
Envios          | Si            | Si     | No      | Si         | Seguimiento pendiente
Clientes        | Si            | Si     | No      | No         | Solo su propio perfil
Contactos       | Si            | Si     | No      | No         | Crear contacto pendiente
Reportes        | Si            | Si     | Si      | No         | No
Configuracion   | Si            | No     | No      | No         | No

