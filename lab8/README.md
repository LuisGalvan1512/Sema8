# Lab 8 — Navegación Visual con Flutter

Aplicación Flutter demostrativa enfocada únicamente en la gestión de **vistas** y **navegación visual** usando `Navigator`. Sin base de datos, API, providers, autenticación real ni almacenamiento.

## Paleta de colores (Modo Dark)

| Color | Código | Uso |
|-------|--------|-----|
| Fondo principal | `#11091A` | Scaffold de todas las pantallas |
| Secundario oscuro | `#2F2F4D` | Cards, inputs, contenedores |
| Gris azulado | `#626970` | Textos secundarios, subtítulos |
| Beige claro | `#BAB195` | Textos principales, labels |
| Dorado suave | `#E8D18E` | Botones, íconos, acentos |

## Estructura del proyecto

```
lib/
├── main.dart                          # Tema global y entrada de la app
├── views/
│   ├── login_view.dart                # Pantalla de inicio de sesión
│   ├── menu_view.dart                 # Menú principal / dashboard
│   ├── register_product_view.dart     # Formulario visual de registro
│   ├── product_list_view.dart         # Listado estático de productos
│   └── profile_view.dart              # Perfil de usuario estático
```

## Vistas

### 1. LoginView
Pantalla de login con logo, título, campos Email/Password y botón **"Ingresar"**. Al presionar el botón navega al menú principal mediante `Navigator.push`.

### 2. MenuView
Dashboard con AppBar y 4 tarjetas de navegación:
- **Registrar Producto** → `Navigator.push` a `RegisterProductView`
- **Listado de Productos** → `Navigator.push` a `ProductListView`
- **Perfil** → `Navigator.push` a `ProfileView`
- **Logout** → `Navigator.pushReplacement` de regreso a `LoginView`

### 3. RegisterProductView
Formulario visual con 5 campos: Nombre, Descripción, Precio, Stock y Categoría. Botón **"Guardar Producto"** que solo muestra un SnackBar informativo. Sin lógica de guardado.

### 4. ProductListView
Listado mediante `ListView.builder` con 5 productos hardcodeados:
- Laptop, Mouse, Teclado, Monitor, Audífonos

Cada item muestra ícono, nombre y subtítulo en formato Card. Sin CRUD, sin editar, sin eliminar.

### 5. ProfileView
Perfil con avatar circular y tarjeta de información con datos estáticos: Nombre, Apellido y Fecha de nacimiento.

## Tecnologías

- **Flutter** — Framework UI
- **Material Design** — Componentes visuales
- **Navigator 1.0** — Navegación entre vistas (push / pushReplacement)

## Ejecutar

```bash
cd lab8
flutter run
```

## Build

```bash
flutter build apk --debug
```
