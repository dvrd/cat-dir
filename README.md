# Cat Directory App

Aplicación Flutter que muestra un directorio de razas de gatos con imágenes, información detallada y datos curiosos.

---

## Requisitos

- Flutter SDK 3.x
- Dart 3.x
- Xcode 14+ (para iOS)
- CocoaPods (`brew install cocoapods`)
- Una API key gratuita de [The Cat API](https://thecatapi.com)

---

## Instalación

### 1. Clonar el repositorio

```bash
git clone <repo-url>
cd cat-dir
```

### 2. Instalar dependencias de Dart

```bash
flutter pub get
```

### 3. Generar código (freezed + json_serializable)

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Instalar pods de iOS

```bash
cd ios && pod install && cd ..
```

---

## API Key

La app usa [The Cat API](https://thecatapi.com) para las imágenes. El plan gratuito es suficiente.

1. Regístrate en https://thecatapi.com y obtén tu key (te la mandan por email)
2. La key tiene el formato `live_xxxxxxxxxxxxxxxxxxxx`

La key se pasa en tiempo de ejecución via `--dart-define` — **nunca se guarda en el código**.

---

## Ejecutar la app

### En un dispositivo iOS físico

```bash
# Ver dispositivos disponibles
flutter devices

# Correr en tu dispositivo (reemplaza el ID)
flutter run -d <device-id> --dart-define=CAT_API_KEY=live_xxxxxxxxxxxx
```

### En el simulador de iOS

```bash
open -a Simulator
flutter run --dart-define=CAT_API_KEY=live_xxxxxxxxxxxx
```

### Con VS Code

Crea `.vscode/launch.json` (agrega este archivo a `.gitignore`):

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Cat Directory",
      "request": "launch",
      "type": "dart",
      "args": ["--dart-define=CAT_API_KEY=live_xxxxxxxxxxxx"]
    }
  ]
}
```

Luego presiona **F5**.

### Con un script local

Crea `run.sh` en la raíz (agrega este archivo a `.gitignore`):

```bash
#!/bin/bash
flutter run --dart-define=CAT_API_KEY=live_xxxxxxxxxxxx
```

```bash
chmod +x run.sh && ./run.sh
```

---

## Correr los tests

```bash
flutter test
```

Output esperado: `+15: All tests passed!`

---

## Funcionalidades

| Feature | Descripción |
|---|---|
| Lista de razas | Cargada desde `catfact.ninja/breeds` con paginación |
| Imágenes | Obtenidas de `thecatapi.com` por nombre de raza |
| Búsqueda | Filtro local en memoria, sin llamadas adicionales a la API |
| Scroll infinito | Carga la siguiente página al llegar al 90% del scroll |
| Pull-to-refresh | Desliza hacia abajo para recargar desde la primera página |
| Detalle de raza | País, origen, tipo de pelaje, patrón |
| Fun fact | Dato curioso aleatorio desde `catfact.ninja/fact` |
| Hero animation | Transición animada de la imagen lista → detalle |
| Skeleton loaders | Placeholders animados durante la carga inicial |
| Error con retry | Error en paginación muestra botón "Retry" al final de la lista |
| Caché offline | Primera página guardada en Hive — funciona sin red |
| Dark mode | Sigue automáticamente el tema del sistema |

---

## Arquitectura

```
lib/
  core/
    network/        # DioClient — base URL, interceptors, API key
    error/          # Failure types (Network, Server, Cache, Unknown)
    theme/          # Light / Dark themes
  features/
    breeds/
      data/         # BreedModel (freezed), DataSource, RepositoryImpl
      domain/       # Breed entity, BreedsRepository, GetBreedsUseCase
      presentation/ # BreedsBloc, HomeScreen, DetailScreen, widgets
    fact/
      data/         # FactModel (freezed), DataSource, RepositoryImpl
      domain/       # Fact entity, FactRepository, GetFactUseCase
      presentation/ # FactCubit, FactWidget
  injection.dart    # GetIt dependency injection setup
  main.dart
```

---

## Stack técnico

| Paquete | Propósito |
|---|---|
| `flutter_bloc` + `bloc_concurrency` | State management con `droppable()` |
| `dio` | HTTP client centralizado |
| `fpdart` | `Either<Failure, T>` en repositorios |
| `freezed` + `json_serializable` | Modelos inmutables con `fromJson` |
| `hive_flutter` | Caché offline de primera página |
| `get_it` | Dependency injection |
| `cached_network_image` | Caché de imágenes en red |
| `shimmer` | Skeleton loaders |
| `bloc_test` + `mocktail` | Tests unitarios de BLoC/Cubit |

---

## Fuentes de datos

| Datos | API | Auth |
|---|---|---|
| Lista de razas | `catfact.ninja/breeds` | Sin key |
| Imágenes | `thecatapi.com/v1/images/search` | API key gratuita |
| Fun facts | `catfact.ninja/fact` | Sin key |
