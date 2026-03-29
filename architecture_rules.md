# Architecture Rules for Mitzva App

This document defines the architectural guidelines and rules for the `mitzva-app` project. It must be strictly followed when generating new features, refactoring, or fixing bugs.

## 1. Core Architecture
The project strictly follows **Clean Architecture** principles, divided into independent layers. 

- **Domain (`lib/domain`)**: Contains pure business logic. Independence from frameworks (except `dartz` for functional programming).
- **Infrastructure (`lib/infraestructure`)**: Implements domain contracts. Handles networking, data mapping, and external libraries.
- **Presentation (`lib/presentation`)**: Contains UI (Flutter) and State Management (Riverpod + MVI pattern).
- **Config & Shared (`lib/config`, `lib/shared`)**: General configuration, routing, and shared utilities.

## 2. Layer Guidelines

### 2.1 Domain Layer
- **Entities (`domain/entities`)**: Pure data classes without annotations like `@JsonSerializable`. They represent the core business objects.
- **Repositories (`domain/repositories`)**: Interfaces defining data operators. They MUST always return a functional `Either<HttpError, Entity>` (using `dartz`). No exceptions should be thrown to the caller.
- **DataSources (`domain/data_sources`)**: Interfaces for data acquisition. They return `Entity` types and can throw exceptions if something fails (exceptions are caught by the Repositories).
- **Use Cases (`domain/use_cases`)**: Extend from `BaseUseCase`. One use case per business operation. They consume repositories and return `Either<HttpError, Entity>`.

### 2.2 Infrastructure Layer
- **Models / DTOs (`infraestructure/models`)**: Use `freezed` and `json_serializable` to map raw JSON strings from APIs. Provide mapper extensions (e.g., `toEntity()`) to convert these DTOs into Domain Entities.
- **Services (`infraestructure/services`)**: Use **Retrofit** and **Dio** for API endpoint definitions. Classes must be annotated with `@RestApi()`.
- **DataSource Implementations (`infraestructure/data_sources`)**: Implements Domain DataSources. It depends on Services, maps `Model` to `Entity`, and is allowed to throw Exceptions.
- **Repository Implementations (`infraestructure/repositories`)**: Implements Domain Repositories. It depends on DataSource Implementations. MUST use `try-catch` blocks (especially catching `DioException`) and return `Left(HttpError...)` on failure, or `Right(data)` on success.

### 2.3 Presentation Layer
The presentation layer uses **Riverpod** combined with an **MVI/Redux-like** pattern.
- **State (`flows/feature/states/feature_state.dart`)**: Define immutable State classes. Provide a `copyWith` method.
- **Actions (`flows/feature/states/feature_action.dart`)**: Define sealed classes or standard classes representing UI intents (e.g., `LoadAction(data)`).
- **Providers / ViewModels (`flows/feature/providers/feature_provider.dart`)**: 
  - Must extend `BaseStateNotifier<FeatureState, FeatureAction>`.
  - Handle asynchronous operations using `super.callService<T>()`.
  - Override the `reducer({required Action action})` method to mutate state based on dispatched actions.
  - Do not use `state = ` directly in asynchronous callbacks; dispatch actions to the reducer instead.
- **UI (`flows/feature/ui/`)**: Consume state using `ref.watch()`. Dispatch intents by calling methods on the provider (e.g., `ref.read(provider.notifier).init()`). Do NOT put business logic inside Widgets.

## 3. Dependency Injection
- Use **Riverpod** (`Provider`, `StateNotifierProvider`, etc.) to inject dependencies across all layers (Services, DataSources, Repositories, Use Cases, and StateNotifiers).
- Keep providers in the same file as the class implementation (at the bottom) or highly co-located.

## 4. Error Handling
- Never leak `DioException` or raw `Exception` out of the Infrastructure layer.
- Always map exceptions to `HttpError` (or a similar domain Error class) in the Infrastructure Repository Implementation.
- Consume and handle the `Left` side (errors) of the `Either` monad in the UseCases or `BaseStateNotifier` (`onCustomError`).

## 5. Automation & Code Generation
- Run `dart run build_runner build --delete-conflicting-outputs` whenever a Model (Freezed/JSON Serializable) or Service (Retrofit) is modified.
