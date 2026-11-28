-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║  🟢 [الجزء 2 من 4] ابدأ النسخ من هنا: إنشاء الجداول والفهارس         ║
-- ║  (انسخ من هذا السطر وحتى علامة توقف الجزء 2 ونفذه في Supabase)        ║
-- ╚══════════════════════════════════════════════════════════════════════╝

-- إنشاء الجداول (Tables)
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

CREATE TABLE IF NOT EXISTS "RefreshToken" (
    "id" TEXT NOT NULL,
    "token" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "isRevoked" BOOLEAN NOT NULL DEFAULT false,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RefreshToken_pkey" PRIMARY KEY ("id")
);

CREATE TABLE IF NOT EXISTS "CustomerProfile" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "preferredLocale" TEXT NOT NULL DEFAULT 'ar',
    "avatarUrl" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CustomerProfile_pkey" PRIMARY KEY ("id")
);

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

CREATE TABLE IF NOT EXISTS "DemandForecastRun" (
    "id" TEXT NOT NULL,
    "generatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "historyStart" TIMESTAMP(3) NOT NULL,
    "historyDays" INTEGER NOT NULL,
    "productCount" INTEGER NOT NULL,
    "movingAverageWindows" INTEGER[],

    CONSTRAINT "DemandForecastRun_pkey" PRIMARY KEY ("id")
);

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

CREATE TABLE IF NOT EXISTS "ProductImage" (
    "id" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "isPrimary" BOOLEAN NOT NULL DEFAULT false,
    "displayOrder" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "ProductImage_pkey" PRIMARY KEY ("id")
);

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

CREATE TABLE IF NOT EXISTS "Cart" (
    "id" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "couponCode" TEXT,
    "discountAmount" DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    "reminderSentAt" TIMESTAMP(3),
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Cart_pkey" PRIMARY KEY ("id")
);

CREATE TABLE IF NOT EXISTS "CartItem" (
    "id" TEXT NOT NULL,
    "cartId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "variantId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CartItem_pkey" PRIMARY KEY ("id")
);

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

CREATE TABLE IF NOT EXISTS "OrderStatusHistory" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "status" "OrderStatus" NOT NULL,
    "notes" TEXT,
    "updatedBy" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "OrderStatusHistory_pkey" PRIMARY KEY ("id")
);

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

CREATE TABLE IF NOT EXISTS "CompetitorPriceHistory" (
    "id" TEXT NOT NULL,
    "matchId" TEXT NOT NULL,
    "recordedPrice" DECIMAL(10,2) NOT NULL,
    "discountTag" TEXT,
    "capturedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CompetitorPriceHistory_pkey" PRIMARY KEY ("id")
);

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

CREATE TABLE IF NOT EXISTS "AutomationLog" (
    "id" TEXT NOT NULL,
    "workflowName" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "payload" JSONB,
    "response" JSONB,
    "executedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AutomationLog_pkey" PRIMARY KEY ("id")
);

CREATE TABLE IF NOT EXISTS "AuditLog" (
    "id" TEXT NOT NULL,
    "userId" TEXT,
    "action" TEXT NOT NULL,
    "targetId" TEXT,
    "meta" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AuditLog_pkey" PRIMARY KEY ("id")
);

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

CREATE TABLE IF NOT EXISTS "CouponRedemption" (
    "id" TEXT NOT NULL,
    "couponId" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "orderId" TEXT,
    "amount" DECIMAL(10,2) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CouponRedemption_pkey" PRIMARY KEY ("id")
);

CREATE TABLE IF NOT EXISTS "WishlistItem" (
    "id" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WishlistItem_pkey" PRIMARY KEY ("id")
);

CREATE TABLE IF NOT EXISTS "RecentlyViewed" (
    "id" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "viewedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RecentlyViewed_pkey" PRIMARY KEY ("id")
);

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

CREATE TABLE IF NOT EXISTS "BundleItem" (
    "id" TEXT NOT NULL,
    "bundleId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "BundleItem_pkey" PRIMARY KEY ("id")
);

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

CREATE TABLE IF NOT EXISTS "FlashSaleItem" (
    "id" TEXT NOT NULL,
    "flashSaleId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,

    CONSTRAINT "FlashSaleItem_pkey" PRIMARY KEY ("id")
);

CREATE TABLE IF NOT EXISTS "LoyaltyAccount" (
    "id" TEXT NOT NULL,
    "customerProfileId" TEXT NOT NULL,
    "points" INTEGER NOT NULL DEFAULT 0,
    "tier" TEXT NOT NULL DEFAULT 'BRONZE',
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "LoyaltyAccount_pkey" PRIMARY KEY ("id")
);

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

-- إنشاء الفهارس (Indexes)
CREATE UNIQUE INDEX IF NOT EXISTS "User_email_key" ON "User"("email");

CREATE INDEX IF NOT EXISTS "User_email_idx" ON "User"("email");

CREATE UNIQUE INDEX IF NOT EXISTS "RefreshToken_token_key" ON "RefreshToken"("token");

CREATE INDEX IF NOT EXISTS "RefreshToken_userId_idx" ON "RefreshToken"("userId");

CREATE UNIQUE INDEX IF NOT EXISTS "CustomerProfile_userId_key" ON "CustomerProfile"("userId");

CREATE UNIQUE INDEX IF NOT EXISTS "Category_slug_key" ON "Category"("slug");

CREATE UNIQUE INDEX IF NOT EXISTS "Product_sku_key" ON "Product"("sku");

CREATE INDEX IF NOT EXISTS "Product_categoryId_idx" ON "Product"("categoryId");

CREATE INDEX IF NOT EXISTS "Product_sku_idx" ON "Product"("sku");

CREATE INDEX IF NOT EXISTS "DemandForecastRun_generatedAt_idx" ON "DemandForecastRun"("generatedAt");

CREATE INDEX IF NOT EXISTS "DemandForecast_productId_generatedAt_idx" ON "DemandForecast"("productId", "generatedAt");

CREATE INDEX IF NOT EXISTS "DemandForecast_runId_idx" ON "DemandForecast"("runId");

CREATE INDEX IF NOT EXISTS "DemandForecast_generatedAt_idx" ON "DemandForecast"("generatedAt");

CREATE INDEX IF NOT EXISTS "DemandForecast_status_idx" ON "DemandForecast"("status");

CREATE INDEX IF NOT EXISTS "ForecastProductResult_forecastDate_horizonDays_idx" ON "ForecastProductResult"("forecastDate", "horizonDays");

CREATE INDEX IF NOT EXISTS "ForecastProductResult_productId_forecastDate_idx" ON "ForecastProductResult"("productId", "forecastDate");

CREATE INDEX IF NOT EXISTS "ForecastProductResult_runId_horizonDays_idx" ON "ForecastProductResult"("runId", "horizonDays");

CREATE UNIQUE INDEX IF NOT EXISTS "ForecastProductResult_runId_productId_forecastDate_horizonD_key" ON "ForecastProductResult"("runId", "productId", "forecastDate", "horizonDays");

CREATE INDEX IF NOT EXISTS "ForecastConfiguration_updatedAt_idx" ON "ForecastConfiguration"("updatedAt");

CREATE UNIQUE INDEX IF NOT EXISTS "ReplenishmentRecommendation_productId_key" ON "ReplenishmentRecommendation"("productId");

CREATE INDEX IF NOT EXISTS "ReplenishmentRecommendation_runId_idx" ON "ReplenishmentRecommendation"("runId");

CREATE INDEX IF NOT EXISTS "ReplenishmentRecommendation_generatedAt_idx" ON "ReplenishmentRecommendation"("generatedAt");

CREATE UNIQUE INDEX IF NOT EXISTS "ProductVariant_sku_key" ON "ProductVariant"("sku");

CREATE UNIQUE INDEX IF NOT EXISTS "Inventory_variantId_key" ON "Inventory"("variantId");

CREATE INDEX IF NOT EXISTS "InventoryMovement_inventoryId_idx" ON "InventoryMovement"("inventoryId");

CREATE INDEX IF NOT EXISTS "InventoryMovement_purchaseOrderId_idx" ON "InventoryMovement"("purchaseOrderId");

CREATE INDEX IF NOT EXISTS "InventoryMovement_goodsReceiptId_idx" ON "InventoryMovement"("goodsReceiptId");

CREATE UNIQUE INDEX IF NOT EXISTS "Cart_customerProfileId_key" ON "Cart"("customerProfileId");

CREATE UNIQUE INDEX IF NOT EXISTS "Order_orderNumber_key" ON "Order"("orderNumber");

CREATE INDEX IF NOT EXISTS "Order_userId_idx" ON "Order"("userId");

CREATE INDEX IF NOT EXISTS "Order_orderNumber_idx" ON "Order"("orderNumber");

CREATE INDEX IF NOT EXISTS "Order_status_idx" ON "Order"("status");

CREATE INDEX IF NOT EXISTS "Order_isUrgentCrisis_idx" ON "Order"("isUrgentCrisis");

CREATE INDEX IF NOT EXISTS "OrderStatusHistory_orderId_idx" ON "OrderStatusHistory"("orderId");

CREATE INDEX IF NOT EXISTS "CompetitorProductMatch_competitorId_idx" ON "CompetitorProductMatch"("competitorId");

CREATE INDEX IF NOT EXISTS "CompetitorProductMatch_padhouseProdId_idx" ON "CompetitorProductMatch"("padhouseProdId");

CREATE INDEX IF NOT EXISTS "CompetitorPriceHistory_matchId_idx" ON "CompetitorPriceHistory"("matchId");

CREATE INDEX IF NOT EXISTS "SocialAnalyticsSnapshot_accountId_idx" ON "SocialAnalyticsSnapshot"("accountId");

CREATE INDEX IF NOT EXISTS "ContentCalendarItem_status_idx" ON "ContentCalendarItem"("status");

CREATE UNIQUE INDEX IF NOT EXISTS "Coupon_code_key" ON "Coupon"("code");

CREATE INDEX IF NOT EXISTS "Coupon_code_idx" ON "Coupon"("code");

CREATE INDEX IF NOT EXISTS "CouponRedemption_couponId_idx" ON "CouponRedemption"("couponId");

CREATE INDEX IF NOT EXISTS "CouponRedemption_customerProfileId_idx" ON "CouponRedemption"("customerProfileId");

CREATE INDEX IF NOT EXISTS "WishlistItem_customerProfileId_idx" ON "WishlistItem"("customerProfileId");

CREATE UNIQUE INDEX IF NOT EXISTS "WishlistItem_customerProfileId_productId_key" ON "WishlistItem"("customerProfileId", "productId");

CREATE INDEX IF NOT EXISTS "RecentlyViewed_customerProfileId_idx" ON "RecentlyViewed"("customerProfileId");

CREATE UNIQUE INDEX IF NOT EXISTS "RecentlyViewed_customerProfileId_productId_key" ON "RecentlyViewed"("customerProfileId", "productId");

CREATE INDEX IF NOT EXISTS "BackInStockAlert_productId_idx" ON "BackInStockAlert"("productId");

CREATE UNIQUE INDEX IF NOT EXISTS "Bundle_slug_key" ON "Bundle"("slug");

CREATE INDEX IF NOT EXISTS "BundleItem_bundleId_idx" ON "BundleItem"("bundleId");

CREATE INDEX IF NOT EXISTS "FlashSaleItem_flashSaleId_idx" ON "FlashSaleItem"("flashSaleId");

CREATE UNIQUE INDEX IF NOT EXISTS "LoyaltyAccount_customerProfileId_key" ON "LoyaltyAccount"("customerProfileId");

CREATE INDEX IF NOT EXISTS "LoyaltyTransaction_loyaltyAccountId_idx" ON "LoyaltyTransaction"("loyaltyAccountId");

CREATE UNIQUE INDEX IF NOT EXISTS "Referral_code_key" ON "Referral"("code");

CREATE INDEX IF NOT EXISTS "Referral_ownerProfileId_idx" ON "Referral"("ownerProfileId");

CREATE UNIQUE INDEX IF NOT EXISTS "GiftCard_code_key" ON "GiftCard"("code");

CREATE INDEX IF NOT EXISTS "Warranty_orderId_idx" ON "Warranty"("orderId");

CREATE INDEX IF NOT EXISTS "Warranty_customerProfileId_idx" ON "Warranty"("customerProfileId");

CREATE INDEX IF NOT EXISTS "Notification_productId_idx" ON "Notification"("productId");

CREATE INDEX IF NOT EXISTS "Notification_userId_idx" ON "Notification"("userId");

CREATE INDEX IF NOT EXISTS "Notification_orderId_idx" ON "Notification"("orderId");

CREATE INDEX IF NOT EXISTS "Notification_isRead_idx" ON "Notification"("isRead");

CREATE INDEX IF NOT EXISTS "Notification_createdAt_idx" ON "Notification"("createdAt");

CREATE UNIQUE INDEX IF NOT EXISTS "Supplier_name_key" ON "Supplier"("name");

CREATE UNIQUE INDEX IF NOT EXISTS "Supplier_email_key" ON "Supplier"("email");

CREATE INDEX IF NOT EXISTS "Supplier_status_idx" ON "Supplier"("status");

CREATE INDEX IF NOT EXISTS "Supplier_name_idx" ON "Supplier"("name");

CREATE UNIQUE INDEX IF NOT EXISTS "PurchaseOrder_orderNumber_key" ON "PurchaseOrder"("orderNumber");

CREATE INDEX IF NOT EXISTS "PurchaseOrder_supplierId_idx" ON "PurchaseOrder"("supplierId");

CREATE INDEX IF NOT EXISTS "PurchaseOrder_status_idx" ON "PurchaseOrder"("status");

CREATE INDEX IF NOT EXISTS "PurchaseOrder_createdAt_idx" ON "PurchaseOrder"("createdAt");

CREATE INDEX IF NOT EXISTS "PurchaseOrderItem_purchaseOrderId_idx" ON "PurchaseOrderItem"("purchaseOrderId");

CREATE INDEX IF NOT EXISTS "PurchaseOrderItem_productId_idx" ON "PurchaseOrderItem"("productId");

CREATE INDEX IF NOT EXISTS "PurchaseOrderStatusHistory_purchaseOrderId_idx" ON "PurchaseOrderStatusHistory"("purchaseOrderId");

CREATE UNIQUE INDEX IF NOT EXISTS "GoodsReceipt_receiptNumber_key" ON "GoodsReceipt"("receiptNumber");

CREATE INDEX IF NOT EXISTS "GoodsReceipt_purchaseOrderId_idx" ON "GoodsReceipt"("purchaseOrderId");

CREATE INDEX IF NOT EXISTS "GoodsReceipt_receivedAt_idx" ON "GoodsReceipt"("receivedAt");

CREATE INDEX IF NOT EXISTS "GoodsReceiptItem_goodsReceiptId_idx" ON "GoodsReceiptItem"("goodsReceiptId");

CREATE INDEX IF NOT EXISTS "GoodsReceiptItem_purchaseOrderItemId_idx" ON "GoodsReceiptItem"("purchaseOrderItemId");

CREATE INDEX IF NOT EXISTS "GoodsReceiptItem_productId_idx" ON "GoodsReceiptItem"("productId");

-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║  🛑 نهاية [الجزء 2] - توقف هنا! الصق ما سبق في Supabase واضغط RUN     ║
-- ╚══════════════════════════════════════════════════════════════════════╝
