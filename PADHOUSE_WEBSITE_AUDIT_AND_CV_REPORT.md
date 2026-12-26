# PadHouse — Full-Stack Website Audit & CV Achievement Report

**Audit Scope:** PadHouse Web Application (`src/`) and Shared Backend API & Database (`padhouse_backend/`, `prisma/schema.prisma`)  
**Audit Type:** Read-Only Source-Code & Architecture Audit  
**Exclusion Notice:** The sibling Flutter mobile application (`padhouse_mobile/`) was **strictly excluded** from this audit. Where the backend/database is shared between the website and mobile app, only website-consumed paths and shared infrastructure boundaries are documented.

---

## 1. Executive Summary

PadHouse is a full-stack Arabic-first (RTL) e-commerce web platform and mini-ERP system built for selling iPad accessories in the Palestinian market. The system pairs a **React 19 + TypeScript + Vite 8 + Tailwind CSS v4** storefront and administrative console (`src/`) with a **NestJS 10 + Prisma 6 + PostgreSQL 16** modular monolith backend (`padhouse_backend/src/`).

Unlike typical portfolio e-commerce clones, the backend and admin dashboard implement substantial operational and analytical depth:
- **Transactional E-Commerce Core:** Variant-level inventory ledger (`Inventory` + `InventoryMovement`), atomic checkout (`OrdersService.createOrder`), order cancellation with idempotent stock restoration, coupon evaluation, gift-card balance consumption, and automated warranty issuance.
- **Palestinian Market Domain Logic:** Governorate/city-based shipping fee resolution (`GOVERNORATES`, `SHIPPING_FEE_BY_CITY`), Palestinian phone normalization/validation, Haversine distance-based courier ETA estimation, and an **"Urgent Crisis"** delivery delay state (checkpoints/road closures) that pauses customer-facing ETAs and triggers targeted alerts.
- **Mini-ERP Procurement & Costing:** Full supplier directory, purchase order state machine (`DRAFT → PENDING_APPROVAL → APPROVED → SENT → PARTIALLY_RECEIVED → RECEIVED | CANCELLED`) protected by `SELECT ... FOR UPDATE` row locking, partial goods receipts (`GoodsReceipt`), and **Weighted Average Cost (WAC)** inventory valuation.
- **Server-Side Financial Analytics & Time-Series Demand Forecasting:** Parameterized PostgreSQL aggregations (`AnalyticsService`) computing Gross Sales → Net Sales → Historical-Layer COGS → Gross Profit, alongside a statistical demand forecasting engine (`ForecastingService` evaluating 7/14/30-day moving averages, exponential smoothing, Holt trend, and seasonality via walk-forward backtesting).
- **Real AI & Workflow Integrations:** A conversational shopping assistant (`POST /api/v1/ai/chat`) powered by **Google Gemini (`@google/genai`)** with structured JSON schema output, fallback model retry, and deterministic catalog fallback; plus an AI inventory reorder advisor (`AiInventoryService`) that generates **advisory-only `DRAFT` purchase orders** and dispatches HMAC-SHA256 signed webhooks to **n8n**.

**Key Audit Findings & Gaps:**
1. **Critical Security Risks:** Hardcoded default admin credentials are displayed in an auto-fill button on the public login page (`src/pages/AuthPage.tsx`) and unconditionally re-applied on every backend startup (`AdminSeederService`); JWT signing/verification also falls back to hardcoded strings when `JWT_SECRET` / `JWT_REFRESH_SECRET` env vars are absent.
2. **Website vs. Backend Surface Gap:** The backend exposes **131 endpoints** across **22 controllers** and **51 Prisma models**, yet several backend modules (loyalty, referrals, bundles, flash sales, personalized/iPad-setup recommendations, warranties page, coupon/gift-card/user admin CRUD, and competitor/social-media schema models) have **no active UI** on the website—some have unused client wrappers in `src/services/api.ts`, while others are backend/schema-only.
3. **Unimplemented Env Integrations:** `.env.example` lists Supabase Storage, Meta Graph API, and Firebase Cloud Messaging variables, and `Footer.tsx` advertises PalPay and Bank Transfer, but source inspection confirms **none of those SDKs or payment gateways are implemented in code** (only Cash on Delivery is enabled).
4. **Operational Gaps on Web Admin:** `AdminOrdersPanel` manages tracking/ETA/crisis states but lacks order status transition buttons (`PATCH /orders/:id/status`), `AdminProductFormModal` omits `descriptionEn` and category dropdown/image/variant creation (causing validation or add-to-cart issues on newly created products), and non-`ADMIN` staff roles (`INVENTORY_MANAGER`, `MARKETING_MANAGER`) are mapped to `customer` on the frontend.

---

## 2. Project Overview

- **Domain:** Specialized Palestinian iPad accessories e-commerce store ("بادهاوس — PadHouse").
- **Primary Language & Direction:** Arabic (`lang="ar"`, `dir="rtl"` in `index.html` and `src/App.tsx`), with bilingual product fields (`nameAr`/`nameEn`, `descriptionAr`/`descriptionEn`) in the database and English labels on the Demand Forecasting dashboard tab.
- **Currency:** Israeli New Shekel (`ILS` / `₪`).
- **Seeded Catalog:** 21 official products across 6 categories (`cat_pens`, `cat_cases`, `cat_keyboards`, `cat_stands`, `cat_chargers`, `cat_others`) loaded via `padhouse_backend/prisma/seed.ts` and `padhouse_backend/prisma/raw_products.json`.
- **Shared Infrastructure Boundary:**
  - `padhouse_backend/` and its PostgreSQL database are explicitly designed as a shared API for both the web application (`src/`) and the sibling Flutter mobile app (`padhouse_mobile/`, excluded from audit).
  - Shared backend mechanisms explicitly documented in code comments include unified cart persistence (`Cart` / `CartItem`), order status contracts (`GET /api/v1/orders/statuses`), Palestinian delivery zones (`palestine.ts`), product normalization (`product.mapper.ts`), and customer notification feeds (`GET /api/v1/notifications/my`).

---

## 3. Verified Technology Stack

Every entry below was verified directly from `package.json`, `padhouse_backend/package.json`, `vite.config.ts`, `tsconfig.json`, and source imports.

| Layer | Technology / Library | Version (Manifest) | Verified Usage in Website / Backend |
| :--- | :--- | :--- | :--- |
| **Frontend Framework** | React + React DOM | `^19.0.1` | SPA rendered from `src/main.tsx` and `src/App.tsx` |
| **Frontend Language** | TypeScript | `^7.0.2` (root `devDependencies`) | Strict bundled compilation via `tsc --noEmit` |
| **Build Tool & Dev Server** | Vite + `@vitejs/plugin-react` | `^8.3.0` / `^6.1.1` | Dev server on port `3000`, `/api` proxy to `localhost:4000` |
| **Styling & Motion** | Tailwind CSS v4 (`@tailwindcss/vite`) + `motion` + `lucide-react` | `^4.3.3` / `^12.23.24` / `^0.546.0` | CSS theme tokens in `src/index.css`, RTL layout, UI animations |
| **Backend Framework** | NestJS (`@nestjs/core`, `@nestjs/common`, `@nestjs/platform-express`) | `^10.4.15` | Modular REST API in `padhouse_backend/src/` (port `4000`) |
| **Backend Language** | TypeScript | `^5.7.3` | Compiled via Nest CLI / `tsc` |
| **Database & ORM** | PostgreSQL + Prisma (`@prisma/client`, `prisma`) | `postgres:16-alpine` (Docker) / `^6.2.0` | `padhouse_backend/prisma/schema.prisma` (51 models, 9 enums) |
| **API Validation & Docs** | `class-validator`, `class-transformer`, `@nestjs/swagger` | `^0.14.1` / `^0.5.1` / `^8.1.1` | Global `ValidationPipe` (`whitelist: true`, `forbidNonWhitelisted: true`), Swagger at `/api/docs` |
| **Authentication** | `@nestjs/jwt`, `@nestjs/passport`, `passport-jwt`, `bcrypt` | `^10.2.0` / `^10.0.3` / `^4.0.1` / `^5.1.1` | 15m JWT access tokens + 7d DB-backed rotating refresh tokens |
| **AI Integration** | Google GenAI SDK (`@google/genai`) | `^2.4.0` | Used in backend `AiService` and `AiInventoryService` (`gemini-2.5-flash` + `gemini-2.5-flash-lite` fallback) |
| **HTTP Client (Backend)** | `axios` + Node `fetch` | `^1.7.9` | `axios` for product image proxy (`ProductsService`); `fetch` for n8n webhook (`AiInventoryService`) |
| **Testing** | Jest + `ts-jest` + `supertest` | `^29.7.0` / `^29.2.5` / `^7.0.0` | 14 backend unit spec suites (`120` tests); no automated frontend tests |
| **Deployment / Tooling** | Express static serving (`padhouse_backend/src/main.ts`), Docker Compose, Vite Preview | Express `^4.21.2` | Unified backend static SPA serving (`public/`) + Render preview host allowlist (`vite.config.ts`) |

**Unused Dependencies Observed:**
- Root `package.json` includes `express` (`^4.21.2`) and `@google/genai` (`^2.4.0`), neither of which is imported in `src/` (leftover from an earlier template; Gemini is called securely from `padhouse_backend/` instead).
- `padhouse_backend/package.json` includes `better-sqlite3` (`^13.2.0`) in `devDependencies` alongside legacy `prisma/dev.db*` SQLite backups from before PostgreSQL migration.

---

## 4. Website Architecture

### Architectural Pattern
The system follows a **Decoupled Client-Server Architecture** composed of:
1. **Frontend SPA (`src/`):** A stateful React 19 single-page application using **state-driven view switching** (`activePage` state in `src/App.tsx` rather than `react-router-dom`) and a dedicated API service layer (`src/services/api.ts` for storefront/customer operations and `src/services/adminApi.ts` for admin ERP/analytics operations).
2. **Modular Monolith Backend (`padhouse_backend/src/`):** Organized into **22 domain modules** under NestJS (`Module → Controller → Service → PrismaService`), using DTOs with `class-validator` decorators at API boundaries and shared utilities/guards under `src/common/`.

### Frontend–Backend–Database Communication
```
[React 19 SPA (src/)]
   ├── Storefront & Customer Calls (src/services/api.ts)
   └── Admin ERP & Analytics Calls (src/services/adminApi.ts)
          │
          │ HTTP JSON over `/api/v1/*`
          │ (Bearer JWT + automatic 401 refresh via `tryRefresh()`)
          ▼
[NestJS REST API (padhouse_backend/src/main.ts, port 4000)]
   ├── Global Prefix: `/api/v1` | Swagger: `/api/docs`
   ├── ValidationPipe (whitelist + forbidNonWhitelisted + transform)
   ├── Guards: JwtAuthGuard, OptionalJwtAuthGuard, RolesGuard
   ├── 22 Domain Modules (Controllers -> Services)
   ├── Background Timers: CartReminderService (60s), ForecastAutomationService (60s)
   └── Static Frontend Serving: `express.static(public/)` + SPA fallback
          │
          ├──► [PostgreSQL 16 via Prisma ORM (51 models)]
          ├──► [Google Gemini API (@google/genai)]
          └──► [n8n Webhook (optional, HMAC-SHA256)]
```

### State Management & Token Handling
- **No external state library** (no Redux, Zustand, or React Query): `src/App.tsx` holds top-level `products`, `cart`, `wishlistIds`, `orders`, `currentUser`, and `activePage` in React `useState`, persisted to `localStorage` (`padhouse_cart_v3`, `padhouse_wishlist_v3`, `padhouse_orders_v3`, `padhouse_current_user_v2`).
- **Dual Cart Strategy:** Guest carts live in `localStorage`; upon login/registration, `adoptSessionForUser()` replays guest cart lines into `POST /api/v1/cart/items` and synchronizes with the shared PostgreSQL cart.
- **Session Refresh:** `apiFetch()` in `src/services/api.ts` stores `accessToken` and `refreshToken` in `localStorage` and uses an in-flight lock (`refreshInFlight`) to coalesce concurrent `401` refreshes against `POST /api/v1/auth/refresh`.
- **File & Image Handling:** There is **no file/image upload endpoint** (`Multer` / Supabase Storage is not implemented). Product images are stored as URL strings in `ProductImage` and fetched either directly or via the allowlisted image proxy `GET /api/v1/products/image?url=...` (restricted to `https://padhouse.ps/wp-content/uploads/*`).

---

## 5. Customer-facing E-commerce Features

| Feature | Status | Frontend Files | Backend Endpoints / Services | DB Models | Technical Implementation Details & Gaps |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Product Catalog & Details** | **Implemented** | `HomePage.tsx`, `ProductsPage.tsx`, `ProductDetailsPage.tsx`, `ProductCard.tsx` | `GET /api/v1/products`, `GET /api/v1/products/:id`, `ProductsService`, `mapCatalogProduct` | `Product`, `ProductImage`, `ProductVariant`, `Category`, `Review` | Bilingual fields normalized by `product.mapper.ts`. **Note:** Products with `0` reviews default to `rating = 4.8` in `product.mapper.ts#L52`. `HomePage` hardcodes best-seller/new-arrival IDs (`prod-01`, etc.) matching `seed.ts`. |
| **Categories & Filtering** | **Implemented (Hybrid)** | `ProductsPage.tsx`, `App.tsx`, `data/catalog.ts` | `GET /api/v1/categories`, `GET /api/v1/products?category=...` | `Category`, `Product` | Client filters in `ProductsPage.tsx` (category, stock, star rating, price slider `max=200`). **Gap:** Categories list on storefront is hardcoded in `OFFICIAL_CATEGORIES` (`fetchCategoriesApi` is unused), and price slider caps at `200 ₪`. |
| **Search Functionality** | **Implemented** | `SearchBar.tsx`, `ProductsPage.tsx`, `Header.tsx` | `GET /api/v1/products?search=...` | `Product` | `SearchBar.tsx` performs 220ms debounced hybrid search: queries backend `search` and merges/ranks in-memory using 1:1 Arabic orthographic folding (`أ/إ/آ→ا`, `ة→ه`, `ى→ي`), keyboard navigation, and same-category suggestions. |
| **Product Variants & Compatibility** | **Implemented** | `ProductDetailsPage.tsx`, `ProductCard.tsx` | `GET /api/v1/products/ipad-models`, `ProductsService` | `ProductVariant`, `Inventory`, `Product.ipadCompatibility` | Color variants mapped to `ProductVariant` with per-variant `Inventory.currentStock` and `colorHex`. Verified iPad compatibility list comes from `String[]` array in PostgreSQL. `fetchIpadModelsApi` is unused on web. |
| **Shopping Cart** | **Implemented** | `App.tsx`, `CartAndCheckoutPage.tsx`, `Header.tsx` | `GET/DELETE /api/v1/cart`, `POST/PATCH/DELETE /api/v1/cart/items` (`CartService`) | `Cart`, `CartItem`, `ProductVariant`, `Inventory` | Guest cart in `localStorage`; authenticated cart synced to PostgreSQL (shared with mobile). Server validates variant stock on add/update. **Gap:** `App.tsx` does not refetch backend cart on page reload for already-logged-in sessions. |
| **Checkout & Order Placement** | **Implemented** | `CartAndCheckoutPage.tsx`, `App.tsx` | `POST /api/v1/orders`, `GET /api/v1/delivery/governorates`, `GET /api/v1/delivery/quote`, `POST /api/v1/delivery/validate-phone` | `Order`, `OrderItem`, `OrderStatusHistory`, `Address`, `Warranty`, `CouponRedemption` | Authenticated-only checkout. Server recalculates item prices from DB, applies Palestinian city shipping fees (`palestine.ts`), validates phone regex, runs atomic Prisma `$transaction` to create order, decrement stock, record movements, issue warranties, and clear cart. |
| **Customer Authentication & Profile** | **Implemented** | `AuthPage.tsx`, `UserProfilePage.tsx`, `Header.tsx`, `services/api.ts` | `POST /api/v1/auth/register`, `POST /api/v1/auth/login`, `POST /api/v1/auth/refresh`, `GET /api/v1/auth/me` | `User`, `CustomerProfile`, `RefreshToken`, `Address` | JWT access (15m) + rotating DB-backed refresh tokens (7d) with `bcrypt` hashing. **Gap:** `UserProfilePage` is read-only (no profile edit or address management UI despite `PATCH /users/profile` existing on backend). |
| **Order History & Cancellation** | **Implemented** | `App.tsx` (`orders` view), `UserProfilePage.tsx` | `GET /api/v1/orders/my`, `PATCH /api/v1/orders/:id/cancel` | `Order`, `OrderItem`, `InventoryMovement` | Customers can view history and cancel `PENDING` orders; backend atomically restores variant stock with `RETURN_RESTOCK` idempotency check. |
| **Order Tracking & Urgent Crisis** | **Implemented** | `TrackingPage.tsx` | `GET /api/v1/orders/:idOrNumber`, `GET /api/v1/orders/statuses` | `Order`, `OrderStatusHistory` | Live status timeline, courier location, Haversine auto-ETA or manual ETA, and red **"Urgent Crisis"** alert banner that hides ETA during road closures/checkpoints. Requires login for live DB lookup (otherwise falls back to cached `orders` state). |
| **Wishlist** | **Implemented** | `App.tsx` (`wishlist` view), `ProductCard.tsx`, `ProductDetailsPage.tsx` | `GET/POST /api/v1/wishlist`, `DELETE /api/v1/wishlist/:productId` | `WishlistItem` | Syncs with PostgreSQL when authenticated; `localStorage` fallback for guests. |
| **Product Reviews & Ratings** | **Implemented** | `ProductDetailsPage.tsx` | `GET /api/v1/reviews?productId=...`, `POST /api/v1/reviews` | `Review` | Authenticated customers can post 1–5 star reviews; `ReviewsService` computes average rating and marks `isVerifiedPurchase` based on delivered/paid orders. (HomePage testimonials are static.) |
| **Discounts, Coupons & Gift Cards** | **Partially Implemented (Web)** | `CartAndCheckoutPage.tsx` | `POST/DELETE /api/v1/coupons/apply`, `GET /api/v1/gift-cards/:code/balance`, `GET /api/v1/coupons/active` | `Coupon`, `CouponRedemption`, `GiftCard` | Customer coupon apply/remove and gift card balance check work end-to-end with server-side validation on checkout. **Gaps:** `CartAndCheckoutPage` does not subtract gift card balance in the client-side total preview; `fetchActiveCouponsApi` is unused. |
| **Payment Methods & Gateways** | **COD Only (Others Disabled)** | `CartAndCheckoutPage.tsx`, `Footer.tsx` | `GET /api/v1/delivery/payment-methods` (`palestine.ts`) | `Order.paymentMethod`, `Order.paymentStatus` | Only `CASH_ON_DELIVERY` (`enabled: true`) is active and accepted by `OrdersService.createOrder`. `PALPAY`, `MAHFAZATI`, and `BANK_TRANSFER` exist in enums/config with `enabled: false` (no payment gateway SDKs/webhooks exist), though `Footer.tsx` still mentions PalPay/Bank Transfer in text. |
| **Notifications & Stock Alerts** | **Implemented** | `Header.tsx`, `ProductDetailsPage.tsx` | `GET /api/v1/notifications/my`, `PATCH .../read`, `POST /api/v1/stock-alerts` | `Notification`, `BackInStockAlert` | Header bell polls every 30s for order progress, crisis alerts, promotions, and 5-min abandoned-cart reminders (`CartReminderService`). Out-of-stock products show email restock alert form. **Gap:** Broadcast notifications share a single `isRead` column across all users. |
| **Responsive Layout & Arabic RTL** | **Implemented** | `index.html`, `src/index.css`, `MobileNavigation.tsx`, `Header.tsx` | — | — | Native `<html lang="ar" dir="rtl">`, IBM Plex Sans Arabic font, mobile bottom nav bar (`MobileNavigation`), responsive grids, and `.ph-ltr` utility for phone numbers/SKUs. |
| **Loyalty, Referrals, Bundles, Flash Sales, Warranties, iPad Setup, Recommendations** | **Backend-Only / Unused on Web** | `services/api.ts` (wrappers exist) | `/loyalty`, `/referrals`, `/bundles`, `/flash-sales`, `/orders/warranties/my`, `/recommendations/for-you`, `/recommendations/ipad-setup`, `/recently-viewed` | `LoyaltyAccount`, `LoyaltyTransaction`, `Referral`, `Bundle`, `FlashSale`, `Warranty`, `RecentlyViewed` | Backend endpoints & Prisma tables are implemented, and `ProductDetailsPage` calls `POST /recently-viewed` and `GET /recommendations/frequently-bought-together/:id`, **but no customer UI exists on the website** for loyalty points, referrals, bundles, flash sales, warranties page, or iPad setup builder. |
| **Contact Form & Newsletter** | **Frontend-Only (Mocked)** | `StaticPages.tsx`, `HomePage.tsx` | None | None | Contact form simulates submission with `setTimeout(..., 700)`; Newsletter form calls browser `alert(...)`. Neither persists data. |

---

## 6. Admin Dashboard & Business Operations

The web admin console lives in `src/pages/AdminPage.tsx` and **22 components** under `src/components/admin/`, organized into **12 operational tabs** ("Mini ERP"):

| Admin Capability | Status | Frontend Components | Backend Endpoints & Business Logic |
| :--- | :--- | :--- | :--- |
| **Product & Inventory Management (CRUD + Restock)** | **Partially Implemented** | `AdminPage.tsx`, `AdminInventoryTable.tsx`, `AdminProductFormModal.tsx`, `AdminRestockModal.tsx` | `GET /products?includeInactive=true`, `POST/PATCH/DELETE /products`, `PATCH /products/:id/stock`. **Critical Gaps:** `AdminProductFormModal` has no `descriptionEn` field (required on `CreateProductDto`), uses a raw UUID text box for `categoryId`, has no image URL/upload input, and creates products without `ProductVariant` rows (blocking cart addition). |
| **Low-Stock Alerts & Notifications** | **Implemented** | `AdminNotificationBell.tsx`, `AdminLowStockPanel.tsx` | `GET /admin/notifications`, `PATCH /admin/notifications/:id/read`, `PATCH /admin/notifications/read-all`. Automatically triggered inside `InventoryService.syncProductStock` when `stock < minStock` with unread deduplication. |
| **Order Tracking, ETA & Urgent Crisis Management** | **Partially Implemented** | `AdminOrdersPanel.tsx` | `GET /orders/admin/all`, `PATCH /orders/:id/tracking`, `POST/DELETE /orders/:id/crisis`. Supports courier location, Haversine auto-ETA / manual ETA, and Urgent Crisis toggling. **Gap:** No UI button to change `OrderStatus` (`PENDING → CONFIRMED → PREPARING → SHIPPED → DELIVERED`) despite `PATCH /orders/:id/status` existing on backend. |
| **Supplier Management** | **Implemented** | `AdminSuppliersPanel.tsx`, `AdminSupplierFormModal.tsx`, `AdminSupplierDetails.tsx` | `GET/POST/PATCH/DELETE /suppliers`, `PATCH /suppliers/:id/status`, `GET /suppliers/:id/purchase-history`. Computes total purchase value from non-cancelled POs and blocks deletion of linked suppliers. |
| **Purchase Orders Workflow** | **Implemented** | `AdminPurchaseOrdersPanel.tsx`, `AdminPurchaseOrderFormModal.tsx`, `AdminPurchaseOrderDetails.tsx` | Full state machine enforced by `ALLOWED_TRANSITIONS` (`PurchaseOrdersService`): `submit`, `approve`, `reject`, `send`, `receive`, `cancel`, with `PurchaseOrderStatusHistory` audit trail and Decimal line calculations (discount %, tax %, shipping). |
| **Goods Receipts & WAC Costing** | **Implemented** | `AdminGoodsReceiptPanel.tsx`, `AdminReceivePurchaseOrderModal.tsx` | `POST /purchase-orders/:id/receive`. Locks PO row via `SELECT ... FOR UPDATE`, supports partial deliveries, creates `GoodsReceipt` + `InventoryMovement`, updates `Product.stock`, and recalculates `Inventory.costPrice` via **Weighted Average Cost (WAC)**. |
| **Sales, Gross Profit & Best-Selling Analytics** | **Implemented** | `AdminSalesAnalytics.tsx`, `AdminProfitAnalytics.tsx`, `AdminBestSellingProducts.tsx`, `AdminInventoryOrdersAnalytics.tsx` | `GET /analytics/sales`, `/analytics/profit`, `/analytics/best-selling-products`, `/analytics/inventory-valuation`, `/analytics/orders`, `/analytics/product-performance`. SQL-aggregated revenue, historical goods-receipt layer COGS, data-quality coverage warnings, and period-over-period comparisons, backed by `AnalyticsCacheService`. |
| **Purchase Dashboard & Analytics** | **Implemented** | `AdminPurchaseDashboard.tsx`, `AdminPurchaseAnalytics.tsx` | `GET /purchase-orders/analytics`. Server-side KPIs, monthly spend trends, supplier completion rates, average lead times, and outstanding unreceived quantities. |
| **AI Reorder Advisor & Draft POs** | **Implemented** | `AdminAiReorderPanel.tsx` | `POST /ai/inventory/reorder-suggestions`, `POST /ai/inventory/draft-purchase-order`. Deduplicates against open POs, ranks supplier candidates from purchase history, and creates **advisory-only `DRAFT` POs** requiring human approval. |
| **Demand Forecasting Dashboard** | **Partially Implemented** | `AdminDemandForecasting.tsx` | `GET /forecasting/overview`, `/demand`, `/stockout-predictions`, `/recommendations`, `/overstock`, `/trends`, `/accuracy`, `PATCH .../override`, `POST .../create-purchase-order`. **Gap:** UI is read/override/PO-draft only; `POST /forecasting/generate` and `PATCH /forecasting/configuration` wrappers exist in `adminApi.ts` but have no UI trigger. |
| **Category, Coupon, Gift Card, User Management & Broadcasts** | **Backend-Only / Missing on Web** | None | `CategoriesController` (GET only), `CouponsController` (`GET/POST/PATCH`), `GiftCardsController` (`POST`), `UsersController` (`GET /users`), `NotificationsController` (`POST /admin/notifications/broadcast`). None have web admin UIs. |
| **Reports & Exports** | **Not Implemented** | None | No CSV, Excel, or PDF export exists in `src/` or `padhouse_backend/src/`. |
| **Role-Based Access Control (RBAC)** | **Implemented (Backend) / Incomplete (Frontend)** | `AdminPage.tsx`, `AuthPage.tsx`, `Header.tsx` | Backend `RolesGuard` enforces 6 roles (`SUPER_ADMIN`, `ADMIN`, `INVENTORY_MANAGER`, `MARKETING_MANAGER`, `STAFF`, `CUSTOMER`). **Gap:** Frontend `mapBackendUser` maps only `SUPER_ADMIN`/`ADMIN`, degrading `INVENTORY_MANAGER`/`MARKETING_MANAGER` to `customer`. |

---

## 7. Backend & API Analysis

### API Surface Summary (Verified Count)
Across **22 NestJS controllers** under `padhouse_backend/src/`, there are **131 route handlers** prefixed under `/api/v1` (Swagger OpenAPI docs served at `/api/docs`):

| HTTP Method | Count | Key Modules |
| :--- | :---: | :--- |
| `GET` | **68** | `forecasting` (11), `analytics` (8), `orders` (6), `delivery` (5), `products` (4), `recommendations` (4), `suppliers` (3), `purchase-orders` (3), `bundles` (3), `engagement` (3), `coupons` (2), `categories` (2), `inventory` (2), `notifications` (2), `reviews` (2), `loyalty` (2), `users` (2), `auth` (1), `ai` (1), `gift-cards` (1), `health` (1) — *Note: totals verified across all `@Get()` decorators.* |
| `POST` | **35** | `purchase-orders` (8), `ai` (4), `forecasting` (4), `auth` (3), `engagement` (3), `coupons` (2), `loyalty` (2), `orders` (2), `bundles` (1), `cart` (1), `delivery` (1), `gift-cards` (1), `notifications` (1), `products` (1), `reviews` (1), `suppliers` (1) |
| `PATCH` | **18** | `orders` (3), `notifications` (3), `products` (2), `suppliers` (2), `forecasting` (2), `cart` (1), `coupons` (1), `inventory` (1), `purchase-orders` (1), `reviews` (0), `users` (1) — *exact total across all controllers = 18* |
| `DELETE` | **10** | `cart` (2), `engagement` (2), `orders` (1), `products` (1), `purchase-orders` (1), `reviews` (1), `suppliers` (1), `coupons` (1) |
| `PUT` | **0** | — |
| **Total** | **131** | **22 Controllers** |

*(Self-check note: automated PowerShell regex extraction across all `*.controller.ts` files yielded `Get: 68, Post: 35, Patch: 18, Put: 0, Delete: 10 = 131` total route handlers.)*

### Engineering Highlights in the Backend
1. **Validation & Serialization (`main.ts`):** Global `ValidationPipe` configured with `whitelist: true`, `forbidNonWhitelisted: true`, and `transform: true` with implicit conversion, rejecting unknown fields on DTO-validated endpoints. (Exception: `ProductsController.updateStock` reads raw `@Body('stock')` without a DTO.)
2. **Parameterized Raw SQL Analytics (`AnalyticsService`):** Complex financial and cohort aggregations (`COALESCE`, `FILTER (WHERE ...)`, `date_trunc`, historical goods-receipt cost layer subqueries) use Prisma tagged templates (`Prisma.sql`), avoiding string interpolation of user inputs (the only `Prisma.raw` call is `orderExpr` mapped from a strict enum switch).
3. **In-Memory Analytics Cache (`AnalyticsCacheService`):** Caches overview/sales/profit query responses and explicitly invalidates cache on order creation, cancellation, status transitions, inventory mutations, and goods receipts.
4. **Concurrency & State Machine Guarantees (`PurchaseOrdersService`):**
   - `PurchaseOrder` transitions are strictly gated by `ALLOWED_TRANSITIONS`.
   - `receive()` executes inside `prisma.$transaction`, acquires a pessimistic row lock (`SELECT "id" FROM "PurchaseOrder" WHERE "id" = $id FOR UPDATE`), validates remaining line quantities, writes an immutable `GoodsReceipt` + `InventoryMovement`, updates `Inventory.costPrice` via Weighted Average Cost, and retries sequence-number collisions.
5. **Centralized Stock Primitive (`InventoryService`):** Enforces that `Inventory.currentStock` (variant level) is the single source of truth, recomputes `Product.stock` as the sum of variants, records an `InventoryMovement` audit row on every change, and triggers deduplicated `LOW_STOCK` admin alerts.

---

## 8. Database Design

Defined in `padhouse_backend/prisma/schema.prisma` for **PostgreSQL**:
- **51 Prisma Models** and **9 Enums** (`Role`, `OrderStatus`, `PaymentMethod`, `PaymentStatus`, `StockMovementType`, `ContentStatus`, `SocialPlatform`, `SupplierStatus`, `PurchaseOrderStatus`).
- **13 Prisma Migration Directories** under `padhouse_backend/prisma/migrations/` (showing iterative evolution from `init_postgresql` through order tracking/crisis, cart reminders, supplier management, purchase orders, goods receipts, and demand forecasting).

### Core Schema Domains
1. **Identity & Profiles (4 models):** `User`, `RefreshToken`, `CustomerProfile`, `Address`.
2. **Catalog & Variant Inventory (5 models):** `Category`, `Product` (with native `String[]` `ipadCompatibility`), `ProductImage`, `ProductVariant`, `Inventory`, `InventoryMovement` (actually 6 models including `InventoryMovement`).
3. **Cart, Checkout & Fulfillment (6 models):** `Cart` (includes `reminderSentAt`), `CartItem`, `Order` (includes ETA coordinates & Urgent Crisis fields), `OrderItem`, `OrderStatusHistory`, `Warranty`.
4. **Engagement & Promotions (11 models):** `Review`, `Coupon`, `CouponRedemption`, `WishlistItem`, `RecentlyViewed`, `BackInStockAlert`, `Bundle`, `BundleItem`, `FlashSale`, `FlashSaleItem`, `Notification`.
5. **Loyalty & Stored Value (3 models):** `LoyaltyAccount`, `LoyaltyTransaction`, `Referral`, `GiftCard` (4 models).
6. **Procurement & Suppliers (6 models):** `Supplier`, `PurchaseOrder`, `PurchaseOrderItem`, `PurchaseOrderStatusHistory`, `GoodsReceipt`, `GoodsReceiptItem`.
7. **Demand Forecasting & Replenishment (5 models):** `DemandForecastRun`, `DemandForecast`, `ForecastProductResult`, `ForecastConfiguration`, `ReplenishmentRecommendation`.
8. **Governance & Logging (2 models):** `AutomationLog`, `AuditLog`.
9. **Unused / Schema-Only Intelligence & Social Models (7 models):** `Competitor`, `CompetitorProductMatch`, `CompetitorPriceHistory`, `CompetitorPromotion`, `SocialAccount`, `SocialAnalyticsSnapshot`, `ContentCalendarItem` (defined in schema/SQL dumps, with **zero** backend NestJS modules or frontend UI).

---

## 9. AI & Automation Integrations

| Integration / Capability | Classification | Trigger & Execution Flow | Model / Service Used | Data Passed & Output Returned |
| :--- | :--- | :--- | :--- | :--- |
| **1. Customer AI Shopping Assistant** | **Functional (with deterministic fallback)** | Customer sends message in `AssistantChat.tsx` → `POST /api/v1/ai/chat` (`OptionalJwtAuthGuard`) → `AiService.chat()` loads all active products + variants + stock, calls Gemini with `AI_DECISION_SCHEMA` (structured JSON), and executes `ADD_TO_CART` or `BUY_NOW` via `CartService` / `OrdersService` if authenticated. | Google Gemini `@google/genai` (`GEMINI_MODEL` default `gemini-2.5-flash`, fallback `gemini-2.5-flash-lite`) with 45s timeout + deterministic Arabic keyword fallback | **Input:** Up to 12 history turns + current message + full active catalog text (`buildCatalog`). **Output:** `{ answer, action, product, cart?, order?, missingFields?, requiresAuth? }`. |
| **2. AI Purchase Reorder Advisor & Draft POs** | **Functional** | Admin opens `AdminAiReorderPanel.tsx` → `POST /api/v1/ai/inventory/reorder-suggestions` or `/ai/inventory/draft-purchase-order` → `AiInventoryService` computes deterministic stock shortfalls net of open/inbound POs, ranks historical suppliers, creates `DRAFT` POs, and optionally asks Gemini to phrase an Arabic narrative summary. | Deterministic SQL/TS heuristics + optional Gemini narrative (`15s` timeout, falls back to template text) | **Input:** Real sales window, `Product`, `Inventory`, `PurchaseOrder`, `Supplier` metrics. **Output:** Advisory reorder KPIs, supplier candidates, and `DRAFT` POs (`requiresApproval: true`). |
| **3. Statistical Demand Forecasting & Replenishment** | **Functional (Backend) / Partial Web UI** | Backend `ForecastingService` computes daily sales series, backtests 7/14/30-day moving averages, exponential smoothing, Holt trend, and weekday/monthly seasonality (`forecasting.util.ts`), persisting `DemandForecastRun`, `DemandForecast`, `ForecastProductResult`, and `ReplenishmentRecommendation`. | Pure TypeScript statistical time-series algorithms (no external ML/LLM service) | **Input:** Historical non-cancelled/non-refunded `OrderItem` lines. **Output:** 7/14/30/60/90-day horizon expectations, 95% intervals, WAPE/MAE/RMSE accuracy, stockout dates, and safety-stock reorder points. |
| **4. Forecast AI Tool-Calling Adapter** | **Backend-Only (Unused on Web)** | `GET /api/v1/ai/inventory/forecast-tools` & `POST /api/v1/ai/inventory/forecast-tools/:toolName` (`ForecastingAiToolsService`) expose 7 provider-neutral tool schemas (`get_demand_forecast`, `create_draft_purchase_order`, etc.). | Internal NestJS service | Defined in `adminApi.ts` (`adminFetchInventoryForecastToolDefinitionsApi`), **never invoked** by any React UI component or Gemini tool-calling loop. |
| **5. n8n Webhook Automation** | **Functional (Optional / Config-Gated)** | Triggered fire-and-forget at `AiInventoryService.ts#L477` when AI drafts POs (`AI_DRAFT_PURCHASE_ORDER_CREATED`). Signs JSON payload with HMAC-SHA256 (`X-PadHouse-Signature`), posts to `N8N_WEBHOOK_URL` (5s timeout), and records outcome in `AutomationLog`. | External `n8n` webhook (`fetch`) | **Input:** Event name, timestamp, draft PO IDs, skipped items. **Output:** HTTP status logged to `AutomationLog`; no-op if `N8N_WEBHOOK_URL` is unset. |
| **6. Abandoned-Cart Reminder Cron** | **Functional** | `CartReminderService` (`OnModuleInit`) sweeps every 60s for carts untouched for ≥5 minutes (`reminderSentAt IS NULL`), creates a `CART_REMINDER` notification, and stamps `reminderSentAt`. | Internal `setInterval` + `NotificationsService` | **Input:** Idle `Cart` rows. **Output:** Customer notification surfaced in `Header.tsx` bell. |
| **7. Scheduled Forecast Automation** | **Functional (Config-Gated)** | `ForecastAutomationService` (`OnModuleInit`) ticks every 60s, checks `ForecastConfiguration.scheduledForecastingEnabled`, runs `ForecastingService.generate()` at configured time with optimistic claim (`updateMany`), and emits `FORECAST_STOCKOUT`, `FORECAST_REPLENISHMENT`, `FORECAST_OVERSTOCK`, and `FORECAST_ACCURACY_DROP` notifications. | Internal `setInterval` + `ForecastingService` | Note: In-app `Notification` rows are written, though web `AdminPage` UI has no editor for `ForecastConfiguration`. |
| **8. Meta Graph API / Firebase Push** | **Not Implemented (Env-Only)** | Present only as placeholder keys in `padhouse_backend/.env.example`. | None | Zero code imports or execution paths exist. |

---

## 10. Verified Codebase Metrics

All metrics below were measured directly from the filesystem and CLI runs on the current codebase (excluding `node_modules`, `dist`, and `padhouse_mobile`):

| Metric | Verified Value | Calculation Method |
| :--- | :---: | :--- |
| **Frontend Source Files (`src/`)** | **49 files** | Recursive count of `.ts`, `.tsx`, `.css` files in `d:\WORK\web\Padhouse\src` |
| **Frontend Lines of Code (`src/`)** | **22,965 lines** | Line count sum across all 49 files in `src/` |
| **Frontend Pages (`src/pages/`)** | **10 page files** (`22` `activePage` view keys in `App.tsx`) | File count in `src/pages/` + union type in `src/App.tsx#L96-L121` |
| **Frontend Reusable Components (`src/components/`)** | **29 `.tsx` files** (`22` in `components/admin/`, `7` storefront/shared) | File count of `*.tsx` in `src/components/` |
| **Backend Source Files (non-test)** | **114 `.ts` files** | Recursive `.ts` files in `padhouse_backend/src/` excluding `*.spec.ts` |
| **Backend Lines of Code (non-test)** | **14,883 lines** | Line count sum across the 114 backend `.ts` files |
| **Backend Test Files & Lines** | **14 `.spec.ts` files** (**2,586 lines**) | Recursive `*.spec.ts` files in `padhouse_backend/src/` |
| **Backend API Endpoints** | **131 endpoints** across **22 controllers** | Count of `@Get`, `@Post`, `@Patch`, `@Put`, `@Delete` decorators (`68 GET / 35 POST / 18 PATCH / 0 PUT / 10 DELETE`) |
| **Database Schema** | **51 Prisma models, 9 enums, 13 migrations** | Count of `^model ` and `^enum ` in `schema.prisma` and directories in `prisma/migrations/` |
| **Frontend TypeScript Check (`npm run lint`)** | **PASS (exit code 0)** | Executed `tsc --noEmit` in root workspace |
| **Backend TypeScript Check (`npx tsc --noEmit`)** | **PASS (exit code 0)** | Executed `npx tsc --noEmit` in `padhouse_backend/` |
| **Backend Automated Unit Tests (`npm test`)** | **14 suites passed, 120 tests passed** | Executed `jest --passWithNoTests` in `padhouse_backend/` (note: Jest logged a graceful-exit warning due to an open handle/timer) |
| **Frontend Automated Tests** | **0 tests** | No `.test.*` / `.spec.*` files or test runner configured in root `package.json` |
| **External Integrations (Active)** | **2** (Google Gemini API, optional n8n webhook) | Verified code execution paths in `AiService` and `AiInventoryService` |

---

## 11. Security & Technical Issues

### Critical
1. **Hardcoded Admin Credentials in Public Login UI & Bootstrap Seeder**
   - **Evidence:** `src/pages/AuthPage.tsx#L155-L172` renders a *"Default Admin Account"* box showing `admin@gmail.com` and its hardcoded password with a one-click **"Auto-fill"** button (`onClick` setting email & password). Simultaneously, `padhouse_backend/src/prisma/admin-seeder.service.ts#L21-L61` runs `seedAdminUser()` on every `onApplicationBootstrap()`, resetting that account's role to `ADMIN` and password to the hardcoded value if changed.
   - **Impact:** Anyone visiting the website can log into the `ADMIN` account in one click; changing the password in production is overwritten on server restart.
   - **Recommended Fix:** Remove the helper badge from `AuthPage.tsx`, gate `AdminSeederService` strictly behind an explicit CLI seed or non-production env check (`NODE_ENV !== 'production'`), and require a strong password injected via environment variables.

### High
2. **Hardcoded Fallback JWT Secrets**
   - **Evidence:** `padhouse_backend/src/auth/auth.service.ts#L132,L140` and `padhouse_backend/src/auth/jwt.strategy.ts#L16` use fallback string literals (`'padhouse_jwt_secret_min_32_characters_long_key_here_for_dev_session'`) if `JWT_SECRET` or `JWT_REFRESH_SECRET` are missing.
   - **Impact:** If deployed without setting both env vars, any attacker reading the source code can forge valid `ADMIN`/`SUPER_ADMIN` JWT tokens.
   - **Recommended Fix:** Fail fast on startup (`configService.getOrThrow('JWT_SECRET')`) instead of falling back to hardcoded strings.
3. **Checkout Stock Race Condition (Lost Update / Overselling)**
   - **Evidence:** `OrdersService.createOrder` (`orders.service.ts#L108`) checks `currentStock < item.quantity` before starting `$transaction`, and `InventoryService.applyStockDeltaTx` (`inventory.service.ts#L333-L368`) reads `currentStock` via `findUnique` and writes `currentStock: newStock` without `SELECT ... FOR UPDATE` or an atomic `where: { currentStock: { gte: qty } }` predicate.
   - **Impact:** Under PostgreSQL's default `READ COMMITTED` isolation, concurrent checkouts for the last unit of a SKU can both succeed and produce inaccurate stock/overselling.
   - **Recommended Fix:** Acquire row locks (`SELECT ... FOR UPDATE`) on target `Inventory` rows inside `applyStockDeltaTx` (matching the pattern already implemented in `PurchaseOrdersService.receive`) or use atomic conditional `updateMany({ where: { id, currentStock: { gte: qty } }, data: { currentStock: { decrement: qty } } })`.
4. **Permissive CORS + Global `localStorage` Token Storage**
   - **Evidence:** `padhouse_backend/src/main.ts#L27-L32` sets `origin: true` with `credentials: true` (reflecting any `Origin` header), and `src/services/api.ts#L46-L82` persists `accessToken` and `refreshToken` in `localStorage`.
   - **Impact:** Any XSS vulnerability allows full token exfiltration, and `origin: true` exposes authenticated endpoints to cross-origin requests from arbitrary domains.
   - **Recommended Fix:** Restrict `origin` to explicit allowlisted frontend origins via env configuration, add `helmet`, and consider `HttpOnly; Secure; SameSite=Lax` cookies for refresh tokens.

### Medium
5. **Broadcast & Admin Notification `isRead` Shared-State Bug**
   - **Evidence:** `NotificationsService.markUserAsRead` and `markAllUserAsRead` (`notifications.service.ts#L257-L291`) update `isRead: true` directly on shared `userId: null` broadcast rows; `markAllAsRead` (`#L117-L127`) updates `where: { isRead: false }` across the entire table, including customer notifications.
   - **Impact:** One customer reading a broadcast promotion marks it read for every other customer; an admin clicking "Mark all read" marks all unread customer order notifications as read.
   - **Recommended Fix:** Introduce a per-user `NotificationRead` join table for broadcasts and scope admin `markAllAsRead` to `{ userId: null, type: { notIn: USER_NOTIFICATION_TYPES } }`.
6. **Broken Admin Product Creation & Missing Order Status Transition UI**
   - **Evidence:** `AdminProductFormModal.tsx` omits `descriptionEn` (required `@IsNotEmpty()` by `CreateProductDto`), requires raw UUID input for `categoryId`, and creates products without `ProductVariant`/`Inventory` rows (causing `CartService.addItem` to reject new products with `'متغير المنتج غير موجود'`). Meanwhile, `AdminOrdersPanel.tsx` exposes tracking/crisis modals but no status-change control (`PATCH /orders/:id/status`).
   - **Impact:** Admins cannot cleanly create sellable products or advance order fulfillment stages from the web admin dashboard.
   - **Recommended Fix:** Populate categories via `/categories`, add `descriptionEn` and image/variant fields, auto-create a default `ProductVariant` + `Inventory` row inside `ProductsService.create`, and add an order status selector in `AdminOrdersPanel`.
7. **Missing Rate Limiting & Unvalidated Stock Endpoint**
   - **Evidence:** No `@nestjs/throttler` rate limiting exists on `/auth/login`, `/auth/register`, `/ai/chat`, or `/products/image`. Additionally, `ProductsController.updateStock` (`products.controller.ts#L109-L114`) accepts raw `@Body('stock')` without a DTO, bypassing `ValidationPipe` (`Number(stock)` can become `NaN`).
   - **Impact:** Brute-force login exposure, Gemini API quota exhaustion via `/ai/chat` spam, and `NaN` propagation on malformed stock payloads.
   - **Recommended Fix:** Add `@nestjs/throttler` and replace raw `@Body('stock')` with a validated DTO (`@IsInt() @Min(0)`).
8. **AI Prompt Size & Catalog Scaling Bottleneck**
   - **Evidence:** `AiService.loadProducts()` and `buildCatalog()` (`ai.service.ts#L434-L464, L821-L827`) serialize every active product, variant, stock count, compatibility list, and full Arabic description into the Gemini system prompt on every `/ai/chat` request.
   - **Impact:** Latency and token cost grow linearly with catalog size; large catalogs will hit token/context limits.
   - **Recommended Fix:** Pre-filter candidate products (e.g., via PostgreSQL full-text search or category/keyword retrieval) or use Gemini function-calling tools instead of injecting the entire catalog on every turn.
9. **RBAC Role Mismatch on Website**
   - **Evidence:** `AuthPage.tsx#L21-L25` and `AdminPage.tsx#L241-L243` recognize only `SUPER_ADMIN` and `ADMIN`, mapping `INVENTORY_MANAGER` and `MARKETING_MANAGER` to `customer` and denying them access to `AdminPage`.
   - **Impact:** Inventory/marketing staff accounts enforced by backend `RolesGuard` cannot access the web admin dashboard.

### Low
10. **Synthetic Default Rating (`4.8`), Stale Mount State, and Misleading Footer Copy**
    - `product.mapper.ts#L52` defaults unreviewed products to `4.8` stars.
    - `App.tsx` does not refresh backend cart/wishlist/orders on mount when restoring a logged-in user from `localStorage`.
    - `Footer.tsx#L152` advertises PalPay and Bank Transfer despite `enabled: false` in `palestine.ts`.
    - `ProductsPage.tsx#L33` initializes the price slider max at `200 ₪`, hiding higher-priced products by default.
    - `src/pages/*` and `src/components/*` lack `React.lazy` code-splitting (the entire storefront + 22 admin ERP components load in one bundle) and have `0` automated frontend tests.

---

## 12. Strengths and Engineering Highlights

1. **Disciplined Financial & Inventory Accounting:** Centralizing all stock mutations in `InventoryService` with `InventoryMovement` audit rows, Weighted Average Cost (WAC) updates at `GoodsReceipt` confirmation, and `SELECT ... FOR UPDATE` row locking on PO receiving reflects solid ERP engineering.
2. **Real PostgreSQL Analytics Instead of Client-Side Mocks:** `AnalyticsService` computes revenue, historical-layer COGS, gross margin chains, and data-quality coverage warnings directly in parameterized SQL (`Prisma.sql`), explicitly surfacing uncosted units rather than fabricating margins.
3. **Production-Minded AI Guardrails:**
   - The customer AI assistant uses structured output (`AI_DECISION_SCHEMA`), model fallback (`gemini-2.5-flash` → `gemini-2.5-flash-lite`), hard request timeouts, and a deterministic Arabic keyword/stemming fallback when Gemini is unavailable.
   - The procurement AI assistant strictly separates LLM phrasing from deterministic DB math and is architecturally constrained to creating **`DRAFT` purchase orders only** (`requiresApproval: true`), preventing autonomous spending.
4. **Statistical Time-Series Forecasting Engine:** `ForecastingService` + `forecasting.util.ts` implement walk-forward backtesting across multiple candidate models (moving averages, exponential smoothing, Holt trend, seasonal factors) with explicit data-quality caveats and WAPE/MAE/RMSE evaluation.
5. **Localized UX & Domain Adaptation:** Native Arabic RTL typography, 1:1 Arabic orthographic folding in `SearchBar.tsx`, Palestinian governorate shipping quotes, phone normalization, Haversine ETA estimation, and the Urgent Crisis delay workflow demonstrate strong alignment with real local operating constraints.
6. **Clean TypeScript & Tested Backend Core:** Both frontend (`tsc --noEmit`) and backend (`tsc --noEmit`) compile cleanly with zero errors, and 14 Jest unit test suites (`120` tests) cover inventory, purchase orders, analytics utilities, notifications, and forecasting.

---

## 13. CV Achievement Extraction

Each bullet below is directly backed by verified source files and scoped accurately to **web + backend** work (avoiding inflated claims or mobile-only features).

1. **Full-Stack E-Commerce & Mini-ERP Architecture** *(Confidence: High)*
   - **Bullet:** Architected and built a full-stack Arabic (RTL) e-commerce web platform and mini-ERP using **React 19, TypeScript, Tailwind CSS v4, NestJS 10, Prisma 6, and PostgreSQL**, spanning 10 storefront/admin pages, 29 reusable UI components, 22 backend modules (131 REST endpoints), and 51 relational database models.
   - **Evidence:** `src/App.tsx`, `src/pages/*`, `src/components/*`, `padhouse_backend/src/app.module.ts`, `*.controller.ts` (131 endpoints), `padhouse_backend/prisma/schema.prisma` (51 models).

2. **Atomic Checkout, Variant Inventory Ledger & Procurement Workflow** *(Confidence: High)*
   - **Bullet:** Engineered an atomic order and procurement lifecycle in **NestJS and PostgreSQL** featuring variant-level stock tracking, immutable `InventoryMovement` audit trails, `SELECT ... FOR UPDATE` row locking on partial goods receipts, Weighted Average Cost (WAC) valuation, and idempotent stock restoration on cancellation.
   - **Evidence:** `OrdersService.createOrder` & `cancelOrder`, `InventoryService.applyStockDeltaTx` & `receiveStock`, `PurchaseOrdersService.receive`.

3. **SQL-Driven Sales, Historical-COGS Gross Profit & Demand Forecasting** *(Confidence: High)*
   - **Bullet:** Implemented server-side financial analytics and statistical demand forecasting in **PostgreSQL and TypeScript**, computing historical goods-receipt-layer COGS, gross profit margins, and walk-forward backtested forecasts (moving averages, exponential smoothing, Holt trend) with 120 passing backend Jest unit tests.
   - **Evidence:** `AnalyticsService` (`Prisma.sql` aggregations), `ForecastingService`, `forecasting.util.ts`, `ReplenishmentService`, Jest run (`14` suites, `120` tests passing).

4. **LLM-Powered Shopping Assistant & Advisory Procurement Automation** *(Confidence: High)*
   - **Bullet:** Integrated **Google Gemini (`@google/genai`)** with structured JSON schemas, fallback model routing, and deterministic Arabic text normalization to power a conversational shopping assistant capable of resolving cart additions and checkout flows, alongside an advisory AI reorder engine that generates `DRAFT` purchase orders and dispatches HMAC-SHA256 signed **n8n** webhooks.
   - **Evidence:** `AssistantChat.tsx`, `AiService` (`AI_DECISION_SCHEMA`, `buildFallbackDecision`), `AiInventoryService.createDraftPurchaseOrders` & `dispatchAutomation`.

5. **Localized Delivery Tracking, Palestinian Zone Pricing & Background Jobs** *(Confidence: High)*
   - **Bullet:** Built localized Palestinian e-commerce workflows including governorate-based delivery quoting, phone validation, Haversine distance ETA calculation, an Urgent Crisis delay-alert system, and automated background sweeps for 5-minute abandoned-cart reminders and scheduled demand forecasts.
   - **Evidence:** `TrackingPage.tsx`, `AdminOrdersPanel.tsx`, `palestine.ts`, `geo.util.ts`, `phone.util.ts`, `CartReminderService`, `ForecastAutomationService`.

6. **Authentication, RBAC & Hybrid Arabic Search** *(Confidence: High)*
   - **Bullet:** Implemented JWT authentication with 15-minute access tokens, 7-day database-persisted rotating refresh tokens, 6-role backend RBAC guards, and a debounced hybrid Arabic search bar using character-folding normalization (`SearchBar.tsx`).
   - **Evidence:** `AuthService`, `JwtStrategy`, `RolesGuard`, `src/services/api.ts` (`tryRefresh`), `SearchBar.tsx`.

---

## 14. Recommended CV Block (Version A — Concise 1-Page CV)

- **Architected and developed** the PadHouse full-stack Arabic (RTL) e-commerce website and mini-ERP using **React 19, TypeScript, Tailwind CSS v4, NestJS, Prisma, and PostgreSQL** (131 REST API endpoints, 51 database models, 29 UI components).
- **Engineered transactional inventory and procurement pipelines** featuring variant-level stock ledgers, `SELECT ... FOR UPDATE` row locking on partial purchase-order receipts, Weighted Average Cost (WAC) recalculation, and atomic checkout/cancellation stock restoration.
- **Built SQL-aggregated profit analytics and time-series demand forecasting** calculating historical-layer COGS, gross margins, and walk-forward backtested replenishment recommendations, verified by **120 passing Jest unit tests** and strict TypeScript checks.
- **Integrated Google Gemini (`@google/genai`) and n8n webhooks** to deliver a structured-output conversational shopping assistant (with deterministic Arabic fallback) and an advisory AI reorder workflow creating human-reviewed `DRAFT` purchase orders.

---

## 15. Extended CV Block (Version B — Technical Portfolio / Detailed CV)

- **Full-Stack Web & API Architecture:** Designed and implemented a decoupled React 19 + TypeScript + Vite 8 web storefront/admin console backed by a modular NestJS 10 REST API (22 modules, 131 endpoints, Swagger/OpenAPI) and PostgreSQL 16 (51 Prisma models, 13 migrations).
- **E-Commerce & Localized Logistics:** Built end-to-end storefront flows (hybrid Arabic character-folded search, variant selection, dual guest/authenticated cart sync, coupon & gift-card validation, reviews) alongside Palestinian governorate shipping quotes, phone normalization, Haversine ETA estimation, and an Urgent Crisis delivery-alert system.
- **Mini-ERP Procurement & Inventory Accounting:** Implemented a 7-state purchase order workflow (`DRAFT → RECEIVED | CANCELLED`) with immutable status history, pessimistic PostgreSQL row locks (`FOR UPDATE`) during multi-receipt receiving, Weighted Average Cost (WAC) tracking, and automated low-stock alerts.
- **Financial Analytics & Demand Forecasting:** Authored parameterized PostgreSQL aggregations (`Prisma.sql`) with in-memory caching for Gross Sales → Net Sales → Historical COGS → Gross Profit reporting, plus a statistical forecasting engine comparing moving averages, exponential smoothing, Holt trend, and seasonal models via walk-forward WAPE/MAE/RMSE backtesting.
- **Applied AI & Workflow Automation:** Built a Gemini-powered shopping assistant (`gemini-2.5-flash` with fallback model and deterministic catalog fallback) executing authenticated cart/order actions, plus an AI reorder advisor generating `DRAFT` purchase orders and HMAC-SHA256 signed n8n webhooks with `AutomationLog` auditing.
- **Auth, Quality & Verification:** Implemented `bcrypt` password hashing, 15m JWT access tokens with 7d rotating refresh tokens, and role-based access control (`RolesGuard`); maintained zero TypeScript compilation errors across frontend and backend with 14 passing Jest unit test suites (120 tests).

---

## 16. Interview Preparation — Questions I Should Be Able to Answer

1. **Architecture & State:** Why does the frontend use state-driven `activePage` routing in `App.tsx` instead of URL-based routing (`react-router-dom`), and how would you migrate to URL routing for deep-linking and SEO?
2. **Concurrency & Stock Integrity:** How does `PurchaseOrdersService.receive` prevent double-receiving using `SELECT ... FOR UPDATE`, and why is `InventoryService.applyStockDeltaTx` currently vulnerable to a race condition during concurrent checkouts? How would you fix it?
3. **Costing & Accounting:** Explain how `InventoryService.receiveStock` calculates Weighted Average Cost (WAC), and why `AnalyticsService.profit` resolves historical goods-receipt cost layers instead of multiplying units sold by today's `Inventory.costPrice`.
4. **AI Reliability & Prompt Design:** How does `AiService` handle Gemini outages, invalid IDs hallucinated by the LLM, or variant ambiguity (`BUY_NOW` without color)? What are the scaling limits of injecting the full catalog into `systemInstruction`?
5. **AI Safety in ERP:** Why does `AiInventoryService` restrict AI outputs to `DRAFT` purchase orders (`requiresApproval: true`) rather than auto-approving or sending them to suppliers?
6. **Database & Forecasting:** Why does `ForecastingService` record `dataQuality` caveats (stockout censoring, order-level refund proxies), and how does walk-forward backtesting prevent data leakage?
7. **Security Hardening:** Why are the login auto-fill admin credentials (`AuthPage.tsx`), `AdminSeederService` startup password reset, `localStorage` JWT storage, and fallback JWT secrets security risks in production—and what is your remediation plan?
8. **Shared Backend Trade-offs:** How do the website and mobile app share carts, order statuses, and delivery zones without diverging, and why is `NotificationsService`'s shared `isRead` boolean broken for broadcast notifications?

---

## 17. Improvement Roadmap

### Phase 1 — Security & Correctness Fixes (Immediate)
1. Remove hardcoded admin credentials from `AuthPage.tsx` and gate `AdminSeederService` to local/dev environments only.
2. Require `JWT_SECRET` and `JWT_REFRESH_SECRET` via `configService.getOrThrow()` (remove fallback strings) and tighten CORS `origin` allowlisting.
3. Add row-level locking (`FOR UPDATE`) or atomic `currentStock >= qty` conditional updates inside `InventoryService.applyStockDeltaTx`.
4. Fix `AdminProductFormModal.tsx` (add `descriptionEn`, `/categories` dropdown, image URL input, and auto-create a default `ProductVariant` + `Inventory` row in `ProductsService.create`) and add order status controls (`PATCH /orders/:id/status`) to `AdminOrdersPanel.tsx`.
5. Add `@nestjs/throttler` rate limiting on `/auth/*` and `/ai/chat`, and replace raw `@Body('stock')` in `ProductsController` with a validated DTO.

### Phase 2 — Feature Completion & Consistency
1. Fix broadcast notification read-tracking with a per-user `NotificationRead` table, and fix `App.tsx` session hydration on mount to sync backend cart/wishlist/orders.
2. Expose existing backend capabilities on the website where desired (or remove unused wrappers): customer warranties, bundles/flash sales, loyalty/referrals, admin coupon/gift-card/user management, and `ForecastConfiguration` / `POST /forecasting/generate` controls.
3. Align frontend role mapping (`AuthPage.tsx`, `AdminPage.tsx`) with backend roles (`INVENTORY_MANAGER`, `MARKETING_MANAGER`), wire Contact/Newsletter forms to real endpoints or remove them, and remove unenabled payment methods from `Footer.tsx` until integrated.

### Phase 3 — Performance, Scalability & Testing
1. Introduce URL-based routing (`react-router-dom`) and `React.lazy` code-splitting to separate the heavy Admin ERP bundle from the customer storefront.
2. Replace full-catalog prompt injection in `AiService` with targeted product retrieval or Gemini function-calling tools.
3. Add frontend unit/integration tests (Vitest + React Testing Library) and backend E2E tests against a test PostgreSQL container, plus fix the open-handle timer warning in Jest (`--detectOpenHandles`).

---

## 18. Audit Limitations and Unverified Claims

- **No Live Runtime Execution Against PostgreSQL / External Services:** Static code inspection, `tsc --noEmit` (frontend & backend), and backend Jest unit tests (`14` suites, `120` tests, which mock Prisma/services) were executed. Live end-to-end HTTP requests against a running PostgreSQL instance, Google Gemini API, or an n8n server were **not** executed in this read-only audit.
- **No Frontend Automated Test Coverage:** There are 0 automated frontend tests in the repository; frontend behavior was verified through source-code inspection and TypeScript compilation (`tsc --noEmit`) only.
- **No Production Deployment Verification:** While `main.ts` serves `padhouse_backend/public` and `vite.config.ts` references `.onrender.com`, no live production environment, TLS configuration, hosting logs, or CI/CD pipeline could be verified from local files.
- **Environment Secrets Not Inspected/Exposed:** `.env` files were not printed in this report in accordance with security audit rules; therefore, whether production secrets are properly configured outside `.env.example` is unverified.
- **Mobile Directory Excluded:** `padhouse_mobile/` was intentionally not read or audited per scope constraints.
