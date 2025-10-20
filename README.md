# Trade Market

A Flutter application for viewing and managing trading portfolios and market data.

---

## Quick Start

```bash
# 1. Check versions
flutter --version
dart --version

# 2. Install dependencies
flutter pub get

# 3. Generate localization files
flutter gen-l10n

# 4. Run the app
flutter run -d ios   # or -d android

# 5. Run tests
flutter test --reporter expanded


# Architecture Overview

## Layers

| Layer | Description |
|-------|--------------|
| **presentation** | Flutter UI layer (widgets, screens, routing). Calls Cubits. |
| **application** | Business logic layer – contains Cubits and manages state. |
| **domain** | Pure data layer – models, entities, and repository contracts. |
| **infrastructure** | Implements repository contracts, adapters, and services. |
| **core** | Shared utilities, extensions, and base classes. |

---# trade_market
