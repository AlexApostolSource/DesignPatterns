//
//  StandarShipping.swift
//  DesignPatternsShowCase
//
//  Created by Alex_personal on 23/11/2026.
//

struct StandarShipping: ShippingCost {
    
    var name: String = String(describing: Self.self)
    func total(for parcel: Parcel) -> Double? {
        if parcel.destinationCountry != "ES" {
            print("⛔️ standard: solo envíos nacionales.")
            return nil
        }
        var total = 4.99 + 0.5 * parcel.weightKg
        if parcel.distanceKm > 500 { total += 3 }
        if parcel.isFragile { total += 2 }
        return total
    }
    
}

struct ExpressShipping: ShippingCost {
    
    private static let maxWeightKg: Double = 30
    private static let baseRate: Double = 9.99
    private static let ratePerKg: Double = 1.2
    private static let ratePerKm: Double = 0.01
    private static let fragileSurcharge: Double = 2
    private static let internationalMultiplier: Double = 1.5
    var name: String = String(describing: Self.self)

    func total(for parcel: Parcel) -> Double? {
        guard parcel.weightKg <= Self.maxWeightKg else {
            print("⛔️ express: peso máximo 30 kg.")
            return nil
        }

        var total = Self.baseRate
            + Self.ratePerKg * parcel.weightKg
            + Self.ratePerKm * parcel.distanceKm

        if parcel.isFragile {
            total += Self.fragileSurcharge
        }
        if parcel.destinationCountry != "ES" {
            total *= Self.internationalMultiplier
        }

        return total
    }
}

struct SameDayShipping: ShippingCost {
    private static let maxDistanceKm: Double = 50
    private static let maxWeightKg: Double = 10
    private static let baseRate: Double = 14.99
    private static let fragileSurcharge: Double = 5
    var name: String = String(describing: Self.self)

    func total(for parcel: Parcel) -> Double? {
        guard parcel.destinationCountry == "ES", parcel.distanceKm <= Self.maxDistanceKm else {
            print("⛔️ sameDay: solo a menos de 50 km.")
            return nil
        }
        guard parcel.weightKg <= Self.maxWeightKg else {
            print("⛔️ sameDay: peso máximo 10 kg.")
            return nil
        }

        var total = Self.baseRate
        if parcel.isFragile {
            total += Self.fragileSurcharge
        }

        return total
    }
}

final class ShippingQuoteService {
    private var strategies: [ShippingCost] = []
    
    init(strategies: [ShippingCost]) {
        self.strategies = strategies
    }
    func addStrategy(strategy: ShippingCost) {
        strategies.append(strategy)
    }
    func cheapestOption(for parcel: Parcel) -> ShippingCost? {
        let noNIlStrategy = strategies.filter({$0.total(for: parcel) != nil})
        return noNIlStrategy.min { $0.total(for: parcel)! < $1.total(for: parcel)!
        }
        
    }
}

struct PickupPointShipping: ShippingCost {
    private static let maxWeightKg: Double = 15
    private static let flatRate: Double = 2.99
    var name: String = String(describing: Self.self)

    func total(for parcel: Parcel) -> Double? {
        guard parcel.destinationCountry == "ES" else {
            print("⛔️ pickupPoint: solo envíos nacionales.")
            return nil
        }
        guard parcel.weightKg <= Self.maxWeightKg, !parcel.isFragile else {
            print("⛔️ pickupPoint: máximo 15 kg y nada frágil.")
            return nil
        }

        return Self.flatRate
    }
}

struct InternationalShipping: ShippingCost {
    private static let baseRate: Double = 19.99
    private static let ratePerKg: Double = 2.5
    private static let fragileSurcharge: Double = 4
    var name: String = String(describing: Self.self)

    func total(for parcel: Parcel) -> Double? {
        guard parcel.destinationCountry != "ES" else {
            print("⛔️ international: usa un método nacional.")
            return nil
        }

        var total = Self.baseRate + Self.ratePerKg * parcel.weightKg
        if parcel.isFragile {
            total += Self.fragileSurcharge
        }

        return total
    }
}
