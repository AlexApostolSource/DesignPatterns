//
//  StrategyKata1_Shipping.swift
//  DesignPatternsShowCase
//
//  Kata de Strategy (punto de partida "malo" para refactorizar).
//  Objetivo: encapsular cada algoritmo de cálculo de envío en su propia estrategia
//  intercambiable en runtime y eliminar los switch por String.
//
//  Instrucciones en StrategyKata1_Shipping.md
//

import Foundation
import Playgrounds

// MARK: - Dominio

struct Parcel {
	let weightKg: Double
	let distanceKm: Double
	let isFragile: Bool
	let destinationCountry: String
}

// MARK: - Código "malo" a refactorizar (sin Strategy)

/// Problemas intencionados:
/// - Un único método gigante con un switch por String ("standard", "express"...).
/// - Validaciones (peso máximo, país, distancia) mezcladas con el cálculo del precio.
/// - El recargo por frágil está duplicado en cada rama con valores distintos.
/// - `cheapestOption` y `availableMethods` duplican la lista de métodos "a mano".
/// - Añadir un transportista nuevo obliga a tocar esta clase en 3 sitios (viola OCP).
/// - Un typo en el String ("expres") compila y falla en runtime.
/// - Mezcla cálculo y presentación (prints dentro de la calculadora).
///

protocol ShippingCost {
    func total(for parcel: Parcel) -> Double?
    var name: String { get }
}


// Cliente "malo": guarda el método elegido como String.
final class CheckoutBad {
    private let quoteService: ShippingQuoteService
    private var currentStrategy: ShippingCost = StandarShipping()
    
    init(strategy: ShippingCost, quoteService: ShippingQuoteService) {
        self.currentStrategy = strategy
        self.quoteService = quoteService
    }
    
    func setStrategy(strategy: ShippingCost) {
        self.currentStrategy = strategy
    }

	func summary(for parcel: Parcel) {
		if let c = currentStrategy.total(for: parcel) {
            print("📦 \(currentStrategy.name): \(String(format: "%.2f", c)) €")
		} else {
            print("📦 \(currentStrategy.name): no disponible")
		}
	}

	func printCheapest(for parcel: Parcel) {
        if let best = quoteService.cheapestOption(for: parcel), let cost = best.total(for: parcel) {
            print("💸 Más barato: \(best.name) (\(String(format: "%.2f", cost)) €)")
		} else {
			print("💸 Ningún método disponible")
		}
	}
}

// MARK: - Demo (debe seguir funcionando tras el refactor)

#Playground {
	let book  = Parcel(weightKg: 1,  distanceKm: 20,  isFragile: false, destinationCountry: "ES")
	let vase  = Parcel(weightKg: 3,  distanceKm: 620, isFragile: true,  destinationCountry: "ES")
	let bike  = Parcel(weightKg: 35, distanceKm: 300, isFragile: false, destinationCountry: "ES")
	let gift  = Parcel(weightKg: 2,  distanceKm: 1500, isFragile: false, destinationCountry: "FR")

    
    let checkout = CheckoutBad(
        strategy: StandarShipping(),
        quoteService: ShippingQuoteService(
            strategies: [
                StandarShipping(),
                ExpressShipping(),
                SameDayShipping(),
                PickupPointShipping(),
                InternationalShipping()
            ]
        )
    )
	print("— Strategy Kata Demo —")
	checkout.summary(for: book)          // 📦 standard: 5.49 €
    checkout.setStrategy(strategy: SameDayShipping())
	checkout.summary(for: book)          // 📦 sameDay: 14.99 €
	checkout.printCheapest(for: book)    // 💸 Más barato: pickupPoint (2.99 €)

    checkout.setStrategy(strategy: ExpressShipping())
	checkout.summary(for: vase)          // 📦 express: 21.79 €
	checkout.printCheapest(for: vase)    // 💸 Más barato: standard (11.49 €)

	checkout.summary(for: bike)          // ⛔️ express: peso máximo 30 kg. + 📦 express: no disponible
	checkout.printCheapest(for: bike)    // 💸 Más barato: standard (22.49 €)

    checkout.setStrategy(strategy: InternationalShipping())
	checkout.summary(for: gift)          // 📦 international: 24.99 €
	checkout.printCheapest(for: gift)    // 💸 Más barato: international (24.99 €)

    checkout.setStrategy(strategy: ExpressShipping())   // typo: compila sin problema 🙃
	checkout.summary(for: gift)          // ❓ Método desconocido: expres + 📦 expres: no disponible
}
