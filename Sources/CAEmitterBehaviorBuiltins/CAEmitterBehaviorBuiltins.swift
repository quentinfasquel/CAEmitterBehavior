// The Swift Programming Language
// https://docs.swift.org/swift-book

import CAEmitterBehavior
import CAEmitterBehaviorBuiltinsMacros
import CoreGraphics
import Foundation

public protocol CAEmitterBehaviorProtocol {}

/// A behavior that adds a force vector to each particle, modulated by a time-based wave function.
///
/// The modulation is a triangular wave of the specified frequency composed with a quadratic smoothstep function.
///
/// - Parameters:
///   - force: The force vector applied to each particle as `[x, y, z]`.
///   - frequency: The oscillation frequency used to modulate the force.
public protocol CAEmitterBehaviorWave: CAEmitterBehaviorProtocol {
    var force: [NSNumber] { get set }
    var frequency: CGFloat { get set }
}

/// A behavior that applies a constant drag force to each particle.
///
/// The force on a particle is calculated as `V * -drag`, where `V` is the particle's current velocity.
///
/// - Parameters:
///   - drag: The slowing amount used to compute the drag force.
public protocol CAEmitterBehaviorDrag: CAEmitterBehaviorProtocol {
    /// Slowing amount, the force on the particle is calculated as V * -drag where V is the particle’s current velocity.
    var drag: CGFloat { get set }
}

/// A behavior that aligns the particle image's Y axis to its velocity vector.
///
/// If `preservesDepth` is `true`, alignment operates in 3D by selecting an axis orthogonal to the required rotation. If `false`, alignment operates in 2D by rotating about the Z axis. Only `plane` type particles support a 3D orientation.
///
/// - Parameters:
///   - rotation: An additional rotation, in rotations, applied on top of the velocity orientation.
///   - preservesDepth: A Boolean value that determines whether the alignment operates in 3D.
public protocol CAEmitterBehaviorAlignToMotion: CAEmitterBehaviorProtocol {
    /// Angle in rotations to apply in addition to orientation of the velocity vector.
    var rotation: CGFloat { get set }
    /// If true will operate in 3D, i.e. by picking an axis orthogonal to the required rotation. If false (the default) operates in 2D by rotating about the z axis. Only plane type particles support a 3D orientation.
    var preservesDepth: Bool { get set }
}

/// A behavior that defines a particle property as a function of its current time.
///
/// The particle's current time is divided by its lifetime to yield a value in the range `[0, 1]`, which is then used to interpolate within `values`. The result replaces the property value.
///
/// Supported key paths include: `position.x`, `position.y`, `position.z`, `velocity.x`, `velocity.y`, `velocity.z`, `mass`, `rotation`, `spin`, `scale`, `scaleSpeed`, `color.red`, `color.green`, `color.blue`, `color.alpha`.
///
/// - Parameters:
///   - keyPath: The name of the property to change.
///   - values: The array of numeric values used for interpolation.
///   - locations: An optional array of stop locations corresponding to `values`.
public protocol CAEmitterBehaviorValueOverLife: CAEmitterBehaviorProtocol {
    // Name of the property to change.
    var keyPath: String { get set }
    /// Array of numeric values.
    var values: [NSNumber] { get set }
    /// Optional array of stop-locations.
    var locations: [NSNumber]? { get set }
}

/// A behavior that defines the color of each particle as a function of its current time.
///
/// The particle's current time is divided by its lifetime to yield a value in the range `[0, 1]`, which is then used to interpolate within the gradient defined by `colors` and `locations`. The resulting color replaces the particle's color.
///
/// - Parameters:
///   - colors: The array of gradient color stops.
///   - locations: An optional array of stop locations corresponding to `colors`.
public protocol CAEmitterBehaviorColorOverLife: CAEmitterBehaviorProtocol {
    /// Array of gradient color stops.
    var colors: [CGColor] { get set }
    /// Optional array of stop-locations.
    var locations: [NSNumber]? { get set }
}

/// A behavior that models three-dimensional lighting for particles.
///
/// Use this behavior to simulate directional or spot lighting that affects particle appearance, including optional alpha application.
///
/// - Parameters:
///   - color: The light's color. Alpha is ignored.
///   - position: The light's 2D position.
///   - zPosition: The light's position on the Z axis.
///   - falloff: The falloff value controlling light attenuation.
///   - spot: A Boolean value that indicates whether the light is a spot light.
///   - appliesAlpha: A Boolean value that indicates whether the lit object's alpha is affected.
///   - directionLatitude: The latitude of the light's direction (spot lights only).
///   - coneAngle: The angle of the spot light's cone (spot lights only).
public protocol CAEmitterBehaviorLight: CAEmitterBehaviorProtocol {
    /// The light’s color, alpha is ignored.
    var color: CGColor { get set }
    /// The light’s 2D position.
    var position: CGPoint { get set }
    /// The light’s position on z axis.
    var zPosition: CGFloat { get set }
    /// Falloff values.
    var falloff: NSNumber { get set }
    /// If true, light is a spot-light.
    var spot: Bool { get set }
    /// If true, lit object’s alpha is also affected.
    var appliesAlpha: Bool { get set }
    /// The light’s direction (spot-lights only).
    var directionLatitude: NSNumber { get set }
    /// The spot-light’s lighting cone.
    var coneAngle: NSNumber { get set }
}

/// A behavior that attracts particles toward a point using a spring-like force.
///
/// Particles inside the specified radius are unaffected.
///
/// - Parameters:
///   - stiffness: The spring stiffness.
///   - radius: The attractor's radius within which particles are unaffected.
///   - position: The attractor's 2D position.
///   - falloff: The falloff value controlling force attenuation.
public protocol CAEmitterBehaviorSimpleAttractor: CAEmitterBehaviorProtocol {
    /// The spring stiffness.
    var stiffness: NSNumber { get set }
    /// The attractor’s radius, particles inside the radius are unaffected.
    var radius: NSNumber { get set }
    /// The attractor’s 2D position.
    var position: CGPoint { get set }
    /// Falloff values.
    var falloff: NSNumber { get set }
}

/// A behavior that models a configurable attractor force field.
///
/// The attractor can be `radial` (default), `axial`, or `planar`. Orientation values are used as the axis for axial attractors and as the normal for planar attractors.
///
/// - Parameters:
///   - attractorType: The attractor shape: `radial` (default), `axial`, or `planar`.
///   - stiffness: The spring stiffness.
///   - radius: The attractor's radius; particles inside the radius are unaffected.
///   - position: The attractor's 2D position.
///   - zPosition: The attractor's position on the Z axis.
///   - orientationLatitude: The orientation latitude used for axial/planar configuration.
///   - falloff: The falloff value controlling force attenuation.
public protocol CAEmitterBehaviorAttractor: CAEmitterBehaviorProtocol {
    /// The attractor shape: `radial` (default), `axial` or `planar`.
    var attractorType: String { get set }
    /// The spring stiffness.
    var stiffness: NSNumber { get set }
    /// The attractor’s radius, particles inside the radius are unaffected.
    var radius: NSNumber { get set }
    /// The attractor’s 2D position.
    var position: CGPoint { get set }
    /// The attractor’s position on z axis.
    var zPosition: CGFloat { get set }
    /// The orientation used as the axis of axial attractors or normal of planar attractors.
    var orientationLatitude: NSNumber { get set }
    /// Falloff values.
    var falloff: NSNumber { get set }
}

// MARK: -

extension CAEmitterBehaviorWave where Self: _CAEmitterBehavior {
    @DynamicLookup public var force: [NSNumber]
    @DynamicLookup public var frequency: CGFloat
}

extension CAEmitterBehaviorDrag where Self: _CAEmitterBehavior {
    @DynamicLookup public var drag: CGFloat
}

extension CAEmitterBehaviorAlignToMotion where Self: _CAEmitterBehavior {
    @DynamicLookup public var rotation: CGFloat
    @DynamicLookup public var preservesDepth: Bool
}

extension CAEmitterBehaviorValueOverLife where Self: _CAEmitterBehavior {
    @DynamicLookup public var keyPath: String
    @DynamicLookup public var values: [NSNumber]
    @DynamicLookup public var locations: [NSNumber]?
}

extension CAEmitterBehaviorColorOverLife where Self: _CAEmitterBehavior {
    @DynamicLookup public var colors: [CGColor]
    @DynamicLookup public var locations: [NSNumber]?
}

extension CAEmitterBehaviorLight where Self: _CAEmitterBehavior {
    @DynamicLookup public var color: CGColor
    @DynamicLookup public var position: CGPoint
    @DynamicLookup public var zPosition: CGFloat
    @DynamicLookup public var falloff: NSNumber
    @DynamicLookup public var spot: Bool
    @DynamicLookup public var appliesAlpha: Bool
    @DynamicLookup public var directionLatitude: NSNumber
    @DynamicLookup public var coneAngle: NSNumber
}


extension CAEmitterBehaviorSimpleAttractor where Self: _CAEmitterBehavior {
    @DynamicLookup public var stiffness: NSNumber
    @DynamicLookup public var radius: NSNumber
    @DynamicLookup public var position: CGPoint
    @DynamicLookup public var falloff:  NSNumber
}

extension CAEmitterBehaviorAttractor where Self: _CAEmitterBehavior {
    @DynamicLookup public var attractorType: String
    @DynamicLookup public var stiffness: NSNumber
    @DynamicLookup public var radius: NSNumber
    @DynamicLookup public var position: CGPoint
    @DynamicLookup public var zPosition: CGFloat
    @DynamicLookup public var orientationLatitude: NSNumber
    @DynamicLookup public var falloff: NSNumber
}

@CAEmitterBehavior(type: .wave, protocol: CAEmitterBehaviorWave.self)
@CAEmitterBehavior(type: .drag, protocol: CAEmitterBehaviorDrag.self)
@CAEmitterBehavior(type: .alignToMotion, protocol: CAEmitterBehaviorAlignToMotion.self)
@CAEmitterBehavior(type: .valueOverLife, protocol: CAEmitterBehaviorValueOverLife.self)
@CAEmitterBehavior(type: .colorOverLife, protocol: CAEmitterBehaviorColorOverLife.self)
@CAEmitterBehavior(type: .light, protocol: CAEmitterBehaviorLight.self)
@CAEmitterBehavior(type: .simpleAttractor, protocol: CAEmitterBehaviorSimpleAttractor.self)
@CAEmitterBehavior(type: .attractor, protocol: CAEmitterBehaviorAttractor.self)
extension _CAEmitterBehavior {}

