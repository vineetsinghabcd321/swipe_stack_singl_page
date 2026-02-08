# swipe_stack

Swipe Stack — Vertical Carousel Demo
===================================

Short summary
-------------
- A small Flutter demo that shows a vertical, swipeable "bills" carousel.
- Uses static mock JSON bundled in the app (`lib/models`) to demonstrate different UI states (<=2 items and >2 items).
- Focus: simple, reusable widgets (card view, stacked mini-carousel, vertical PageView carousel) and a minimal model layer that parses JSON into Dart objects.

What's included (high level)
----------------------------
- `lib/main.dart` — app entrypoint, boots `BillsSectionDemo`.
- `lib/widgets/bills_section_demo.dart` — main demo screen showing multiple states and two carousel implementations (stacked and PageView-based).
- `lib/widgets/vertical_swipe_carousel.dart` — reusable vertical `PageView` carousel with simple scaling animation and a footer flipper.
- `lib/models/` — model layer and two JSON fixtures:
	- `models.dart` — `BillCard`, `FlipperConfig`, and `Section` classes (JSON → Dart mapping).
	- `small_data.dart` and `large_data.dart` — sample JSON payloads used by the demo.
- `lib/services/mock_api.dart` — thin mock service that simulates network latency, returns parsed `Section`.

Design & architecture
---------------------
This repository is intentionally small and layered for clarity:

- Presentation layer: `lib/widgets/*` contains focused widgets that render models.
- Model layer: `lib/models/*` contains parsing logic for the JSON payloads the widgets consume.
- Service layer: `lib/services/mock_api.dart` acts as an adapter to fetch model instances (here, simulated with local JSON).

No global state-management library is used — widgets are stateful or stateless as needed. The goal is to keep the demo lightweight and easy to reason about.

File-by-file explanations
------------------------

- `lib/main.dart`
	- Boots a `MaterialApp` and sets `BillsSectionDemo` as the `home` widget.
	- Minimal theme setup and disables the debug banner.

- `lib/widgets/bills_section_demo.dart`
	- The primary demo screen. Shows two UI "states":
		1. Small state (`<= 2 items`) — renders cards in a stacked column.
		2. Large state (`> 2 items`) — renders a carousel view using the in-file `StackedVerticalCarousel`.
	- Important elements inside:
		- `_buildStateSection(...)` — draws a titled section with a white container and either small-state stacked cards or the carousel.
		- `_buildSmallStateCards(...)` — renders a vertical list of full-width card rows (each shows logo, title/subtitle, payment button, and status text).
		- `_buildCarouselCards(...)` — shows `StackedVerticalCarousel` (defined in this same file) wrapped to a fixed height.
		- `PaymentButton` — a small stateless widget to keep the payment control's layout stable (text like `Pay ₹200`).
		- `_FlippingText` — a reusable widget that cycles through `FlipperConfig.items` using a `Timer` and `AnimatedSwitcher`.
		- `StackedVerticalCarousel` — an in-file simple carousel that rotates an active index on a timer and visually stacks three small cards (deep→front) using a `Stack` and `Transform.scale` + opacity.
	- Notes:
		- The demo includes gesture handling: vertical drag end triggers the carousel to advance.
		- The UI intentionally separates the list-style top card (with status) and the stacked 3-card visual below (without status), demonstrating two ways to surface the same data.

- `lib/widgets/vertical_swipe_carousel.dart`
	- Reusable widget that provides a vertical `PageView` of `BillCard` instances.
	- Behavior:
		- If `items.length <= 2`, it renders them in a centered column (no heavy page animations).
		- If `items.length > 2`, it uses `PageView.builder` with `scrollDirection: Axis.vertical` and a `PageController(viewportFraction: 0.9)` to create a vertical paging carousel.
		- Each page uses an `AnimatedBuilder` against the `PageController` to compute a `scale` for a subtle zoom effect when the page is centered.
		- The card view shows logo, title, subtitle, payment amount, and a footer text. If a `FlipperConfig` exists, a small footer flipper cycles text.

- `lib/models/models.dart`
	- Contains three classes:
		- `FlipperConfig` — holds `items` (List<String>) and timing fields (`flipDelay`, `flipCount`) and a `finalStage` label.
		- `BillCard` — maps the JSON card structure to typed fields: `id`, `title`, `subTitle`, `paymentAmount`, `footerText`, `autoPayInfo`, `flipperConfig`, `logoUrl`.
		- `Section` — wraps a section title and a list of `BillCard` children. Factory methods `Section.fromSmallData()` and `Section.fromLargeData()` parse `small_data.dart` and `large_data.dart` fixtures respectively.
	- Parsing details:
		- `BillCard.fromJson(...)` expects the card JSON to carry `template_properties.body.*` and reads the common keys used by the demo.
		- `FlipperConfig.fromJson(...)` extracts items from `items` where each element is a map with `text`.

- `lib/models/small_data.dart` and `lib/models/large_data.dart`
	- Two JSON fixtures that mirror how a backend might supply section + card payloads.
	- `small_data.dart` provides 2 cards (suitable for the small-state UI). `large_data.dart` provides 9 cards to exercise the carousel behavior and the flipper configs.

- `lib/services/mock_api.dart`
	- `MockApi.fetchSmallSection()` and `MockApi.fetchLargeSection()` simulate network latency with `Future.delayed(...)` and return `Section.fromSmallData()` / `Section.fromLargeData()`.
	- Useful for wiring up async loading in the UI without requiring an actual backend.

Other project files
-------------------
- `pubspec.yaml` — standard Flutter manifest (declares Flutter SDK and dependencies). The demo intentionally avoids many external packages.
- `android/`, `ios/`, `linux/`, `macos/`, `web/`, `windows/` — platform folders created by `flutter create` (build configs, generated files). The demo uses the standard Flutter project layout.

Runtime behavior and UX notes
---------------------------
- The demo shows two ways to present a list of bills:
	- List / stacked rows for small counts — more information visible per card (status text, autopay info).
	- Carousel for larger counts — focused card with scaling / page animation, compact stacked preview below.
- Some cards include a `flipper_config` in JSON which the UI reads to show rotating promotional or status text using `AnimatedSwitcher` or small timers.

Performance & testing
---------------------
- The code uses only basic Flutter animations (AnimatedSwitcher, Transform, opacity) and a `PageView`. For production, consider:
	- Using `TickerProvider`-driven animations (AnimatedController) if you need more control.
	- Avoid creating many `Timer.periodic` instances; centralize flippers if many cards will flip concurrently.
- There are smoke widget tests in the project scaffold (if present). For profiled frame performance, use Flutter DevTools or integration tests.

How to run locally
-------------------
1. Ensure Flutter is installed and on your PATH.
2. From the project root run:

```bash
flutter pub get
flutter run
```

Run unit/widget tests:

```bash
flutter test
```

Where to look when extending this demo
-------------------------------------
- Add more fields to `BillCard` and update `BillCard.fromJson(...)` in `lib/models/models.dart`.
- Replace `MockApi` with a real HTTP client and map server JSON to the same models.
- Extract the carousel and flipper widgets into separate packages if you want to reuse them across apps.

Notes & caveats
---------------
- Network images in fixtures use remote URLs; when offline they will show the `errorBuilder` fallback.
- Timers used for text flipping are simple and cancel in `dispose()`, but if you have many flippers you may want a shared scheduler.

Files
-----
- See the main demo file at [README.md](README.md) and implementation under `lib/`.

License
-------
This demo contains no license header. Add a license file if you plan to publish or redistribute this code.

----
Generated / updated README by repository analysis.
