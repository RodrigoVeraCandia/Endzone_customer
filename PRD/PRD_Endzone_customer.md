# Product Requirements Document (PRD): Endzone Customer

| Información | Detalle |
| :--- | :--- |
| **Producto** | Endzone Customer (Mobile App) |
| **Estado** | MVP v1.0 |
| **Stack Técnico** | Flutter (Mobile), Go (Backend), Postgres (DB)|
| **Rol del Usuario** | Destinatario Final (B2C) |

---

## 1. Visión General del Problema
Los clientes finales (destinatarios) carecen de una herramienta para rastrear en tiempo real la llegada de sus paquetes a los puntos PUDO (PickUp / DropOff). Esta falta de visibilidad genera incertidumbre, aumenta las consultas de soporte y eleva la tasa de paquetes devueltos por exceder el tiempo límite de resguardo (10 días).

## 2. Perfiles de Usuario
* **Destinatario (App Flutter):** Usuario final que espera paquetes. Su objetivo es saber cuándo retirar su pedido y evitar devoluciones no deseadas.
* **Operador (App Flutter existente):** Encargado de recibir el paquete físico y vincularlo al cliente registrado en el sistema.
* **Administrador (Panel Angular):** Supervisa el flujo logístico y gestiona las solicitudes de devolución.

## 3. Flujo del Usuario (UX) - Máximo 7 Pasos
1.  **Registro Único:** El usuario crea su cuenta ingresando: Nombre, Apellido, Teléfono, Email y Dirección única (Calle 1, Calle 2, Ciudad, Estado, Zipcode).
2.  **Home - Pestaña "En PUDO":** Visualización inmediata de paquetes que ya están físicamente en el punto de retiro.
3.  **Detalle y Alerta:** Cada paquete muestra el tiempo restante para el retiro (basado en el límite de 10 días).
4.  **Notificación Push:** El sistema avisa automáticamente al usuario cuando: 
    - Un paquete llega al PUDO.
    - Faltan 2 días para que el paquete expire y sea devuelto.
5.  **Acción de Devolución:** El usuario puede presionar un botón de "Solicitar Devolución" si decide no recoger el paquete.
6.  **Pestaña Historial:** Registro de todos los pedidos pasados (Entregados y Devueltos).
7.  **Perfil:** Gestión de datos personales y actualización de la dirección de entrega.

## 4. Requerimientos Funcionales
* **Gestión de Cuentas:** Registro y autenticación gestionados por el backend en Go. El registro alimenta la base de datos que utiliza la app operativa para asignar paquetes.
* **Tracking en Tiempo Real:** Consumo de estados de paquetes desde Postgres (`in_pudo`, `delivered`, `return_requested`, `returned`).
* **Lógica de Negocio (Logística Inversa):** Al solicitar devolución, el sistema debe notificar al panel administrativo y a la app del operador para procesar el retorno del paquete al remitente.

## 5. Modelo de Datos (Sugerido para Backend en Go)

### Tabla: `Customers`
- `id`: UUID (PK)
- `first_name`: String
- `last_name`: String
- `phone`: String
- `email`: String (Unique)
- `address_1`: String
- `address_2`: String
- `city`: String
- `state`: String
- `zipcode`: String

### Tabla: `Packages`
- `id`: UUID (PK)
- `customer_id`: UUID (FK)
- `tracking_id`: String
- `status`: Enum (pending, in_pudo, delivered, return_requested, returned)
- `arrival_date`: Timestamp
- `expiry_date`: Timestamp (arrival_date + 10 days)

## 6. Roles y Permisos
* **Cliente:** - Lectura: Datos de sus propios paquetes y estados.
    - Escritura: Edición de perfil propio y cambio de estado de paquete a `return_requested`.
* **Operador:** Capacidad de lectura de la base de clientes para vinculación de paquetes.
* **Admin (Web):** Capacidad de visualizar métricas y gestionar incidencias de clientes.

## 7. Diseño y Branding
* **Nombre:** Endzone Customer.
* **Identidad Visual:** La aplicación debe ser un "gemelo" visual de la app operativa. Se reutilizarán los componentes, paleta de colores y estilos de UI (Widgets de Flutter) de la aplicación de operadores para garantizar consistencia de marca.

## 8. MVP vs Futuro
* **Fase 1 (MVP):** Registro, tracking, notificaciones de arribo/vencimiento, botón de devolución y perfil de usuario.
* **Fase 2 (Backlog):** Chat de soporte, gestión de múltiples direcciones, integración de pagos, y código QR para validación de retiro en punto físico.