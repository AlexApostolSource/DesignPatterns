# DesignPatterns

Patrones de diseño del GoF implementados en Swift, y katas para aplicarlos refactorizando código con problemas reales de SOLID.

Es un repositorio de estudio: los ejemplos son cortos y buscan que se entienda la idea, no servir como librería.

## Patrones

### Creacionales

| Patrón | Ejemplo |
| --- | --- |
| [Abstract Factory](Sources/DesignPatterns/Creational/AbstractFactory/AbstractFactory.swift) | Fábricas que crean las salas y máquinas de un gimnasio estándar o premium |
| [Builder](Sources/DesignPatterns/Creational/Builder/Builder.swift) | Construcción de una casa por pasos, con un director |
| [Factory Method](Sources/DesignPatterns/Creational/FactoryMethod/FactoryMethod.swift) | Logística que no sabe si reparte en camión o en barco |
| [Prototype](Sources/DesignPatterns/Creational/Prototype/Prototype.swift) | Copias de una configuración de red, comparando `class` y `struct` |
| [Singleton](Sources/DesignPatterns/Creational/Singleton/Singleton.swift) | Pendiente |

### Estructurales

| Patrón | Ejemplo |
| --- | --- |
| [Adapter](Sources/DesignPatterns/Structural/Adapter/Adapter.swift) | Un SDK de configuración remota (simulado) detrás de un protocolo propio |
| [Bridge](Sources/DesignPatterns/Structural/Bridge/Bridge.swift) | Flujos de login separados de los proveedores de autenticación |
| [Composite](Sources/DesignPatterns/Structural/Composite/Composite.swift) | Pedidos que contienen productos u otros pedidos |
| [Decorator](Sources/DesignPatterns/Structural/Decorator/Decorator.swift) | Notificaciones que suman canales: SMS, email y Slack |
| [Facade](Sources/DesignPatterns/Structural/Facade/Facade.swift) | Un `actor` que oculta la carga inicial de la app |
| [Proxy](Sources/DesignPatterns/Structural/Proxy/Proxy.swift) | Conexión SSE que se abre una vez y se reutiliza |

## Katas

Cada kata parte de un antiejemplo y tiene un enunciado con qué corregir y qué patrones aplicar. Están en la app de ejemplo, dentro de [`Katas`](Sources/ShowCase/DesignPatternsShowCase/DesignPatternsShowCase/Katas).

| Kata | Qué se practica | Estado |
| --- | --- | --- |
| [1. Massive View Controller](Sources/ShowCase/DesignPatternsShowCase/DesignPatternsShowCase/Katas/Kata1_MassiveViewController/Kata1Readme.md) | SRP, Facade, Adapter | Refactorizada |
| [2. Precios con `switch`](Sources/ShowCase/DesignPatternsShowCase/DesignPatternsShowCase/Katas/Kata2_PricingSwitch/Kata2Readme.md) | OCP, Decorator o Composite, Adapter | Refactorizada |
| [3. Stores y herencia](Sources/ShowCase/DesignPatternsShowCase/DesignPatternsShowCase/Katas/Kata3_LSP_Stores/Kata3Readme.md) | LSP, Proxy, Adapter | Refactorizada |
| [4. Protocolo «Dios»](Sources/ShowCase/DesignPatternsShowCase/DesignPatternsShowCase/Katas/Kata4_PokemonGodProtocol/Kata4Readme.md) | ISP, Bridge, Adapter | En curso |
| [5. View model acoplado](Sources/ShowCase/DesignPatternsShowCase/DesignPatternsShowCase/Katas/Kata5_OpenMeteo_BadVM/Kata5Readme.md) | DIP, Abstract Factory, Builder, Adapter | Pendiente |
| [6. Servicio espagueti](Sources/ShowCase/DesignPatternsShowCase/DesignPatternsShowCase/Katas/Kata6_SpaceX_Spaghetti/Kata6Readme.md) | SRP, DIP, Facade, Adapter, Proxy | Pendiente |

## Cómo usarlo

```bash
git clone https://github.com/AlexApostolSource/DesignPatterns.git
cd DesignPatterns
swift test
```

Necesitas Swift 6.1 o posterior y un Xcode que incluya el módulo `Playgrounds` (Xcode 26), que usa el ejemplo de Decorator.

La app de las katas usa [NetworkLayer](https://github.com/AlexApostolSource/NetworkLayer) como paquete local. Si Xcode no lo encuentra, clónalo y corrige su ruta en el proyecto.
