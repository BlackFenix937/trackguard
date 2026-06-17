# TrackGuard

Aplicación móvil desarrollada en Flutter para la gestión, monitoreo y administración de vehículos, conductores y gastos operativos.

TrackGuard permite centralizar información relacionada con flotillas, control de conductores y seguimiento de gastos, proporcionando diferentes niveles de acceso según el rol del usuario.

---

# Descripción General

TrackGuard fue desarrollado como una aplicación móvil orientada a la administración de recursos de transporte.

El sistema permite:

- Gestión de usuarios.
- Administración de conductores.
- Registro de gastos operativos.
- Consulta de gastos.
- Visualización de ubicaciones.
- Gestión de vehículos.
- Control de acceso por roles.

---

# Tecnologías Utilizadas

## Frontend

- Flutter
- Dart

## Librerías Principales

- HTTP
- Image Picker
- Path Provider
- URL Launcher
- Connectivity

---

# Requisitos Previos

Antes de ejecutar el proyecto asegúrate de tener instalado:

- Flutter SDK
- Dart SDK
- Android Studio o Visual Studio Code
- Android SDK

# Instalación de Flutter
Si aún no tienes Flutter instalado, puedes seguir la guía oficial:

Documentación oficial de Flutter:
https://docs.flutter.dev/get-started/install

Documentación proporcionada por el creador de la aplicación móvil https://drive.google.com/file/d/15leTLxrhI4YgJz92f566vcDXu7Y1QJyi/view?usp=sharing

---

Verificar instalación:

```bash
flutter doctor
```

---

# Clonar el Proyecto

```bash
git clone https://github.com/BlackFenix937/trackguard.git
```

Entrar al directorio:

```bash
cd trackguard
```

---

# Instalar Dependencias

```bash
flutter pub get
```

---

# Ejecutar el Proyecto

Verificar dispositivos disponibles:

```bash
flutter devices
```

Ejecutar aplicación:

```bash
flutter run
```

---

# Compilar APK

Generar APK 

```bash
flutter build apk
```

La APK se generará en:

```text
build/app/outputs/flutter-apk/
```

---

# Plataformas Compatibles

- Android
- iOS
- Windows
- Linux
- macOS
- Web

---

# Estructura del Proyecto

```text
trackguard/
│
├── android/
├── assets/
├── ios/
├── lib/
├── linux/
├── macos/
├── web/
├── windows/
│
└── pubspec.yaml
```

---

# Módulos Principales

```text
lib/
│
├── main.dart
│
├── admin.dart
├── admin_agre_usu.dart
│
├── dueno.dart
├── dueno_agre_conduc.dart
├── dueno_modi_conduc.dart
├── dueno_agre_gast.dart
├── dueno_vis_gast.dart
│
├── chofer.dart
├── chof_agre_gast.dart
│
├── maps.dart
└── decodify.dart
```

---

# Roles del Sistema

## Administrador

- Gestión de usuarios.
- Administración general del sistema.

## Dueño

- Gestión de conductores.
- Registro de gastos.
- Consulta de gastos.
- Supervisión de información operativa.

## Chofer

- Registro de gastos.
- Consulta de información asignada.

---

# Funcionalidades

- Gestión de usuarios.
- Gestión de conductores.
- Registro de gastos.
- Consulta de gastos.
- Visualización de mapas.
- Acceso basado en roles.
- Selección de imágenes.
- Comunicación mediante servicios HTTP.

---

# Licencia

Proyecto desarrollado con fines académicos y de aprendizaje.

---

# Autor

**BlackFenix937** || **Andy de Jesús González Alcázar**

Aplicación desarrollada con Flutter para la administración y monitoreo de recursos de transporte.
