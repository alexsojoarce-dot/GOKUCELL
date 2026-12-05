GOKUCELL — Sistema para taller de reparación de celulares
Proyecto del curso Programación V.

GOKUCELL tiene dos partes: una página pública para el negocio y un panel administrativo para llevar el control de los teléfonos que entran al taller, del inventario y de las garantías.

Lo hicimos con HTML, CSS y JavaScript (sin librerías) y PHP + MySQL sobre XAMPP. El diseño sigue un estilo parecido al de Apple: la página pública es clara y el panel es oscuro.

Qué hace
Página pública (index.html, paginas/)
Inicio, Servicio técnico, Productos y Contacto.
Consultar reparación: el cliente escribe el código de su boleta (por ejemplo GOK-ZBU942) y ve en qué estado está su teléfono.
Catálogo de productos con buscador y filtro por categoría. El botón «Consultar disponibilidad» abre WhatsApp.
Panel administrativo (admin/, hay que iniciar sesión)
Resumen: cuántos teléfonos hay en el taller, cuántos en reparación, cuántos listos y cuántos productos; además, los últimos teléfonos que entraron.
Teléfonos: registrar un equipo (cliente, contacto, marca, modelo, problema y foto), ver su ficha, editarlo, cambiarle el estado o eliminarlo. Cada teléfono recibe un código de consulta para el cliente.
Garantías: cuando un teléfono se marca como Entregado, se crea su garantía de 1 mes. Después se puede cambiar la duración y agregar observaciones.
Inventario: productos con código, categoría, existencias, costo, precio y foto.
Reportes: resumen de la actividad del taller, listo para imprimir o guardar en PDF.
Instalar en XAMPP
Copiá la carpeta GOKUCELL dentro de C:\xampp\htdocs\ (tiene que quedar C:\xampp\htdocs\GOKUCELL\index.html).
Abrí XAMPP y encendé Apache y MySQL.
Entrá a http://localhost/phpmyadmin → Importar → elegí database/gokucell-limpia.sql → Continuar. Eso crea la base gokucell con sus 4 tablas vacías y el usuario administrador.
Abrí en el navegador:
Página pública: http://localhost/GOKUCELL/
Panel: http://localhost/GOKUCELL/admin/login.html
Usuario: admin · Contraseña: Goku2026!

Si ya tenés una base gokucell con datos, el archivo no la toca: se detiene con el error «la tabla ya existe». Si querés usar otra base, cambiá el nombre en backend/basedatos.php ($dbname).

Abrí siempre el proyecto desde http://localhost/.... Si lo abrís con doble clic o con Go Live de VS Code, el PHP no funciona.

Cómo está organizado el código
GOKUCELL/
├── index.html                 Página principal (incluye «Consultar reparación»)
├── paginas/                   servicio-tecnico.html · productos.html · contacto.html
├── admin/                     login.html · index.html (Resumen) · telefonos.html · inventario.html · garantias.html · reportes.html
│
├── css/
│   ├── estilos.css            Índice: carga las demás hojas en orden
│   ├── base/                  variables (colores, letras) · base · botones · avisos · movimiento
│   ├── publico/               cabecera · portada · secciones · paginas · catalogo · pie
│   ├── panel/                 login · estructura (menú y tarjetas) · tablas · ventanas · telefonos · inventario · reportes
│   ├── impresion.css          Cómo se imprime un reporte
│   └── panel-oscuro.css       Colores oscuros del panel (se genera con herramientas/tema-oscuro.py)
│
├── js/
│   ├── comun/                 api.js (habla con el servidor) · efectos.js (avisos, visor de fotos) · movimiento.js
│   ├── publico/               menu.js · consulta-reparacion.js · catalogo.js · whatsapp.js
│   └── panel/                 sesion.js · menu.js · resumen.js · telefonos.js · inventario.js · garantias.js · reportes.js
│
├── backend/                   PHP general
│   ├── basedatos.php          Conexión a MySQL (localhost, root, sin contraseña, base gokucell)
│   ├── helpers.php            Funciones comunes: respuestas JSON, sesión, validaciones, fotos
│   ├── login.php · logout.php · verificarsesion.php
│   ├── estado.php             Números del Resumen y de Reportes
│   └── crearadmin.php         Crea el usuario admin si la base no tiene ninguno
├── telefonos/                 index.php (registrar, editar, eliminar) · consulta.php (consulta pública por código)
├── productos/index.php        Inventario y catálogo público
├── garantias/index.php        Garantías
│
├── img/
│   ├── iconos.svg             Todos los íconos (se usan con <svg><use href="img/iconos.svg#telefono"/></svg>)
│   ├── marca/, app/           Logo e ícono de la pestaña
│   ├── productos/             Fotos de productos
│   └── subidas/               Fotos que se suben desde el panel
├── database/gokucell-limpia.sql   Base de datos vacía lista para importar
└── herramientas/              Generador del tema oscuro del panel
Cada pantalla y sus archivos
Pantalla	Página	JavaScript	Estilos	Servidor
Inicio + Consultar reparación	index.html	js/publico/consulta-reparacion.js	css/publico/portada.css, secciones.css	telefonos/consulta.php
Catálogo	paginas/productos.html	js/publico/catalogo.js	css/publico/catalogo.css	productos/index.php
Inicio de sesión	admin/login.html	js/panel/sesion.js	css/panel/login.css	backend/login.php
Resumen	admin/index.html	js/panel/resumen.js	css/panel/estructura.css, tablas.css	backend/estado.php
Teléfonos	admin/telefonos.html	js/panel/telefonos.js	css/panel/telefonos.css, ventanas.css	telefonos/index.php
Inventario	admin/inventario.html	js/panel/inventario.js	css/panel/inventario.css	productos/index.php
Garantías	admin/garantias.html	js/panel/garantias.js	css/panel/tablas.css	garantias/index.php
Reportes	admin/reportes.html	js/panel/reportes.js	css/panel/reportes.css, css/impresion.css	backend/estado.php
Base de datos (4 tablas)
Tabla	Qué guarda
telefonos	Cada equipo: cliente, contacto, marca, modelo, fecha de ingreso, estado, problema, diagnóstico, foto y código de consulta
garantias	La garantía de cada teléfono entregado: inicio, vencimiento, duración y observaciones
productos	Inventario: código, nombre, categoría, marca, existencias, mínimo, costo, precio y foto
usuarios	Administradores del panel (la contraseña se guarda cifrada)
Cambiar el diseño
Colores y letras: css/base/variables.css.
Una pantalla del panel: su hoja en css/panel/ (ver la tabla de arriba).
Colores oscuros del panel: después de cambiar un color del panel, ejecutá python herramientas/tema-oscuro.py para volver a generar css/panel-oscuro.css. Los ajustes hechos a mano van en herramientas/panel-oscuro-ajustes.css.
Informe de aportes
Proyecto: GOKUCELL – Sistema de gestión para servicio técnico de celulares Curso: Programación V Tecnologías: HTML, CSS, JavaScript, PHP y MySQL (XAMPP)

Quién hizo qué
Integrante	Área	En pocas palabras
Alexander	PHP y backend	Conexión con la base, login y sesiones, la lógica de teléfonos, garantías e inventario, la consulta pública y la conexión entre el front end y el servidor.
Landon	Base de datos	Diseño de la base, tablas, llaves, relaciones y el archivo SQL para importar.
Adrik Álvarez	Front end y publicación	Diseño de la página, adaptación a celulares, publicación en hosting y el módulo de administración de usuarios.
Cada uno se encargó de una capa del sistema: Landon armó dónde se guardan los datos, Alexander hizo que el servidor los leyera y modificara, y Adrik se ocupó de lo que ve la persona que usa la página.

Alexander — PHP y backend
Me tocó la parte del servidor: todo lo que pasa entre la pantalla y la base de datos.

Conexión y seguridad

backend/basedatos.php: conecta PHP con MySQL usando PDO. Si la base no responde, devuelve el error en JSON para que la página pueda mostrarlo.
backend/login.php: revisa el usuario y la contraseña (cifrada, con password_verify) y abre la sesión. Si alguien se equivoca 5 veces seguidas, el acceso queda bloqueado durante 5 minutos.
backend/logout.php cierra la sesión y backend/verificarsesion.php le avisa al front end si hay una sesión activa.
Todas las rutas del panel piden sesión iniciada. Si la sesión venció, el sistema manda al administrador de vuelta al login.
Funciones compartidas

backend/helpers.php: reúne lo que usan todos los archivos PHP: respuestas JSON con el mismo formato, manejo de errores, validación de datos, el generador del código de consulta GOK-XXXXXX y el guardado de fotos (solo JPG, PNG o WEBP, y comprobando que el archivo de verdad sea una imagen).
Módulos del panel

telefonos/index.php: registrar, listar, editar y eliminar equipos, con foto. Cuando un equipo pasa a Entregado, se guarda la fecha de entrega y se crea sola su garantía de 1 mes.
garantias/index.php: ver y editar garantías (fechas, duración, datos del cliente y observaciones).
productos/index.php: agregar, listar, editar y eliminar productos con foto, sin permitir códigos repetidos.
backend/estado.php: los totales del Resumen y de Reportes: teléfonos por estado, inventario, productos con poco stock y garantías vigentes, por vencer y vencidas.
Parte pública

telefonos/consulta.php: el cliente pone su código y ve el equipo, el servicio, el estado y la fecha en que lo dejó. No muestra datos personales y limita los intentos para que nadie pueda adivinar códigos.
productos/index.php?publico=1: el catálogo para los visitantes, sin precios ni costos y sin pedir sesión.
Conexión con el front end

js/comun/api.js: el módulo que manda las peticiones al servidor, maneja los errores y achica las fotos antes de enviarlas, así funcionan bien las que se sacan directo con el celular.
Pasé a MySQL los módulos que antes guardaban todo en el navegador: telefonos.js, inventario.js, garantias.js, resumen.js, reportes.js, catalogo.js y consulta-reparacion.js.
Quedó funcionando: login y cierre de sesión con el panel protegido, el registro completo de teléfonos con foto y código único, las garantías automáticas, el inventario con catálogo público, el Resumen y los Reportes con datos reales, y la consulta pública de reparaciones.

Landon — Base de datos
Mi parte fue pensar cómo se iba a guardar la información del taller para que cada módulo tuviera lo que necesita.

Diseño

Creé la base MySQL gokucell con codificación utf8mb4, para que no haya problemas con tildes ni con la ñ.
Definí las tablas y los campos de cada módulo.
Preparé el archivo SQL que crea la base, las tablas y el usuario inicial, listo para importar desde phpMyAdmin (hoy está en database/gokucell-limpia.sql).
Tablas

usuarios (Login): administradores del panel, con usuario, nombre y contraseña cifrada.
telefonos (Teléfonos y reparaciones): cliente, contacto, marca, modelo, fecha de recepción, estado, problema, diagnóstico, foto, fecha de entrega y código de consulta.
garantias (Garantías): cliente, equipo, tipo, fechas de inicio y vencimiento, duración en meses y observaciones.
productos (Inventario y catálogo): código, nombre, categoría, marca, existencias, mínimo, costo, precio, foto y si es destacado.
Llaves y relaciones

Las cuatro tablas tienen un id autoincremental como llave primaria.
garantias.telefono_id es una llave foránea hacia telefonos.id: cada teléfono entregado tiene una garantía (relación uno a uno).
Si se borra un teléfono, su garantía no se pierde: queda guardada con telefono_id en NULL (ON DELETE SET NULL).
El campo usuarios.usuario es único, para que no haya dos administradores con el mismo nombre.
Diagrama: el diagrama relacional está en docs/diagrama-bd.

Adrik Álvarez — Front end, publicación y módulo de usuarios
Me enfoqué en cómo se ve y se usa la página, en subirla a internet y en un módulo extra para manejar usuarios.

Diseño de la página

Trabajé la parte visual para que el sitio se viera profesional y fuera con la identidad de GOKUCELL: colores, logotipo y la temática oscura.
Ordené las secciones de la página y mejoré la forma en que se presentan los productos.
Adapté la página a celulares y ajusté tablas, imágenes y componentes para que se usaran cómodo desde el teléfono.
Agregué animaciones y detalles visuales para que la experiencia fuera más agradable.
Secciones que trabajé

Consulta de reparación: la pantalla donde el cliente pone su código y ve la información de su equipo.
Catálogo: accesorios con sus fotos, incluidos los productos de la marca 1hora. Decidimos no mostrar precios en el catálogo público.
Garantías: la estructura inicial del módulo para ordenar la información de productos y reparaciones.
Contacto y redes: enlaces de contacto, WhatsApp, Instagram y Facebook.
Publicación en internet

Creé la cuenta en InfinityFree y un subdominio para el proyecto.
Ordené los archivos y los subí a la carpeta htdocs del hosting.
Revisé la página ya publicada, la probé desde el celular y corregí lo que no se veía bien. También trabajé en el acceso al panel de administración.
La parte visual se publicó y se ve bien desde el teléfono. Lo que todavía hay que comprobar por separado es que la base de datos y el backend funcionen completos en el hosting.

Módulo de administración de usuarios

Aparte de la página, desarrollé un módulo para administrar a los usuarios del panel. Permite:

Registrar, ver, editar y eliminar usuarios.
Guardar las contraseñas con hash.
Evitar que se borre el último administrador, para que nadie se quede sin acceso.
Usa la tabla usuarios que ya existía, así no se duplicaba nada en la base. Los archivos son:

usuarios/index.php
admin/usuarios.html
js/panel/usuarios.js
La documentación del aporte en documentos/
Para sumarlo al repositorio de Alexander, creé la rama aporte-adrik-usuarios, subí los archivos con sus commits y abrí un Pull Request hacia main. GitHub indica que no tiene conflictos y que se puede integrar automáticamente; falta que lo revisen y lo aprueben.

Para cerrar
Entre los tres armamos un sistema completo: una base de datos ordenada, un servidor que la maneja de forma segura y una página que se puede usar tanto en la computadora como en el celular. Quedan pendientes dos cosas: revisar y aprobar el Pull Request del módulo de usuarios, y comprobar que el backend funcione completo en el hosting.

