//
//  CAEmitterBehaviorType.swift
//  CAEmitterBehaviorBuiltins
//
//  Created by Quentin Fasquel on 11/03/2026.
//

/// An enumeration of Core Animation emitter behavior types known to be available as built-ins.
///
/// CAEmitterBehavior is a private Core Animation type that can be configured at runtime
/// using string-based behavior names/keys. This enum provides a type-safe mapping of the
/// known behavior identifiers so you can refer to them in code without hard‑coding strings.
///
/// Each case corresponds to a behavior that influences how particles emitted by
/// `CAEmitterCell` instances move, interact, or are modified over their lifetime.
///
/// Notes:
/// - These behaviors are considered private/undocumented APIs in Core Animation and are not
///   guaranteed to be stable across platform releases. Use with caution.
/// - The raw string values for these cases are intended to match the behavior keys used by
///   CAEmitterBehavior when creating behaviors dynamically.
/// - Availability and exact visual results can vary by platform and OS version.
public enum CAEmitterBehaviorType: String {
    /// Applies a wave-like oscillation to particles.
    /// Maps to: `kCAEmitterBehaviorWave` (CA_EXTERN NSString * const)
    case wave

    /// Applies drag to reduce particle velocity over time.
    /// Maps to: `kCAEmitterBehaviorDrag` (CA_EXTERN NSString * const)
    case drag

    /// Rotates particles to align with their direction of travel.
    /// Maps to: `kCAEmitterBehaviorAlignToMotion` (CA_EXTERN NSString * const)
    case alignToMotion

    /// Modulates scalar values (e.g., velocity/scale/spin) over particle lifetime.
    /// Maps to: `kCAEmitterBehaviorValueOverLife` (CA_EXTERN NSString * const)
    case valueOverLife

    /// Transitions particle color and/or alpha over lifetime.
    /// Maps to: `kCAEmitterBehaviorColorOverLife` (CA_EXTERN NSString * const)
    case colorOverLife

    /// Simulates simple lighting/shading on particle sprites.
    /// Maps to: `kCAEmitterBehaviorLight` (CA_EXTERN NSString * const)
    case light

    /// Applies a basic attraction/repulsion force toward a target.
    /// Maps to: `kCAEmitterBehaviorSimpleAttractor` (CA_EXTERN NSString * const)
    case simpleAttractor

    /// Configurable attractor that can simulate gravitational/orbital forces.
    /// Maps to: `kCAEmitterBehaviorAttractor` (CA_EXTERN NSString * const)
    case attractor
}
