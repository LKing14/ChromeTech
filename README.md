# 🎮 ChromeTech

Tienda en línea de componentes de PC desarrollada como proyecto semestral de la materia **Programación de Software II**. Permite a los clientes explorar un catálogo de hardware, armar un carrito y confirmar pedidos y ofrece a los administradores un panel para gestionar productos y clientes.

## Tabla de contenido

- [Funcionalidades](#funcionalidades)
- [Tecnologías](#tecnologías)
- [Estructura del proyecto](#estructura-del-proyecto)
- [Base de datos](#base-de-datos)
- [Requisitos](#requisitos)
- [Instalación y ejecución](#instalación-y-ejecución)
- [Usuarios de prueba](#usuarios-de-prueba)
- [Flujo de uso](#flujo-de-uso)
- [Limitaciones conocidas](#limitaciones-conocidas)
- [Equipo](#equipo)

## Funcionalidades

### Público general
- **Página de inicio** con la sección *Noticias de Hardware* (tarjetas con imagen y video incrustado de YouTube, con enlace a la fuente).
- **Catálogo de productos** con tarjetas que muestran imagen, nombre, descripción, precio y stock.
- **Filtro por categoría**: Tarjetas Gráficas, Procesadores, Memoria RAM, Almacenamiento, Cases, Fuentes, Enfriamiento y Tarjetas Madre.
- **Buscador** por nombre de producto, combinable con el filtro de categoría, con contador de resultados y mensaje cuando no hay coincidencias.
- **Registro de clientes** con validaciones en el servidor:
  - Nombre y correo no vacíos (el correo debe contener `@`).
  - Teléfono con formato de Panamá (8 dígitos, inicia en 2, 3, 5, 6 o 7; ej. `6000-0000`).
  - Contraseña de mínimo 8 caracteres, con al menos 1 mayúscula y 2 números.
  - No permite registrar un correo que ya existe.
- **Inicio y cierre de sesión** con manejo de sesión (`HttpSession`). Según el rol, el usuario es redirigido al panel de administración (`admin`) o a la página de inicio (`cliente`).

### Cliente (con sesión iniciada)
- **Detalle de producto**: imagen, categoría, SKU, descripción, precio, unidades disponibles y especificaciones técnicas.
- **Carrito de compras**:
  - Agregar un producto con la cantidad deseada (valida que la cantidad sea numérica, mayor que 0 y no supere el stock disponible).
  - Modificar la cantidad de un ítem (con la misma validación de stock).
  - Eliminar un ítem o vaciar todo el carrito.
  - Muestra subtotal por ítem y total general; el menú muestra la cantidad de ítems en el carrito.
- **Confirmación de compra**: crea el pedido con la fecha actual y el total, registra cada producto en el detalle del pedido con su precio unitario, **descuenta la cantidad comprada del stock** y vacía el carrito.
- **Historial de compras**: lista de pedidos del cliente (del más reciente al más antiguo) y **detalle de cada pedido**. El detalle solo se muestra si el pedido pertenece al cliente en sesión.

### Administrador
El acceso a todas las páginas de administración exige sesión iniciada con rol `admin`; de lo contrario se redirige al login.
- **Panel de administración** con accesos a clientes y productos.
- **Gestión de productos**: listar, agregar, editar y eliminar (al eliminar un producto se borran también sus registros en el carrito y en el detalle de pedidos).
- **Gestión de clientes**: listar clientes (nombre, correo, teléfono y rol) y **cambiar el rol** entre `cliente` y `admin`.

## Tecnologías

| Capa | Tecnología |
|------|------------|
| Vista y lógica | JSP (JavaServer Pages) con Java (scriptlets) |
| Acceso a datos | JDBC con el driver de MySQL (`com.mysql.cj.jdbc.Driver`) |
| Base de datos | MySQL |
| Interfaz | HTML5, CSS3 (`styles.css`), fuente *Orbitron* de Google Fonts |
| Sesiones | `HttpSession` de la API de Servlets |

## Estructura del proyecto

```
ChromeTech/
├── index.jsp                      # Inicio y noticias de hardware
├── productos.jsp                  # Catálogo, filtros y buscador
├── comprar.jsp                    # Detalle del producto y formulario para agregar al carrito
├── login.html / login.jsp         # Formulario e inicio de sesión
├── registro.html / registro.jsp   # Formulario y registro de clientes
├── logout.jsp                     # Cierre de sesión
│
├── agregar_carrito.jsp            # Agrega un producto al carrito (valida stock)
├── carrito.jsp                    # Vista del carrito y total
├── actualizar_carrito.jsp         # Cambia la cantidad de un ítem
├── eliminar_carrito.jsp           # Elimina un ítem
├── vaciar_carrito.jsp             # Vacía el carrito del cliente
├── confirmar_compra.jsp           # Genera el pedido y descuenta stock
├── historial.jsp                  # Historial de pedidos del cliente
├── detalle_pedido.jsp             # Detalle de un pedido
│
├── admin.jsp                      # Panel de administración
├── admin_productos.jsp            # Listado de productos (admin)
├── admin_agregar_producto.jsp     # Formulario de nuevo producto
├── admin_guardar_producto.jsp     # Inserta el producto
├── admin_editar_producto.jsp      # Formulario de edición
├── admin_actualizar_producto.jsp  # Guarda los cambios del producto
├── admin_eliminar_producto.jsp    # Elimina un producto
├── admin_clientes.jsp             # Listado de clientes (admin)
├── admin_cambiar_rol.jsp          # Cambia el rol de un cliente
│
├── styles.css                     # Estilos del sitio
├── tienda_online.sql              # Script de la base de datos y datos de prueba
└── ChromeTech-main, version jair.zip   # Versión alterna que añade la página "Sobre Nosotros"
```

> La versión incluida en `ChromeTech-main, version jair.zip` es igual al proyecto principal, pero agrega `nosotros.jsp` (página *Sobre Nosotros* con las tarjetas de los integrantes) y las fotos del equipo.

## Base de datos

Base de datos **`tienda_online`**, creada con el script `tienda_online.sql`:

| Tabla | Descripción |
|-------|-------------|
| `clientes` | Usuarios del sistema: `id`, `nombre`, `email`, `contrasena`, `telefono`, `rol` (`cliente` por defecto o `admin`). |
| `productos` | Catálogo: `id`, `nombre`, `descripcion`, `precio`, `stock`, `categoria`, `imagen` (URL) y `especificaciones`. |
| `carrito` | Ítems por cliente: `id_cliente`, `id_producto`, `cantidad`. |
| `pedidos` | Cabecera de cada compra: `id_cliente`, `fecha`, `total`. |
| `detalle_pedidos` | Líneas de cada pedido: `id_pedido`, `id_producto`, `cantidad`, `precio_unit`. |

Relaciones: `pedidos` → `clientes`; `detalle_pedidos` → `pedidos` y `productos`; `carrito` → `clientes` y `productos`.

El script incluye **9 productos de prueba** (RTX 4070 Ti, Ryzen 7 7800X3D, Intel Core i7-14700K, Corsair Vengeance 32GB, Samsung 990 Pro 2TB, NZXT H7 Flow, Corsair RM850x, Cooler Master Hyper 212 y ASUS ROG B650-E) y **2 clientes de prueba**.

## Requisitos

- **JDK** compatible con el servidor de aplicaciones que se use.
- Un **servidor de aplicaciones con soporte JSP/Servlets** (por ejemplo, Apache Tomcat).
- **MySQL** corriendo en `localhost:3306`.
- **Driver JDBC de MySQL** (MySQL Connector/J) disponible en el classpath de la aplicación (por ejemplo, en `WEB-INF/lib`).

## Instalación y ejecución

1. **Clonar el repositorio**
   ```bash
   git clone https://github.com/LKing14/ChromeTech.git
   ```

2. **Crear la base de datos**: ejecutar `tienda_online.sql` en MySQL (con MySQL Workbench, phpMyAdmin o la consola).
   ```bash
   mysql -u root -p < tienda_online.sql
   ```

3. **Revisar la conexión**: todas las páginas se conectan con estos valores fijos:
   ```java
   DriverManager.getConnection("jdbc:mysql://localhost:3306/tienda_online", "root", "");
   ```
   Es decir, host `localhost`, puerto `3306`, usuario `root` y **contraseña vacía**. Si tu MySQL usa otras credenciales, hay que cambiarlas en cada archivo `.jsp` que abre una conexión.

4. **Desplegar la aplicación**: colocar los archivos del proyecto como una aplicación web en el servidor (o importarlo como *Dynamic Web Project* en tu IDE) y agregar el conector de MySQL a las librerías.

5. **Abrir en el navegador** la página principal, por ejemplo:
   ```
   http://localhost:8080/<nombre-del-proyecto>/index.jsp
   ```

## Usuarios de prueba

Creados por `tienda_online.sql`:

| Rol | Correo | Contraseña |
|-----|--------|------------|
| Administrador | `king@correo.com` | `Admin123` |
| Cliente | `cliente@correo.com` | `Cliente12` |

Los clientes nuevos que se registran desde el sitio reciben el rol `cliente`; un administrador puede promoverlos desde **Clientes → Hacer admin**.

## Flujo de uso

1. El visitante explora **Productos**, filtra por categoría o busca por nombre.
2. Para ver el detalle de un producto y comprarlo debe **iniciar sesión** (o registrarse).
3. Desde el detalle del producto agrega una cantidad al **carrito**; puede ajustar cantidades, eliminar ítems o vaciarlo.
4. Con **Confirmar Compra** se genera el pedido, se descuenta el stock y el carrito queda vacío.
5. En **Mi Historial** consulta sus pedidos y el detalle de cada uno.
6. Un usuario con rol `admin` entra directamente al **Panel de Administrador** para gestionar productos y clientes.

## Limitaciones conocidas

Al ser un proyecto académico, hay aspectos pendientes de mejora:

- Las consultas SQL se construyen concatenando texto (`Statement`) en lugar de usar `PreparedStatement`, por lo que son vulnerables a inyección SQL.
- Las contraseñas se guardan y comparan **en texto plano**.
- Las credenciales de la base de datos están escritas directamente en cada página.
- La confirmación de compra no usa una transacción: si ocurre un error a mitad del proceso, el pedido podría quedar incompleto.
- La validación de stock se hace al agregar o actualizar el carrito; no se vuelve a verificar al confirmar la compra.
- El registro valida el formato de los datos, pero no hay validaciones equivalentes al agregar o editar productos desde el panel de administración.

## Equipo

Proyecto desarrollado en grupo para **Programación de Software II** (2026):

- Luis King
- Jair Arrocha
- Edgar Sanchez
- Jamart Martinez

---

© 2026 ChromeTech – Programación de Software II
