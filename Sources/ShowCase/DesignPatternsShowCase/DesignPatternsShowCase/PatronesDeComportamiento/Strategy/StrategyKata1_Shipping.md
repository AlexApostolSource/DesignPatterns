# Kata: Strategy Pattern (GoF) — Calculadora de envíos

Contexto
Tienes un checkout de una tienda online. El usuario elige cómo enviar su paquete (standard, express, sameDay, pickupPoint, international) y la app muestra el precio. También hay una opción "¿cuál es el más barato?" que compara todos los métodos.

Código actual (malo)
- `ShippingCalculatorBad.cost(for:method:)` es un switch gigante sobre un `String`.
- Cada rama mezcla dos responsabilidades: **¿está disponible?** (peso, distancia, país) y **¿cuánto cuesta?**.
- El recargo por frágil está repetido en cada rama con valores distintos.
- La lista de métodos está duplicada a mano en `availableMethods` y `cheapestOption`.
- Un typo (`"expres"`) compila sin problemas y falla en runtime.
- La calculadora imprime: al pedir el más barato se "ensucia" la consola con los `⛔️` de todos los métodos descartados.
- Añadir un transportista nuevo obliga a modificar la clase en 3 sitios (viola Open/Closed).

Objetivo
Refactoriza aplicando el patrón Strategy para:
- Encapsular cada algoritmo de cálculo en su propio tipo.
- Poder cambiar la estrategia del checkout en runtime sin `if`/`switch`.
- Poder añadir un método de envío nuevo **sin tocar** la calculadora ni el checkout.

Criterios de aceptación
- Protocolo de estrategia, por ejemplo:
  ```swift
  protocol ShippingStrategy {
      var name: String { get }
      func cost(for parcel: Parcel) -> Result<Double, ShippingError>
  }
  ```
  (o `Double?`, o `throws` — decide tú y justifícalo).
- Estrategias concretas: `StandardShipping`, `ExpressShipping`, `SameDayShipping`, `PickupPointShipping`, `InternationalShipping`.
- Contexto `Checkout` que recibe la estrategia por inyección (init o propiedad) y solo la invoca.
- `cheapestOption` trabaja sobre una colección `[ShippingStrategy]` inyectada, no sobre una lista de Strings.
- Desaparecen los Strings mágicos: elegir `"expres"` ya no debe compilar.
- Ninguna estrategia hace `print`. La presentación vive en el `Checkout` (cliente).
- Los precios del #Playground son los mismos que antes:
  ```
  📦 standard: 5.49 €
  📦 sameDay: 14.99 €
  💸 Más barato: pickupPoint (2.99 €)
  📦 express: 21.79 €
  💸 Más barato: standard (11.49 €)
  📦 express: no disponible (peso máximo 30 kg)
  💸 Más barato: standard (22.49 €)
  📦 international: 24.99 €
  💸 Más barato: international (24.99 €)
  ```
  (Los `⛔️` intermedios de `printCheapest` deben desaparecer; el motivo de "no disponible" lo muestra el cliente a partir del error.)

Restricciones
- Las estrategias deben ser sin estado (o inmutables): se pueden compartir entre checkouts.
- No uses un `enum` con un `switch` que haga el cálculo: eso es el mismo código malo con otro disfraz. Un enum solo para *construir* estrategias está permitido si lo justificas.
- No uses herencia de clases para las estrategias; protocolo + structs.

Pasos sugeridos
1) Escribe tests (Swift Testing) que fijen los precios actuales de cada método antes de tocar nada.
2) Define `ShippingStrategy` y `ShippingError`.
3) Extrae cada rama del switch a su estrategia concreta.
4) Crea `Checkout` con la estrategia inyectada y `ShippingQuoteService` (o similar) con `cheapestOption(for:)` sobre `[ShippingStrategy]`.
5) Mueve los prints al cliente y verifica el #Playground.

Retos opcionales
- **Recargo por frágil como decorador**: saca el `+2/+5/+4` a un `FragileSurcharge(wrapping: strategy, amount:)`. ¿Qué ventaja tiene frente a meterlo en cada estrategia?
- **Strategy con closures**: implementa una versión alternativa donde la estrategia es `(Parcel) -> Result<Double, ShippingError>`. ¿Cuándo preferirías closures frente a un protocolo?
- **Nuevo transportista "Drone"**: 7.99 €, máx 2 kg, máx 15 km, nada frágil. Añádelo sin modificar ningún archivo existente salvo el Playground.
- **Estrategia de selección**: además de "más barato", añade "más rápido" (cada estrategia expone `estimatedDays`). Fíjate en que el *criterio de selección* es a su vez otra Strategy.
- Combínalo con la kata de State: un pedido "pagado" permite cambiar de estrategia, uno "enviado" no.

Qué entregar
- Código refactorizado (mismo archivo o nuevos).
- Tests con Swift Testing para cada estrategia y para `cheapestOption`.

Cómo ejecutar
- Compila y ejecuta el #Playground de StrategyKata1_Shipping.swift.
- Compara el output antes y después del refactor.
