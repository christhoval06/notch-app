# NOTCH

### Diario íntimo privado · Private intimacy tracker

NOTCH es una aplicación Flutter para personas adultas que quieren llevar un registro de su vida íntima. Guarda encuentros, parejas y controles de salud en el dispositivo, con interfaz oscura y traducciones al español y al inglés.

El proyecto incluye la app para iOS y Android, un acompañante para Apple Watch, una vista previa de App Clip y una landing web. La versión de referencia está en [pubspec.yaml](pubspec.yaml).

## Funciones

- **Registro de encuentros:** pareja o alias, fecha, notas, estado de ánimo, etiquetas, valoración, orgasmos y uso de protección.
- **Calendario y análisis:** historial, mapas de actividad, estadísticas e insights sobre los registros.
- **Black Book:** perfiles de parejas con notas y avatares.
- **Health Passport:** fechas, tipos y resultados de pruebas, con recordatorios locales de chequeo sujetos a los permisos del dispositivo.
- **Progreso personal:** niveles, XP, retos, logros, temporadas y seguimiento de abstinencia.
- **Control de acceso:** PIN, biometría compatible, PIN de señuelo para abrir una lista de tareas y PIN opcional de borrado de datos privados.
- **Gestión de datos:** copias de seguridad `.notch`, restauración y exportación de informes PDF.

Según [MONETIZATION.md](MONETIZATION.md), el modelo previsto es una descarga de pago único con precio base de USD 1.99, sin suscripciones ni compras dentro de la app. Todas las funciones están incluidas; el modo Lite está desactivado. El precio efectivo y su disponibilidad dependen de la configuración de cada tienda.

## Capturas

| Calendario | Nuevo registro | Black Book | Insights |
|:---:|:---:|:---:|:---:|
| <img src="assets/screens/s5.png" width="200" alt="Calendario de actividad" /> | <img src="assets/screens/s6.png" width="200" alt="Formulario de registro" /> | <img src="assets/screens/s8.png" width="200" alt="Perfiles de parejas" /> | <img src="assets/screens/s13.png" width="200" alt="Insights personales" /> |

## Apple Watch y App Clip

El acompañante requiere **watchOS 10 o posterior** y un iPhone con NOTCH. Muestra el tiempo de abstinencia, nivel/XP y estadísticas mensuales. Puedes elegir y ordenar sus tarjetas desde **Ajustes → Apple Watch** en el iPhone.

También permite añadir registros desde el reloj. Los registros sin conexión quedan en cola hasta que la app abierta y desbloqueada en el iPhone confirma que los guardó. El reloj conserva un panel en caché; bloquear el teléfono no borra ese panel. Consulta los detalles de sincronización, privacidad y pruebas pendientes en [docs/apple-watch.md](docs/apple-watch.md).

El **App Clip requiere iOS 17 o posterior**. Ofrece una vista previa con datos ficticios en memoria y un botón para abrir la ficha de NOTCH en App Store. No guarda registros personales ni sincroniza el reloj. Consulta [docs/app-clip.md](docs/app-clip.md) para compilarlo y configurar su publicación.

## Privacidad y datos

No necesitas una cuenta en línea para usar las funciones principales. La app guarda sus registros en Hive local y las credenciales de acceso mediante `flutter_secure_storage`. La biometría la gestiona el sistema operativo.

Las copias de seguridad y los PDF salen del dispositivo cuando eliges compartirlos o guardarlos en otro destino. El acompañante también transfiere datos al Apple Watch enlazado, incluidos resúmenes y sugerencias de parejas. Un reloj desconectado recibe los cambios de acceso o borrado cuando vuelve a comunicarse con el teléfono.

El backup utiliza AES con una clave incluida en la aplicación; no ofrece una contraseña personal. No se debe confundir el bloqueo por PIN con el cifrado de toda la base de datos. La restauración reemplaza encuentros, parejas y controles de salud, y limpia el progreso almacenado; no es una copia completa de todos los ajustes y archivos de la app.

Conserva tus respaldos antes de desinstalar la app o borrar sus datos. NOTCH es una herramienta de registro personal y no sustituye la orientación médica profesional. La política del proyecto está en [PRIVACY_POLICY.md](PRIVACY_POLICY.md).

## Desarrollo local

Necesitas Flutter con **Dart compatible con `^3.10.1`**, según `pubspec.yaml`. Para iOS, Apple Watch y App Clip también necesitas macOS y Xcode; para Android, el SDK de Android.

Desde la raíz del repositorio:

```sh
flutter pub get
flutter gen-l10n
flutter run
```

Los adaptadores de Hive generados se incluyen en el repositorio. Si modificas los modelos, regénéralos:

```sh
dart run build_runner build --delete-conflicting-outputs
```

Para ejecutar los targets de Apple Watch o App Clip, abre `ios/Runner.xcworkspace` y sigue sus guías. La app principal admite iOS 15 o posterior.

### Landing web

El target web muestra la landing de producto. No inicia la base de datos ni la autenticación de la app móvil.

```sh
flutter run -d chrome -t lib/main_landing.dart
flutter build web --release -t lib/main_landing.dart
```

El resultado queda en `build/web`. Consulta [web/README.md](web/README.md) para configurar el enlace a la tienda y el despliegue.

## Estructura

```text
lib/
├── main.dart                 # App móvil; en web abre la landing
├── main_landing.dart         # Entrada independiente para la landing
├── main_app_clip.dart        # Vista previa de App Clip
├── core/                     # Tema, widgets, constantes, sesión y utilidades
├── data/
│   ├── hive/                 # Inicialización y nombres de boxes
│   ├── models/               # Modelos y adaptadores de persistencia
│   └── repositories/         # Acceso a datos
├── features/                 # Flujos, páginas, widgets, estado y servicios
└── l10n/                     # Textos ES/EN y localizaciones generadas
```

El stack incluye Hive, `local_auth`, `flutter_secure_storage`, `table_calendar`, `fl_chart`, notificaciones locales, `encrypt`, `share_plus` y herramientas de generación de PDF. Las fuentes se incluyen en `assets/fonts`.

## Validación y contribuciones

```sh
flutter analyze
flutter test
```

Para las comprobaciones nativas del acompañante, consulta [docs/apple-watch.md](docs/apple-watch.md). El [informe de la versión propuesta 1.1.0](docs/releases/1.1.0-release-guide.md) documenta fallos de tests preexistentes y verificaciones de publicación pendientes; sus resultados corresponden a la revisión indicada en ese archivo.

Sigue las reglas de [AGENTS.md](AGENTS.md): archivos Dart de hasta 150 líneas, widgets separados por responsabilidad, acceso a datos mediante repositorios, colores del tema y textos de interfaz en los archivos ARB de ambos idiomas. Incluye las comprobaciones relevantes al abrir un pull request.

## Iconos, splash y publicación

La imagen fuente es `assets/icon.png`. Después de modificarla:

```sh
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

El identificador de la app principal es `dev.christhoval.apps.notch`. Los targets de Watch y App Clip tienen identificadores propios y se incluyen en el archivo de distribución de Runner.

- [Ficha y textos para tiendas en español e inglés](STORE_ENTRY_ES_EN.md)
- [Guía de la versión propuesta 1.1.0](docs/releases/1.1.0-release-guide.md)
- [Configuración de monetización](MONETIZATION.md)
