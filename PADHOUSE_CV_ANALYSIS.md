# PadHouse — Full-Stack Web Application CV Project Analysis

> **Scope:** Website frontend (`src/`), shared NestJS backend (`padhouse_backend/src/`), and PostgreSQL/Prisma schema (`padhouse_backend/prisma/schema.prisma`) **only**. Mobile-only application code (`padhouse_mobile/`) is excluded.  
> **Verification Baseline:** Every claim, metric, file path, symbol name, and endpoint below was verified directly against the source code. Static type checking passes with zero errors on both frontend (`npm run lint`) and backend (`npx tsc --noEmit`), and all **14 Jest test suites (120/120 unit tests)** in `padhouse_backend` pass.

---

## 1. Verified Technology Stack

| Layer | Verified Technologies & Libraries | Evidence |
| :--- | :--- | :--- |
| **Frontend** | React 19 (`19.0.1`), TypeScript (`7.0.2`), Vite 8 (`8.3.0`), Tailwind CSS v4 (`@tailwindcss/vite` `4.3.3`), Motion (`motion/react` `12.23.24`), Lucide React (`0.546.0`), custom RTL-first CSS design system & custom SVG charts | [package.json](file:///d:/WORK/web/Padhouse/package.json), [vite.config.ts](file:///d:/WORK/web/Padhouse/vite.config.ts), [src/index.css](file:///d:/WORK/web/Padhouse/src/index.css) |
| **Backend** | NestJS 10 (`10.4.15`), TypeScript (`5.7.3`), Node.js, Express (SPA static hosting + proxy), RxJS, `class-validator` / `class-transformer`, Swagger / OpenAPI (`@nestjs/swagger` `8.1.1`) | [padhouse_backend/package.json](file:///d:/WORK/web/Padhouse/padhouse_backend/package.json), [padhouse_backend/src/main.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/main.ts) |
| **Database & ORM** | PostgreSQL 16 (Dockerized), Prisma ORM (`6.2.0`) with **51 models**, **9 enums**, **13 migrations**, raw parameterized SQL (`$queryRaw` / `Prisma.sql`), and row-level locking (`FOR UPDATE`) | [schema.prisma](file:///d:/WORK/web/Padhouse/padhouse_backend/prisma/schema.prisma), [docker-compose.yml](file:///d:/WORK/web/Padhouse/padhouse_backend/docker-compose.yml) |
| **Authentication & Security** | Passport.js + JWT (`@nestjs/jwt` `10.2.0`, 15-minute access tokens + 7-day rotating refresh tokens persisted in DB), `bcrypt` (`5.1.1`), RBAC (`RolesGuard`, 6-role enum), global `ValidationPipe` (`whitelist`, `forbidNonWhitelisted`) | [auth.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/auth/auth.service.ts), [roles.guard.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/common/guards/roles.guard.ts) |
| **AI & Automation** | Google Gemini API (`@google/genai` `2.4.0` — `gemini-2.5-flash` with `gemini-2.5-flash-lite` fallback & structured JSON schema output), optional HMAC-SHA256-signed n8n webhooks (`X-PadHouse-Signature`), in-process scheduled background sweeps (`setInterval`) | [ai.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/ai/ai.service.ts), [ai-inventory.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/ai/ai-inventory.service.ts), [forecast-automation.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/forecasting/forecast-automation.service.ts) |
| **Testing & Tooling** | Jest (`29.7.0`) + `ts-jest` (14 passing unit test suites / 120 tests), Supertest (devDep), ESLint, Prettier, Concurrently | [padhouse_backend/package.json](file:///d:/WORK/web/Padhouse/padhouse_backend/package.json) |

---

## 2. Project Description (CV-Ready Summary)

> Built and engineered **PadHouse**, a full-stack Arabic-first (RTL) e-commerce platform and integrated mini-ERP for iPad accessories in the Palestinian market using React 19, TypeScript, NestJS, Prisma, and PostgreSQL. Beyond a full customer storefront with live geospatial ETA tracking, urgent-crisis delivery handling, and a Gemini-powered shopping assistant that executes real cart and checkout actions, the platform includes a 12-module admin operations suite covering procurement workflows, atomic goods receipts with weighted-average costing, historical COGS profit analytics, and multi-algorithm time-series demand forecasting.

---

## 3. CV Achievement Extraction (Ranked Strongest to Weakest)

### Rank 1 — End-to-End Procurement-to-Inventory Mini-ERP with Concurrency Locking & Weighted-Average Costing
- **Achievement:** Engineered a full B2B procurement lifecycle (Suppliers → Purchase Orders → Goods Receipts → Inventory Valuation) enforcing strict state transitions, row-level concurrency locks, and Weighted Average Cost (WAC) stock updates.
- **Technical Details:**
  - Enforces a 7-state Purchase Order finite state machine (`DRAFT → PENDING_APPROVAL → APPROVED → SENT → PARTIALLY_RECEIVED → RECEIVED`, plus `CANCELLED`) with an immutable `PurchaseOrderStatusHistory` audit log and `Decimal(12, 2)` financial calculations for line discounts, tax, and shipping.
  - Serializes concurrent goods receipts inside `Prisma.$transaction` using PostgreSQL pessimistic locking (`SELECT "id" FROM "PurchaseOrder" WHERE "id" = $1 FOR UPDATE`) to prevent double-receiving or over-receiving against line remainders.
  - Centralizes all stock mutations in `InventoryService.applyVariantDelta()` / `receiveStock()`, computing new Weighted Average Cost (`(prevValue + incomingValue) / newStock`), recording `InventoryMovement` audit entries, synchronizing variant-to-product aggregate stock (`Product.stock`), and invalidating analytics caches.
  - Exposes 12 admin UI views in `AdminPage` including supplier CRUD, PO builder/details/workflow stepper, partial/full goods receipt modal, and purchase analytics.
- **Technologies:** NestJS, Prisma Transactions, PostgreSQL (`FOR UPDATE`, `Decimal`), React 19, TypeScript, Tailwind CSS.
- **CV Value:** Demonstrates senior-level transactional data integrity, concurrency control, ERP state-machine design, and financial precision—rarely seen in portfolio e-commerce apps.
- **Evidence:** [purchase-orders.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/purchase-orders/purchase-orders.service.ts) (`ALLOWED_TRANSITIONS`, `receive`), [inventory.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/inventory/inventory.service.ts) (`receiveStock`, `applyStockDeltaTx`), [purchase-orders.controller.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/purchase-orders/purchase-orders.controller.ts), [suppliers.controller.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/suppliers/suppliers.controller.ts), [AdminPurchaseOrdersPanel.tsx](file:///d:/WORK/web/Padhouse/src/components/admin/AdminPurchaseOrdersPanel.tsx), [AdminGoodsReceiptPanel.tsx](file:///d:/WORK/web/Padhouse/src/components/admin/AdminGoodsReceiptPanel.tsx), [AdminSuppliersPanel.tsx](file:///d:/WORK/web/Padhouse/src/components/admin/AdminSuppliersPanel.tsx).
- **Status:** Implemented (covered by unit tests in `purchase-orders.service.spec.ts`, `purchase-analytics.util.spec.ts`, and `inventory.service.spec.ts`).
- **Confidence:** High.

---

### Rank 2 — Time-Series Demand Forecasting, Walk-Forward Backtesting & Automated Replenishment Engine
- **Achievement:** Designed and implemented a multi-algorithm demand forecasting, stockout-prediction, and safety-stock replenishment system backed by persistent forecast runs and scheduled automation.
- **Technical Details:**
  - Evaluates up to **7 statistical forecasting models** (`MOVING_AVERAGE_7/14/30`, `EXPONENTIAL_SMOOTHING`, `HOLT_TREND`, `WEEKLY_SEASONAL`, `MONTHLY_SEASONAL`) using expanding-window walk-forward validation (`rollingBacktest`, `selectModel`) and selects the lowest-MAE model per product.
  - Generates 7/14/30/60/90-day horizons with 95% prediction intervals (`1.96 * residualSd * sqrt(days)`), computing MAE, RMSE, and WAPE while transparently flagging `INSUFFICIENT_DATA` when `< 28` history days or `< 5` sale days exist.
  - Projects stockout dates (`StockoutPredictionService`) by combining current inventory with incoming approved/sent PO quantities and supplier `leadTimeDays`, classifying products into `CRITICAL` / `HIGH` / `MEDIUM` risk tiers.
  - Computes service-level safety stock ($z \sqrt{L \sigma_d^2 + \bar{d}^2 \sigma_L^2}$), reorder points, and `maxStock`-capped purchase recommendations with admin override and one-click draft PO creation (`ReplenishmentService`).
  - `ForecastAutomationService` runs scheduled forecast sweeps using optimistic concurrency (`updateMany` claiming `lastScheduledForecastAt`) and emits deduplicated stockout, overstock, replenishment, and WAPE accuracy-drop alerts.
- **Technologies:** NestJS, TypeScript, Prisma, PostgreSQL (`DemandForecastRun`, `DemandForecast`, `ForecastProductResult`, `ForecastConfiguration`, `ReplenishmentRecommendation`), custom SVG chart with prediction-interval polygon shading (`AdminDemandForecasting.tsx`).
- **CV Value:** Strong algorithmic engineering and applied statistics integrated end-to-end into business workflows rather than a toy script.
- **Evidence:** [forecasting.util.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/forecasting/forecasting.util.ts), [forecasting.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/forecasting/forecasting.service.ts), [stockout-prediction.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/forecasting/stockout-prediction.service.ts), [replenishment.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/forecasting/replenishment.service.ts), [forecast-automation.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/forecasting/forecast-automation.service.ts), [forecasting.controller.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/forecasting/forecasting.controller.ts) (17 endpoints), [AdminDemandForecasting.tsx](file:///d:/WORK/web/Padhouse/src/components/admin/AdminDemandForecasting.tsx).
- **Status:** Implemented (covered by 5 Jest test suites: `forecasting.util.spec.ts`, `forecasting.service.spec.ts`, `forecasting-dashboard.service.spec.ts`, `replenishment.service.spec.ts`, `stockout.util.spec.ts`). Note: `POST /forecasting/generate` and `PATCH /forecasting/configuration` have API + `adminApi.ts` client wrappers, while the UI panel focuses on viewing/overriding/creating POs.
- **Confidence:** High.

---

### Rank 3 — Server-Side PostgreSQL Financial Analytics with Historical Point-in-Time COGS & TTL Cache Invalidation
- **Achievement:** Built an 8-endpoint executive analytics engine executing parameterized PostgreSQL aggregations for sales trends, best-selling products, inventory valuation, and historical gross-profit accounting.
- **Technical Details:**
  - Resolves Cost of Goods Sold (COGS) per order line from **historical goods-receipt cost layers** (`GoodsReceiptItem.unitCost` weighted average where `GoodsReceipt.receivedAt <= Order.createdAt`) via parameterized `$queryRaw` SQL, rather than retroactively applying current cost.
  - Surfaces **cost coverage percentage** and uncosted-unit data-quality warnings whenever sales lack prior purchase history, preventing fabricated profit margins.
  - Uses identifier-safe sort allow-lists (`SALES_CATEGORY_SORT_SQL`, `PRODUCT_PERFORMANCE_SORT_SQL`, etc.) and an in-process 30-second TTL cache (`AnalyticsCacheService`) automatically invalidated by `OrdersService`, `InventoryService`, and `PurchaseOrdersService` on state-mutating transactions.
  - Frontend dashboards (`AdminSalesAnalytics`, `AdminProfitAnalytics`, `AdminBestSellingProducts`, `AdminInventoryOrdersAnalytics`) compute period-over-period growth safely against zero baselines and render custom responsive SVG visualizations.
- **Technologies:** PostgreSQL (`$queryRaw`, `Prisma.sql`, `date_trunc`, `FILTER`), NestJS, React 19, custom SVG data visualization.
- **CV Value:** Proves real SQL fluency, financial/accounting correctness (point-in-time COGS), and cache-invalidation discipline across write paths.
- **Evidence:** [analytics.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/analytics/analytics.service.ts) (`historicalUnitCostSql`, `profitLineAggregate`), [analytics-cache.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/analytics/analytics-cache.service.ts), [analytics.controller.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/analytics/analytics.controller.ts), [analytics.util.spec.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/analytics/analytics.util.spec.ts), [AdminProfitAnalytics.tsx](file:///d:/WORK/web/Padhouse/src/components/admin/AdminProfitAnalytics.tsx), [AdminSalesAnalytics.tsx](file:///d:/WORK/web/Padhouse/src/components/admin/AdminSalesAnalytics.tsx).
- **Status:** Implemented.
- **Confidence:** High.

---

### Rank 4 — Dual-Domain AI Integration: Action-Executing Customer Copilot & Human-in-the-Loop Procurement AI
- **Achievement:** Implemented two production-guarded Gemini AI workflows: a conversational storefront shopping copilot capable of real cart/checkout mutations, and an admin AI procurement assistant with strict human-approval boundaries and n8n webhook automation.
- **Technical Details:**
  - **Storefront Copilot (`POST /ai/chat` + `AssistantChat.tsx`):** Sends live active catalog + variant IDs in the system prompt and enforces a structured JSON output schema (`AI_DECISION_SCHEMA` via `@google/genai`) to classify intent (`ADD_TO_CART`, `BUY_NOW`, `CHAT_REPLY`), resolve Arabic/English contextual pronouns ("ضيفه", "الأرخص", "it"), ask for missing checkout fields (`city`, `street`, `phone`, or ambiguous variant), and execute real `CartService.addItem()` / `OrdersService.createOrder()` calls. Includes primary + fallback Gemini models (`gemini-2.5-flash` → `gemini-2.5-flash-lite`), a 45s timeout, and a **deterministic Arabic/English keyword + orthographic catalog fallback** when the LLM is unavailable.
  - **Admin Procurement Copilot (`AiInventoryService` + `AdminAiReorderPanel.tsx`):** Deterministically calculates reorder quantities deduplicated against inbound PO quantities, ranks historical vs. candidate suppliers, uses Gemini strictly for Arabic narrative summarization (never allowing the LLM to invent IDs, quantities, or prices), creates **only `DRAFT` POs** (`requiresApproval: true`), and dispatches optional **HMAC-SHA256-signed (`X-PadHouse-Signature`)** n8n webhook events persisted to `AutomationLog`.
  - **Forecasting Tool Schema (`ForecastingAiToolsService`):** Exposes 7 provider-neutral tool definitions and execution routes (`/ai/inventory/forecast-tools`) enforcing explicit confirmation (`confirmed === true`) before draft PO generation.
- **Technologies:** Google Gemini API (`@google/genai`), Structured Outputs (`Type.OBJECT` schema), Node `crypto.createHmac`, n8n Webhooks, NestJS, React 19.
- **CV Value:** Differentiates real, reliable AI systems engineering (structured schemas, deterministic fallbacks, safety guardrails, action execution) from basic ChatGPT-wrapper demos.
- **Evidence:** [ai.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/ai/ai.service.ts), [ai-inventory.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/ai/ai-inventory.service.ts), [forecasting-ai-tools.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/ai/forecasting-ai-tools.service.ts), [ai.controller.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/ai/ai.controller.ts), [AssistantChat.tsx](file:///d:/WORK/web/Padhouse/src/components/AssistantChat.tsx), [AdminAiReorderPanel.tsx](file:///d:/WORK/web/Padhouse/src/components/admin/AdminAiReorderPanel.tsx).
- **Status:** Implemented (verified by `ai-inventory.service.spec.ts` and `forecasting-ai-tools.service.spec.ts`).
- **Confidence:** High.

---

### Rank 5 — Full-Stack Storefront, Checkout, Atomic Order Lifecycle & Palestinian Market Domain Logic
- **Achievement:** Architected a complete NestJS REST API (**22 controllers / 131 endpoints**) and React 19 storefront supporting guest-to-user cart synchronization, transactional checkout, idempotent order cancellation, and localized Palestinian delivery/validation rules.
- **Technical Details:**
  - **Cart & Session Continuity:** Unauthenticated users shop in `localStorage`; on login/registration, `adoptSessionForUser()` merges guest items into the PostgreSQL `Cart`, making the backend cart the single source of truth (`App.tsx`, `CartService`).
  - **Atomic Order Transaction (`OrdersService.createOrder`):** Validates city delivery zone (`GOVERNORATES` / `SHIPPING_FEE_BY_CITY` across 16 Palestinian governorates), normalizes/validates Palestinian phone numbers (`+970`/`00970`/`05x` & landlines), verifies live variant inventory, evaluates coupons (`FIXED`, `PERCENT`, `FREE_SHIPPING` with per-customer & global limits) and gift card balances, awards loyalty points, generates per-item `Warranty` records, decrements stock atomically, clears the cart, and dispatches an `ORDER_CONFIRMATION` notification inside one flow.
  - **Idempotent Cancellation:** Customer/admin cancellation uses an atomic `updateMany` guard (`status: { not: 'CANCELLED' }`) plus a `RETURN_RESTOCK` movement check so concurrent cancellations cannot double-restore stock.
- **Technologies:** NestJS, Prisma `$transaction`, React 19, TypeScript, Swagger/OpenAPI.
- **CV Value:** Demonstrates end-to-end e-commerce business logic, race-condition prevention, and domain-specific localization.
- **Evidence:** [orders.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/orders/orders.service.ts), [cart.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/cart/cart.service.ts), [coupons.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/coupons/coupons.service.ts), [palestine.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/common/data/palestine.ts), [phone.util.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/common/utils/phone.util.ts), [App.tsx](file:///d:/WORK/web/Padhouse/src/App.tsx), [CartAndCheckoutPage.tsx](file:///d:/WORK/web/Padhouse/src/pages/CartAndCheckoutPage.tsx).
- **Status:** Implemented.
- **Confidence:** High.

---

### Rank 6 — Geospatial Courier ETA Calculation, Urgent-Crisis Delivery Handling & Multi-Type Notification System
- **Achievement:** Built an order tracking and delivery exception workflow featuring Haversine-distance ETA computation, "Urgent Crisis" pause/resume state management, and automated abandoned-cart reminders.
- **Technical Details:**
  - `geo.util.ts` resolves city/hub names to coordinates and computes `distanceKm` and `autoEtaMinutes` using the Haversine formula (`AVG_COURIER_SPEED_KMH = 40`, `BASE_HANDLING_MINUTES = 30`), while supporting manual ETA overrides and explicit GPS coordinates.
  - Admins can trigger/resolve an **Urgent Crisis** red-alert state (`POST/DELETE /orders/:id/crisis`) for checkpoints or road closures; during a crisis, customer progress notifications are suppressed and the ETA countdown is paused on `TrackingPage` so inaccurate ETAs are never shown, then automatically recalculated upon resolution.
  - Milestone notifications (`ORDER_APPROACHING` at `<= 20` min, `ORDER_ARRIVED`) use `notifyOnce()` deduplication; `CartReminderService` sweeps idle non-empty carts every 60 seconds and emits one `CART_REMINDER` per idle window after 5 minutes (`reminderSentAt` reset on any cart mutation); `Header` and `AdminPage` poll notifications every 30 seconds.
- **Technologies:** NestJS, TypeScript, Prisma, Haversine math, React 19, Motion animations.
- **CV Value:** Shows thoughtful real-world UX engineering for regional logistics constraints, idempotent background jobs, and cross-role notification pipelines.
- **Evidence:** [geo.util.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/common/utils/geo.util.ts), [orders.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/orders/orders.service.ts) (`updateTracking`, `enableCrisis`, `resolveCrisis`, `notifyOnce`), [cart-reminder.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/cart/cart-reminder.service.ts), [notifications.controller.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/notifications/notifications.controller.ts), [TrackingPage.tsx](file:///d:/WORK/web/Padhouse/src/pages/TrackingPage.tsx), [AdminOrdersPanel.tsx](file:///d:/WORK/web/Padhouse/src/components/admin/AdminOrdersPanel.tsx), [Header.tsx](file:///d:/WORK/web/Padhouse/src/components/Header.tsx).
- **Status:** Implemented (covered by `notifications.service.spec.ts` and `notifications.controller.spec.ts`).
- **Confidence:** High.

---

### Rank 7 — Authentication, Single-Use Refresh Token Rotation, RBAC & SSRF-Hardened Image Proxy
- **Achievement:** Implemented JWT authentication with database-backed refresh-token rotation, role-based access control, single-flight frontend token refresh, and an SSRF-mitigated product image proxy.
- **Technical Details:**
  - **Auth & RBAC:** Issues 15-minute access JWTs and 7-day refresh JWTs (`jti` UUID) stored in `RefreshToken`, revoking old tokens on every `/auth/refresh` call. `RolesGuard` enforces access across 6 roles (`SUPER_ADMIN`, `ADMIN`, `INVENTORY_MANAGER`, `MARKETING_MANAGER`, `STAFF`, `CUSTOMER`).
  - **Frontend Single-Flight Refresh (`apiFetch`):** Concurrent `401` responses share a single `refreshInFlight` promise so only one `/auth/refresh` request executes before retrying failed requests.
  - **SSRF-Hardened Image Proxy (`GET /api/v1/products/image`):** Restricts upstream URLs strictly to `https://padhouse.ps/wp-content/uploads/...` (`www.padhouse.ps`), forbids credentials/non-443 ports, sets `maxRedirects: 0`, enforces an 8 MB payload limit and image MIME allow-list, deduplicates concurrent fetches, and caches up to 48 images in a 24h bounded LRU cache.
- **Technologies:** Passport-JWT, bcrypt, NestJS Guards, Axios, TypeScript Fetch wrapper.
- **CV Value:** Highlights practical application security (token rotation, SSRF prevention, strict DTO whitelisting) and resilient frontend networking.
- **Evidence:** [auth.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/auth/auth.service.ts), [roles.guard.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/common/guards/roles.guard.ts), [main.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/main.ts), [products.service.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/products/products.service.ts) (`fetchProductImage`), [api.ts](file:///d:/WORK/web/Padhouse/src/services/api.ts) (`tryRefresh`, `apiFetch`).
- **Status:** Implemented.
- **Confidence:** High.

---

### Rank 8 — RTL-First Arabic Design System, Orthographic Search & Accessible UI Architecture
- **Achievement:** Built a responsive Arabic (`dir="rtl"`) storefront and admin UI featuring custom orthographic search normalization, keyboard-navigable combobox search, and a reusable component library.
- **Technical Details:**
  - `SearchBar.tsx` performs 1:1 length-preserving Arabic character folding (`أ/إ/آ/ٱ→ا`, `ى/ئ→ي`, `ة→ه`, `ؤ→و`) so matched substrings highlight accurately in original Arabic titles; runs a 220ms debounced hybrid backend + local catalog search with weighted scoring (exact → prefix → substring → SKU → category → iPad compatibility → description) plus same-category suggestions and full ARIA `combobox`/`listbox` keyboard navigation.
  - `ProductsPage.tsx` provides multi-criteria client-side filtering (category, search, price slider, stock toggle, interactive 1–5 star rating filter) and sorting.
  - `ui.tsx` provides `IntersectionObserver` scroll-reveal hooks (`useScrollReveal`), accessible form controls (`Input` with `aria-describedby`/`aria-invalid`), `SkeletonLoader`, `Toast`, `EmptyState`, and `QuantityControl`.
  - `ProductDetailsPage.tsx` integrates real product reviews, verified iPad compatibility chips, back-in-stock guest/user email alerts (`POST /stock-alerts`), recently-viewed tracking, and order-derived "Frequently Bought Together" recommendations.
- **Technologies:** React 19, TypeScript, Tailwind CSS v4, Motion (`motion/react`), ARIA / Web Accessibility.
- **CV Value:** Demonstrates strong frontend craftsmanship, localization depth (Arabic orthography), and accessibility awareness.
- **Evidence:** [SearchBar.tsx](file:///d:/WORK/web/Padhouse/src/components/SearchBar.tsx), [ProductsPage.tsx](file:///d:/WORK/web/Padhouse/src/pages/ProductsPage.tsx), [ProductDetailsPage.tsx](file:///d:/WORK/web/Padhouse/src/pages/ProductDetailsPage.tsx), [PoliciesPage.tsx](file:///d:/WORK/web/Padhouse/src/pages/PoliciesPage.tsx), [ui.tsx](file:///d:/WORK/web/Padhouse/src/components/ui.tsx).
- **Status:** Implemented.
- **Confidence:** High.

---

### Rank 9 — Additional Implemented Backend E-Commerce APIs (Loyalty, Referrals, Bundles, Flash Sales, Recommendations, Warranties)
- **Achievement:** Implemented modular NestJS backend services and REST endpoints for loyalty tiers/point redemption, referral codes, product bundles, time-boxed flash sales, order-based recommendations (`for-you`, `related`, `frequently-bought-together`, `ipad-setup`), and customer warranty tracking.
- **Technical Details:** Services and controllers are registered in `AppModule`, documented in Swagger, and typed in `src/services/api.ts`. However, on the **website UI**, only `frequently-bought-together`, `recently-viewed` (write), `reviews`, `stock-alerts`, `coupons`, and `gift-cards` balance check are actively rendered; `loyalty`, `referrals`, `bundles`, `flash-sales`, `warranties/my`, `for-you`, and `ipad-setup` are **not yet wired into React pages**.
- **Technologies:** NestJS, Prisma, PostgreSQL, Swagger.
- **CV Value:** Worth citing strictly as **backend REST API capabilities** (never as live website UI features).
- **Evidence:** [loyalty.controller.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/loyalty/loyalty.controller.ts), [bundles.controller.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/bundles/bundles.controller.ts), [recommendations.controller.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/recommendations/recommendations.controller.ts), [orders.controller.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/orders/orders.controller.ts#L55-L59), [api.ts](file:///d:/WORK/web/Padhouse/src/services/api.ts#L847-L1004).
- **Status:** Partially Implemented (backend complete; website UI unmounted).
- **Confidence:** High.

---

## 4. Top 5 Technical Strengths Demonstrated by This Project

1. **Transactional & Concurrency Integrity:** Atomic Prisma `$transaction` boundaries paired with PostgreSQL `SELECT ... FOR UPDATE` row locks on goods receipts and atomic `updateMany` guards on order cancellations prevent double-stocking, negative inventory, and race conditions.
2. **Real Financial & Statistical Engineering:** Historical point-in-time COGS calculation from goods-receipt layers (with transparent cost-coverage warnings) and a 7-model time-series forecasting engine with walk-forward backtesting and safety-stock math.
3. **Production-Minded AI Architecture:** Rather than raw LLM text generation, AI endpoints enforce JSON schemas, resolve multi-turn Arabic/English context into real database transactions, degrade to deterministic fallbacks during LLM outages, and lock procurement AI behind a human-approval `DRAFT` boundary.
4. **Domain-Specific Full-Stack Architecture:** Clean NestJS modular separation (**22 modules, 22 controller files / 23 controller classes, 131 endpoints, 51 Prisma models**) paired with custom RTL Arabic search folding, Palestinian city/phone normalization, and crisis-aware delivery tracking.
5. **Testability & Verification Discipline:** Complex pure business logic (forecasting math, stockout prediction, replenishment, analytics formulas, purchase analytics, notifications, products) is isolated into testable utilities and verified by **14 Jest suites / 120 passing unit tests**.

---

## 5. Features That Should NOT Be Mentioned in the CV (or Must Be Qualified)

Do **not** claim these as live or completed website features in interviews or CV bullets:

| Feature / Claim to Avoid | Actual State in Source Code | Evidence |
| :--- | :--- | :--- |
| **Online Payment Gateways (PalPay, Mahfazati, Bank Transfer)** | **Disabled / Planned.** Defined in `PaymentMethod` enum and `PAYMENT_METHODS`, but `enabled: false` for all three; only `CASH_ON_DELIVERY` is active. | [palestine.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/common/data/palestine.ts#L158-L187) |
| **Competitor Price Monitoring & Social Media Analytics / Content Planner** | **Schema-Only / Unimplemented.** Models (`Competitor`, `CompetitorProductMatch`, `CompetitorPriceHistory`, `CompetitorPromotion`, `SocialAccount`, `SocialAnalyticsSnapshot`, `ContentCalendarItem`, `AuditLog`) exist in `schema.prisma` (and Meta tokens in `.env.example`), with **zero** backend modules, controllers, or UI. | [schema.prisma](file:///d:/WORK/web/Padhouse/padhouse_backend/prisma/schema.prisma#L508-L631) |
| **WebSockets / Server-Sent Events / Firebase Push Notifications** | **Not Implemented on Website.** Notification bells in `Header.tsx` and `AdminPage.tsx` use **30-second HTTP polling** (`setInterval(..., 30_000)`). `FIREBASE_*` only appears in `.env.example` with no Firebase SDK installed. | [Header.tsx](file:///d:/WORK/web/Padhouse/src/components/Header.tsx#L115), [AdminPage.tsx](file:///d:/WORK/web/Padhouse/src/pages/AdminPage.tsx#L150) |
| **Website UI for Loyalty Points, Referrals, Bundles, Flash Sales, Warranties & iPad Setup Builder** | **Backend API Only.** Endpoints and `src/services/api.ts` helpers exist, but no React page renders or calls them (homepage bundle card is a hardcoded 2-product promo, not `/bundles`). | [api.ts](file:///d:/WORK/web/Padhouse/src/services/api.ts#L915-L998), [HomePage.tsx](file:///d:/WORK/web/Padhouse/src/pages/HomePage.tsx#L236-L293) |
| **Contact Form & Newsletter Subscription Backend** | **UI-Only Stubs.** Contact form simulates submission with `window.setTimeout(..., 700)` and newsletter triggers `window.alert(...)`; neither calls a backend endpoint. | [StaticPages.tsx](file:///d:/WORK/web/Padhouse/src/pages/StaticPages.tsx#L102-L106), [HomePage.tsx](file:///d:/WORK/web/Padhouse/src/pages/HomePage.tsx#L383-L386) |
| **URL-Based SPA Routing / Deep-Link Browser History** | **State-Based Routing Only.** `App.tsx` switches views via `activePage` React state without `react-router-dom` or URL path syncing. | [App.tsx](file:///d:/WORK/web/Padhouse/src/App.tsx#L96-L121) |
| **Automated End-to-End (E2E) / Frontend Test Coverage** | **Unit Tests Only (Backend).** Backend has 120 passing Jest unit tests; `test/jest-e2e.json` script exists in `package.json`, and frontend has no automated Vitest/Playwright test suite. | [padhouse_backend/package.json](file:///d:/WORK/web/Padhouse/padhouse_backend/package.json) |
| **Production-Hardened Auth / CORS Defaults** | **Development Defaults Present.** `main.ts` sets `enableCors({ origin: true })`, `AdminSeederService` seeds `admin@gmail.com / 123456789`, and `AuthPage.tsx` includes a quick-fill dev helper button. Frame auth around JWT rotation & RBAC rather than claiming production hardening. | [main.ts](file:///d:/WORK/web/Padhouse/padhouse_backend/src/main.ts#L27-L32), [AuthPage.tsx](file:///d:/WORK/web/Padhouse/src/pages/AuthPage.tsx#L155-L172) |

---

## 6. Proposed CV Versions

### Version A — Concise CV (4 Bullet Points, ATS-Friendly)

- **Architected a full-stack e-commerce platform and mini-ERP (PadHouse)** using **React 19, TypeScript, Tailwind CSS v4, NestJS, Prisma, and PostgreSQL** (51 database models, 22 NestJS controller files / 131 REST endpoints), powering both an RTL Arabic storefront and a 12-section admin operations dashboard.
- **Built an end-to-end procurement and inventory system** featuring a 7-state purchase-order workflow, pessimistic row-level locking (`SELECT ... FOR UPDATE`) for partial/full goods receipts, Weighted Average Cost (WAC) valuation, and PostgreSQL historical-COGS profit analytics with TTL cache invalidation.
- **Developed a multi-algorithm demand forecasting and replenishment engine** implementing 7 statistical time-series models with walk-forward backtesting (MAE/RMSE/WAPE), stockout date prediction, safety-stock calculations, and scheduled automation alerts, verified by 120 Jest unit tests across 14 suites.
- **Integrated Google Gemini AI workflows** for a structured-output Arabic shopping assistant that executes real cart and checkout actions (with deterministic catalog fallback) and an admin reorder copilot that drafts approval-gated purchase orders and dispatches HMAC-SHA256-signed n8n webhooks.

---

### Version B — Detailed Technical CV (7 Bullet Points)

- **Full-Stack Architecture & Storefront Engineering:** Designed and built **PadHouse** using **React 19, TypeScript, Vite 8, Tailwind CSS v4, NestJS 10, Prisma 6, and PostgreSQL 16** across 10 storefront/admin pages, 22 admin ERP components, 51 Prisma models, and 131 Swagger-documented REST endpoints, including guest-to-authenticated cart merging and 1:1 length-preserving Arabic orthographic search normalization.
- **Transactional Checkout & Localized Logistics:** Implemented atomic Prisma `$transaction` order placement with Palestinian governorate shipping quotes, phone normalization, coupon/gift-card validation, idempotent order cancellation with stock restoration, Haversine-distance courier ETA calculation, and an "Urgent Crisis" delivery pause/resume workflow.
- **Procurement State Machine & Concurrency Control:** Engineered supplier management, a 7-state Purchase Order finite state machine with immutable audit trails, and Goods Receipt processing serialized via PostgreSQL `SELECT ... FOR UPDATE` locks, recalculating variant Weighted Average Cost (WAC) and syncing aggregate product stock.
- **PostgreSQL Financial & Profit Analytics:** Built 8 server-side analytics endpoints using parameterized raw SQL (`$queryRaw`) to compute point-in-time historical COGS from goods-receipt layers, report cost-coverage data-quality warnings, and accelerate reads via a mutation-invalidated 30-second TTL cache.
- **Time-Series Demand Forecasting & Replenishment:** Implemented 7 forecasting algorithms (Moving Averages, Exponential Smoothing, Holt's Trend, Weekly/Monthly Seasonal) with expanding-window walk-forward validation, 7–90 day prediction intervals, stockout risk classification, service-level safety-stock optimization, and scheduled automation sweeps.
- **Production-Guarded AI Copilots & Workflow Automation:** Built a Gemini (`gemini-2.5-flash` / `flash-lite` fallback) shopping assistant using structured JSON schemas to resolve multi-turn Arabic references into live cart/order operations with a deterministic fallback, alongside an admin reorder copilot that generates `DRAFT`-only POs and fires HMAC-SHA256-signed n8n webhooks logged to `AutomationLog`.
- **Authentication, Security & Testing:** Secured the API with bcrypt hashing, 15-minute JWTs + 7-day single-use rotating refresh tokens, 6-role RBAC guards, strict DTO validation, an SSRF-mitigated product image proxy (origin/redirect/MIME allow-listing + bounded LRU cache), and 14 passing Jest unit test suites (120 tests).

---

## 7. Interview Questions You Should Prepare to Answer

1. **Concurrency & Procurement Integrity:**  
   *Q: How do you prevent two warehouse admins from receiving the same purchase order line simultaneously and corrupting inventory?*  
   **Prepare to explain:** `PurchaseOrdersService.receive()` runs inside `prisma.$transaction` and executes `SELECT "id" FROM "PurchaseOrder" WHERE "id" = $1 FOR UPDATE` to acquire a row-level lock before checking remaining quantities, creating `GoodsReceipt` rows, and calling `InventoryService.receiveStock()`.

2. **Financial Accounting (WAC vs. Historical COGS):**  
   *Q: Why did you separate `Inventory.costPrice` (Weighted Average Cost) from historical COGS in `AnalyticsService.profit()`?*  
   **Prepare to explain:** Using today's `Inventory.costPrice` retroactively distorts past profit margins whenever supplier prices change. `AnalyticsService.historicalUnitCostSql()` computes the weighted-average unit cost from `GoodsReceiptItem` rows where `gr."receivedAt" <= o."createdAt"`, and surfaces `costCoveragePct` / `uncostedUnits` instead of fabricating margins for uncosted sales.

3. **Demand Forecasting & Data Leakage:**  
   *Q: How do you select the best forecasting model per product without overfitting or leaking future sales?*  
   **Prepare to explain:** `selectModel()` and `rollingBacktest()` in `forecasting.util.ts` use an expanding-window walk-forward validation loop where each 1-step-ahead prediction sees only `history.slice(0, target)` strictly prior to `target`, scoring candidates by MAE/RMSE/WAPE and enforcing minimum history thresholds (28 days total, 5 distinct sale days).

4. **AI Reliability & Safety Guardrails:**  
   *Q: What happens if the Gemini API returns malformed output, invents a product ID, times out, or goes down during customer chat? And how do you stop the procurement AI from placing unauthorized orders?*  
   **Prepare to explain:** `AiService` enforces `AI_DECISION_SCHEMA` structured JSON output, validates returned `productId`/`variantId` against the live DB catalog (falling back to token matching if omitted), applies a 45s timeout + fallback model (`gemini-2.5-flash-lite`), and degrades to `buildFallbackDecision()` for deterministic Arabic catalog answers. On the admin side, `AiInventoryService` uses deterministic SQL/inventory math for numbers and restricts creation to `PurchaseOrdersService.create()` (`status = DRAFT`, `requiresApproval: true`).

5. **Caching & Notification Tradeoffs:**  
   *Q: What are the limitations of your in-memory `AnalyticsCacheService` and 30-second notification polling if PadHouse scales to multiple backend instances?*  
   **Prepare to explain:** Both the in-process `Map` cache (`AnalyticsCacheService`) and `setInterval`-based background timers (`CartReminderService`, `ForecastAutomationService`) assume a single-instance Node deployment; horizontal scaling would require migrating cache invalidation to Redis, moving scheduled jobs to a distributed queue/cron lock (e.g., BullMQ), and replacing 30s HTTP polling with WebSockets or SSE.

6. **Auth & Cart Synchronization:**  
   *Q: How does guest cart persistence work seamlessly when a user logs in, and how does the frontend handle expired JWTs during concurrent API calls?*  
   **Prepare to explain:** Guest carts live in `localStorage` (`App.tsx`) and are replayed into `POST /cart/items` via `adoptSessionForUser()` upon login before syncing the authoritative server cart. On `401`, `apiFetch()` in `api.ts` uses a shared `refreshInFlight` promise so concurrent requests coalesce onto a single `/auth/refresh` rotation call instead of triggering multiple token revocations.

7. **Security Hygiene (Honest Gap Question):**  
   *Q: If you were deploying this to production tomorrow, what security adjustments would you make first?*  
   **Prepare to explain:** Remove the dev `admin@gmail.com / 123456789` quick-fill badge from `AuthPage.tsx` and the hardcoded bootstrap password in `AdminSeederService`, restrict `enableCors({ origin: true })` in `main.ts` to explicit production origins, and move JWT/refresh secrets strictly to required environment variables without dev fallbacks.
