//
//  CAFilterMacros.swift
//  CAFilterBuiltinsMacros
//
//  Created by Quentin Fasquel on 01/09/2025.
//

package import CAEmitterBehavior

@attached(member, names: arbitrary)
package macro CAEmitterBehavior(type: CAEmitterBehaviorType, protocol: Any.Type) = #externalMacro(
    module: "CAEmitterBehaviorBuiltinsMacrosCore",
    type: "CAEmitterBehaviorMacro"
)

@attached(accessor)
public macro DynamicLookup() = #externalMacro(
    module: "CAEmitterBehaviorBuiltinsMacrosCore",
    type: "DynamicLookupMacro"
)
