# Cat Directory App

Prueba técnica Flutter — Nextep Innovation

## Cómo ejecutar

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
flutter test
```

Requiere Flutter 3.x y Dart 3.x.

---

## Arquitectura

**Feature-driven + Clean Architecture** con tres capas por feature:

```
lib/
  core/
    network/      # DioClient (base URL, interceptors)
    error/        # Tipos de fallo tipados (Failure)
    theme/        # Light/Dark themes
  features/
    breeds/
      data/       # BreedModel (freezed), DataSource, RepositoryImpl
      domain/     # Breed entity, BreedsRepository, GetBreedsUseCase
      presentation/
        bloc/     # BreedsBloc, BreedsEvent, BreedsState
        screens/  # HomeScreen, DetailScreen
        widgets/  # BreedCard, SkeletonCard, ErrorFooter
    fact/
      data/       # FactModel (freezed), DataSource, RepositoryImpl
      domain/     # Fact entity, FactRepository, GetFactUseCase
      presentation/
        cubit/    # FactCubit, FactState
        widgets/  # FactWidget
  injection.dart  # GetIt setup
  main.dart
test/
  features/
    breeds/
      data/         # Repository tests (mocktail)
      presentation/ # BLoC tests (bloc_test)
    fact/
      presentation/ # Cubit tests (bloc_test)
```

### Flujo de datos

```
UI (BLoC/Cubit) → UseCase → Repository → DataSource → DioClient → API
                                        ↓
                                  Either<Failure, T>
```

---

## Decisiones técnicas

### BLoC/Cubit para estado
Elegido por ser el evaluado directamente en la rúbrica. Los eventos son explícitos, fáciles de trazar en logs, y bloc_test permite test suite exhaustiva.

### `droppable()` en scroll infinito
Usado en `LoadBreeds` y `LoadMoreBreeds` para que eventos duplicados (scroll rápido) sean silenciados si ya hay una petición en curso. Previene llamadas API simultáneas desde un scroll agresivo.

### Estado acumulativo en BreedsBloc
`allBreeds` mantiene todas las páginas cargadas; `breeds` es la vista filtrada. Esto permite búsqueda local sin llamadas adicionales a la API y sin perder datos al volver de un filtro.

### `Either<Failure, T>` con fpdart
El repositorio nunca lanza excepciones — devuelve `Left(Failure)` o `Right(data)`. El BLoC decide qué estado emitir. Tipos: `NetworkFailure`, `ServerFailure`, `CacheFailure`, `UnknownFailure`.

### freezed + json_serializable
Modelos inmutables con `copyWith`, igualdad estructural y `fromJson` sin boilerplate.

### Hive para caché offline
Primera página cacheada en `Box<String>` como JSON. Si falla la red en la primera carga, se sirve el caché.

### Hero animations
Tag `breed_image_{id}` comparte la imagen del gato entre `BreedCard` y `DetailScreen` para transición fluida lista → detalle.

### Dark mode
`ThemeMode.system` en `MaterialApp`. Los colores usan `ColorScheme.fromSeed` que genera variantes light/dark automáticamente.

---

## Áreas de mejora honestas

1. **Sin API key**: The Cat API en modo público tiene rate limiting. En producción se pasaría la key via `--dart-define`.

2. **Caché parcial**: Solo se cachea la primera página. Una implementación más robusta cachearía todas las páginas con TTL.

3. **Tests de widget**: Los tests de widget (`HomeScreen` en estado loading muestra skeletons, `DetailScreen` muestra datos completos) están planificados pero no implementados. La dificultad principal es mockear el sistema completo de DI + BLoC en pumped widgets.

4. **Manejo offline complejo**: `connectivity_plus` está instalado pero no se usa para pausar/reanudar peticiones automáticamente.

5. **GetIt en tests de integración**: Los tests de BLoC mockean directamente los use cases. Tests de integración necesitarían configurar `sl` con mocks.

---

## Stack

| Herramienta | Versión | Propósito |
|---|---|---|
| flutter_bloc | 8.x | State management |
| bloc_concurrency | 0.2.x | `droppable()` transformer |
| dio | 5.x | HTTP client |
| fpdart | 1.x | `Either<Failure, T>` |
| freezed | 2.5.x | Modelos inmutables |
| hive_flutter | 1.x | Caché offline |
| get_it | 8.x | Dependency injection |
| cached_network_image | 3.x | Caché de imágenes |
| shimmer | 3.x | Skeleton loaders |
| bloc_test | 9.x | Tests de BLoC/Cubit |
| mocktail | 1.x | Mocking tipado |
