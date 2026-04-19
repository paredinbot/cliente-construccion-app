# Cliente Construcción App

Aplicación móvil Flutter para clientes de la constructora. Permite ver facturas y boletas de manera sencilla desde el teléfono.

## Características

- Login con usuario/contraseña
- Listado de facturas
- Listado de boletas
- Almacenamiento seguro del token de autenticación
- UI limpia y moderna con Material Design 3

## Tecnologías

- **Flutter**: SDK 3.0+
- **Provider**: State management
- **HTTP**: Comunicación con API REST
- **SharedPreferences**: Almacenamiento local del token

## Estructura del proyecto

```
lib/
├── main.dart                    # Punto de entrada
├── screens/
│   ├── login_screen.dart        # Pantalla de login
│   ├── home_screen.dart         # Home con navegación
│   ├── facturas_screen.dart     # Listado de facturas
│   └── boletas_screen.dart      # Listado de boletas
└── services/
    ├── api_service.dart         # Servicio HTTP
    └── auth_provider.dart       # Provider de autenticación
```

## Configuración

### 1. Instalar Flutter

Descarga Flutter desde [flutter.dev](https://flutter.dev)

### 2. Instalar dependencias

```bash
flutter pub get
```

### 3. Configurar backend API

Edita `lib/services/api_service.dart` y cambia la URL base:

```dart
static const String baseUrl = 'https://tu-api.com';
```

### 4. Ejecutar en desarrollo

```bash
# Android
flutter run

# iOS
flutter run
```

## Build para producción

### Android APK

```bash
flutter build apk --release
```

El APK se genera en: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (para Google Play)

```bash
flutter build appbundle --release
```

## CI/CD con Codemagic

Este proyecto está configurado para builds automáticos con Codemagic.

### Configuración en Codemagic

1. Ve a [codemagic.io](https://codemagic.io)
2. Conecta tu cuenta de GitHub
3. Agrega este repositorio como aplicación
4. Codemagic detectará automáticamente el `codemagic.yaml`
5. Haz clic en "Start new build"

### Qué hace el build automático

- Descarga las dependencias con `flutter pub get`
- Analiza el código con `flutter analyze`
- Genera el APK de producción
- Envía el APK por email a paredinbot@gmail.com

### Artifacts generados

Cada build exitoso genera:
- `app-release.apk` - APK instalable en Android
- `app-release.aab` - Bundle para Google Play Store

## Configuración Android

- **minSdkVersion**: 21 (Android 5.0+)
- **targetSdkVersion**: 34 (Android 14)
- **compileSdkVersion**: 34

## Próximos pasos

1. **Conectar con backend real**: Actualizar `baseUrl` en `api_service.dart`
2. **Implementar endpoints**: Conectar `getFacturas()` y `getBoletas()` con el backend
3. **Agregar detalle**: Crear pantallas de detalle para facturas y boletas
4. **Notificaciones push**: Agregar Firebase Cloud Messaging
5. **Actualización automática**: Implementar CodePush o similar
6. **Firma de APK**: Configurar keystore para releases firmadas

## Contacto

Para dudas sobre el proyecto, contactar a Jorge.
