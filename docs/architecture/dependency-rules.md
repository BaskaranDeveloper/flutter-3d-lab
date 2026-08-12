## app

Responsible for application-wide composition.

Examples:

- Application entry point
- Routing
- Global providers
- Theme
- Application configuration

## core

Contains genuinely shared functionality.

Examples:

- Shared errors
- Constants
- Utilities
- Shared 3D primitives

`core` must not depend on `features`.

## features

Contains application capabilities and learning modules.

Each feature should own its implementation and remain as independent as practical.

## Dependency Direction

The project follows a one-way dependency direction.

```text
                 ┌──────────────┐
                 │     app      │
                 │ composition  │
                 └──────┬───────┘
                        │
              ┌─────────┴─────────┐
              ↓                   ↓
        ┌───────────┐       ┌───────────┐
        │ features  │──────→│   core    │
        └───────────┘       └───────────┘
```

### Allowed Dependencies

```text
app      → features
app      → core
features → core
```

### Forbidden Dependencies

```text
core     → features
core     → app
features → app
```

## 3D Boundary

Application state and 3D rendering state are separate concerns.

Riverpod will be used for:

- Application state
- Dependency injection
- Reactive state where appropriate

Flutter Scene will be responsible for:

- Scene graph
- 3D nodes
- Meshes
- Cameras
- Materials
- Lighting
- Rendering

Riverpod should not become a replacement for the 3D scene graph.

## Architecture Principle

Do not introduce abstractions, repositories, use cases, or additional layers without a real reason.

Architecture should evolve with complexity.

The goal is not to have more folders.

The goal is to have clear responsibilities and controlled dependencies.
