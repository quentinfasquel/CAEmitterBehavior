# CAEmitterBehavior

`CAEmitterBehavior` is a Swift package that provides a convenient wrapper around Apple’s private `CAEmitterBehavior` class through `_CAEmitterBehavior`.
It offers an API style similar to [`CAFilterBuiltins`](https://github.com/quentinfasquel/CAFilterBuiltins) and `CoreImage.CIFilterBuiltins`, making it easier to work with Core Animation particle emitter behaviors in a type-safe, Swift-friendly way.

⚠️ **Note:** `CAEmitterBehavior` is a private API. Use at your own risk, especially if you plan to ship to the App Store.

---

## ✨ Features

- Swift wrapper `_CAEmitterBehavior` around `CAEmitterBehavior`
- Type-safe `CAEmitterBehaviorType` enum for all known behavior identifiers
- API style inspired by `CoreImage.CIFilterBuiltins`
- Typed protocols and properties for every built-in behavior
- Factory methods with optional configuration closures (e.g. `_CAEmitterBehavior.wave { … }`)
- `@DynamicLookup` macro for clean KVC-backed property access

### Supported behaviors

| Factory method | Description |
|---|---|
| `wave` | Adds a force vector modulated by a time-based wave function |
| `drag` | Applies constant drag to slow particles over time |
| `alignToMotion` | Aligns particle orientation to its velocity vector |
| `valueOverLife` | Modulates a scalar property over the particle's lifetime |
| `colorOverLife` | Transitions particle color over the particle's lifetime |
| `light` | Simulates 3D lighting on particle sprites |
| `simpleAttractor` | Applies a spring-like attraction/repulsion force |
| `attractor` | Configurable radial, axial, or planar force field |

---

## 📦 Installation

### Swift Package Manager

Add the following to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/quentinfasquel/CAEmitterBehavior.git", from: "0.1.0")
]
```

Then add `CAEmitterBehavior` as a dependency of your target:

```swift
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "CAEmitterBehavior", package: "CAEmitterBehavior"),
        ]
    ),
]
```

---

## 🚀 Usage

```swift
import CAEmitterBehavior
import QuartzCore

// Create a drag behavior with typed properties
let drag = _CAEmitterBehavior.drag { behavior in
    behavior.drag = 2.0
}

// Create a wave behavior
let wave = _CAEmitterBehavior.wave { behavior in
    behavior.force = [0, -1, 0]
    behavior.frequency = 1.5
}

// Given an `emitterLayer: CAEmitterLayer`
emitterLayer.setValue([drag, wave], forKeyPath: "emitterBehaviors")
```

Behaviors can also be attached directly to a `CAEmitterCell` using the same `"emitterBehaviors"` key path.

### Creating behaviors without a configuration closure

```swift
let attractor = _CAEmitterBehavior.attractor()
attractor.stiffness = 50
attractor.radius = 100
attractor.position = CGPoint(x: 200, y: 300)
```

---

## 🔮 Roadmap

- [x] Transparent wrapper around `CAEmitterBehavior` (`_CAEmitterBehavior`)
- [x] Type-safe `CAEmitterBehaviorType` enum
- [x] Expose protocols for all known behaviors
- [x] Typed properties for all behaviors via `@DynamicLookup`
- [x] Factory methods via `@CAEmitterBehavior` macro
- [ ] SwiftUI integration examples
- [ ] Unit tests

---

## ⚠️ Disclaimer

This project uses private Apple APIs. It is intended for learning, experimentation, or internal tools.
Repositories or apps that depend on this may be rejected from the App Store. Use responsibly.

## 📜 License

This project is licensed under the MIT License © 2026 Quentin Fasquel.
