# Core Boundary

## Purpose

The `core` layer contains functionality that is genuinely shared across multiple features and does not belong to a specific application capability.

## What Belongs in Core

A component may belong in `core` when:

1. Multiple features genuinely need it.
2. It has no ownership by a specific feature.
3. Moving it into core reduces duplication or coupling.
4. It does not depend on a feature.

## What Does Not Belong in Core

Feature-specific functionality must remain inside its feature.

Examples:

- Camera controllers
- Physics systems
- Material editors
- Animation systems
- Scene-specific controllers
- Feature-specific UI

## 3D Types

The project will not create duplicate abstractions for engine-provided 3D types without a demonstrated need.

For example, we will not create a custom `Vector3` abstraction merely to place something inside `core`.

We will first understand and use the underlying 3D engine types.

## Current State

The `core` directory may remain empty until a genuinely shared responsibility is identified.

An empty `core` directory is preferable to unnecessary abstractions.
