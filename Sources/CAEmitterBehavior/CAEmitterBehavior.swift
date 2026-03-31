//
//  CAEmitterBehavior.swift
//  CAEmitterBehaviorBuiltins
//
//  Created by Quentin Fasquel on 11/03/2026.
//

import CAEmitterBehaviorProxy

/// A lightweight proxy around the (private/undocumented) Core Animation
/// class named `CAEmitterBehavior`.
///
/// This wrapper forwards to an underlying Objective‑C instance obtained
/// via runtime lookups (NSClassFromString/selector invocation). It exists
/// solely to make experimentation possible in Swift without exposing the
/// private type directly. Because it relies on private APIs, it is not
/// suitable for App Store–bound code and behavior may change across OS
/// releases.
open class _CAEmitterBehavior: CAEmitterBehaviorProxy {
    
    public override init(target: Any) {
        super.init(target: target)
    }
    
    public init(type: CAEmitterBehaviorType) {
        let behaviorClass = NSClassFromString("CAEmitterBehavior") as? NSObject.Type
        let behavior = behaviorClass?.perform(NSSelectorFromString("behaviorWithType:"), with: type.rawValue)
        guard let instance = behavior?.takeUnretainedValue() as? NSObject else { fatalError() }
        super.init(target: instance)
    }
}

import Playgrounds

#Playground {
    let wave = _CAEmitterBehavior(type: .wave)
    let drag = _CAEmitterBehavior(type: .drag)
    let alignToMotion = _CAEmitterBehavior(type: .alignToMotion)
    let valueOverLife = _CAEmitterBehavior(type: .valueOverLife)
    let colorOverLife = _CAEmitterBehavior(type: .colorOverLife)
    let light = _CAEmitterBehavior(type: .light)
    let simpleAttractor = _CAEmitterBehavior(type: .simpleAttractor)
    let attractor = _CAEmitterBehavior(type: .attractor)
}

