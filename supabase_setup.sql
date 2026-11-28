-- ======================================================================
-- 🚀 PadHouse Supabase Database Setup (مقسم إلى 137 جزء دقيق)
-- كل جزء صغير جداً ومستقل تماماً لضمان عدم حدوث أي خطأ أو ضغط في Supabase
-- طريقة الاستخدام: انسخ من علامة "ابدأ النسخ" إلى علامة "نهاية الجزء" ونفذ جزءاً بجزء
-- ======================================================================


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 1 من 137] ابدأ النسخ من هنا: تفعيل الامتدادات والمخطط (Extensions & Schema)
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE SCHEMA IF NOT EXISTS "public";

-- 🛑 نهاية [الجزء 1 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 2 من 137] ابدأ النسخ من هنا: النوع (Enum): Role
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    CREATE TYPE "Role" AS ENUM ('SUPER_ADMIN', 'ADMIN', 'INVENTORY_MANAGER', 'MARKETING_MANAGER', 'STAFF', 'CUSTOMER');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 2 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 3 من 137] ابدأ النسخ من هنا: النوع (Enum): OrderStatus
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    CREATE TYPE "OrderStatus" AS ENUM ('PENDING', 'CONFIRMED', 'PREPARING', 'SHIPPED', 'DELIVERED', 'CANCELLED');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 3 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 4 من 137] ابدأ النسخ من هنا: النوع (Enum): PaymentMethod
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    CREATE TYPE "PaymentMethod" AS ENUM ('CASH_ON_DELIVERY', 'PALPAY', 'MAHFAZATI', 'BANK_TRANSFER');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 4 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 5 من 137] ابدأ النسخ من هنا: النوع (Enum): PaymentStatus
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    CREATE TYPE "PaymentStatus" AS ENUM ('PENDING', 'PAID', 'FAILED', 'REFUNDED');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 5 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 6 من 137] ابدأ النسخ من هنا: النوع (Enum): StockMovementType
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    CREATE TYPE "StockMovementType" AS ENUM ('RESTOCK', 'ORDER_FULFILLMENT', 'MANUAL_ADJUSTMENT', 'RETURN_RESTOCK', 'DAMAGED_WRITE_OFF');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 6 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 7 من 137] ابدأ النسخ من هنا: النوع (Enum): ContentStatus
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    CREATE TYPE "ContentStatus" AS ENUM ('IDEA', 'DRAFT', 'IN_REVIEW', 'APPROVED', 'SCHEDULED', 'PUBLISHED', 'CANCELLED');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 7 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 8 من 137] ابدأ النسخ من هنا: النوع (Enum): SocialPlatform
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    CREATE TYPE "SocialPlatform" AS ENUM ('INSTAGRAM', 'FACEBOOK', 'TIKTOK');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 8 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 9 من 137] ابدأ النسخ من هنا: النوع (Enum): SupplierStatus
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    CREATE TYPE "SupplierStatus" AS ENUM ('ACTIVE', 'INACTIVE');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 9 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 10 من 137] ابدأ النسخ من هنا: النوع (Enum): PurchaseOrderStatus
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    CREATE TYPE "PurchaseOrderStatus" AS ENUM ('DRAFT', 'PENDING_APPROVAL', 'APPROVED', 'SENT', 'PARTIALLY_RECEIVED', 'RECEIVED', 'CANCELLED');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 10 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 11 من 137] ابدأ النسخ من هنا: جدول: User
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "User" (
    "id" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "passwordHash" TEXT NOT NULL,
    "fullName" TEXT NOT NULL,
    "phone" TEXT,
    "role" "Role" NOT NULL DEFAULT 'CUSTOMER',
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "User_email_key" ON "User"("email");
CREATE INDEX IF NOT EXISTS "User_email_idx" ON "User"("email");

-- 🛑 نهاية [الجزء 11 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 12 من 137] ابدأ النسخ من هنا: جدول: RefreshToken
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "RefreshToken" (
    "id" TEXT NOT NULL,
    "token" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "isRevoked" BOOLEAN NOT NULL DEFAULT false,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RefreshToken_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "RefreshToken_token_key" ON "RefreshToken"("token");
CREATE INDEX IF NOT EXISTS "RefreshToken_userId_idx" ON "RefreshToken"("userId");

-- 🛑 نهاية [الجزء 12 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 13 من 137] ابدأ النسخ من هنا: جدول: CustomerProfile
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "CustomerProfile" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "preferredLocale" TEXT NOT NULL DEFAULT 'ar',
    "avatarUrl" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CustomerProfile_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "CustomerProfile_userId_key" ON "CustomerProfile"("userId");

-- 🛑 نهاية [الجزء 13 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 14 من 137] ابدأ النسخ من هنا: جدول: Address
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Address" (
    "id" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "city" TEXT NOT NULL,
    "street" TEXT NOT NULL,
    "building" TEXT,
    "floor" TEXT,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "phone" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Address_pkey" PRIMARY KEY ("id")
);

-- 🛑 نهاية [الجزء 14 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 15 من 137] ابدأ النسخ من هنا: جدول: Category
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Category" (
    "id" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "nameAr" TEXT NOT NULL,
    "nameEn" TEXT NOT NULL,
    "description" TEXT,
    "imageUrl" TEXT,
    "displayOrder" INTEGER NOT NULL DEFAULT 0,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "Category_slug_key" ON "Category"("slug");

-- 🛑 نهاية [الجزء 15 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 16 من 137] ابدأ النسخ من هنا: جدول: Product
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Product" (
    "id" TEXT NOT NULL,
    "sku" TEXT NOT NULL,
    "nameAr" TEXT NOT NULL,
    "nameEn" TEXT NOT NULL,
    "descriptionAr" TEXT NOT NULL,
    "descriptionEn" TEXT NOT NULL,
    "categoryId" TEXT NOT NULL,
    "basePrice" DECIMAL(10,2) NOT NULL,
    "salePrice" DECIMAL(10,2),
    "stock" INTEGER NOT NULL DEFAULT 0,
    "minStock" INTEGER NOT NULL DEFAULT 5,
    "maxStock" INTEGER NOT NULL DEFAULT 100,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "ipadCompatibility" TEXT[],
    "warrantyMonths" INTEGER NOT NULL DEFAULT 12,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Product_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "Product_sku_key" ON "Product"("sku");
CREATE INDEX IF NOT EXISTS "Product_categoryId_idx" ON "Product"("categoryId");
CREATE INDEX IF NOT EXISTS "Product_sku_idx" ON "Product"("sku");

-- 🛑 نهاية [الجزء 16 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 17 من 137] ابدأ النسخ من هنا: جدول: DemandForecastRun
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "DemandForecastRun" (
    "id" TEXT NOT NULL,
    "generatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "historyStart" TIMESTAMP(3) NOT NULL,
    "historyDays" INTEGER NOT NULL,
    "productCount" INTEGER NOT NULL,
    "movingAverageWindows" INTEGER[],

    CONSTRAINT "DemandForecastRun_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "DemandForecastRun_generatedAt_idx" ON "DemandForecastRun"("generatedAt");

-- 🛑 نهاية [الجزء 17 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 18 من 137] ابدأ النسخ من هنا: جدول: DemandForecast
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "DemandForecast" (
    "id" TEXT NOT NULL,
    "runId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "sku" TEXT NOT NULL,
    "productName" TEXT NOT NULL,
    "categoryId" TEXT,
    "categoryName" TEXT,
    "generatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "status" TEXT NOT NULL,
    "selectedModel" TEXT,
    "trainingDays" INTEGER NOT NULL,
    "salesUnits" INTEGER NOT NULL,
    "refundedUnitsProxy" INTEGER NOT NULL DEFAULT 0,
    "metrics" JSONB NOT NULL,
    "horizons" JSONB NOT NULL,
    "dailyForecast" JSONB,
    "dataQuality" JSONB NOT NULL,

    CONSTRAINT "DemandForecast_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "DemandForecast_productId_generatedAt_idx" ON "DemandForecast"("productId", "generatedAt");
CREATE INDEX IF NOT EXISTS "DemandForecast_runId_idx" ON "DemandForecast"("runId");
CREATE INDEX IF NOT EXISTS "DemandForecast_generatedAt_idx" ON "DemandForecast"("generatedAt");
CREATE INDEX IF NOT EXISTS "DemandForecast_status_idx" ON "DemandForecast"("status");

-- 🛑 نهاية [الجزء 18 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 19 من 137] ابدأ النسخ من هنا: جدول: ForecastProductResult
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "ForecastProductResult" (
    "id" TEXT NOT NULL,
    "runId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "forecastDate" DATE NOT NULL,
    "horizonDays" INTEGER NOT NULL,
    "forecastedQuantity" DECIMAL(12,3) NOT NULL,
    "lowerBound" DECIMAL(12,3) NOT NULL,
    "upperBound" DECIMAL(12,3) NOT NULL,
    "algorithm" TEXT NOT NULL,
    "confidence" DECIMAL(5,4) NOT NULL,
    "dataQualityStatus" TEXT NOT NULL,
    "modelVersion" TEXT NOT NULL,
    "evaluationResults" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ForecastProductResult_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "ForecastProductResult_forecastDate_horizonDays_idx" ON "ForecastProductResult"("forecastDate", "horizonDays");
CREATE INDEX IF NOT EXISTS "ForecastProductResult_productId_forecastDate_idx" ON "ForecastProductResult"("productId", "forecastDate");
CREATE INDEX IF NOT EXISTS "ForecastProductResult_runId_horizonDays_idx" ON "ForecastProductResult"("runId", "horizonDays");
CREATE UNIQUE INDEX IF NOT EXISTS "ForecastProductResult_runId_productId_forecastDate_horizonD_key" ON "ForecastProductResult"("runId", "productId", "forecastDate", "horizonDays");

-- 🛑 نهاية [الجزء 19 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 20 من 137] ابدأ النسخ من هنا: جدول: ForecastConfiguration
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "ForecastConfiguration" (
    "id" TEXT NOT NULL DEFAULT 'default',
    "historyDays" INTEGER NOT NULL DEFAULT 730,
    "movingAverageWindows" INTEGER[] DEFAULT ARRAY[7, 14, 30]::INTEGER[],
    "defaultHorizonDays" INTEGER NOT NULL DEFAULT 30,
    "stockoutLeadDays" INTEGER NOT NULL DEFAULT 14,
    "overstockCoverDays" INTEGER NOT NULL DEFAULT 90,
    "stockoutCriticalDays" INTEGER NOT NULL DEFAULT 2,
    "stockoutHighRiskDays" INTEGER NOT NULL DEFAULT 7,
    "stockoutMediumRiskDays" INTEGER NOT NULL DEFAULT 14,
    "safetyStockMethod" TEXT NOT NULL DEFAULT 'SERVICE_LEVEL',
    "safetyStockZScore" DOUBLE PRECISION NOT NULL DEFAULT 1.65,
    "replenishmentPeriodDays" INTEGER NOT NULL DEFAULT 30,
    "scheduledForecastingEnabled" BOOLEAN NOT NULL DEFAULT false,
    "scheduledForecastingTime" TEXT NOT NULL DEFAULT '02:00',
    "lastScheduledForecastAt" TIMESTAMP(3),
    "alertStockoutDays" INTEGER NOT NULL DEFAULT 7,
    "alertAccuracyWapeThreshold" DOUBLE PRECISION NOT NULL DEFAULT 0.35,
    "alertOverstockDays" INTEGER NOT NULL DEFAULT 120,
    "updatedById" TEXT,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ForecastConfiguration_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "ForecastConfiguration_updatedAt_idx" ON "ForecastConfiguration"("updatedAt");

-- 🛑 نهاية [الجزء 20 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 21 من 137] ابدأ النسخ من هنا: جدول: ReplenishmentRecommendation
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "ReplenishmentRecommendation" (
    "id" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "runId" TEXT NOT NULL,
    "generatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "currentAvailableStock" INTEGER NOT NULL,
    "forecastedDemand" DECIMAL(12,3) NOT NULL,
    "leadTimeDemand" DECIMAL(12,3) NOT NULL,
    "reorderPoint" DECIMAL(12,3) NOT NULL,
    "safetyStock" INTEGER NOT NULL,
    "safetyStockOverride" INTEGER,
    "quantityOverride" INTEGER,
    "incomingQuantity" INTEGER NOT NULL,
    "recommendedQuantity" INTEGER NOT NULL,
    "supplierId" TEXT,
    "supplierName" TEXT,
    "estimatedStockoutAt" TIMESTAMP(3),
    "reason" TEXT NOT NULL,
    "limitation" TEXT,
    "calculation" JSONB NOT NULL,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ReplenishmentRecommendation_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "ReplenishmentRecommendation_productId_key" ON "ReplenishmentRecommendation"("productId");
CREATE INDEX IF NOT EXISTS "ReplenishmentRecommendation_runId_idx" ON "ReplenishmentRecommendation"("runId");
CREATE INDEX IF NOT EXISTS "ReplenishmentRecommendation_generatedAt_idx" ON "ReplenishmentRecommendation"("generatedAt");

-- 🛑 نهاية [الجزء 21 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 22 من 137] ابدأ النسخ من هنا: جدول: ProductImage
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "ProductImage" (
    "id" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "isPrimary" BOOLEAN NOT NULL DEFAULT false,
    "displayOrder" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "ProductImage_pkey" PRIMARY KEY ("id")
);

-- 🛑 نهاية [الجزء 22 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 23 من 137] ابدأ النسخ من هنا: جدول: ProductVariant
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "ProductVariant" (
    "id" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "sku" TEXT NOT NULL,
    "colorNameAr" TEXT NOT NULL,
    "colorNameEn" TEXT NOT NULL,
    "colorHex" TEXT,
    "material" TEXT,
    "priceDelta" DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ProductVariant_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "ProductVariant_sku_key" ON "ProductVariant"("sku");

-- 🛑 نهاية [الجزء 23 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 24 من 137] ابدأ النسخ من هنا: جدول: Inventory
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Inventory" (
    "id" TEXT NOT NULL,
    "variantId" TEXT NOT NULL,
    "currentStock" INTEGER NOT NULL DEFAULT 0,
    "minThreshold" INTEGER NOT NULL DEFAULT 5,
    "costPrice" DECIMAL(10,2) NOT NULL,
    "lastRestockDate" TIMESTAMP(3),
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Inventory_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "Inventory_variantId_key" ON "Inventory"("variantId");

-- 🛑 نهاية [الجزء 24 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 25 من 137] ابدأ النسخ من هنا: جدول: InventoryMovement
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "InventoryMovement" (
    "id" TEXT NOT NULL,
    "inventoryId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL,
    "type" "StockMovementType" NOT NULL,
    "notes" TEXT,
    "actorId" TEXT,
    "reference" TEXT,
    "purchaseOrderId" TEXT,
    "goodsReceiptId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "InventoryMovement_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "InventoryMovement_inventoryId_idx" ON "InventoryMovement"("inventoryId");
CREATE INDEX IF NOT EXISTS "InventoryMovement_purchaseOrderId_idx" ON "InventoryMovement"("purchaseOrderId");
CREATE INDEX IF NOT EXISTS "InventoryMovement_goodsReceiptId_idx" ON "InventoryMovement"("goodsReceiptId");

-- 🛑 نهاية [الجزء 25 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 26 من 137] ابدأ النسخ من هنا: جدول: Cart
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Cart" (
    "id" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "couponCode" TEXT,
    "discountAmount" DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    "reminderSentAt" TIMESTAMP(3),
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Cart_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "Cart_customerProfileId_key" ON "Cart"("customerProfileId");

-- 🛑 نهاية [الجزء 26 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 27 من 137] ابدأ النسخ من هنا: جدول: CartItem
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "CartItem" (
    "id" TEXT NOT NULL,
    "cartId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "variantId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CartItem_pkey" PRIMARY KEY ("id")
);

-- 🛑 نهاية [الجزء 27 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 28 من 137] ابدأ النسخ من هنا: جدول: Order
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Order" (
    "id" TEXT NOT NULL,
    "orderNumber" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "addressId" TEXT NOT NULL,
    "status" "OrderStatus" NOT NULL DEFAULT 'PENDING',
    "paymentMethod" "PaymentMethod" NOT NULL DEFAULT 'CASH_ON_DELIVERY',
    "paymentStatus" "PaymentStatus" NOT NULL DEFAULT 'PENDING',
    "subtotal" DECIMAL(10,2) NOT NULL,
    "shippingFee" DECIMAL(10,2) NOT NULL,
    "discountTotal" DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    "giftCardCode" TEXT,
    "giftCardDiscount" DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    "grandTotal" DECIMAL(10,2) NOT NULL,
    "internalNotes" TEXT,
    "customerNotes" TEXT,
    "courierLocation" TEXT,
    "destinationLocation" TEXT,
    "originLat" DOUBLE PRECISION,
    "originLng" DOUBLE PRECISION,
    "destLat" DOUBLE PRECISION,
    "destLng" DOUBLE PRECISION,
    "distanceKm" DOUBLE PRECISION,
    "manualEtaMinutes" INTEGER,
    "autoEtaMinutes" INTEGER,
    "etaUpdatedAt" TIMESTAMP(3),
    "isUrgentCrisis" BOOLEAN NOT NULL DEFAULT false,
    "crisisType" TEXT,
    "crisisReason" TEXT,
    "crisisStartedAt" TIMESTAMP(3),
    "crisisResolvedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Order_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "Order_orderNumber_key" ON "Order"("orderNumber");
CREATE INDEX IF NOT EXISTS "Order_userId_idx" ON "Order"("userId");
CREATE INDEX IF NOT EXISTS "Order_orderNumber_idx" ON "Order"("orderNumber");
CREATE INDEX IF NOT EXISTS "Order_status_idx" ON "Order"("status");
CREATE INDEX IF NOT EXISTS "Order_isUrgentCrisis_idx" ON "Order"("isUrgentCrisis");

-- 🛑 نهاية [الجزء 28 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 29 من 137] ابدأ النسخ من هنا: جدول: OrderItem
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "OrderItem" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "variantId" TEXT NOT NULL,
    "unitPrice" DECIMAL(10,2) NOT NULL,
    "quantity" INTEGER NOT NULL,
    "totalPrice" DECIMAL(10,2) NOT NULL,

    CONSTRAINT "OrderItem_pkey" PRIMARY KEY ("id")
);

-- 🛑 نهاية [الجزء 29 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 30 من 137] ابدأ النسخ من هنا: جدول: OrderStatusHistory
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "OrderStatusHistory" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "status" "OrderStatus" NOT NULL,
    "notes" TEXT,
    "updatedBy" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "OrderStatusHistory_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "OrderStatusHistory_orderId_idx" ON "OrderStatusHistory"("orderId");

-- 🛑 نهاية [الجزء 30 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 31 من 137] ابدأ النسخ من هنا: جدول: Review
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Review" (
    "id" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "rating" INTEGER NOT NULL,
    "comment" TEXT,
    "isVerifiedPurchase" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Review_pkey" PRIMARY KEY ("id")
);

-- 🛑 نهاية [الجزء 31 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 32 من 137] ابدأ النسخ من هنا: جدول: Competitor
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Competitor" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "websiteUrl" TEXT,
    "instagramHandle" TEXT,
    "notes" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Competitor_pkey" PRIMARY KEY ("id")
);

-- 🛑 نهاية [الجزء 32 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 33 من 137] ابدأ النسخ من هنا: جدول: CompetitorProductMatch
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "CompetitorProductMatch" (
    "id" TEXT NOT NULL,
    "competitorId" TEXT NOT NULL,
    "padhouseProdId" TEXT NOT NULL,
    "externalTitle" TEXT NOT NULL,
    "productUrl" TEXT,
    "currentPrice" DECIMAL(10,2) NOT NULL,
    "previousPrice" DECIMAL(10,2),
    "isAvailable" BOOLEAN NOT NULL DEFAULT true,
    "isVerified" BOOLEAN NOT NULL DEFAULT true,
    "lastCheckedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CompetitorProductMatch_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "CompetitorProductMatch_competitorId_idx" ON "CompetitorProductMatch"("competitorId");
CREATE INDEX IF NOT EXISTS "CompetitorProductMatch_padhouseProdId_idx" ON "CompetitorProductMatch"("padhouseProdId");

-- 🛑 نهاية [الجزء 33 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 34 من 137] ابدأ النسخ من هنا: جدول: CompetitorPriceHistory
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "CompetitorPriceHistory" (
    "id" TEXT NOT NULL,
    "matchId" TEXT NOT NULL,
    "recordedPrice" DECIMAL(10,2) NOT NULL,
    "discountTag" TEXT,
    "capturedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CompetitorPriceHistory_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "CompetitorPriceHistory_matchId_idx" ON "CompetitorPriceHistory"("matchId");

-- 🛑 نهاية [الجزء 34 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 35 من 137] ابدأ النسخ من هنا: جدول: CompetitorPromotion
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "CompetitorPromotion" (
    "id" TEXT NOT NULL,
    "competitorId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "promoType" TEXT NOT NULL,
    "discountText" TEXT,
    "startDate" TIMESTAMP(3),
    "endDate" TIMESTAMP(3),
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CompetitorPromotion_pkey" PRIMARY KEY ("id")
);

-- 🛑 نهاية [الجزء 35 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 36 من 137] ابدأ النسخ من هنا: جدول: SocialAccount
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "SocialAccount" (
    "id" TEXT NOT NULL,
    "platform" "SocialPlatform" NOT NULL,
    "accountHandle" TEXT NOT NULL,
    "followersCount" INTEGER NOT NULL DEFAULT 0,
    "followingCount" INTEGER NOT NULL DEFAULT 0,
    "postsCount" INTEGER NOT NULL DEFAULT 0,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SocialAccount_pkey" PRIMARY KEY ("id")
);

-- 🛑 نهاية [الجزء 36 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 37 من 137] ابدأ النسخ من هنا: جدول: SocialAnalyticsSnapshot
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "SocialAnalyticsSnapshot" (
    "id" TEXT NOT NULL,
    "accountId" TEXT NOT NULL,
    "recordedDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "followers" INTEGER NOT NULL,
    "reach" INTEGER NOT NULL,
    "impressions" INTEGER NOT NULL,
    "engagementRate" DECIMAL(10,4) NOT NULL,
    "likes" INTEGER NOT NULL,
    "comments" INTEGER NOT NULL,
    "shares" INTEGER NOT NULL,
    "saves" INTEGER NOT NULL,
    "profileVisits" INTEGER NOT NULL,

    CONSTRAINT "SocialAnalyticsSnapshot_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "SocialAnalyticsSnapshot_accountId_idx" ON "SocialAnalyticsSnapshot"("accountId");

-- 🛑 نهاية [الجزء 37 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 38 من 137] ابدأ النسخ من هنا: جدول: ContentCalendarItem
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "ContentCalendarItem" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "captionAr" TEXT NOT NULL,
    "captionEn" TEXT,
    "hashtags" TEXT[],
    "platforms" "SocialPlatform"[],
    "mediaUrls" TEXT[],
    "status" "ContentStatus" NOT NULL DEFAULT 'IDEA',
    "scheduledFor" TIMESTAMP(3),
    "publishedAt" TIMESTAMP(3),
    "assignedToId" TEXT,
    "internalNotes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ContentCalendarItem_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "ContentCalendarItem_status_idx" ON "ContentCalendarItem"("status");

-- 🛑 نهاية [الجزء 38 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 39 من 137] ابدأ النسخ من هنا: جدول: AutomationLog
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "AutomationLog" (
    "id" TEXT NOT NULL,
    "workflowName" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "payload" JSONB,
    "response" JSONB,
    "executedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AutomationLog_pkey" PRIMARY KEY ("id")
);

-- 🛑 نهاية [الجزء 39 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 40 من 137] ابدأ النسخ من هنا: جدول: AuditLog
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "AuditLog" (
    "id" TEXT NOT NULL,
    "userId" TEXT,
    "action" TEXT NOT NULL,
    "targetId" TEXT,
    "meta" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AuditLog_pkey" PRIMARY KEY ("id")
);

-- 🛑 نهاية [الجزء 40 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 41 من 137] ابدأ النسخ من هنا: جدول: Coupon
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Coupon" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "type" TEXT NOT NULL DEFAULT 'FIXED',
    "value" DECIMAL(10,2) NOT NULL DEFAULT 0,
    "minSubtotal" DECIMAL(10,2) NOT NULL DEFAULT 0,
    "maxDiscount" DECIMAL(10,2),
    "usageLimit" INTEGER,
    "usedCount" INTEGER NOT NULL DEFAULT 0,
    "perCustomerLimit" INTEGER NOT NULL DEFAULT 1,
    "startsAt" TIMESTAMP(3),
    "endsAt" TIMESTAMP(3),
    "descriptionAr" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Coupon_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "Coupon_code_key" ON "Coupon"("code");
CREATE INDEX IF NOT EXISTS "Coupon_code_idx" ON "Coupon"("code");

-- 🛑 نهاية [الجزء 41 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 42 من 137] ابدأ النسخ من هنا: جدول: CouponRedemption
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "CouponRedemption" (
    "id" TEXT NOT NULL,
    "couponId" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "orderId" TEXT,
    "amount" DECIMAL(10,2) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CouponRedemption_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "CouponRedemption_couponId_idx" ON "CouponRedemption"("couponId");
CREATE INDEX IF NOT EXISTS "CouponRedemption_customerProfileId_idx" ON "CouponRedemption"("customerProfileId");

-- 🛑 نهاية [الجزء 42 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 43 من 137] ابدأ النسخ من هنا: جدول: WishlistItem
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "WishlistItem" (
    "id" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WishlistItem_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "WishlistItem_customerProfileId_idx" ON "WishlistItem"("customerProfileId");
CREATE UNIQUE INDEX IF NOT EXISTS "WishlistItem_customerProfileId_productId_key" ON "WishlistItem"("customerProfileId", "productId");

-- 🛑 نهاية [الجزء 43 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 44 من 137] ابدأ النسخ من هنا: جدول: RecentlyViewed
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "RecentlyViewed" (
    "id" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "viewedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RecentlyViewed_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "RecentlyViewed_customerProfileId_idx" ON "RecentlyViewed"("customerProfileId");
CREATE UNIQUE INDEX IF NOT EXISTS "RecentlyViewed_customerProfileId_productId_key" ON "RecentlyViewed"("customerProfileId", "productId");

-- 🛑 نهاية [الجزء 44 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 45 من 137] ابدأ النسخ من هنا: جدول: BackInStockAlert
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "BackInStockAlert" (
    "id" TEXT NOT NULL,
    "customerProfileId" TEXT,
    "productId" TEXT NOT NULL,
    "variantId" TEXT,
    "email" TEXT,
    "phone" TEXT,
    "isNotified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "BackInStockAlert_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "BackInStockAlert_productId_idx" ON "BackInStockAlert"("productId");

-- 🛑 نهاية [الجزء 45 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 46 من 137] ابدأ النسخ من هنا: جدول: Bundle
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Bundle" (
    "id" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "titleAr" TEXT NOT NULL,
    "descriptionAr" TEXT,
    "discountType" TEXT NOT NULL DEFAULT 'PERCENT',
    "discountValue" DECIMAL(10,2) NOT NULL DEFAULT 0,
    "imageUrl" TEXT,
    "displayOrder" INTEGER NOT NULL DEFAULT 0,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Bundle_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "Bundle_slug_key" ON "Bundle"("slug");

-- 🛑 نهاية [الجزء 46 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 47 من 137] ابدأ النسخ من هنا: جدول: BundleItem
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "BundleItem" (
    "id" TEXT NOT NULL,
    "bundleId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "BundleItem_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "BundleItem_bundleId_idx" ON "BundleItem"("bundleId");

-- 🛑 نهاية [الجزء 47 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 48 من 137] ابدأ النسخ من هنا: جدول: FlashSale
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "FlashSale" (
    "id" TEXT NOT NULL,
    "titleAr" TEXT NOT NULL,
    "discountPercent" INTEGER NOT NULL,
    "startsAt" TIMESTAMP(3) NOT NULL,
    "endsAt" TIMESTAMP(3) NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "FlashSale_pkey" PRIMARY KEY ("id")
);

-- 🛑 نهاية [الجزء 48 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 49 من 137] ابدأ النسخ من هنا: جدول: FlashSaleItem
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "FlashSaleItem" (
    "id" TEXT NOT NULL,
    "flashSaleId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,

    CONSTRAINT "FlashSaleItem_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "FlashSaleItem_flashSaleId_idx" ON "FlashSaleItem"("flashSaleId");

-- 🛑 نهاية [الجزء 49 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 50 من 137] ابدأ النسخ من هنا: جدول: LoyaltyAccount
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "LoyaltyAccount" (
    "id" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "points" INTEGER NOT NULL DEFAULT 0,
    "tier" TEXT NOT NULL DEFAULT 'BRONZE',
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "LoyaltyAccount_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "LoyaltyAccount_customerProfileId_key" ON "LoyaltyAccount"("customerProfileId");

-- 🛑 نهاية [الجزء 50 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 51 من 137] ابدأ النسخ من هنا: جدول: LoyaltyTransaction
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "LoyaltyTransaction" (
    "id" TEXT NOT NULL,
    "loyaltyAccountId" TEXT NOT NULL,
    "points" INTEGER NOT NULL,
    "type" TEXT NOT NULL,
    "notes" TEXT,
    "orderId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "LoyaltyTransaction_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "LoyaltyTransaction_loyaltyAccountId_idx" ON "LoyaltyTransaction"("loyaltyAccountId");

-- 🛑 نهاية [الجزء 51 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 52 من 137] ابدأ النسخ من هنا: جدول: Referral
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Referral" (
    "id" TEXT NOT NULL,
    "ownerProfileId" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "refereeEmail" TEXT,
    "status" TEXT NOT NULL DEFAULT 'PENDING',
    "rewardPoints" INTEGER NOT NULL DEFAULT 50,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Referral_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "Referral_code_key" ON "Referral"("code");
CREATE INDEX IF NOT EXISTS "Referral_ownerProfileId_idx" ON "Referral"("ownerProfileId");

-- 🛑 نهاية [الجزء 52 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 53 من 137] ابدأ النسخ من هنا: جدول: GiftCard
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "GiftCard" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "initialBalance" DECIMAL(10,2) NOT NULL,
    "balance" DECIMAL(10,2) NOT NULL,
    "currency" TEXT NOT NULL DEFAULT 'ILS',
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "expiresAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "GiftCard_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "GiftCard_code_key" ON "GiftCard"("code");

-- 🛑 نهاية [الجزء 53 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 54 من 137] ابدأ النسخ من هنا: جدول: Warranty
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Warranty" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "serialNumber" TEXT,
    "months" INTEGER NOT NULL,
    "startsAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Warranty_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "Warranty_orderId_idx" ON "Warranty"("orderId");
CREATE INDEX IF NOT EXISTS "Warranty_customerProfileId_idx" ON "Warranty"("customerProfileId");

-- 🛑 نهاية [الجزء 54 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 55 من 137] ابدأ النسخ من هنا: جدول: Notification
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Notification" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "type" TEXT NOT NULL DEFAULT 'LOW_STOCK',
    "productId" TEXT,
    "userId" TEXT,
    "orderId" TEXT,
    "metadata" JSONB,
    "isUrgentCrisis" BOOLEAN NOT NULL DEFAULT false,
    "isRead" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Notification_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "Notification_productId_idx" ON "Notification"("productId");
CREATE INDEX IF NOT EXISTS "Notification_userId_idx" ON "Notification"("userId");
CREATE INDEX IF NOT EXISTS "Notification_orderId_idx" ON "Notification"("orderId");
CREATE INDEX IF NOT EXISTS "Notification_isRead_idx" ON "Notification"("isRead");
CREATE INDEX IF NOT EXISTS "Notification_createdAt_idx" ON "Notification"("createdAt");

-- 🛑 نهاية [الجزء 55 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 56 من 137] ابدأ النسخ من هنا: جدول: Supplier
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "Supplier" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "company" TEXT,
    "contactName" TEXT,
    "phone" TEXT NOT NULL,
    "email" TEXT,
    "address" TEXT,
    "city" TEXT,
    "notes" TEXT,
    "status" "SupplierStatus" NOT NULL DEFAULT 'ACTIVE',
    "leadTimeDays" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Supplier_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "Supplier_name_key" ON "Supplier"("name");
CREATE UNIQUE INDEX IF NOT EXISTS "Supplier_email_key" ON "Supplier"("email");
CREATE INDEX IF NOT EXISTS "Supplier_status_idx" ON "Supplier"("status");
CREATE INDEX IF NOT EXISTS "Supplier_name_idx" ON "Supplier"("name");

-- 🛑 نهاية [الجزء 56 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 57 من 137] ابدأ النسخ من هنا: جدول: PurchaseOrder
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "PurchaseOrder" (
    "id" TEXT NOT NULL,
    "orderNumber" TEXT NOT NULL,
    "supplierId" TEXT NOT NULL,
    "status" "PurchaseOrderStatus" NOT NULL DEFAULT 'DRAFT',
    "currency" TEXT NOT NULL DEFAULT 'ILS',
    "paymentTerms" TEXT,
    "orderDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expectedAt" TIMESTAMP(3),
    "receivedAt" TIMESTAMP(3),
    "notes" TEXT,
    "subtotal" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "discountTotal" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "taxTotal" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "shippingCost" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "grandTotal" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "createdById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PurchaseOrder_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "PurchaseOrder_orderNumber_key" ON "PurchaseOrder"("orderNumber");
CREATE INDEX IF NOT EXISTS "PurchaseOrder_supplierId_idx" ON "PurchaseOrder"("supplierId");
CREATE INDEX IF NOT EXISTS "PurchaseOrder_status_idx" ON "PurchaseOrder"("status");
CREATE INDEX IF NOT EXISTS "PurchaseOrder_createdAt_idx" ON "PurchaseOrder"("createdAt");

-- 🛑 نهاية [الجزء 57 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 58 من 137] ابدأ النسخ من هنا: جدول: PurchaseOrderItem
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "PurchaseOrderItem" (
    "id" TEXT NOT NULL,
    "purchaseOrderId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "productName" TEXT NOT NULL,
    "sku" TEXT NOT NULL,
    "orderedQuantity" INTEGER NOT NULL,
    "receivedQuantity" INTEGER NOT NULL DEFAULT 0,
    "unitCost" DECIMAL(12,2) NOT NULL,
    "discountRate" DECIMAL(5,2) NOT NULL DEFAULT 0,
    "taxRate" DECIMAL(5,2) NOT NULL DEFAULT 0,
    "discountAmount" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "taxAmount" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "lineSubtotal" DECIMAL(12,2) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PurchaseOrderItem_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "PurchaseOrderItem_purchaseOrderId_idx" ON "PurchaseOrderItem"("purchaseOrderId");
CREATE INDEX IF NOT EXISTS "PurchaseOrderItem_productId_idx" ON "PurchaseOrderItem"("productId");

-- 🛑 نهاية [الجزء 58 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 59 من 137] ابدأ النسخ من هنا: جدول: PurchaseOrderStatusHistory
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "PurchaseOrderStatusHistory" (
    "id" TEXT NOT NULL,
    "purchaseOrderId" TEXT NOT NULL,
    "fromStatus" "PurchaseOrderStatus",
    "toStatus" "PurchaseOrderStatus" NOT NULL,
    "notes" TEXT,
    "actorId" TEXT,
    "actorName" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PurchaseOrderStatusHistory_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "PurchaseOrderStatusHistory_purchaseOrderId_idx" ON "PurchaseOrderStatusHistory"("purchaseOrderId");

-- 🛑 نهاية [الجزء 59 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 60 من 137] ابدأ النسخ من هنا: جدول: GoodsReceipt
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "GoodsReceipt" (
    "id" TEXT NOT NULL,
    "receiptNumber" TEXT NOT NULL,
    "purchaseOrderId" TEXT NOT NULL,
    "receivedById" TEXT,
    "receivedByName" TEXT,
    "receivedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "GoodsReceipt_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE UNIQUE INDEX IF NOT EXISTS "GoodsReceipt_receiptNumber_key" ON "GoodsReceipt"("receiptNumber");
CREATE INDEX IF NOT EXISTS "GoodsReceipt_purchaseOrderId_idx" ON "GoodsReceipt"("purchaseOrderId");
CREATE INDEX IF NOT EXISTS "GoodsReceipt_receivedAt_idx" ON "GoodsReceipt"("receivedAt");

-- 🛑 نهاية [الجزء 60 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 61 من 137] ابدأ النسخ من هنا: جدول: GoodsReceiptItem
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE TABLE IF NOT EXISTS "GoodsReceiptItem" (
    "id" TEXT NOT NULL,
    "goodsReceiptId" TEXT NOT NULL,
    "purchaseOrderItemId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "productName" TEXT NOT NULL,
    "sku" TEXT NOT NULL,
    "quantityReceived" INTEGER NOT NULL,
    "unitCost" DECIMAL(12,2) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "GoodsReceiptItem_pkey" PRIMARY KEY ("id")
);

-- فهارس الجدول:
CREATE INDEX IF NOT EXISTS "GoodsReceiptItem_goodsReceiptId_idx" ON "GoodsReceiptItem"("goodsReceiptId");
CREATE INDEX IF NOT EXISTS "GoodsReceiptItem_purchaseOrderItemId_idx" ON "GoodsReceiptItem"("purchaseOrderItemId");
CREATE INDEX IF NOT EXISTS "GoodsReceiptItem_productId_idx" ON "GoodsReceiptItem"("productId");

-- 🛑 نهاية [الجزء 61 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 62 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: RefreshToken
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "RefreshToken" ADD CONSTRAINT "RefreshToken_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 62 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 63 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: CustomerProfile
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "CustomerProfile" ADD CONSTRAINT "CustomerProfile_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 63 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 64 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: Address
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "Address" ADD CONSTRAINT "Address_customerProfileId_fkey" FOREIGN KEY ("customerProfileId") REFERENCES "CustomerProfile"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 64 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 65 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: Product
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "Product" ADD CONSTRAINT "Product_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "Category"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 65 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 66 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: DemandForecast
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "DemandForecast" ADD CONSTRAINT "DemandForecast_runId_fkey" FOREIGN KEY ("runId") REFERENCES "DemandForecastRun"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "DemandForecast" ADD CONSTRAINT "DemandForecast_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 66 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 67 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: ForecastProductResult
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "ForecastProductResult" ADD CONSTRAINT "ForecastProductResult_runId_fkey" FOREIGN KEY ("runId") REFERENCES "DemandForecastRun"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "ForecastProductResult" ADD CONSTRAINT "ForecastProductResult_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 67 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 68 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: ForecastConfiguration
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "ForecastConfiguration" ADD CONSTRAINT "ForecastConfiguration_updatedById_fkey" FOREIGN KEY ("updatedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 68 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 69 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: ReplenishmentRecommendation
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "ReplenishmentRecommendation" ADD CONSTRAINT "ReplenishmentRecommendation_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 69 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 70 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: ProductImage
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "ProductImage" ADD CONSTRAINT "ProductImage_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 70 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 71 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: ProductVariant
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "ProductVariant" ADD CONSTRAINT "ProductVariant_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 71 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 72 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: Inventory
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "Inventory" ADD CONSTRAINT "Inventory_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES "ProductVariant"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 72 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 73 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: InventoryMovement
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "InventoryMovement" ADD CONSTRAINT "InventoryMovement_inventoryId_fkey" FOREIGN KEY ("inventoryId") REFERENCES "Inventory"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "InventoryMovement" ADD CONSTRAINT "InventoryMovement_purchaseOrderId_fkey" FOREIGN KEY ("purchaseOrderId") REFERENCES "PurchaseOrder"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "InventoryMovement" ADD CONSTRAINT "InventoryMovement_goodsReceiptId_fkey" FOREIGN KEY ("goodsReceiptId") REFERENCES "GoodsReceipt"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 73 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 74 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: Cart
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "Cart" ADD CONSTRAINT "Cart_customerProfileId_fkey" FOREIGN KEY ("customerProfileId") REFERENCES "CustomerProfile"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 74 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 75 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: CartItem
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "CartItem" ADD CONSTRAINT "CartItem_cartId_fkey" FOREIGN KEY ("cartId") REFERENCES "Cart"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "CartItem" ADD CONSTRAINT "CartItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "CartItem" ADD CONSTRAINT "CartItem_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES "ProductVariant"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 75 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 76 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: Order
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "Order" ADD CONSTRAINT "Order_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "Order" ADD CONSTRAINT "Order_addressId_fkey" FOREIGN KEY ("addressId") REFERENCES "Address"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 76 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 77 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: OrderItem
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "OrderItem" ADD CONSTRAINT "OrderItem_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "Order"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "OrderItem" ADD CONSTRAINT "OrderItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "OrderItem" ADD CONSTRAINT "OrderItem_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES "ProductVariant"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 77 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 78 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: OrderStatusHistory
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "OrderStatusHistory" ADD CONSTRAINT "OrderStatusHistory_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "Order"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 78 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 79 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: Review
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "Review" ADD CONSTRAINT "Review_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "Review" ADD CONSTRAINT "Review_customerProfileId_fkey" FOREIGN KEY ("customerProfileId") REFERENCES "CustomerProfile"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 79 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 80 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: CompetitorProductMatch
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "CompetitorProductMatch" ADD CONSTRAINT "CompetitorProductMatch_competitorId_fkey" FOREIGN KEY ("competitorId") REFERENCES "Competitor"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "CompetitorProductMatch" ADD CONSTRAINT "CompetitorProductMatch_padhouseProdId_fkey" FOREIGN KEY ("padhouseProdId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 80 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 81 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: CompetitorPriceHistory
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "CompetitorPriceHistory" ADD CONSTRAINT "CompetitorPriceHistory_matchId_fkey" FOREIGN KEY ("matchId") REFERENCES "CompetitorProductMatch"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 81 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 82 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: CompetitorPromotion
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "CompetitorPromotion" ADD CONSTRAINT "CompetitorPromotion_competitorId_fkey" FOREIGN KEY ("competitorId") REFERENCES "Competitor"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 82 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 83 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: SocialAnalyticsSnapshot
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "SocialAnalyticsSnapshot" ADD CONSTRAINT "SocialAnalyticsSnapshot_accountId_fkey" FOREIGN KEY ("accountId") REFERENCES "SocialAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 83 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 84 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: ContentCalendarItem
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "ContentCalendarItem" ADD CONSTRAINT "ContentCalendarItem_assignedToId_fkey" FOREIGN KEY ("assignedToId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 84 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 85 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: AuditLog
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "AuditLog" ADD CONSTRAINT "AuditLog_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 85 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 86 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: CouponRedemption
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "CouponRedemption" ADD CONSTRAINT "CouponRedemption_couponId_fkey" FOREIGN KEY ("couponId") REFERENCES "Coupon"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "CouponRedemption" ADD CONSTRAINT "CouponRedemption_customerProfileId_fkey" FOREIGN KEY ("customerProfileId") REFERENCES "CustomerProfile"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 86 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 87 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: WishlistItem
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "WishlistItem" ADD CONSTRAINT "WishlistItem_customerProfileId_fkey" FOREIGN KEY ("customerProfileId") REFERENCES "CustomerProfile"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "WishlistItem" ADD CONSTRAINT "WishlistItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 87 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 88 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: RecentlyViewed
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "RecentlyViewed" ADD CONSTRAINT "RecentlyViewed_customerProfileId_fkey" FOREIGN KEY ("customerProfileId") REFERENCES "CustomerProfile"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "RecentlyViewed" ADD CONSTRAINT "RecentlyViewed_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 88 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 89 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: BackInStockAlert
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "BackInStockAlert" ADD CONSTRAINT "BackInStockAlert_customerProfileId_fkey" FOREIGN KEY ("customerProfileId") REFERENCES "CustomerProfile"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "BackInStockAlert" ADD CONSTRAINT "BackInStockAlert_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 89 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 90 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: BundleItem
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "BundleItem" ADD CONSTRAINT "BundleItem_bundleId_fkey" FOREIGN KEY ("bundleId") REFERENCES "Bundle"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "BundleItem" ADD CONSTRAINT "BundleItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 90 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 91 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: FlashSaleItem
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "FlashSaleItem" ADD CONSTRAINT "FlashSaleItem_flashSaleId_fkey" FOREIGN KEY ("flashSaleId") REFERENCES "FlashSale"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "FlashSaleItem" ADD CONSTRAINT "FlashSaleItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 91 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 92 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: LoyaltyAccount
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "LoyaltyAccount" ADD CONSTRAINT "LoyaltyAccount_customerProfileId_fkey" FOREIGN KEY ("customerProfileId") REFERENCES "CustomerProfile"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 92 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 93 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: LoyaltyTransaction
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "LoyaltyTransaction" ADD CONSTRAINT "LoyaltyTransaction_loyaltyAccountId_fkey" FOREIGN KEY ("loyaltyAccountId") REFERENCES "LoyaltyAccount"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 93 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 94 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: Referral
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "Referral" ADD CONSTRAINT "Referral_ownerProfileId_fkey" FOREIGN KEY ("ownerProfileId") REFERENCES "CustomerProfile"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 94 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 95 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: Warranty
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "Warranty" ADD CONSTRAINT "Warranty_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "Order"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "Warranty" ADD CONSTRAINT "Warranty_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "Warranty" ADD CONSTRAINT "Warranty_customerProfileId_fkey" FOREIGN KEY ("customerProfileId") REFERENCES "CustomerProfile"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 95 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 96 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: Notification
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "Notification" ADD CONSTRAINT "Notification_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "Notification" ADD CONSTRAINT "Notification_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 96 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 97 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: PurchaseOrder
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "PurchaseOrder" ADD CONSTRAINT "PurchaseOrder_supplierId_fkey" FOREIGN KEY ("supplierId") REFERENCES "Supplier"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "PurchaseOrder" ADD CONSTRAINT "PurchaseOrder_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 97 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 98 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: PurchaseOrderItem
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "PurchaseOrderItem" ADD CONSTRAINT "PurchaseOrderItem_purchaseOrderId_fkey" FOREIGN KEY ("purchaseOrderId") REFERENCES "PurchaseOrder"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "PurchaseOrderItem" ADD CONSTRAINT "PurchaseOrderItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 98 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 99 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: PurchaseOrderStatusHistory
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "PurchaseOrderStatusHistory" ADD CONSTRAINT "PurchaseOrderStatusHistory_purchaseOrderId_fkey" FOREIGN KEY ("purchaseOrderId") REFERENCES "PurchaseOrder"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 99 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 100 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: GoodsReceipt
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "GoodsReceipt" ADD CONSTRAINT "GoodsReceipt_purchaseOrderId_fkey" FOREIGN KEY ("purchaseOrderId") REFERENCES "PurchaseOrder"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "GoodsReceipt" ADD CONSTRAINT "GoodsReceipt_receivedById_fkey" FOREIGN KEY ("receivedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 100 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 101 من 137] ابدأ النسخ من هنا: علاقات ومفاتيح جدول: GoodsReceiptItem
-- ╚══════════════════════════════════════════════════════════════════════╝

DO $$ BEGIN
    ALTER TABLE "GoodsReceiptItem" ADD CONSTRAINT "GoodsReceiptItem_goodsReceiptId_fkey" FOREIGN KEY ("goodsReceiptId") REFERENCES "GoodsReceipt"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "GoodsReceiptItem" ADD CONSTRAINT "GoodsReceiptItem_purchaseOrderItemId_fkey" FOREIGN KEY ("purchaseOrderItemId") REFERENCES "PurchaseOrderItem"("id") ON DELETE CASCADE ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

DO $$ BEGIN
    ALTER TABLE "GoodsReceiptItem" ADD CONSTRAINT "GoodsReceiptItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- 🛑 نهاية [الجزء 101 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 102 من 137] ابدأ النسخ من هنا: بيانات جدول User (12 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "User" ("id", "email", "passwordHash", "fullName", "phone", "role", "isActive", "createdAt", "updatedAt")
VALUES
  ('0b360169-21ad-4b28-bf49-af29692fa77f', 'adimn123@gmail.com', '$2b$10$rQywsGugs.pf1ecWnnWwU.uawJtkdF7j244/lPmcx9gnzPlexRSZy', 'مدير نظام بادهاوس', '+970599000000', 'SUPER_ADMIN', TRUE, '2026-11-12 18:51:23.421+00', '2026-11-16 14:57:11.988+00'),
  ('20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', 'ahmad@padhouse.ps', '$2b$10$uW8NroayeLRhdPRyDrajuuS.9pOhFCXZYBW4HiPB0i2uBbmreS5qS', 'أحمد الفلسطيني', '+970 59 912 3456', 'CUSTOMER', TRUE, '2026-11-12 18:51:23.575+00', '2026-11-12 18:51:23.575+00'),
  ('17e53cae-363a-4147-b8fa-955e63336e34', 'phase5.0235b2af@padhouse.ps', '$2b$10$tiLs4dktQhlGeqkMfYpkRuESbc10Gm8//FyXDdxa0GS7nbKIvOTvW', '???? ??? ??? 5', '+970599123456', 'CUSTOMER', TRUE, '2026-11-12 19:38:27.745+00', '2026-11-12 19:38:27.745+00'),
  ('f9c98a7d-54d4-4422-a7cc-04c0ee20fe21', 'phase5.a18306e7@padhouse.ps', '$2b$10$Fddbokc5oSOaJNwU7JgU1OFEBEe68lXiou9D.4VGjJvwyHsxjRfLa', '???? ??? ??? 5', '+970599123456', 'CUSTOMER', TRUE, '2026-11-12 19:39:01.868+00', '2026-11-12 19:39:01.868+00'),
  ('5611ccd5-6d0f-4749-b45f-3bd02bf50361', 'phase5.f96fe706@padhouse.ps', '$2b$10$q1xNB8RHmUw9V7NzRNvP5.vaI9dxaUOgwGxZz6t05cvo10/l6n5kG', '???? ??? ??? 5', '+970599123456', 'CUSTOMER', TRUE, '2026-11-12 19:39:20.359+00', '2026-11-12 19:39:20.359+00'),
  ('30cdee98-cfe2-4b16-b4e3-162f93044850', 'phase5.7c5ca275@padhouse.ps', '$2b$10$H.n.LnrZFiAExVzLkc/mIuXfXos6/.jq.O8WUccsUatf64YyLVuL.', 'عميل فحص فاز 5', '0599123456', 'CUSTOMER', TRUE, '2026-11-12 19:40:03.746+00', '2026-11-12 19:40:03.746+00'),
  ('a32686ea-f53a-4773-9228-31b62b050ca2', 'phase5cart.511dce27@padhouse.ps', '$2b$10$9Z0LaXN.yj8dEpr9GQ7sj.ST/rM4035rOj0dRYxeUG.upmCbFxx/u', 'Cart Probe', '0599111222', 'CUSTOMER', TRUE, '2026-11-12 19:41:49.580+00', '2026-11-12 19:41:49.580+00'),
  ('9614aebc-35a7-40dc-b473-f75b1aaa2a35', 'test_c1_1794580708260@padhouse.ps', '$2b$10$z74m/Kc5wKe7ppnPtQLyJug4hR8rPyGFB9juA5SG5qlReJOx1/tTW', 'Test Customer 1', '0599111222', 'CUSTOMER', TRUE, '2026-11-13 14:38:28.496+00', '2026-11-13 14:38:28.496+00'),
  ('31e73f28-f9fe-4509-bb5f-e0c2ac8822c7', 'test_c2_1794580708260@padhouse.ps', '$2b$10$P.F9Ad3A31px8FKfbpNtcutZoj8LkUj8G.S3PSeFk/EC9.x0phJbW', 'Test Customer 2', '0599333444', 'CUSTOMER', TRUE, '2026-11-13 14:38:28.634+00', '2026-11-13 14:38:28.634+00'),
  ('20f21d09-0293-4800-95b3-4eba3d91a18b', 'test_inel_1794580734189@padhouse.ps', '$2b$10$XR0D6BzcmLh2ROJbCrin5u/ing3uE4WOxHjgqKLNQPsw/f083grqS', 'Test Ineligible', '0599555666', 'CUSTOMER', TRUE, '2026-11-13 14:38:54.288+00', '2026-11-13 14:38:54.288+00'),
  ('bb0247ee-2082-4284-9f4f-f225a19a675d', 'admin@padhouse.ps', '$2b$10$Dpv7oCC0Qs/kbHAiUsU6j.vPdkOYH7Pt6nxXhJlonDCa2AGWPSqPm', 'مدير عمليات المتجر (Admin)', '+970599000001', 'ADMIN', TRUE, '2026-11-13 16:45:53.100+00', '2026-11-16 14:57:12.140+00'),
  ('476cbf3d-5bbb-479c-99ef-4e891bfccd75', 'test_1794588451549@padhouse.ps', '$2b$10$chPNRFdg7l5SA0QBPHVMieR3psrwBWmu.ENTG1ZBaynqTqzlA1U8.', 'مستخدم تجريبي جديد', '+970 59 888 7777', 'CUSTOMER', TRUE, '2026-11-13 16:47:31.623+00', '2026-11-13 16:47:31.623+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 102 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 103 من 137] ابدأ النسخ من هنا: بيانات جدول CustomerProfile (12 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "CustomerProfile" ("id", "userId", "preferredLocale", "avatarUrl", "createdAt", "updatedAt")
VALUES
  ('a529f8df-bd0a-4491-a340-068280ca97d4', '0b360169-21ad-4b28-bf49-af29692fa77f', 'ar', NULL, '2026-11-12 18:51:23.421+00', '2026-11-12 18:51:23.421+00'),
  ('c6eb8b06-2969-4ed8-a208-7e219ff7c47f', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', 'ar', NULL, '2026-11-12 18:51:23.575+00', '2026-11-12 18:51:23.575+00'),
  ('1f296d4b-03d7-45c3-971c-6dbf1ee9c63f', '17e53cae-363a-4147-b8fa-955e63336e34', 'ar', NULL, '2026-11-12 19:38:27.745+00', '2026-11-12 19:38:27.745+00'),
  ('772e5bcc-d93b-4f17-92ea-f49d9f6bcd46', 'f9c98a7d-54d4-4422-a7cc-04c0ee20fe21', 'ar', NULL, '2026-11-12 19:39:01.868+00', '2026-11-12 19:39:01.868+00'),
  ('5bcb4b65-1d99-4930-bf02-818dffbc8620', '5611ccd5-6d0f-4749-b45f-3bd02bf50361', 'ar', NULL, '2026-11-12 19:39:20.359+00', '2026-11-12 19:39:20.359+00'),
  ('af0ef2f3-cf89-4643-b192-8312601c9fc6', '30cdee98-cfe2-4b16-b4e3-162f93044850', 'ar', NULL, '2026-11-12 19:40:03.746+00', '2026-11-12 19:40:03.746+00'),
  ('0edde567-5097-4086-b396-acec62a8aabe', 'a32686ea-f53a-4773-9228-31b62b050ca2', 'ar', NULL, '2026-11-12 19:41:49.580+00', '2026-11-12 19:41:49.580+00'),
  ('709baad9-3fbe-4fdd-94f7-d19175845588', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', 'ar', NULL, '2026-11-13 14:38:28.496+00', '2026-11-13 14:38:28.496+00'),
  ('f46c3e7c-c09b-4737-84b5-ce4b68be0051', '31e73f28-f9fe-4509-bb5f-e0c2ac8822c7', 'ar', NULL, '2026-11-13 14:38:28.634+00', '2026-11-13 14:38:28.634+00'),
  ('813c233a-0ad4-46f6-87a1-b0f27c00345e', '20f21d09-0293-4800-95b3-4eba3d91a18b', 'ar', NULL, '2026-11-13 14:38:54.288+00', '2026-11-13 14:38:54.288+00'),
  ('00f14656-89b2-4505-8f7a-304d1dfd6ccc', 'bb0247ee-2082-4284-9f4f-f225a19a675d', 'ar', NULL, '2026-11-13 16:45:53.100+00', '2026-11-13 16:45:53.100+00'),
  ('db76ee29-2b35-4957-bb5d-77920b09ba99', '476cbf3d-5bbb-479c-99ef-4e891bfccd75', 'ar', NULL, '2026-11-13 16:47:31.623+00', '2026-11-13 16:47:31.623+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 103 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 104 من 137] ابدأ النسخ من هنا: بيانات جدول Address (دفعة 1 من 2 - 15 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Address" ("id", "customerProfileId", "city", "street", "building", "floor", "isDefault", "phone", "createdAt")
VALUES
  ('10584f4c-829c-4a26-8751-cf698f1e1da6', 'c6eb8b06-2969-4ed8-a208-7e219ff7c47f', 'رام الله والبيرة', 'الماصيون، قرب قصر الثقافة', NULL, NULL, TRUE, '+970 59 912 3456', '2026-11-12 18:51:23.575+00'),
  ('57a494f8-31d9-4c3f-ba32-feda30315311', 'c6eb8b06-2969-4ed8-a208-7e219ff7c47f', 'القدس وضواحيها', 'Test Street 12', NULL, NULL, FALSE, '0599123456', '2026-11-12 18:54:18.183+00'),
  ('aec06d25-c76a-419f-9c6c-6fb80d5bf102', '1f296d4b-03d7-45c3-971c-6dbf1ee9c63f', '??? ???? ???????', '????????', NULL, NULL, TRUE, '+970599123456', '2026-11-12 19:38:27.745+00'),
  ('a1656f40-2bcb-4705-a4e7-c79fff11284b', '772e5bcc-d93b-4f17-92ea-f49d9f6bcd46', '??? ???? ???????', '????????', NULL, NULL, TRUE, '+970599123456', '2026-11-12 19:39:01.868+00'),
  ('6878d8fc-603c-440d-852f-60e65d80499c', '5bcb4b65-1d99-4930-bf02-818dffbc8620', '??? ???? ???????', '????????', NULL, NULL, TRUE, '+970599123456', '2026-11-12 19:39:20.359+00'),
  ('f88573c2-255a-4e7a-803e-2f04b2c13586', 'af0ef2f3-cf89-4643-b192-8312601c9fc6', 'رام الله والبيرة', 'الماصيون', NULL, NULL, TRUE, '0599123456', '2026-11-12 19:40:03.746+00'),
  ('dfef8f27-2c18-4ef6-8885-e27757ceed25', 'af0ef2f3-cf89-4643-b192-8312601c9fc6', 'رام الله والبيرة', 'الماصيون، قرب قصر الثقافة', NULL, NULL, FALSE, '0599123456', '2026-11-12 19:40:03.950+00'),
  ('895a85ed-2fe6-4eea-8219-25915b3681a8', '0edde567-5097-4086-b396-acec62a8aabe', 'نابلس', 'شارع فيصل', NULL, NULL, TRUE, '0599111222', '2026-11-12 19:41:49.580+00'),
  ('aae5b1c0-d347-43db-9ead-2fb69587a136', '709baad9-3fbe-4fdd-94f7-d19175845588', 'رام الله والبيرة', 'شارع القدس', NULL, NULL, TRUE, '0599111222', '2026-11-13 14:38:28.496+00'),
  ('2c60cdb8-07a8-4658-b81c-b1cedc353696', 'f46c3e7c-c09b-4737-84b5-ce4b68be0051', 'نابلس', 'شارع فيصل', NULL, NULL, TRUE, '0599333444', '2026-11-13 14:38:28.634+00'),
  ('413885bd-fef7-4841-82b2-b2e923ba6171', '709baad9-3fbe-4fdd-94f7-d19175845588', 'رام الله والبيرة', 'شارع الماصيون', NULL, NULL, FALSE, '0599111222', '2026-11-13 14:38:28.731+00'),
  ('6ecb0eb5-ca18-4b48-8167-97ed57a4cc03', '709baad9-3fbe-4fdd-94f7-d19175845588', 'رام الله والبيرة', 'شارع الإرسال', NULL, NULL, FALSE, '0599111222', '2026-11-13 14:38:28.871+00'),
  ('3d3e82b6-2905-407d-bbd3-518f128c53fe', '709baad9-3fbe-4fdd-94f7-d19175845588', 'رام الله والبيرة', 'شارع القدس', NULL, NULL, FALSE, '0599111222', '2026-11-13 14:38:28.955+00'),
  ('44bf829d-8586-4355-823c-caea47d37faa', '813c233a-0ad4-46f6-87a1-b0f27c00345e', 'رام الله والبيرة', 'شارع القدس', NULL, NULL, TRUE, '0599555666', '2026-11-13 14:38:54.288+00'),
  ('fb462549-6b8b-4841-9ec6-c6096896464a', '813c233a-0ad4-46f6-87a1-b0f27c00345e', 'رام الله والبيرة', 'شارع القدس', NULL, NULL, FALSE, '0599555666', '2026-11-13 14:38:54.354+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 104 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 105 من 137] ابدأ النسخ من هنا: بيانات جدول Address (دفعة 2 من 2 - 3 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Address" ("id", "customerProfileId", "city", "street", "building", "floor", "isDefault", "phone", "createdAt")
VALUES
  ('14f56c62-af34-48a5-9dc3-b8799939aa0c', 'db76ee29-2b35-4957-bb5d-77920b09ba99', 'نابلس', 'رفيديا، الشارع الرئيسي', NULL, NULL, TRUE, '+970 59 888 7777', '2026-11-13 16:47:31.623+00'),
  ('79e46cbf-2072-4b4d-9451-8964b099f773', 'db76ee29-2b35-4957-bb5d-77920b09ba99', 'نابلس', 'شارع رفيديا العام', NULL, NULL, FALSE, '0598887777', '2026-11-13 16:47:31.726+00'),
  ('323d7ca3-b195-4193-b9f8-fdd9d93a4d86', 'a529f8df-bd0a-4491-a340-068280ca97d4', 'رام الله والبيرة', 'الماصيون، قرب قصر الثقافة', NULL, NULL, FALSE, '0599000000', '2026-11-13 16:57:08.713+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 105 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 106 من 137] ابدأ النسخ من هنا: بيانات جدول Category (6 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Category" ("id", "slug", "nameAr", "nameEn", "description", "imageUrl", "displayOrder", "isActive", "createdAt", "updatedAt")
VALUES
  ('c463c42b-2e51-48b8-b73f-08ebbf77b439', 'cat_pens', 'الأقلام وملحقاتها', 'Pencils & Accessories', NULL, NULL, 1, TRUE, '2026-11-12 18:51:23.599+00', '2026-11-16 14:57:12.280+00'),
  ('3017f1ef-f06d-4759-b102-65226ef9da27', 'cat_cases', 'الحافظات والحقائب', 'Cases & Sleeves', NULL, NULL, 2, TRUE, '2026-11-12 18:51:23.627+00', '2026-11-16 14:57:12.298+00'),
  ('43bb1147-c059-4a56-afaf-0a4a83e1016e', 'cat_keyboards', 'لوحات المفاتيح', 'Keyboards', NULL, NULL, 3, TRUE, '2026-11-12 18:51:23.648+00', '2026-11-16 14:57:12.317+00'),
  ('d6cc5ba2-62c5-4e46-a3a5-1204b451f406', 'cat_stands', 'الحوامل والمساند', 'Stands & Mounts', NULL, NULL, 4, TRUE, '2026-11-12 18:51:23.670+00', '2026-11-16 14:57:12.335+00'),
  ('82e3f086-09f9-4dfa-bd86-a3a3b00e49e6', 'cat_chargers', 'الشواحن والكابلات', 'Chargers & Cables', NULL, NULL, 5, TRUE, '2026-11-12 18:51:23.689+00', '2026-11-16 14:57:12.360+00'),
  ('03c764bd-7918-495f-a7ee-f96f65bff617', 'cat_others', 'إكسسوارات أخرى', 'Other Accessories', NULL, NULL, 6, TRUE, '2026-11-12 18:51:23.719+00', '2026-11-16 14:57:12.381+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 106 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 107 من 137] ابدأ النسخ من هنا: بيانات جدول Product (دفعة 1 من 2 - 15 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Product" ("id", "sku", "nameAr", "nameEn", "descriptionAr", "descriptionEn", "categoryId", "basePrice", "salePrice", "isFeatured", "isActive", "ipadCompatibility", "warrantyMonths", "createdAt", "updatedAt")
VALUES
  ('prod-01', 'PH-PEN-01', 'PadHouse Pencil – قلم بادهاوس', 'PadHouse Pencil – قلم بادهاوس', 'قلم بادهاوس الذكي بدقة بكسل فائقة، حساسية إمالة للتظليل، تقنية رفض راحة اليد وشحن مغناطيسي متوافق وسريع.', 'قلم بادهاوس الذكي بدقة بكسل فائقة، حساسية إمالة للتظليل، تقنية رفض راحة اليد وشحن مغناطيسي متوافق وسريع.', 'c463c42b-2e51-48b8-b73f-08ebbf77b439', 150, 120, FALSE, TRUE, ARRAY['جميع موديلات iPad المدعومة']::TEXT[], 12, '2026-11-12 18:51:23.749+00', '2026-11-16 14:57:12.416+00'),
  ('prod-02', 'PH-TIP-02', 'رأس تبديل لقلم Apple الأصلي', 'رأس تبديل لقلم Apple الأصلي', 'رأس بديل فائق النعومة متوافق تماماً مع أقلام آبل الأصلية وأقلام بادهاوس لتجربة كتابة ورسم انسيابية.', 'رأس بديل فائق النعومة متوافق تماماً مع أقلام آبل الأصلية وأقلام بادهاوس لتجربة كتابة ورسم انسيابية.', 'c463c42b-2e51-48b8-b73f-08ebbf77b439', 15, 10, FALSE, TRUE, ARRAY['Apple Pencil 1 / 2 / PadHouse Pencil']::TEXT[], 12, '2026-11-12 18:51:23.816+00', '2026-11-16 14:57:12.440+00'),
  ('prod-03', 'PH-CAS-03', 'كفر iPad سيليكون شفاف', 'كفر iPad سيليكون شفاف', 'كفر سيليكون شفاف عالي النقاء ومقاوم للاصفرار لحماية الآيباد من الصدمات مع الحفاظ على تصميمه الأنيق.', 'كفر سيليكون شفاف عالي النقاء ومقاوم للاصفرار لحماية الآيباد من الصدمات مع الحفاظ على تصميمه الأنيق.', '3017f1ef-f06d-4759-b102-65226ef9da27', 35, 25, FALSE, TRUE, ARRAY['جميع مقاسات iPad (Pro, Air, 10th)']::TEXT[], 12, '2026-11-12 18:51:23.862+00', '2026-11-16 14:57:12.457+00'),
  ('prod-04', 'PH-CAS-04', 'كفر iPad سيليكون غير شفاف', 'كفر iPad سيليكون غير شفاف', 'كفر سيليكون مطفي ناعم الملمس مع بطانة داخلية من المايكروفايبر لحماية فائقة من الخدوش والسقوط.', 'كفر سيليكون مطفي ناعم الملمس مع بطانة داخلية من المايكروفايبر لحماية فائقة من الخدوش والسقوط.', '3017f1ef-f06d-4759-b102-65226ef9da27', 45, 35, FALSE, TRUE, ARRAY['iPad Pro / Air / 10th Gen']::TEXT[], 12, '2026-11-12 18:51:23.911+00', '2026-11-16 14:57:12.483+00'),
  ('prod-05', 'PH-CAS-05', 'كفر iPad سيليكون غير شفاف – نقش Carbon Fiber', 'كفر iPad سيليكون غير شفاف – نقش Carbon Fiber', 'تصميم رياضي فاخر بنقش ألياف الكربون (Carbon Fiber) المقاوم للصدمات والخدوش والمضاد لبصمات الأصابع.', 'تصميم رياضي فاخر بنقش ألياف الكربون (Carbon Fiber) المقاوم للصدمات والخدوش والمضاد لبصمات الأصابع.', '3017f1ef-f06d-4759-b102-65226ef9da27', 60, 45, FALSE, TRUE, ARRAY['iPad Pro M4 / iPad Air M2']::TEXT[], 12, '2026-11-12 18:51:24.011+00', '2026-11-16 14:57:12.516+00'),
  ('prod-06', 'PH-KBD-06', 'كفر iPad سيليكون غير شفاف مع Keyboard', 'كفر iPad سيليكون غير شفاف مع Keyboard', 'كفر حماية متكامل ومزود بلوحة مفاتيح بلوتوث لاسلكية قابلة للفصل مع بطارية تدوم لأسابيع عمل متواصلة.', 'كفر حماية متكامل ومزود بلوحة مفاتيح بلوتوث لاسلكية قابلة للفصل مع بطارية تدوم لأسابيع عمل متواصلة.', '3017f1ef-f06d-4759-b102-65226ef9da27', 130, 100, FALSE, TRUE, ARRAY['iPad 10th Gen / Air 11 / Pro 11']::TEXT[], 12, '2026-11-12 18:51:24.104+00', '2026-11-16 14:57:12.566+00'),
  ('prod-07', 'PH-KBD-07', 'كفر iPad سيليكون غير شفاف مع Keyboard وTouchpad', 'كفر iPad سيليكون غير شفاف مع Keyboard وTouchpad', 'يحول الآيباد إلى لابتوب متكامل: لوحة مفاتيح مع لوحة لمس (Touchpad) تدعم إيماءات التمرير المتعددة والتحكم الدقيق.', 'يحول الآيباد إلى لابتوب متكامل: لوحة مفاتيح مع لوحة لمس (Touchpad) تدعم إيماءات التمرير المتعددة والتحكم الدقيق.', '3017f1ef-f06d-4759-b102-65226ef9da27', 200, 160, FALSE, TRUE, ARRAY['iPad Pro 11 / 13 M4, Air 11 / 13 M2']::TEXT[], 12, '2026-11-12 18:51:24.200+00', '2026-11-16 14:57:12.603+00'),
  ('prod-08', 'PH-KBD-08', 'كيبورد لاسلكي قابل للطي – Meetion BTK001', 'كيبورد لاسلكي قابل للطي – Meetion BTK001', 'كيبورد ميتشن فائق النحافة قابل للطي لسهولة الحمل في الجيب أو الحقيبة مع اتصال بلوتوث ثلاثي القنوات.', 'كيبورد ميتشن فائق النحافة قابل للطي لسهولة الحمل في الجيب أو الحقيبة مع اتصال بلوتوث ثلاثي القنوات.', '43bb1147-c059-4a56-afaf-0a4a83e1016e', 100, 80, FALSE, TRUE, ARRAY['جميع أجهزة iPad والأجهزة اللوحية']::TEXT[], 12, '2026-11-12 18:51:24.273+00', '2026-11-16 14:57:12.649+00'),
  ('prod-09', 'PH-STN-09', 'ستاند مكتبي 270 درجة', 'ستاند مكتبي 270 درجة', 'ستاند مكتبي مرن ومصنوع من الألمنيوم المتين يوفر زوايا رؤية قابلة للتعديل حتى 270 درجة للدراسة والمكالمات.', 'ستاند مكتبي مرن ومصنوع من الألمنيوم المتين يوفر زوايا رؤية قابلة للتعديل حتى 270 درجة للدراسة والمكالمات.', 'd6cc5ba2-62c5-4e46-a3a5-1204b451f406', 45, 35, FALSE, TRUE, ARRAY['جميع مقاسات أجهزة iPad والهواتف']::TEXT[], 12, '2026-11-12 18:51:24.346+00', '2026-11-16 14:57:12.679+00'),
  ('prod-10', 'PH-STN-10', 'حامل آيباد مكتبي Kakusiga – دوران 360 درجة', 'حامل آيباد مكتبي Kakusiga – دوران 360 درجة', 'حامل كاكوسيجا المكتبي بقاعدة دوارة 360 درجة وصوت نقرات ميكانيكية مريح مع وسادات سيليكون مانعة للانزلاق.', 'حامل كاكوسيجا المكتبي بقاعدة دوارة 360 درجة وصوت نقرات ميكانيكية مريح مع وسادات سيليكون مانعة للانزلاق.', 'd6cc5ba2-62c5-4e46-a3a5-1204b451f406', 55, 40, FALSE, TRUE, ARRAY['iPad من مقاس 7.9" حتى 12.9"']::TEXT[], 12, '2026-11-12 18:51:24.411+00', '2026-11-16 14:57:12.700+00'),
  ('prod-11', 'PH-STN-11', 'ستاند معدني قابل للطي للآيباد والأجهزة اللوحية', 'ستاند معدني قابل للطي للآيباد والأجهزة اللوحية', 'ستاند معدني احترافي عالي الاستقرار يتحمل ضغط الكتابة باليد والرسم بقلم الآيباد دون أي اهتزاز.', 'ستاند معدني احترافي عالي الاستقرار يتحمل ضغط الكتابة باليد والرسم بقلم الآيباد دون أي اهتزاز.', 'd6cc5ba2-62c5-4e46-a3a5-1204b451f406', 70, 50, FALSE, TRUE, ARRAY['جميع أجهزة iPad اللوحية']::TEXT[], 12, '2026-11-12 18:51:24.477+00', '2026-11-16 14:57:12.719+00'),
  ('prod-12', 'PH-CAB-12', 'Yesido CA153 – Type-C إلى iPhone (Lightning)', 'Yesido CA153 – Type-C إلى iPhone (Lightning)', 'كابل يوسيدو CA153 للشحن السريع ونقل البيانات بقوة 20W PD مع خامة قماشية مضفرة ومقاومة للقطع.', 'كابل يوسيدو CA153 للشحن السريع ونقل البيانات بقوة 20W PD مع خامة قماشية مضفرة ومقاومة للقطع.', '82e3f086-09f9-4dfa-bd86-a3a3b00e49e6', 45, 35, FALSE, TRUE, ARRAY['iPad & iPhone بمنفذ Lightning']::TEXT[], 12, '2026-11-12 18:51:24.569+00', '2026-11-16 14:57:12.739+00'),
  ('prod-13', 'PH-CAB-13', 'Yesido CA154 – Type-C إلى Type-C', 'Yesido CA154 – Type-C إلى Type-C', 'كابل فائق السرعة يدعم حتى 60W لنقل الطاقة ومزامنة الملفات بأقصى سرعة لأجهزة الآيباد الحديثة.', 'كابل فائق السرعة يدعم حتى 60W لنقل الطاقة ومزامنة الملفات بأقصى سرعة لأجهزة الآيباد الحديثة.', '82e3f086-09f9-4dfa-bd86-a3a3b00e49e6', 45, 35, FALSE, TRUE, ARRAY['أجهزة iPad Pro / Air / 10th Gen']::TEXT[], 12, '2026-11-12 18:51:24.623+00', '2026-11-16 14:57:12.755+00'),
  ('prod-14', 'PH-CAB-14', 'Yesido CA121L – USB عادي إلى iPhone (Lightning)', 'Yesido CA121L – USB عادي إلى iPhone (Lightning)', 'كابل يوسيدو CA121L بقوة 2.4A للشحن الآمن والمستقر من شواحن USB التقليدية ومنافذ السيارات.', 'كابل يوسيدو CA121L بقوة 2.4A للشحن الآمن والمستقر من شواحن USB التقليدية ومنافذ السيارات.', '82e3f086-09f9-4dfa-bd86-a3a3b00e49e6', 35, 25, FALSE, TRUE, ARRAY['iPad & iPhone Lightning']::TEXT[], 12, '2026-11-12 18:51:24.690+00', '2026-11-16 14:57:12.784+00'),
  ('prod-15', 'PH-CAB-15', 'Yesido CA120C – USB عادي إلى Type-C', 'Yesido CA120C – USB عادي إلى Type-C', 'كابل عملي متين ومقاوم للثني يدعم الشحن السريع ونقل البيانات للأجهزة اللوحية المزودة بمنفذ تايب سي.', 'كابل عملي متين ومقاوم للثني يدعم الشحن السريع ونقل البيانات للأجهزة اللوحية المزودة بمنفذ تايب سي.', '82e3f086-09f9-4dfa-bd86-a3a3b00e49e6', 30, 20, FALSE, TRUE, ARRAY['iPad بمنفذ تايب سي']::TEXT[], 12, '2026-11-12 18:51:24.741+00', '2026-11-16 14:57:12.802+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 107 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 108 من 137] ابدأ النسخ من هنا: بيانات جدول Product (دفعة 2 من 2 - 6 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Product" ("id", "sku", "nameAr", "nameEn", "descriptionAr", "descriptionEn", "categoryId", "basePrice", "salePrice", "isFeatured", "isActive", "ipadCompatibility", "warrantyMonths", "createdAt", "updatedAt")
VALUES
  ('prod-16', 'PH-CAB-16', 'Yesido CA120L – USB عادي إلى iPhone (Lightning)', 'Yesido CA120L – USB عادي إلى iPhone (Lightning)', 'كابل شحن اقتصادي عالي الجودة من شركة يوسيدو للأجهزة اللوحية والهواتف بمنفذ لايتنينغ.', 'كابل شحن اقتصادي عالي الجودة من شركة يوسيدو للأجهزة اللوحية والهواتف بمنفذ لايتنينغ.', '82e3f086-09f9-4dfa-bd86-a3a3b00e49e6', 30, 20, FALSE, TRUE, ARRAY['iPad & iPhone Lightning']::TEXT[], 12, '2026-11-12 18:51:24.816+00', '2026-11-16 14:57:12.823+00'),
  ('prod-17', 'PH-CAB-17', 'Yesido CA121C – USB عادي إلى Type-C', 'Yesido CA121C – USB عادي إلى Type-C', 'كابل شحن فائق التحمل برؤوس معدنية مقواة لحماية الكابل من التلف أثناء الاستخدام اليومي المكثف.', 'كابل شحن فائق التحمل برؤوس معدنية مقواة لحماية الكابل من التلف أثناء الاستخدام اليومي المكثف.', '82e3f086-09f9-4dfa-bd86-a3a3b00e49e6', 35, 25, FALSE, TRUE, ARRAY['iPad Type-C والأجهزة الذكية']::TEXT[], 12, '2026-11-12 18:51:24.890+00', '2026-11-16 14:57:12.847+00'),
  ('prod-18', 'PH-GLS-18', 'شاشة حماية زجاج للآيباد', 'شاشة حماية زجاج للآيباد', 'شاشة حماية من الزجاج المقسى بدرجة صلابة 9H ضد الصدمات والخدوش الحادة مع وضوح شاشة HD كامل.', 'شاشة حماية من الزجاج المقسى بدرجة صلابة 9H ضد الصدمات والخدوش الحادة مع وضوح شاشة HD كامل.', '03c764bd-7918-495f-a7ee-f96f65bff617', 30, 20, FALSE, TRUE, ARRAY['جميع مقاسات شاشات iPad']::TEXT[], 12, '2026-11-12 18:51:24.953+00', '2026-11-16 14:57:12.877+00'),
  ('prod-19', 'PH-PPR-19', 'شاشة حماية ملمس الورق – PadHouse PaperFeel', 'شاشة حماية ملمس الورق – PadHouse PaperFeel', 'الشاشة الأكثر طلباً لطلاب الجامعات والرسامين: تمنحك احتكاكاً وملمساً مطابقاً للورق الطبيعي عند استخدام القلم.', 'الشاشة الأكثر طلباً لطلاب الجامعات والرسامين: تمنحك احتكاكاً وملمساً مطابقاً للورق الطبيعي عند استخدام القلم.', '03c764bd-7918-495f-a7ee-f96f65bff617', 70, 50, FALSE, TRUE, ARRAY['iPad Pro 11 / 13, Air 11 / 13, iPad 10th']::TEXT[], 12, '2026-11-12 18:51:25.015+00', '2026-11-16 14:57:12.917+00'),
  ('prod-20', 'PH-CLN-20', 'مجموعة تنظيف 7 في 1 متعددة الوظائف', 'مجموعة تنظيف 7 في 1 متعددة الوظائف', 'طقم متكامل يحتوي على بخاخ منظف، ممسحة فايبر، فرشاة لتنظيف الكيبورد، وأداة دقيقة لتنظيف فتحات السماعات.', 'طقم متكامل يحتوي على بخاخ منظف، ممسحة فايبر، فرشاة لتنظيف الكيبورد، وأداة دقيقة لتنظيف فتحات السماعات.', '03c764bd-7918-495f-a7ee-f96f65bff617', 30, 20, FALSE, TRUE, ARRAY['شاشات الآيباد، الكيبوردات، السماعات والأقلام']::TEXT[], 12, '2026-11-12 18:51:25.083+00', '2026-11-16 14:57:12.945+00'),
  ('prod-21', 'PH-EAR-21', 'سماعة YESIDO EP05', 'سماعة YESIDO EP05', 'سماعة بلوتوث لاسلكية بصوت نقي وعزل ضوضاء ممتاز وميكروفون واضح لمحاضرات الزوم والمكالمات اليومية.', 'سماعة بلوتوث لاسلكية بصوت نقي وعزل ضوضاء ممتاز وميكروفون واضح لمحاضرات الزوم والمكالمات اليومية.', '03c764bd-7918-495f-a7ee-f96f65bff617', 150, 120, FALSE, TRUE, ARRAY['أجهزة iPad وجميع الأجهزة الداعمة للبلوتوث']::TEXT[], 12, '2026-11-12 18:51:25.151+00', '2026-11-16 14:57:12.969+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 108 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 109 من 137] ابدأ النسخ من هنا: بيانات جدول ProductImage (دفعة 1 من 2 - 15 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "ProductImage" ("id", "productId", "url", "isPrimary", "displayOrder")
VALUES
  ('8bf18b06-f345-4f28-8c80-15898e1faba1', 'prod-01', 'https://padhouse.ps/wp-content/uploads/2024/11/PadHouse-Pencil-Product-Image.jpg', TRUE, 0),
  ('c6a4885c-04cf-495a-b738-edf11b201e38', 'prod-02', 'https://padhouse.ps/wp-content/uploads/2024/12/PT-1.jpg', TRUE, 0),
  ('ca24360b-c65c-4caa-9f51-233cfc007ea3', 'prod-03', 'https://padhouse.ps/wp-content/uploads/2025/06/TC-1.jpg', TRUE, 0),
  ('3e09c8ff-e4ad-44e3-b0d4-a83b53bb3bd0', 'prod-04', 'https://padhouse.ps/wp-content/uploads/2024/11/1000093374-1-scaled.jpg', TRUE, 0),
  ('394cc14d-66cb-4c3e-b15d-e6ad514eaeee', 'prod-05', 'https://padhouse.ps/wp-content/uploads/2025/10/Front-Red.jpg', TRUE, 0),
  ('b5f45378-2ef3-4428-bf00-3083b95398c9', 'prod-06', 'https://padhouse.ps/wp-content/uploads/2024/11/CWK-1.jpg', TRUE, 0),
  ('22359476-78f4-43a7-9b7e-ad661a0fd0d4', 'prod-07', 'https://padhouse.ps/wp-content/uploads/2025/06/KTC-1.jpg', TRUE, 0),
  ('87670a41-24c3-4449-a99b-27b90b59fd58', 'prod-08', 'https://padhouse.ps/wp-content/uploads/2025/02/MBK-1.jpg', TRUE, 0),
  ('31ab612b-f43c-4655-a981-9c7797a7e11e', 'prod-09', 'https://padhouse.ps/wp-content/uploads/2024/11/PhoneStand.jpg', TRUE, 0),
  ('fb67e593-54ce-4f96-a293-272dbd547861', 'prod-10', 'https://padhouse.ps/wp-content/uploads/2026/11/ستاند-ايباد-360-درجة.jpg', TRUE, 0),
  ('5c52e73f-6563-483f-8471-3a2f1768f65b', 'prod-11', 'https://padhouse.ps/wp-content/uploads/2025/02/IMS-1.jpg', TRUE, 0),
  ('9d22a697-a87c-4728-9316-12c889f25cdf', 'prod-12', 'https://padhouse.ps/wp-content/uploads/2025/03/CA153-Cable.jpg', TRUE, 0),
  ('22aded7f-8ca2-4326-9afe-126ad044d08c', 'prod-13', 'https://padhouse.ps/wp-content/uploads/2025/03/CA154-Cable.jpg', TRUE, 0),
  ('1f83bbe3-7e8d-4884-a990-0006dadd6adf', 'prod-14', 'https://padhouse.ps/wp-content/uploads/2025/03/USB-to-Lightning-Yesido-CA121L.webp', TRUE, 0),
  ('550c395a-1eca-4e9c-91e7-f7a086725024', 'prod-15', 'https://padhouse.ps/wp-content/uploads/2025/03/CA120C-Cable.jpg', TRUE, 0)
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 109 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 110 من 137] ابدأ النسخ من هنا: بيانات جدول ProductImage (دفعة 2 من 2 - 6 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "ProductImage" ("id", "productId", "url", "isPrimary", "displayOrder")
VALUES
  ('0411f24e-d459-4ef9-91a5-531003a11a76', 'prod-16', 'https://padhouse.ps/wp-content/uploads/2025/03/CA120L-Cable.jpg', TRUE, 0),
  ('8b0d9a01-a8ff-4393-bf1d-8d1631d648cb', 'prod-17', 'https://padhouse.ps/wp-content/uploads/2025/03/USB-to-Type-C-Yesido-CA121C.webp', TRUE, 0),
  ('2610f44a-9967-4372-9f02-f4a933bbe558', 'prod-18', 'https://padhouse.ps/wp-content/uploads/2024/12/GlassP-1.jpg', TRUE, 0),
  ('9c506e46-85a6-448f-86f5-6b963b31db98', 'prod-19', 'https://padhouse.ps/wp-content/uploads/2024/11/PPF-1.jpg', TRUE, 0),
  ('47614daf-65b3-405b-870f-5cffded9a5c6', 'prod-20', 'https://padhouse.ps/wp-content/uploads/2025/02/cleaningKit7in1.jpg', TRUE, 0),
  ('8e8ac297-c0fa-4d26-a485-fd5842aa1be0', 'prod-21', 'https://padhouse.ps/wp-content/uploads/2024/11/EP05-1-1.jpg', TRUE, 0)
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 110 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 111 من 137] ابدأ النسخ من هنا: بيانات جدول ProductVariant (دفعة 1 من 3 - 15 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "ProductVariant" ("id", "productId", "sku", "colorNameAr", "colorNameEn", "colorHex", "material", "priceDelta", "createdAt")
VALUES
  ('142a7f6e-7cf4-4295-b707-a12d5cf69beb', 'prod-01', 'PH-PEN-01-V1', 'أبيض ناصع', 'أبيض ناصع', NULL, NULL, 0, '2026-11-12 18:51:23.775+00'),
  ('0420b580-423c-4813-bae9-01f82e104ecb', 'prod-01', 'PH-PEN-01-V2', 'أسود مطفي', 'أسود مطفي', NULL, NULL, 0, '2026-11-12 18:51:23.794+00'),
  ('625ad8e2-da31-462a-892b-56564ff1192a', 'prod-02', 'PH-TIP-02-V1', 'أبيض أصلي', 'أبيض أصلي', NULL, NULL, 0, '2026-11-12 18:51:23.840+00'),
  ('2e7636bd-1386-484c-94c9-71fe4641d5f7', 'prod-03', 'PH-CAS-03-V1', 'شفاف كريستالي', 'شفاف كريستالي', NULL, NULL, 0, '2026-11-12 18:51:23.885+00'),
  ('fd055219-f6dc-4255-baa9-5075f93b7f57', 'prod-04', 'PH-CAS-04-V1', 'كحلي داكن', 'كحلي داكن', NULL, NULL, 0, '2026-11-12 18:51:23.936+00'),
  ('2485d1fa-6162-48d7-9a3e-affccc58d9fc', 'prod-04', 'PH-CAS-04-V2', 'أسود ملكي', 'أسود ملكي', NULL, NULL, 0, '2026-11-12 18:51:23.966+00'),
  ('f1d0d2c7-4bc3-4e8b-810b-5509ba294b46', 'prod-04', 'PH-CAS-04-V3', 'زيتي', 'زيتي', NULL, NULL, 0, '2026-11-12 18:51:23.988+00'),
  ('5772acd2-2bd4-4f82-a1a8-c566df316da8', 'prod-05', 'PH-CAS-05-V1', 'كربون أسود', 'كربون أسود', NULL, NULL, 0, '2026-11-12 18:51:24.036+00'),
  ('6e5b592b-a07e-4023-a0d5-22e6e7ec03c7', 'prod-05', 'PH-CAS-05-V2', 'كربون رمادي', 'كربون رمادي', NULL, NULL, 0, '2026-11-12 18:51:24.059+00'),
  ('a65abaed-650b-4085-8a6b-01c64c7885f7', 'prod-06', 'PH-KBD-06-V1', 'أسود', 'أسود', NULL, NULL, 0, '2026-11-12 18:51:24.130+00'),
  ('0e7b59fe-0cb7-4b9c-9d69-17a5e654e139', 'prod-06', 'PH-KBD-06-V2', 'أزرق داكن', 'أزرق داكن', NULL, NULL, 0, '2026-11-12 18:51:24.169+00'),
  ('1657c792-622a-4add-90cc-995f259b1c7c', 'prod-07', 'PH-KBD-07-V1', 'أسود فخم', 'أسود فخم', NULL, NULL, 0, '2026-11-12 18:51:24.231+00'),
  ('5f09b39b-4e97-4ff4-8c17-22ffe6fa9313', 'prod-07', 'PH-KBD-07-V2', 'رمادي فضائي', 'رمادي فضائي', NULL, NULL, 0, '2026-11-12 18:51:24.255+00'),
  ('84592474-0a2e-4158-ba64-0555f4d0ad12', 'prod-08', 'PH-KBD-08-V1', 'رمادي داكن', 'رمادي داكن', NULL, NULL, 0, '2026-11-12 18:51:24.298+00'),
  ('13084dc2-95d9-4226-87f4-e85cbcd4b68c', 'prod-08', 'PH-KBD-08-V2', 'فضي', 'فضي', NULL, NULL, 0, '2026-11-12 18:51:24.323+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 111 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 112 من 137] ابدأ النسخ من هنا: بيانات جدول ProductVariant (دفعة 2 من 3 - 15 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "ProductVariant" ("id", "productId", "sku", "colorNameAr", "colorNameEn", "colorHex", "material", "priceDelta", "createdAt")
VALUES
  ('e9e73507-1b23-42a7-8b5b-b4c1c647220a', 'prod-09', 'PH-STN-09-V1', 'فضي ألمنيوم', 'فضي ألمنيوم', NULL, NULL, 0, '2026-11-12 18:51:24.364+00'),
  ('4f5e4be4-cfca-4b7f-91c8-6a3b636eb0de', 'prod-09', 'PH-STN-09-V2', 'رمادي', 'رمادي', NULL, NULL, 0, '2026-11-12 18:51:24.389+00'),
  ('dd122a91-eb99-4527-a2db-64e07452a6a5', 'prod-10', 'PH-STN-10-V1', 'أسود مطفي', 'أسود مطفي', NULL, NULL, 0, '2026-11-12 18:51:24.436+00'),
  ('18d9e600-e721-4d70-af64-f90b42f0b692', 'prod-10', 'PH-STN-10-V2', 'رمادي', 'رمادي', NULL, NULL, 0, '2026-11-12 18:51:24.456+00'),
  ('5d0287fb-1d75-4435-b4c2-276d514cdf68', 'prod-11', 'PH-STN-11-V1', 'رمادي داكن', 'رمادي داكن', NULL, NULL, 0, '2026-11-12 18:51:24.521+00'),
  ('2aadd54d-f19b-44f0-a13d-4ba8100dc81d', 'prod-11', 'PH-STN-11-V2', 'فضي', 'فضي', NULL, NULL, 0, '2026-11-12 18:51:24.545+00'),
  ('99ffc32e-45c8-4343-ba39-d8f7c0926633', 'prod-12', 'PH-CAB-12-V1', 'أسود مضفر', 'أسود مضفر', NULL, NULL, 0, '2026-11-12 18:51:24.598+00'),
  ('a62763cd-ec30-4f06-8f12-81f29aaa022c', 'prod-13', 'PH-CAB-13-V1', 'أسود قماشي', 'أسود قماشي', NULL, NULL, 0, '2026-11-12 18:51:24.646+00'),
  ('31ba336f-2a0a-4470-a255-1925087be9a0', 'prod-14', 'PH-CAB-14-V1', 'أبيض', 'أبيض', NULL, NULL, 0, '2026-11-12 18:51:24.719+00'),
  ('bc3da6cc-0f39-4b3c-961c-2602bb7054cd', 'prod-15', 'PH-CAB-15-V1', 'أبيض ناصع', 'أبيض ناصع', NULL, NULL, 0, '2026-11-12 18:51:24.791+00'),
  ('ef20a61c-e28c-48c8-af09-c2399166bb6e', 'prod-16', 'PH-CAB-16-V1', 'أبيض', 'أبيض', NULL, NULL, 0, '2026-11-12 18:51:24.843+00'),
  ('a2f8cf53-3b75-4219-aa92-806feb892eec', 'prod-17', 'PH-CAB-17-V1', 'أسود مقوى', 'أسود مقوى', NULL, NULL, 0, '2026-11-12 18:51:24.916+00'),
  ('eaaa3052-3301-47f0-bd9c-925ef14a8af6', 'prod-18', 'PH-GLS-18-V1', 'شفاف كريستالي 9H', 'شفاف كريستالي 9H', NULL, NULL, 0, '2026-11-12 18:51:24.988+00'),
  ('8f77afcf-d10a-40d2-9090-83c75db399bd', 'prod-19', 'PH-PPR-19-V1', 'ملمس ورقي مطفي', 'ملمس ورقي مطفي', NULL, NULL, 0, '2026-11-12 18:51:25.047+00'),
  ('e8c433ad-3eef-4adc-9e79-5b87ace7e339', 'prod-20', 'PH-CLN-20-V1', 'أزرق مع أبيض', 'أزرق مع أبيض', NULL, NULL, 0, '2026-11-12 18:51:25.123+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 112 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 113 من 137] ابدأ النسخ من هنا: بيانات جدول ProductVariant (دفعة 3 من 3 - 1 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "ProductVariant" ("id", "productId", "sku", "colorNameAr", "colorNameEn", "colorHex", "material", "priceDelta", "createdAt")
VALUES
  ('be114acc-4dbd-4772-9341-43e8db8b0749', 'prod-21', 'PH-EAR-21-V1', 'أبيض ناصع', 'أبيض ناصع', NULL, NULL, 0, '2026-11-12 18:51:25.176+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 113 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 114 من 137] ابدأ النسخ من هنا: بيانات جدول Inventory (دفعة 1 من 3 - 15 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Inventory" ("id", "variantId", "currentStock", "minThreshold", "costPrice", "lastRestockDate", "updatedAt")
VALUES
  ('0f46bc4d-0be4-4678-afcf-2a078ffa2892', '142a7f6e-7cf4-4295-b707-a12d5cf69beb', 11, 5, 72, NULL, '2026-11-13 16:57:08.718+00'),
  ('a20fc555-b36b-4e76-957c-8edf906aab5a', '0420b580-423c-4813-bae9-01f82e104ecb', 18, 5, 72, NULL, '2026-11-12 18:51:23.794+00'),
  ('d7f5b4e6-2b47-4473-94c7-dc912344a830', '625ad8e2-da31-462a-892b-56564ff1192a', 43, 10, 6, NULL, '2026-11-13 16:47:31.739+00'),
  ('cff592f8-f1cb-4662-9607-5471b696a5e5', '2e7636bd-1386-484c-94c9-71fe4641d5f7', 30, 6, 15, NULL, '2026-11-12 18:51:23.885+00'),
  ('89d42461-25b3-4e26-af78-b2985013eb69', 'fd055219-f6dc-4255-baa9-5075f93b7f57', 22, 5, 21, NULL, '2026-11-12 18:51:23.936+00'),
  ('7f288442-cff6-4f6e-b44f-e233e188ac02', '2485d1fa-6162-48d7-9a3e-affccc58d9fc', 22, 5, 21, NULL, '2026-11-12 18:51:23.966+00'),
  ('e3e15d61-eb69-4052-a5c7-8481774eef78', 'f1d0d2c7-4bc3-4e8b-810b-5509ba294b46', 22, 5, 21, NULL, '2026-11-12 18:51:23.988+00'),
  ('0721e9a2-3ce9-42f7-aafa-173e74a4451d', '5772acd2-2bd4-4f82-a1a8-c566df316da8', 16, 4, 27, NULL, '2026-11-12 18:51:24.036+00'),
  ('93307194-0d00-4667-94e1-96307b8ce233', '6e5b592b-a07e-4023-a0d5-22e6e7ec03c7', 16, 4, 27, NULL, '2026-11-12 18:51:24.059+00'),
  ('78baa21c-087f-4d7b-820f-287d0fa8c7c9', 'a65abaed-650b-4085-8a6b-01c64c7885f7', 14, 4, 60, NULL, '2026-11-12 18:51:24.130+00'),
  ('0572b7b5-7f09-430d-88fa-26f91d483ca6', '0e7b59fe-0cb7-4b9c-9d69-17a5e654e139', 14, 4, 60, NULL, '2026-11-12 18:51:24.169+00'),
  ('9bcad931-012d-4c92-8f0f-f5af87c90e8e', '1657c792-622a-4add-90cc-995f259b1c7c', 19, 3, 96, '2026-11-13 16:47:31.825+00', '2026-11-13 16:47:31.826+00'),
  ('e630728b-8c7f-4192-8d14-e6191c229cbf', '5f09b39b-4e97-4ff4-8c17-22ffe6fa9313', 9, 3, 96, NULL, '2026-11-12 18:51:24.255+00'),
  ('467f6db1-5e35-407d-87bd-ebfb933386a4', '84592474-0a2e-4158-ba64-0555f4d0ad12', 15, 4, 48, NULL, '2026-11-12 18:51:24.298+00'),
  ('4c8a7bb0-4571-43b9-b0e6-760679199e02', '13084dc2-95d9-4226-87f4-e85cbcd4b68c', 15, 4, 48, NULL, '2026-11-12 18:51:24.323+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 114 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 115 من 137] ابدأ النسخ من هنا: بيانات جدول Inventory (دفعة 2 من 3 - 15 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Inventory" ("id", "variantId", "currentStock", "minThreshold", "costPrice", "lastRestockDate", "updatedAt")
VALUES
  ('f10f45c1-1328-4d36-a155-f92090b369b8', 'e9e73507-1b23-42a7-8b5b-b4c1c647220a', 25, 5, 21, NULL, '2026-11-12 18:51:24.364+00'),
  ('d135db33-0d33-4331-a240-4948bbb057a2', '4f5e4be4-cfca-4b7f-91c8-6a3b636eb0de', 25, 5, 21, NULL, '2026-11-12 18:51:24.389+00'),
  ('9ccbf328-56f2-4729-9c71-ece49ec45b94', 'dd122a91-eb99-4527-a2db-64e07452a6a5', 18, 4, 24, NULL, '2026-11-12 18:51:24.436+00'),
  ('ca1db8a4-b04e-4d7a-b614-47f68b3893ea', '18d9e600-e721-4d70-af64-f90b42f0b692', 18, 4, 24, NULL, '2026-11-12 18:51:24.456+00'),
  ('a485499b-6162-4968-9aa5-ea58b3aa0d8c', '5d0287fb-1d75-4435-b4c2-276d514cdf68', 20, 5, 30, NULL, '2026-11-12 18:51:24.521+00'),
  ('1755bfeb-28b4-49d3-a707-577368db663d', '2aadd54d-f19b-44f0-a13d-4ba8100dc81d', 20, 5, 30, NULL, '2026-11-12 18:51:24.545+00'),
  ('e7577765-9707-4259-a20f-5b26572e2a1b', '99ffc32e-45c8-4343-ba39-d8f7c0926633', 28, 6, 21, NULL, '2026-11-12 18:51:24.598+00'),
  ('890197e4-38a3-48cf-b23a-444e73a0df19', 'a62763cd-ec30-4f06-8f12-81f29aaa022c', 35, 6, 21, NULL, '2026-11-12 18:51:24.646+00'),
  ('f1fcf2bf-a679-49fe-b6d8-8adb6037ef68', '31ba336f-2a0a-4470-a255-1925087be9a0', 22, 5, 15, NULL, '2026-11-12 18:51:24.719+00'),
  ('f8209386-c73c-47b7-96d6-a985c17aa0bf', 'bc3da6cc-0f39-4b3c-961c-2602bb7054cd', 32, 6, 12, NULL, '2026-11-12 18:51:24.791+00'),
  ('c0b90065-7242-417d-9042-5e177fb47d08', 'ef20a61c-e28c-48c8-af09-c2399166bb6e', 24, 5, 12, NULL, '2026-11-12 18:51:24.843+00'),
  ('cf579cfc-34e1-46fc-a005-c491514c354d', 'a2f8cf53-3b75-4219-aa92-806feb892eec', 29, 5, 15, NULL, '2026-11-12 18:51:24.916+00'),
  ('f5087d5a-2559-4b6b-a982-d3e7ed2c3c8c', 'eaaa3052-3301-47f0-bd9c-925ef14a8af6', 40, 8, 12, NULL, '2026-11-12 18:51:24.988+00'),
  ('52d89d2e-58a7-4491-b3fb-209ea80ed21e', '8f77afcf-d10a-40d2-9090-83c75db399bd', 12, 4, 30, NULL, '2026-11-12 18:51:25.047+00'),
  ('4767f90d-5552-405f-ad89-78bf7b609bbb', 'e8c433ad-3eef-4adc-9e79-5b87ace7e339', 35, 6, 12, NULL, '2026-11-12 18:51:25.123+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 115 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 116 من 137] ابدأ النسخ من هنا: بيانات جدول Inventory (دفعة 3 من 3 - 1 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Inventory" ("id", "variantId", "currentStock", "minThreshold", "costPrice", "lastRestockDate", "updatedAt")
VALUES
  ('8433910e-a2b0-45ee-8a6b-e1111c58f4b1', 'be114acc-4dbd-4772-9341-43e8db8b0749', 11, 3, 72, NULL, '2026-11-12 18:51:25.176+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 116 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 117 من 137] ابدأ النسخ من هنا: بيانات جدول InventoryMovement (13 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "InventoryMovement" ("id", "inventoryId", "quantity", "type", "notes", "actorId", "createdAt")
VALUES
  ('707ae78a-93a6-4df3-bc58-010098e0d99c', '0f46bc4d-0be4-4678-afcf-2a078ffa2892', -2, 'ORDER_FULFILLMENT', 'حجز للطلب رقم PH-2026-8169137', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', '2026-11-12 18:54:18.197+00'),
  ('441c155a-5d97-4d32-9fd3-9f759e847f77', '0f46bc4d-0be4-4678-afcf-2a078ffa2892', -2, 'ORDER_FULFILLMENT', 'حجز للطلب رقم PH-2026-3939943', '30cdee98-cfe2-4b16-b4e3-162f93044850', '2026-11-12 19:40:03.962+00'),
  ('b4b9d97e-0e5c-4437-b4c2-ecc97f4cded5', '0f46bc4d-0be4-4678-afcf-2a078ffa2892', -2, 'ORDER_FULFILLMENT', 'حجز للطلب رقم PH-2026-8726269', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '2026-11-13 14:38:28.741+00'),
  ('10c0319c-eb6b-4e52-9c79-9f38b0742582', '0f46bc4d-0be4-4678-afcf-2a078ffa2892', 2, 'RETURN_RESTOCK', 'استرجاع مخزون بسبب إلغاء الطلب رقم PH-2026-8726269', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '2026-11-13 14:38:28.796+00'),
  ('bfcd4f70-9876-4a85-a51f-435914ea7d5e', '0f46bc4d-0be4-4678-afcf-2a078ffa2892', -1, 'ORDER_FULFILLMENT', 'حجز للطلب رقم PH-2026-8869292', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '2026-11-13 14:38:28.878+00'),
  ('c96fb49f-0013-444b-98e1-578a3ebc3d91', '0f46bc4d-0be4-4678-afcf-2a078ffa2892', 1, 'RETURN_RESTOCK', 'استرجاع مخزون بسبب إلغاء الطلب رقم PH-2026-8869292', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '2026-11-13 14:38:28.910+00'),
  ('95e00f50-6c99-4c32-9000-353c793dd9c1', '0f46bc4d-0be4-4678-afcf-2a078ffa2892', -1, 'ORDER_FULFILLMENT', 'حجز للطلب رقم PH-2026-8953310', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '2026-11-13 14:38:28.961+00'),
  ('27187aeb-21d7-416b-83cc-fd9c2531b5ba', '0f46bc4d-0be4-4678-afcf-2a078ffa2892', 1, 'RETURN_RESTOCK', 'استرجاع مخزون بسبب إلغاء الطلب رقم PH-2026-8953310', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '2026-11-13 14:38:28.993+00'),
  ('95540de7-5537-482a-b5e0-396f34fb80d1', '0f46bc4d-0be4-4678-afcf-2a078ffa2892', -1, 'ORDER_FULFILLMENT', 'حجز للطلب رقم PH-2026-4352700', '20f21d09-0293-4800-95b3-4eba3d91a18b', '2026-11-13 14:38:54.359+00'),
  ('8d9a243c-7ee0-4918-878c-8529261f5118', '0f46bc4d-0be4-4678-afcf-2a078ffa2892', -1, 'ORDER_FULFILLMENT', 'حجز للطلب رقم PH-2026-1718467', '476cbf3d-5bbb-479c-99ef-4e891bfccd75', '2026-11-13 16:47:31.738+00'),
  ('e139d061-a2d5-4adf-a0ac-b288d5fd3770', 'd7f5b4e6-2b47-4473-94c7-dc912344a830', -2, 'ORDER_FULFILLMENT', 'حجز للطلب رقم PH-2026-1718467', '476cbf3d-5bbb-479c-99ef-4e891bfccd75', '2026-11-13 16:47:31.740+00'),
  ('7aa460dd-d23f-4559-a7dd-2ad4ee59100f', '9bcad931-012d-4c92-8f0f-f5af87c90e8e', 10, 'RESTOCK', 'توريد دفعة جديدة للمستودع', '0b360169-21ad-4b28-bf49-af29692fa77f', '2026-11-13 16:47:31.828+00'),
  ('882d1f44-ae85-478d-9769-67537b32bfcd', '0f46bc4d-0be4-4678-afcf-2a078ffa2892', -1, 'ORDER_FULFILLMENT', 'حجز للطلب رقم PH-2026-8711233', '0b360169-21ad-4b28-bf49-af29692fa77f', '2026-11-13 16:57:08.719+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 117 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 118 من 137] ابدأ النسخ من هنا: بيانات جدول Cart (12 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Cart" ("id", "customerProfileId", "couponCode", "discountAmount", "updatedAt")
VALUES
  ('b9c5ae4e-2f4b-4684-9bf0-6c5e14218bd1', 'a529f8df-bd0a-4491-a340-068280ca97d4', NULL, 0, '2026-11-13 16:57:08.727+00'),
  ('07593070-e290-4b81-b214-d7b2fb6ef59c', 'c6eb8b06-2969-4ed8-a208-7e219ff7c47f', NULL, 0, '2026-11-12 18:54:18.207+00'),
  ('4b3d1c89-608c-4b02-8402-7d900af52c24', '1f296d4b-03d7-45c3-971c-6dbf1ee9c63f', NULL, 0, '2026-11-12 19:38:27.745+00'),
  ('ccadf83a-b503-4a01-8ba2-e306d049c5e7', '772e5bcc-d93b-4f17-92ea-f49d9f6bcd46', NULL, 0, '2026-11-12 19:39:01.868+00'),
  ('a110d983-f81f-43cd-b067-b59b1c2421ce', '5bcb4b65-1d99-4930-bf02-818dffbc8620', 'WELCOME10', 24, '2026-11-12 19:39:20.538+00'),
  ('8bc69d49-89b2-4ce5-ad1b-51fa071a190f', 'af0ef2f3-cf89-4643-b192-8312601c9fc6', NULL, 0, '2026-11-12 19:40:03.980+00'),
  ('bdffd067-85f5-4245-a6af-ca91d907bdbb', '0edde567-5097-4086-b396-acec62a8aabe', NULL, 0, '2026-11-12 19:41:49.580+00'),
  ('ee6a6bf7-2941-433e-b342-2ab564846cee', '709baad9-3fbe-4fdd-94f7-d19175845588', NULL, 0, '2026-11-13 14:38:28.964+00'),
  ('93bc394f-6aa6-44c4-96ca-4324977a2148', 'f46c3e7c-c09b-4737-84b5-ce4b68be0051', NULL, 0, '2026-11-13 14:38:28.634+00'),
  ('e3bf5e9c-c36a-47ec-aa61-0094ea0b35af', '813c233a-0ad4-46f6-87a1-b0f27c00345e', NULL, 0, '2026-11-13 14:38:54.364+00'),
  ('cac65164-f75a-4008-b0d6-494a77394d5b', '00f14656-89b2-4505-8f7a-304d1dfd6ccc', NULL, 0, '2026-11-13 16:45:53.100+00'),
  ('12c3e99f-c9cf-43ad-8186-bd3510e9542b', 'db76ee29-2b35-4957-bb5d-77920b09ba99', NULL, 0, '2026-11-13 16:47:31.748+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 118 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 119 من 137] ابدأ النسخ من هنا: بيانات جدول CartItem (2 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "CartItem" ("id", "cartId", "productId", "variantId", "quantity", "createdAt")
VALUES
  ('9725a807-a43f-4c95-9261-73e372a68914', 'a110d983-f81f-43cd-b067-b59b1c2421ce', 'prod-01', '142a7f6e-7cf4-4295-b707-a12d5cf69beb', 2, '2026-11-12 19:39:20.478+00'),
  ('addfc07b-7b2d-44e0-803d-8b6a8f0c227a', 'bdffd067-85f5-4245-a6af-ca91d907bdbb', 'prod-06', 'a65abaed-650b-4085-8a6b-01c64c7885f7', 1, '2026-11-12 19:41:49.661+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 119 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 120 من 137] ابدأ النسخ من هنا: بيانات جدول Order (9 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Order" ("id", "orderNumber", "userId", "addressId", "status", "paymentMethod", "paymentStatus", "subtotal", "shippingFee", "discountTotal", "giftCardCode", "giftCardDiscount", "grandTotal", "internalNotes", "customerNotes", "createdAt", "updatedAt")
VALUES
  ('4119e78b-6d87-4b8d-9d89-e8ab111379e1', 'PH-2026-1042', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', '10584f4c-829c-4a26-8751-cf698f1e1da6', 'PREPARING', 'CASH_ON_DELIVERY', 'PENDING', 150, 20, 0, NULL, 0, 170, NULL, NULL, '2026-11-12 18:51:25.225+00', '2026-11-12 18:51:25.225+00'),
  ('fb8dd823-ad8d-4f48-94db-6bfa18fcc1c4', 'PH-2026-8169137', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', '57a494f8-31d9-4c3f-ba32-feda30315311', 'PENDING', 'CASH_ON_DELIVERY', 'PENDING', 240, 30, 24, 'GIFT-DEMO2026', 200, 46, NULL, 'phase5 verification', '2026-11-12 18:54:18.186+00', '2026-11-12 18:54:18.186+00'),
  ('f6eb4cab-f5ba-4a41-8b17-fb2147e36e50', 'PH-2026-3939943', '30cdee98-cfe2-4b16-b4e3-162f93044850', 'dfef8f27-2c18-4ef6-8885-e27757ceed25', 'SHIPPED', 'CASH_ON_DELIVERY', 'PENDING', 240, 20, 24, NULL, 0, 236, NULL, 'فحص فاز 5', '2026-11-12 19:40:03.953+00', '2026-11-12 19:40:04.192+00'),
  ('40d8d822-30de-4b64-9125-7945c4365101', 'PH-2026-8726269', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '413885bd-fef7-4841-82b2-b2e923ba6171', 'CANCELLED', 'CASH_ON_DELIVERY', 'PENDING', 240, 20, 0, NULL, 0, 260, NULL, NULL, '2026-11-13 14:38:28.734+00', '2026-11-13 14:38:28.793+00'),
  ('4cdcd098-a95d-4211-bcc6-62fa684afc1b', 'PH-2026-8869292', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '6ecb0eb5-ca18-4b48-8167-97ed57a4cc03', 'CANCELLED', 'CASH_ON_DELIVERY', 'PENDING', 120, 20, 0, NULL, 0, 140, NULL, NULL, '2026-11-13 14:38:28.874+00', '2026-11-13 14:38:28.905+00'),
  ('f06eaabd-f4bd-45d3-8d0b-df7153ca0b3b', 'PH-2026-8953310', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '3d3e82b6-2905-407d-bbd3-518f128c53fe', 'CANCELLED', 'CASH_ON_DELIVERY', 'PENDING', 120, 20, 0, NULL, 0, 140, NULL, NULL, '2026-11-13 14:38:28.957+00', '2026-11-13 14:38:28.990+00'),
  ('f1d24c28-228b-4225-890e-d31d9d4f0ffb', 'PH-2026-4352700', '20f21d09-0293-4800-95b3-4eba3d91a18b', 'fb462549-6b8b-4841-9ec6-c6096896464a', 'DELIVERED', 'CASH_ON_DELIVERY', 'PAID', 120, 20, 0, NULL, 0, 140, NULL, NULL, '2026-11-13 14:38:54.356+00', '2026-11-13 14:38:54.628+00'),
  ('2cfaebcd-83d7-4caa-8d97-80df36a712a8', 'PH-2026-1718467', '476cbf3d-5bbb-479c-99ef-4e891bfccd75', '79e46cbf-2072-4b4d-9451-8964b099f773', 'SHIPPED', 'CASH_ON_DELIVERY', 'PENDING', 140, 25, 0, NULL, 0, 165, NULL, 'الاتصال عند الوصول إلى المبنى', '2026-11-13 16:47:31.728+00', '2026-11-13 16:47:31.795+00'),
  ('47dc6ec3-d09d-4dee-b08d-c4af2ac5bc25', 'PH-2026-8711233', '0b360169-21ad-4b28-bf49-af29692fa77f', '323d7ca3-b195-4193-b9f8-fdd9d93a4d86', 'PENDING', 'CASH_ON_DELIVERY', 'PENDING', 120, 20, 0, NULL, 0, 140, NULL, NULL, '2026-11-13 16:57:08.715+00', '2026-11-13 16:57:08.715+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 120 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 121 من 137] ابدأ النسخ من هنا: بيانات جدول OrderItem (10 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "OrderItem" ("id", "orderId", "productId", "variantId", "unitPrice", "quantity", "totalPrice")
VALUES
  ('a9d17520-9642-4cdd-88d6-4e2bb23f4f81', '4119e78b-6d87-4b8d-9d89-e8ab111379e1', 'prod-01', '142a7f6e-7cf4-4295-b707-a12d5cf69beb', 120, 1, 120),
  ('638ea0f3-2479-4c44-b7bf-77486f867091', 'fb8dd823-ad8d-4f48-94db-6bfa18fcc1c4', 'prod-01', '142a7f6e-7cf4-4295-b707-a12d5cf69beb', 120, 2, 240),
  ('c75e46a1-713a-4244-b4db-5a4a862f37cd', 'f6eb4cab-f5ba-4a41-8b17-fb2147e36e50', 'prod-01', '142a7f6e-7cf4-4295-b707-a12d5cf69beb', 120, 2, 240),
  ('2c31fa28-8827-4ad3-8329-c1d5d827c3a3', '40d8d822-30de-4b64-9125-7945c4365101', 'prod-01', '142a7f6e-7cf4-4295-b707-a12d5cf69beb', 120, 2, 240),
  ('881da618-3acc-498a-b670-ba447fb1d562', '4cdcd098-a95d-4211-bcc6-62fa684afc1b', 'prod-01', '142a7f6e-7cf4-4295-b707-a12d5cf69beb', 120, 1, 120),
  ('4be7854c-eabb-4f73-94bb-ffb9cbea7391', 'f06eaabd-f4bd-45d3-8d0b-df7153ca0b3b', 'prod-01', '142a7f6e-7cf4-4295-b707-a12d5cf69beb', 120, 1, 120),
  ('bf841a21-71b0-45f5-a506-85ecb16a0e07', 'f1d24c28-228b-4225-890e-d31d9d4f0ffb', 'prod-01', '142a7f6e-7cf4-4295-b707-a12d5cf69beb', 120, 1, 120),
  ('d007dcbc-b3a5-4ec7-88f4-d67ad8715a98', '2cfaebcd-83d7-4caa-8d97-80df36a712a8', 'prod-01', '142a7f6e-7cf4-4295-b707-a12d5cf69beb', 120, 1, 120),
  ('f8cef773-7e50-4268-8d31-64200ca0e193', '2cfaebcd-83d7-4caa-8d97-80df36a712a8', 'prod-02', '625ad8e2-da31-462a-892b-56564ff1192a', 10, 2, 20),
  ('1d1237f3-d9de-405f-be6f-6d9426a6c7cb', '47dc6ec3-d09d-4dee-b08d-c4af2ac5bc25', 'prod-01', '142a7f6e-7cf4-4295-b707-a12d5cf69beb', 120, 1, 120)
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 121 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 122 من 137] ابدأ النسخ من هنا: بيانات جدول OrderStatusHistory (دفعة 1 من 2 - 15 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "OrderStatusHistory" ("id", "orderId", "status", "notes", "updatedBy", "createdAt")
VALUES
  ('5a70eea2-4f16-41e3-8cd2-c5b790815da5', '4119e78b-6d87-4b8d-9d89-e8ab111379e1', 'PENDING', 'تم استلام الطلب', NULL, '2026-11-12 18:51:25.225+00'),
  ('325d7ea7-4257-4774-ba6b-9b56df5aea3b', '4119e78b-6d87-4b8d-9d89-e8ab111379e1', 'PREPARING', 'قيد التجهيز في مستودع رام الله', NULL, '2026-11-12 18:51:25.225+00'),
  ('fef7bc49-2f16-4dc0-9742-15a8b5bf7bca', 'fb8dd823-ad8d-4f48-94db-6bfa18fcc1c4', 'PENDING', 'تم استلام الطلب وهو قيد التأكيد', NULL, '2026-11-12 18:54:18.186+00'),
  ('c15a507a-5a52-4f0b-aa8d-99047d454a30', 'f6eb4cab-f5ba-4a41-8b17-fb2147e36e50', 'PENDING', 'تم استلام الطلب وهو قيد التأكيد', NULL, '2026-11-12 19:40:03.953+00'),
  ('d772429d-4f65-484f-b196-bd5f05550ff3', 'f6eb4cab-f5ba-4a41-8b17-fb2147e36e50', 'SHIPPED', 'خرج للتوصيل - فحص', '0b360169-21ad-4b28-bf49-af29692fa77f', '2026-11-12 19:40:04.198+00'),
  ('42ba4651-1540-4a63-95cc-fc84cb51b834', '40d8d822-30de-4b64-9125-7945c4365101', 'PENDING', 'تم استلام الطلب وهو قيد التأكيد', NULL, '2026-11-13 14:38:28.734+00'),
  ('4c44bc91-e7d9-4ea0-ab08-70d41f955d7f', '40d8d822-30de-4b64-9125-7945c4365101', 'CANCELLED', 'تم إلغاء الطلب: Customer cancelled', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '2026-11-13 14:38:28.797+00'),
  ('e0ce38e1-acd6-471e-acca-640f3901d16d', '4cdcd098-a95d-4211-bcc6-62fa684afc1b', 'PENDING', 'تم استلام الطلب وهو قيد التأكيد', NULL, '2026-11-13 14:38:28.874+00'),
  ('7386b78a-97ed-4821-8a45-7081a99752fa', '4cdcd098-a95d-4211-bcc6-62fa684afc1b', 'CANCELLED', 'تم إلغاء الطلب واسترجاع المخزون', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '2026-11-13 14:38:28.911+00'),
  ('cbe0046f-7e8e-42d2-aeb9-fa3fab2077dd', 'f06eaabd-f4bd-45d3-8d0b-df7153ca0b3b', 'PENDING', 'تم استلام الطلب وهو قيد التأكيد', NULL, '2026-11-13 14:38:28.957+00'),
  ('49aa884e-17df-4de1-881a-8acc5aac37da', 'f06eaabd-f4bd-45d3-8d0b-df7153ca0b3b', 'CANCELLED', 'تم إلغاء الطلب: Race 2', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', '2026-11-13 14:38:28.994+00'),
  ('6ce15a08-ed7d-4edb-9439-616d3eed9907', 'f1d24c28-228b-4225-890e-d31d9d4f0ffb', 'PENDING', 'تم استلام الطلب وهو قيد التأكيد', NULL, '2026-11-13 14:38:54.356+00'),
  ('f98575e0-f60d-4c8d-b826-78b1d1aa8ddb', 'f1d24c28-228b-4225-890e-d31d9d4f0ffb', 'DELIVERED', 'تغيير الحالة إلى DELIVERED', '0b360169-21ad-4b28-bf49-af29692fa77f', '2026-11-13 14:38:54.629+00'),
  ('61d1eefc-674d-4cf5-9148-decafd61dc27', '2cfaebcd-83d7-4caa-8d97-80df36a712a8', 'PENDING', 'تم استلام الطلب وهو قيد التأكيد', NULL, '2026-11-13 16:47:31.728+00'),
  ('7f7ee7fb-30cd-44b5-bd6a-1cc7fec2f217', '2cfaebcd-83d7-4caa-8d97-80df36a712a8', 'SHIPPED', 'تم تسليم الشحنة لشركة التوصيل في نابلس', '0b360169-21ad-4b28-bf49-af29692fa77f', '2026-11-13 16:47:31.797+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 122 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 123 من 137] ابدأ النسخ من هنا: بيانات جدول OrderStatusHistory (دفعة 2 من 2 - 1 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "OrderStatusHistory" ("id", "orderId", "status", "notes", "updatedBy", "createdAt")
VALUES
  ('744ae4dc-a65f-4467-9ada-44a0f8e7d9fd', '47dc6ec3-d09d-4dee-b08d-c4af2ac5bc25', 'PENDING', 'تم استلام الطلب وهو قيد التأكيد', NULL, '2026-11-13 16:57:08.715+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 123 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 124 من 137] ابدأ النسخ من هنا: بيانات جدول Warranty (9 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Warranty" ("id", "orderId", "productId", "customerProfileId", "serialNumber", "months", "startsAt", "expiresAt", "status", "createdAt")
VALUES
  ('b27005a3-a38d-438d-931b-e9a6b7e545a6', 'fb8dd823-ad8d-4f48-94db-6bfa18fcc1c4', 'prod-01', 'c6eb8b06-2969-4ed8-a208-7e219ff7c47f', NULL, 12, '2026-11-12 18:54:18.204+00', '2027-11-12 18:54:18.204+00', 'ACTIVE', '2026-11-12 18:54:18.206+00'),
  ('8d711481-e8b1-4ed6-bcc8-f51fad4e312d', 'f6eb4cab-f5ba-4a41-8b17-fb2147e36e50', 'prod-01', 'af0ef2f3-cf89-4643-b192-8312601c9fc6', NULL, 12, '2026-11-12 19:40:03.969+00', '2027-11-12 19:40:03.969+00', 'ACTIVE', '2026-11-12 19:40:03.972+00'),
  ('741827c4-d331-4c77-8b29-c7619f5d4b89', '40d8d822-30de-4b64-9125-7945c4365101', 'prod-01', '709baad9-3fbe-4fdd-94f7-d19175845588', NULL, 12, '2026-11-13 14:38:28.746+00', '2027-11-13 14:38:28.746+00', 'ACTIVE', '2026-11-13 14:38:28.748+00'),
  ('b092059c-33fe-4a96-82aa-31c4c7644df6', '4cdcd098-a95d-4211-bcc6-62fa684afc1b', 'prod-01', '709baad9-3fbe-4fdd-94f7-d19175845588', NULL, 12, '2026-11-13 14:38:28.879+00', '2027-11-13 14:38:28.879+00', 'ACTIVE', '2026-11-13 14:38:28.880+00'),
  ('4d387c4c-5c8b-4902-9119-3e6977e15b43', 'f06eaabd-f4bd-45d3-8d0b-df7153ca0b3b', 'prod-01', '709baad9-3fbe-4fdd-94f7-d19175845588', NULL, 12, '2026-11-13 14:38:28.962+00', '2027-11-13 14:38:28.962+00', 'ACTIVE', '2026-11-13 14:38:28.963+00'),
  ('8e1690f1-dfac-43f0-b07a-e528acb5c2de', 'f1d24c28-228b-4225-890e-d31d9d4f0ffb', 'prod-01', '813c233a-0ad4-46f6-87a1-b0f27c00345e', NULL, 12, '2026-11-13 14:38:54.361+00', '2027-11-13 14:38:54.361+00', 'ACTIVE', '2026-11-13 14:38:54.363+00'),
  ('dc395640-4ea8-4739-baa0-37ddce573834', '2cfaebcd-83d7-4caa-8d97-80df36a712a8', 'prod-01', 'db76ee29-2b35-4957-bb5d-77920b09ba99', NULL, 12, '2026-11-13 16:47:31.743+00', '2027-11-13 16:47:31.743+00', 'ACTIVE', '2026-11-13 16:47:31.746+00'),
  ('a7f7fe74-c79c-419e-864e-a5cf5bd11675', '2cfaebcd-83d7-4caa-8d97-80df36a712a8', 'prod-02', 'db76ee29-2b35-4957-bb5d-77920b09ba99', NULL, 12, '2026-11-13 16:47:31.745+00', '2027-11-13 16:47:31.745+00', 'ACTIVE', '2026-11-13 16:47:31.747+00'),
  ('b10e2397-b35d-4821-affe-9b924c03e690', '47dc6ec3-d09d-4dee-b08d-c4af2ac5bc25', 'prod-01', 'a529f8df-bd0a-4491-a340-068280ca97d4', NULL, 12, '2026-11-13 16:57:08.725+00', '2027-11-13 16:57:08.725+00', 'ACTIVE', '2026-11-13 16:57:08.726+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 124 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 125 من 137] ابدأ النسخ من هنا: بيانات جدول Coupon (3 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Coupon" ("id", "code", "type", "value", "minSubtotal", "maxDiscount", "usageLimit", "usedCount", "perCustomerLimit", "startsAt", "endsAt", "descriptionAr", "isActive", "createdAt")
VALUES
  ('7a79f10d-6b43-4164-b4a8-bbbad2ed1ffa', 'WELCOME10', 'PERCENT', 10, 100, 50, NULL, 2, 1, '2026-11-12 18:51:25.246+00', '2026-12-12 18:51:25.246+00', 'خصم ترحيبي 10% على أول طلب', TRUE, '2026-11-12 18:51:25.254+00'),
  ('6c9dfd16-522f-46aa-94ac-f41540b5a650', 'SAVE20', 'FIXED', 20, 200, NULL, NULL, 0, 1, '2026-11-12 18:51:25.246+00', '2026-12-12 18:51:25.246+00', 'خصم 20 ₪ على الطلبات فوق 200 ₪', TRUE, '2026-11-12 18:51:25.287+00'),
  ('0a650c04-76d0-4701-8df8-d9856a9170b7', 'FREESHIP', 'FREE_SHIPPING', 0, 150, NULL, NULL, 0, 1, '2026-11-12 18:51:25.246+00', '2026-12-12 18:51:25.246+00', 'توصيل مجاني للطلبات فوق 150 ₪', TRUE, '2026-11-12 18:51:25.329+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 125 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 126 من 137] ابدأ النسخ من هنا: بيانات جدول CouponRedemption (2 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "CouponRedemption" ("id", "couponId", "customerProfileId", "orderId", "amount", "createdAt")
VALUES
  ('7776a48c-19bd-402f-9139-fa7bd1d7617f', '7a79f10d-6b43-4164-b4a8-bbbad2ed1ffa', 'c6eb8b06-2969-4ed8-a208-7e219ff7c47f', 'fb8dd823-ad8d-4f48-94db-6bfa18fcc1c4', 24, '2026-11-12 18:54:18.199+00'),
  ('7c792f43-2705-4f63-b204-e4ee41e6b6e6', '7a79f10d-6b43-4164-b4a8-bbbad2ed1ffa', 'af0ef2f3-cf89-4643-b192-8312601c9fc6', 'f6eb4cab-f5ba-4a41-8b17-fb2147e36e50', 24, '2026-11-12 19:40:03.965+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 126 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 127 من 137] ابدأ النسخ من هنا: بيانات جدول Bundle (1 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "Bundle" ("id", "slug", "titleAr", "descriptionAr", "discountType", "discountValue", "imageUrl", "displayOrder", "isActive", "createdAt")
VALUES
  ('1a4e614b-3afb-4207-a782-d4387375cbc8', 'ipad-starter-pack', 'حزمة بداية الآيباد', 'كل ما تحتاجه لبدء استخدام الآيباد: قلم وحافظة ولوحة مفاتيح بخصم خاص.', 'PERCENT', 15, NULL, 1, TRUE, '2026-11-12 18:51:25.404+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 127 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 128 من 137] ابدأ النسخ من هنا: بيانات جدول BundleItem (3 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "BundleItem" ("id", "bundleId", "productId", "quantity")
VALUES
  ('fe1d894e-6a00-4253-94f9-1ab7d0828e94', '1a4e614b-3afb-4207-a782-d4387375cbc8', 'prod-03', 1),
  ('a928ad98-8d24-4a14-b343-941fb2c0dd41', '1a4e614b-3afb-4207-a782-d4387375cbc8', 'prod-06', 1),
  ('c21067b3-e256-43d6-8e8f-dc6df687ab7e', '1a4e614b-3afb-4207-a782-d4387375cbc8', 'prod-01', 1)
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 128 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 129 من 137] ابدأ النسخ من هنا: بيانات جدول FlashSale (1 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "FlashSale" ("id", "titleAr", "discountPercent", "startsAt", "endsAt", "isActive", "createdAt")
VALUES
  ('c961eecd-bfc1-4973-80de-67062881d361', 'تخفيضات سريعة', 20, '2026-11-12 18:51:25.246+00', '2026-12-12 18:51:25.246+00', TRUE, '2026-11-12 18:51:25.503+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 129 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 130 من 137] ابدأ النسخ من هنا: بيانات جدول FlashSaleItem (2 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "FlashSaleItem" ("id", "flashSaleId", "productId")
VALUES
  ('b04b779f-5744-405e-9b8a-63dfea2bcf65', 'c961eecd-bfc1-4973-80de-67062881d361', 'prod-12'),
  ('24b992ea-1bee-4158-ad57-6ed5092469b2', 'c961eecd-bfc1-4973-80de-67062881d361', 'prod-09')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 130 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 131 من 137] ابدأ النسخ من هنا: بيانات جدول GiftCard (1 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "GiftCard" ("id", "code", "initialBalance", "balance", "currency", "isActive", "expiresAt", "createdAt")
VALUES
  ('8adad9d6-1fc1-4878-bebf-5476e1709e9b', 'GIFT-DEMO2026', 200, 0, 'ILS', FALSE, '2026-12-12 18:51:25.246+00', '2026-11-12 18:51:25.372+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 131 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 132 من 137] ابدأ النسخ من هنا: بيانات جدول LoyaltyAccount (7 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "LoyaltyAccount" ("id", "customerProfileId", "points", "tier", "updatedAt")
VALUES
  ('cfa16c98-6233-4e46-9662-e77fcfc3ca4e', 'c6eb8b06-2969-4ed8-a208-7e219ff7c47f', 296, 'BRONZE', '2026-11-12 18:54:18.203+00'),
  ('8a811c1e-0fee-4521-9f60-7a29e2c78181', 'af0ef2f3-cf89-4643-b192-8312601c9fc6', 236, 'BRONZE', '2026-11-12 19:40:03.968+00'),
  ('0656699e-9542-4768-9c88-49726042c80a', '0edde567-5097-4086-b396-acec62a8aabe', 0, 'BRONZE', '2026-11-12 19:41:49.705+00'),
  ('a4ef0f6f-6307-4a98-9ce1-2c35dd6222b8', '709baad9-3fbe-4fdd-94f7-d19175845588', 540, 'SILVER', '2026-11-13 14:38:28.962+00'),
  ('4a96e746-5676-46d8-a499-b5d927e6427d', '813c233a-0ad4-46f6-87a1-b0f27c00345e', 140, 'BRONZE', '2026-11-13 14:38:54.361+00'),
  ('ab01e81f-fc86-44f3-a4fa-78b796f4c94e', 'db76ee29-2b35-4957-bb5d-77920b09ba99', 165, 'BRONZE', '2026-11-13 16:47:31.743+00'),
  ('f9a8fc2f-c233-4273-a2e5-bd572ba73378', 'a529f8df-bd0a-4491-a340-068280ca97d4', 140, 'BRONZE', '2026-11-13 16:57:08.724+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 132 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 133 من 137] ابدأ النسخ من هنا: بيانات جدول LoyaltyTransaction (8 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "LoyaltyTransaction" ("id", "loyaltyAccountId", "points", "type", "notes", "orderId", "createdAt")
VALUES
  ('562d6801-54f0-4791-a6df-04ea833ec578', 'cfa16c98-6233-4e46-9662-e77fcfc3ca4e', 46, 'EARN_ORDER', 'نقاط مكتسبة من الطلب PH-2026-8169137', 'fb8dd823-ad8d-4f48-94db-6bfa18fcc1c4', '2026-11-12 18:54:18.204+00'),
  ('6d766e68-1970-44e7-9a0e-2add1886d801', '8a811c1e-0fee-4521-9f60-7a29e2c78181', 236, 'EARN_ORDER', 'نقاط مكتسبة من الطلب PH-2026-3939943', 'f6eb4cab-f5ba-4a41-8b17-fb2147e36e50', '2026-11-12 19:40:03.969+00'),
  ('88837bb3-2b6e-4e14-9954-20e3c91ce23d', 'a4ef0f6f-6307-4a98-9ce1-2c35dd6222b8', 260, 'EARN_ORDER', 'نقاط مكتسبة من الطلب PH-2026-8726269', '40d8d822-30de-4b64-9125-7945c4365101', '2026-11-13 14:38:28.746+00'),
  ('8ba01042-5e45-4ce9-95e4-3aaff0020b52', 'a4ef0f6f-6307-4a98-9ce1-2c35dd6222b8', 140, 'EARN_ORDER', 'نقاط مكتسبة من الطلب PH-2026-8869292', '4cdcd098-a95d-4211-bcc6-62fa684afc1b', '2026-11-13 14:38:28.880+00'),
  ('f708cdb1-bea0-41d1-ab84-a1870f0d04b7', 'a4ef0f6f-6307-4a98-9ce1-2c35dd6222b8', 140, 'EARN_ORDER', 'نقاط مكتسبة من الطلب PH-2026-8953310', 'f06eaabd-f4bd-45d3-8d0b-df7153ca0b3b', '2026-11-13 14:38:28.963+00'),
  ('e8112244-1f18-4c4c-bc0f-59c5839f44c4', '4a96e746-5676-46d8-a499-b5d927e6427d', 140, 'EARN_ORDER', 'نقاط مكتسبة من الطلب PH-2026-4352700', 'f1d24c28-228b-4225-890e-d31d9d4f0ffb', '2026-11-13 14:38:54.362+00'),
  ('d0046aea-3d8d-4007-b71c-d9e079bfbff7', 'ab01e81f-fc86-44f3-a4fa-78b796f4c94e', 165, 'EARN_ORDER', 'نقاط مكتسبة من الطلب PH-2026-1718467', '2cfaebcd-83d7-4caa-8d97-80df36a712a8', '2026-11-13 16:47:31.744+00'),
  ('a8aba840-a5d5-438f-b9bc-e59974f85537', 'f9a8fc2f-c233-4273-a2e5-bd572ba73378', 140, 'EARN_ORDER', 'نقاط مكتسبة من الطلب PH-2026-8711233', '47dc6ec3-d09d-4dee-b08d-c4af2ac5bc25', '2026-11-13 16:57:08.725+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 133 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 134 من 137] ابدأ النسخ من هنا: بيانات جدول RefreshToken (دفعة 1 من 4 - 15 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "RefreshToken" ("id", "token", "userId", "isRevoked", "expiresAt", "createdAt")
VALUES
  ('0df067f0-316f-4040-af04-021752b605f9', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIyMGI5YmFkOS00M2Q1LTQ0ZTgtYmUxZi1lODQ2MWZlN2IwYjIiLCJlbWFpbCI6ImFobWFkQHBhZGhvdXNlLnBzIiwicm9sZSI6IkNVU1RPTUVSIiwiaWF0IjoxNzk0NTA5NjI2LCJleHAiOjE3OTUxMTQ0MjZ9.coUwX1rz7NQHd4lV8aqA1VxQGjehNHeua6h7geU287Y', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', FALSE, '2026-11-19 18:53:46.418+00', '2026-11-12 18:53:46.422+00'),
  ('1e304fff-2ae4-49c6-97f1-ec67c85d40e9', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIyMGI5YmFkOS00M2Q1LTQ0ZTgtYmUxZi1lODQ2MWZlN2IwYjIiLCJlbWFpbCI6ImFobWFkQHBhZGhvdXNlLnBzIiwicm9sZSI6IkNVU1RPTUVSIiwiaWF0IjoxNzk0NTA5NjM3LCJleHAiOjE3OTUxMTQ0Mzd9.ouB8iii9Oc7JLOiAQcZhSpqbqpt45DeBcWd7OcQzNj0', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', FALSE, '2026-11-19 18:53:57.600+00', '2026-11-12 18:53:57.601+00'),
  ('95b94bf3-790a-4371-8151-37dbda6473f0', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIyMGI5YmFkOS00M2Q1LTQ0ZTgtYmUxZi1lODQ2MWZlN2IwYjIiLCJlbWFpbCI6ImFobWFkQHBhZGhvdXNlLnBzIiwicm9sZSI6IkNVU1RPTUVSIiwiaWF0IjoxNzk0NTA5NjU3LCJleHAiOjE3OTUxMTQ0NTd9.a4PMDasyitR0RW7V4IB6jFlt-dQeFlphUGN9kunXjOg', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', FALSE, '2026-11-19 18:54:17.859+00', '2026-11-12 18:54:17.863+00'),
  ('220bd651-f06e-4212-806e-dcbe2351a253', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxN2U1M2NhZS0zNjNhLTQxNDctYjhmYS05NTVlNjMzMzZlMzQiLCJlbWFpbCI6InBoYXNlNS4wMjM1YjJhZkBwYWRob3VzZS5wcyIsInJvbGUiOiJDVVNUT01FUiIsImlhdCI6MTc5NDUxMjMwNywiZXhwIjoxNzk1MTE3MTA3fQ.kUjtaHjXsd8BGYDKI_qZYee3gJahqyeE9WykrQAXqN8', '17e53cae-363a-4147-b8fa-955e63336e34', FALSE, '2026-11-19 19:38:27.813+00', '2026-11-12 19:38:27.819+00'),
  ('7a16e6d7-d5ac-4617-b751-47591aa4eb68', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJmOWM5OGE3ZC01NGQ0LTQ0MjItYTdjYy0wNGMwZWUyMGZlMjEiLCJlbWFpbCI6InBoYXNlNS5hMTgzMDZlN0BwYWRob3VzZS5wcyIsInJvbGUiOiJDVVNUT01FUiIsImlhdCI6MTc5NDUxMjM0MSwiZXhwIjoxNzk1MTE3MTQxfQ.idoBnZ_3sDKz1U_JJRgbPtgSCrX0Hs_Ibg8pg0yX81g', 'f9c98a7d-54d4-4422-a7cc-04c0ee20fe21', FALSE, '2026-11-19 19:39:01.894+00', '2026-11-12 19:39:01.896+00'),
  ('f35e8c26-412b-417d-b72f-ffe831c0efc3', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiI1NjExY2NkNS02ZDBmLTQ3NDktYjQ1Zi0zYmQwMmJmNTAzNjEiLCJlbWFpbCI6InBoYXNlNS5mOTZmZTcwNkBwYWRob3VzZS5wcyIsInJvbGUiOiJDVVNUT01FUiIsImlhdCI6MTc5NDUxMjM2MCwiZXhwIjoxNzk1MTE3MTYwfQ.lh0vVuqMgyZ-NS7Fx4UWMEZOwfOeq6qwNwwE1PAi45M', '5611ccd5-6d0f-4749-b45f-3bd02bf50361', FALSE, '2026-11-19 19:39:20.383+00', '2026-11-12 19:39:20.384+00'),
  ('6e212c27-83e6-4a74-b302-5cc292c8fa0c', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIzMGNkZWU5OC1jZmUyLTRiMTYtYjRlMy0xNjJmOTMwNDQ4NTAiLCJlbWFpbCI6InBoYXNlNS43YzVjYTI3NUBwYWRob3VzZS5wcyIsInJvbGUiOiJDVVNUT01FUiIsImlhdCI6MTc5NDUxMjQwMywiZXhwIjoxNzk1MTE3MjAzfQ.1y7AKqaZy9I6oL73LTn6adkYFibDpABftTusohyh7cw', '30cdee98-cfe2-4b16-b4e3-162f93044850', FALSE, '2026-11-19 19:40:03.768+00', '2026-11-12 19:40:03.769+00'),
  ('03fe354e-e325-45d1-9e64-4396452a1450', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImlhdCI6MTc5NDUxMjQwNCwiZXhwIjoxNzk1MTE3MjA0fQ.3alVSEYBoaI13P__iFS8I_J1gn9-4ahO-0e-kV0jStk', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-19 19:40:04.164+00', '2026-11-12 19:40:04.165+00'),
  ('04c44c4e-5cb9-4338-9ac8-c4cd8f3cef80', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImlhdCI6MTc5NDUxMjQyOCwiZXhwIjoxNzk1MTE3MjI4fQ.nzj0-16RFBZIgRzSUnz5D7pBU_4-a5cLY2EredqyeVY', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-19 19:40:28.074+00', '2026-11-12 19:40:28.076+00'),
  ('cd42ec80-c0d1-48bd-915a-d2abb707ef4a', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJhMzI2ODZlYS1mNTNhLTQ3NzMtOTIyOC0zMWI2MmIwNTBjYTIiLCJlbWFpbCI6InBoYXNlNWNhcnQuNTExZGNlMjdAcGFkaG91c2UucHMiLCJyb2xlIjoiQ1VTVE9NRVIiLCJpYXQiOjE3OTQ1MTI1MDksImV4cCI6MTc5NTExNzMwOX0.AWGfR_ATzeKlPlCT3JPXWffvV4LAl_O5QZYIqf9AUAE', 'a32686ea-f53a-4773-9228-31b62b050ca2', FALSE, '2026-11-19 19:41:49.603+00', '2026-11-12 19:41:49.604+00'),
  ('5716cd57-f6b8-423e-815f-632f54915fc3', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiI5NjE0YWViYy0zNWE3LTQwZGMtYjQ3My1mNzViMWFhYTJhMzUiLCJlbWFpbCI6InRlc3RfYzFfMTc5NDU4MDcwODI2MEBwYWRob3VzZS5wcyIsInJvbGUiOiJDVVNUT01FUiIsImlhdCI6MTc5NDU4MDcwOCwiZXhwIjoxNzk1MTg1NTA4fQ.I7HnPvvJldzMF6mB7ZmMUQitVBt0ZgFFdy9YBxZqDpo', '9614aebc-35a7-40dc-b473-f75b1aaa2a35', FALSE, '2026-11-20 14:38:28.531+00', '2026-11-13 14:38:28.534+00'),
  ('94d0a275-f2d4-4c71-917d-274cecd91109', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIzMWU3M2YyOC1mOWZlLTQ1MDktYmI1Zi1lMGMyYWM4ODIyYzciLCJlbWFpbCI6InRlc3RfYzJfMTc5NDU4MDcwODI2MEBwYWRob3VzZS5wcyIsInJvbGUiOiJDVVNUT01FUiIsImlhdCI6MTc5NDU4MDcwOCwiZXhwIjoxNzk1MTg1NTA4fQ.b4_1928D6gO-a3IX9i_XXVakCwb5hTBWZrx7CnPMIMA', '31e73f28-f9fe-4509-bb5f-e0c2ac8822c7', FALSE, '2026-11-20 14:38:28.651+00', '2026-11-13 14:38:28.653+00'),
  ('430f7566-c41b-4c43-945d-e16f692b4254', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIyMGYyMWQwOS0wMjkzLTQ4MDAtOTViMy00ZWJhM2Q5MWExOGIiLCJlbWFpbCI6InRlc3RfaW5lbF8xNzk0NTgwNzM0MTg5QHBhZGhvdXNlLnBzIiwicm9sZSI6IkNVU1RPTUVSIiwiaWF0IjoxNzk0NTgwNzM0LCJleHAiOjE3OTUxODU1MzR9.xAGrrQBRalAkEkXJ-SKpvs8MR7LsmELssj4-7NCwPJA', '20f21d09-0293-4800-95b3-4eba3d91a18b', FALSE, '2026-11-20 14:38:54.304+00', '2026-11-13 14:38:54.306+00'),
  ('ff7ae287-67da-47d6-a9f4-c6bf69f7b357', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImlhdCI6MTc5NDU4MDczNCwiZXhwIjoxNzk1MTg1NTM0fQ.AFzY8t_G7kpYs2492qkFkJbdm_ospEKDW18Z0kkAXTE', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-20 14:38:54.604+00', '2026-11-13 14:38:54.606+00'),
  ('13ff47d0-927d-45fe-afef-43a313413572', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIyMGI5YmFkOS00M2Q1LTQ0ZTgtYmUxZi1lODQ2MWZlN2IwYjIiLCJlbWFpbCI6ImFobWFkQHBhZGhvdXNlLnBzIiwicm9sZSI6IkNVU1RPTUVSIiwiaWF0IjoxNzk0NTg2NjkxLCJleHAiOjE3OTUxOTE0OTF9.SQ6JxaJEaMf-bPpbCC-ASm-I3clEAPoJo1L1ZjZ8ELE', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', FALSE, '2026-11-20 16:18:11.310+00', '2026-11-13 16:18:11.314+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 134 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 135 من 137] ابدأ النسخ من هنا: بيانات جدول RefreshToken (دفعة 2 من 4 - 15 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "RefreshToken" ("id", "token", "userId", "isRevoked", "expiresAt", "createdAt")
VALUES
  ('34ac1173-fd9d-4ca1-a44a-db4da085f87d', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImlhdCI6MTc5NDU4NjY5MSwiZXhwIjoxNzk1MTkxNDkxfQ.vJywExTTxE66lVH5DnghwOLR2XSrPUKYusnAg-Pjhnc', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-20 16:18:11.421+00', '2026-11-13 16:18:11.423+00'),
  ('d4ac4c82-a4c4-4fac-b7dc-11497d7bf559', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImlhdCI6MTc5NDU4Nzg4MCwiZXhwIjoxNzk1MTkyNjgwfQ.fQOyvXP1-gac8_ZqAWTlm6Ezj8mj3fKXO-8NUPyr_IQ', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-20 16:38:00.837+00', '2026-11-13 16:38:00.838+00'),
  ('0bf8426f-5da4-4015-9c3c-fde1ae47c860', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIyMGI5YmFkOS00M2Q1LTQ0ZTgtYmUxZi1lODQ2MWZlN2IwYjIiLCJlbWFpbCI6ImFobWFkQHBhZGhvdXNlLnBzIiwicm9sZSI6IkNVU1RPTUVSIiwiaWF0IjoxNzk0NTg3ODk1LCJleHAiOjE3OTUxOTI2OTV9.tU_T0tK-tCKhS-GNSl2vz6jxrshj1uKgYnddY0kYbAA', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', FALSE, '2026-11-20 16:38:15.383+00', '2026-11-13 16:38:15.384+00'),
  ('d472184f-bfe9-4e3a-b558-57f8475d9b37', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImlhdCI6MTc5NDU4ODIxNiwiZXhwIjoxNzk1MTkzMDE2fQ.oVepIiBDZfPo0HRJ8VUKFMXaqYAA772UBd3wrBzaakQ', '0b360169-21ad-4b28-bf49-af29692fa77f', TRUE, '2026-11-20 16:43:36.645+00', '2026-11-13 16:43:36.646+00'),
  ('bac91ef6-fd8c-4ad7-b0a4-4d3a8ec1b0c0', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJiYjAyNDdlZS0yMDgyLTQyODQtOWY0Zi1mMjI1YTE5YTY3NWQiLCJlbWFpbCI6ImFkbWluQHBhZGhvdXNlLnBzIiwicm9sZSI6IkFETUlOIiwianRpIjoiOTA0MmFiZDUtMTVmNi00MWZiLWI4ZjMtZGRiYzY1Y2U0MTZlIiwiaWF0IjoxNzk0NTg4NDQyLCJleHAiOjE3OTUxOTMyNDJ9.EhZrHpJ6zzyX8d9u4GXWP0UzlJ7GU_OZ1iYHdO3y8eQ', 'bb0247ee-2082-4284-9f4f-f225a19a675d', TRUE, '2026-11-20 16:47:22.241+00', '2026-11-13 16:47:22.243+00'),
  ('41c4b4d5-9d8e-4ddb-90ee-22ae06915e1d', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6IjFlODY5MjMyLTYzYzMtNGFjNS05ZjAwLTEyZWE1NWIwM2JkYyIsImlhdCI6MTc5NDU4ODQ0MiwiZXhwIjoxNzk1MTkzMjQyfQ.I3RWJB_Xjj2o9PSm4jdjxSbfcKE1PY07ijIRbErTfdI', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-20 16:47:22.333+00', '2026-11-13 16:47:22.335+00'),
  ('7ec3f430-b464-4ff1-b96f-1ade4e9e9bfc', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJiYjAyNDdlZS0yMDgyLTQyODQtOWY0Zi1mMjI1YTE5YTY3NWQiLCJlbWFpbCI6ImFkbWluQHBhZGhvdXNlLnBzIiwicm9sZSI6IkFETUlOIiwianRpIjoiMDI1NGUxMDUtZmQ0ZS00OTE1LTg3YWItNzMyYTFkYjMzMmYyIiwiaWF0IjoxNzk0NTg4NDQyLCJleHAiOjE3OTUxOTMyNDJ9.g5kxuYtFcrUbLYrES81vnqg4V9jlhCcynaXHr5zp3iU', 'bb0247ee-2082-4284-9f4f-f225a19a675d', FALSE, '2026-11-20 16:47:22.367+00', '2026-11-13 16:47:22.369+00'),
  ('206d3083-ad3b-47ee-8052-ff19670606dc', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIyMGI5YmFkOS00M2Q1LTQ0ZTgtYmUxZi1lODQ2MWZlN2IwYjIiLCJlbWFpbCI6ImFobWFkQHBhZGhvdXNlLnBzIiwicm9sZSI6IkNVU1RPTUVSIiwianRpIjoiY2E0NGRmYzQtNTI1Ni00Y2RhLTlkZDctOWNiODRiNDNiODlmIiwiaWF0IjoxNzk0NTg4NDQyLCJleHAiOjE3OTUxOTMyNDJ9.6Inn9y4qTDlAjvpSQE9Iv_zLKu2MwDBI9qso4HMG-VA', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', FALSE, '2026-11-20 16:47:22.485+00', '2026-11-13 16:47:22.487+00'),
  ('37ada9ef-ab3c-45a1-bb41-bece59ac6ad2', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIyMGI5YmFkOS00M2Q1LTQ0ZTgtYmUxZi1lODQ2MWZlN2IwYjIiLCJlbWFpbCI6ImFobWFkQHBhZGhvdXNlLnBzIiwicm9sZSI6IkNVU1RPTUVSIiwianRpIjoiZjMzNmM1NDEtZmVhZi00MzE0LTg3OTktNjFjMDNjMDMyNDRhIiwiaWF0IjoxNzk0NTg4NDUxLCJleHAiOjE3OTUxOTMyNTF9.NDWkcbxUEmZs5b5mEKAYcQlOeRYHZL5IXlWdbDONms0', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', FALSE, '2026-11-20 16:47:31.440+00', '2026-11-13 16:47:31.442+00'),
  ('5c304323-1e76-4d9c-afe9-3fec247083d6', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6IjQ0YjEwNjY3LTUwNWQtNGFhZC04YmJhLTAwYzkwYTg1MDczZSIsImlhdCI6MTc5NDU4ODQ1MSwiZXhwIjoxNzk1MTkzMjUxfQ.-IB8cUa7iHsRrWIBDsv-21nXqX6uhB_TcH_vEw-Xy3Y', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-20 16:47:31.529+00', '2026-11-13 16:47:31.531+00'),
  ('b1fee4b6-6534-4320-ac82-bc0a626cfebd', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiI0NzZjYmYzZC01YmJiLTQ3OWMtOTllZi00ZTg5MWJmY2NkNzUiLCJlbWFpbCI6InRlc3RfMTc5NDU4ODQ1MTU0OUBwYWRob3VzZS5wcyIsInJvbGUiOiJDVVNUT01FUiIsImp0aSI6IjIwNTU3ZTA0LTFmNWQtNGY1Yy04Zjc1LWI3NWFlOWZlYjQyZiIsImlhdCI6MTc5NDU4ODQ1MSwiZXhwIjoxNzk1MTkzMjUxfQ.XK6tL93Boj2EYenIF-bRLIJDR1M1EWsDL_IXzQxRDV4', '476cbf3d-5bbb-479c-99ef-4e891bfccd75', FALSE, '2026-11-20 16:47:31.639+00', '2026-11-13 16:47:31.642+00'),
  ('fa5e14ee-e017-49b4-8e93-72825f4f953e', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIyMGI5YmFkOS00M2Q1LTQ0ZTgtYmUxZi1lODQ2MWZlN2IwYjIiLCJlbWFpbCI6ImFobWFkQHBhZGhvdXNlLnBzIiwicm9sZSI6IkNVU1RPTUVSIiwianRpIjoiM2M3NDI0YzAtNzBhNC00YThlLWE1NWUtMjk2YTVlNWViNDNhIiwiaWF0IjoxNzk0NTg4NzYzLCJleHAiOjE3OTUxOTM1NjN9.HCsQhmBkJGvKn3MnX77agbo07eYt5q0WuS_ACKP6r2E', '20b9bad9-43d5-44e8-be1f-e8461fe7b0b2', FALSE, '2026-11-20 16:52:43.299+00', '2026-11-13 16:52:43.301+00'),
  ('ed996f39-5cb5-4122-a38d-909e18da3f22', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJiYjAyNDdlZS0yMDgyLTQyODQtOWY0Zi1mMjI1YTE5YTY3NWQiLCJlbWFpbCI6ImFkbWluQHBhZGhvdXNlLnBzIiwicm9sZSI6IkFETUlOIiwianRpIjoiOTI0ZTgwNjgtYzNlMC00MDJhLWJhNzMtNDJkN2U0ODk5YTZjIiwiaWF0IjoxNzk0NTg4NzYzLCJleHAiOjE3OTUxOTM1NjN9.RnTM6M_yMN5PstcfklYEojrwKXRf4i62Df_DA2ksBe8', 'bb0247ee-2082-4284-9f4f-f225a19a675d', TRUE, '2026-11-20 16:52:43.395+00', '2026-11-13 16:52:43.397+00'),
  ('036e26b4-a65a-4c9e-8a37-3a7868895736', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6IjFkNTU5NzYxLWYxZDgtNGIxOS04Y2JiLWE0YWYwZGQ2OTY0NyIsImlhdCI6MTc5NDU4ODc2MywiZXhwIjoxNzk1MTkzNTYzfQ.mPVode6pielwJ2yddovM7OGXReFjEQcAlV5g8m9rPIk', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-20 16:52:43.486+00', '2026-11-13 16:52:43.488+00'),
  ('63059517-8f65-4964-8587-bc08311ce9bc', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJiYjAyNDdlZS0yMDgyLTQyODQtOWY0Zi1mMjI1YTE5YTY3NWQiLCJlbWFpbCI6ImFkbWluQHBhZGhvdXNlLnBzIiwicm9sZSI6IkFETUlOIiwianRpIjoiNGFjNDQ3ODMtNTMyNy00ZjRhLThiYmEtZDJkMGNhNDg3MTQ1IiwiaWF0IjoxNzk0NTg4NzYzLCJleHAiOjE3OTUxOTM1NjN9.AqRGUZin6e3I-e51_j3crdsrzpJfaIL2FyU8uEjjbMU', 'bb0247ee-2082-4284-9f4f-f225a19a675d', FALSE, '2026-11-20 16:52:43.552+00', '2026-11-13 16:52:43.554+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 135 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 136 من 137] ابدأ النسخ من هنا: بيانات جدول RefreshToken (دفعة 3 من 4 - 15 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "RefreshToken" ("id", "token", "userId", "isRevoked", "expiresAt", "createdAt")
VALUES
  ('dc2d116d-1acf-4dd4-a49d-5c0962cc743e', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6ImE5NGUwZWY2LTliYmUtNGFlNC1hODZlLWNkODgwYzE0NDhlYSIsImlhdCI6MTc5NDU4ODkwMiwiZXhwIjoxNzk1MTkzNzAyfQ.C4LlT9jHFML0qpBYoPKC4-fLJbJb5a2_8CKjHQ3-9DA', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-20 16:55:02.984+00', '2026-11-13 16:55:02.986+00'),
  ('bf156d9e-a704-4553-9084-1506f52ef050', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6IjY0YmVmYmQ4LTY2MTMtNDdiYi1hY2JiLWJiZWMwYTM3N2FjYyIsImlhdCI6MTc5NDg0MjM4OCwiZXhwIjoxNzk1NDQ3MTg4fQ.-vgMwqEzotevmp2KX67V5p-fOiA7RRBhdxszYoOWrsQ', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 15:19:48.750+00', '2026-11-16 15:19:48.753+00'),
  ('45d1d483-e389-4d94-896c-678df84c5f37', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6ImJjMmNmMTUwLTAyY2YtNDc0Yi1iM2YxLTAwNGVkN2VlMWVjNSIsImlhdCI6MTc5NDg0MzA1MSwiZXhwIjoxNzk1NDQ3ODUxfQ.hUywS2MrHQCnJMKxv5uSpOnfyEz2msuHuDInuOWxx_M', '0b360169-21ad-4b28-bf49-af29692fa77f', TRUE, '2026-11-23 15:30:51.851+00', '2026-11-16 15:30:51.855+00'),
  ('5dcc29fc-8e7f-47a4-8cd2-57b3359f8313', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6IjUwZWZjNWVmLWM2NjEtNGI3OS04ZDcwLTc2M2NjOTM2Y2EwYSIsImlhdCI6MTc5NDg0NDMzOCwiZXhwIjoxNzk1NDQ5MTM4fQ.pjhoe5snZ3DOxh82BAtDyW2CcEw18mH4TR9KYUqXJOs', '0b360169-21ad-4b28-bf49-af29692fa77f', TRUE, '2026-11-23 15:52:18.811+00', '2026-11-16 15:52:18.812+00'),
  ('61c674ac-a143-4375-98d0-0acf051d469f', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6IjUxNjY5N2M3LTRjNWItNDFjOC05MzhhLWZjNTYzYzZkM2JlZSIsImlhdCI6MTc5NDg0NDMzOCwiZXhwIjoxNzk1NDQ5MTM4fQ.NI1st8O8Qr7g3LkssNtok5eGVDxbF2qKSjCmuUAN1G4', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 15:52:18.810+00', '2026-11-16 15:52:18.812+00'),
  ('b83aee5e-7589-4c0b-b65c-92a1c4eaa383', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6ImJhYzA5NTI0LTRmYjktNDE1ZC04ZmExLTc3NTE5YTFlYzg4MiIsImlhdCI6MTc5NDg0NDMzOCwiZXhwIjoxNzk1NDQ5MTM4fQ.wWYDTC6bzJYhViRSyzJEgGoQ6MIAu6somyFh8buzFHY', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 15:52:18.935+00', '2026-11-16 15:52:18.937+00'),
  ('9354f239-48d2-45c3-a56c-13d36c8c2383', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6IjhkYmRmZDNiLWVjNWQtNDQ0Yi04OWNkLThmNzUyMGNjYjNhNSIsImlhdCI6MTc5NDg0NDMzOCwiZXhwIjoxNzk1NDQ5MTM4fQ.hzIBq0OlgtCdlSVEP69HS9J4FAuQdSnme2xMhutUHPk', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 15:52:18.807+00', '2026-11-16 15:52:18.811+00'),
  ('56d6c32c-8a0c-4b03-a071-46c03b6c6ee7', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6ImIyMGFjY2RlLTQxYjMtNDIwYy1hNDRkLWUzYmYxMmEyZTYzNSIsImlhdCI6MTc5NDg0Njg4OCwiZXhwIjoxNzk1NDUxNjg4fQ.frn9N8dMP4lPHrdlgaoCy1MZjrC89MwP5ciXcyM5r8U', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 16:34:48.800+00', '2026-11-16 16:34:48.815+00'),
  ('8d8b9e38-3e63-4f3a-975c-d97a9e15c585', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6ImE2MDcxYjVhLTI3NGQtNDA0Yi04NDFlLWRlNzJlODQwZmU5ZiIsImlhdCI6MTc5NDg0Njg4OCwiZXhwIjoxNzk1NDUxNjg4fQ.UmGKNlwT52DmjlrWysBOygebQu_AmoWob3JXd1RQnK8', '0b360169-21ad-4b28-bf49-af29692fa77f', TRUE, '2026-11-23 16:34:48.796+00', '2026-11-16 16:34:48.993+00'),
  ('26c10b63-e3de-4f8c-9aad-e79e3ee02ba0', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6IjQ1YTdiMGE3LThhNTAtNDQ0Zi1iMzZlLTRjNTE5MDUwOTMwYiIsImlhdCI6MTc5NDg1MTQ2NCwiZXhwIjoxNzk1NDU2MjY0fQ.ntc-bHHYYbd2ZE60wFB_jg-0Cc0t3pwEvw1NlE3xiLw', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 17:51:04.589+00', '2026-11-16 17:51:04.593+00'),
  ('cd12ff90-66ef-4333-bb9c-88b7c47f3bee', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6ImNiMTZkMTRmLTA5ZDktNDRlOS1iYjI5LTI4Nzc5ZjA2ZDFjYSIsImlhdCI6MTc5NDg1MTUwOCwiZXhwIjoxNzk1NDU2MzA4fQ.r3hmtl2PxySdMJLq6VJntk9kcFkzvK5_ykv_66OrmAA', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 17:51:48.412+00', '2026-11-16 17:51:48.413+00'),
  ('2dea773a-04d2-4bfe-afb0-d84dd01f8fbd', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6IjcxMjEyZjJkLTBiOGMtNGNiZC1hNWQxLTFlNzAzYTU3ZThiYyIsImlhdCI6MTc5NDg1NjcwMiwiZXhwIjoxNzk1NDYxNTAyfQ.zw2CqcBVsjbTI7nw_f80QhsO-bKXfrfH1UKlDlrCHCU', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 19:18:22.993+00', '2026-11-16 19:18:22.997+00'),
  ('b86beeba-e444-4fd5-9c73-0d952b6e09ea', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6ImI5NGJlZjYwLWZhNjktNDQ4ZC1hM2Y1LTUwYTNiOTM4NTE2OSIsImlhdCI6MTc5NDg1ODI3MywiZXhwIjoxNzk1NDYzMDczfQ.ym858imeTj7ko5v_sbXsEPPfXIzLyimwrpCUU1q43rA', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 19:44:33.760+00', '2026-11-16 19:44:33.780+00'),
  ('7834cd38-c3d7-41ee-8de5-39af68691c7e', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6ImU4MzVlYjNkLTc1ZjItNDZkMS04ZGY3LTQyNzU4ZmVmMjk0YyIsImlhdCI6MTc5NDg1OTU5MCwiZXhwIjoxNzk1NDY0MzkwfQ.dsrIx2eDBqlhhHaGzsTpQ0KoEqEFdA5muvR28P3RdXI', '0b360169-21ad-4b28-bf49-af29692fa77f', TRUE, '2026-11-23 20:06:30.979+00', '2026-11-16 20:06:30.986+00'),
  ('56f8c532-2996-4da3-b2a5-2421adabb0b8', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6IjdkNjEzMDEwLTcxZjktNDllYi05ODI2LWIyZjI3NzgzYzk0NyIsImlhdCI6MTc5NDg2MTAxMSwiZXhwIjoxNzk1NDY1ODExfQ.5Azlfwnne0mYW8gd2zbdYJG25-3BMPwpP-xjofYS9Vg', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 20:30:11.785+00', '2026-11-16 20:30:11.787+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 136 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء 137 من 137] ابدأ النسخ من هنا: بيانات جدول RefreshToken (دفعة 4 من 4 - 2 سجل)
-- ╚══════════════════════════════════════════════════════════════════════╝

INSERT INTO "RefreshToken" ("id", "token", "userId", "isRevoked", "expiresAt", "createdAt")
VALUES
  ('f79e92c0-ff8d-4633-864f-f90625100781', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6ImM4YjNjMzk4LTA4NGItNDlhNy05ODc3LTg4ZjM2Yjk0YjEwYSIsImlhdCI6MTc5NDg2MTAxMSwiZXhwIjoxNzk1NDY1ODExfQ.-HHNvrDELoCaNQ7Nvuuw1beIAQ5V6wBeD6KJjNLUnh0', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 20:30:11.820+00', '2026-11-16 20:30:11.821+00'),
  ('0c807176-b1c6-45e9-a039-a427aa41171e', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIwYjM2MDE2OS0yMWFkLTRiMjgtYmY0OS1hZjI5NjkyZmE3N2YiLCJlbWFpbCI6ImFkaW1uMTIzQGdtYWlsLmNvbSIsInJvbGUiOiJTVVBFUl9BRE1JTiIsImp0aSI6IjJhMTUyY2U2LTY1NjQtNGJkYi1iYThjLTU5MDMzMDE2NDljOSIsImlhdCI6MTc5NDg2MTAxMSwiZXhwIjoxNzk1NDY1ODExfQ.kSG9W9YZBRdO9RB2o4Yo0tGnU3AD3nAc4MUxygFhi1E', '0b360169-21ad-4b28-bf49-af29692fa77f', FALSE, '2026-11-23 20:30:11.871+00', '2026-11-16 20:30:11.872+00')
ON CONFLICT DO NOTHING;


-- 🛑 نهاية [الجزء 137 من 137] ──────────────────────────────────


-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🎉 تم الانتهاء بنجاح من كافة الأجزاء الـ 137! قاعدة البيانات جاهزة 100% ║
-- ╚══════════════════════════════════════════════════════════════════════╝
