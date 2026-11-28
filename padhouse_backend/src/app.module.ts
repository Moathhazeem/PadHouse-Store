import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { ServeStaticModule } from '@nestjs/serve-static';
import { join } from 'path';
import { PrismaModule } from './prisma/prisma.module';
import { AuthModule } from './auth/auth.module';
import { UsersModule } from './users/users.module';
import { ProductsModule } from './products/products.module';
import { CategoriesModule } from './categories/categories.module';
import { CartModule } from './cart/cart.module';
import { OrdersModule } from './orders/orders.module';
import { InventoryModule } from './inventory/inventory.module';
import { CouponsModule } from './coupons/coupons.module';
import { EngagementModule } from './engagement/engagement.module';
import { ReviewsModule } from './reviews/reviews.module';
import { BundlesModule } from './bundles/bundles.module';
import { RecommendationsModule } from './recommendations/recommendations.module';
import { DeliveryModule } from './delivery/delivery.module';
import { LoyaltyModule } from './loyalty/loyalty.module';
import { GiftCardsModule } from './gift-cards/gift-cards.module';
import { NotificationsModule } from './notifications/notifications.module';
import { SuppliersModule } from './suppliers/suppliers.module';
import { PurchaseOrdersModule } from './purchase-orders/purchase-orders.module';
import { AnalyticsModule } from './analytics/analytics.module';
import { AiModule } from './ai/ai.module';
import { ForecastingModule } from './forecasting/forecasting.module';
import { HealthController } from './health.controller';

@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
      envFilePath: ['.env', '.env.local'],
    }),
    ServeStaticModule.forRoot({
      rootPath: join(__dirname, '..', 'public'),
      exclude: ['/api/(.*)', '/health(.*)'],
    }),
    PrismaModule,
    AuthModule,
    UsersModule,
    ProductsModule,
    CategoriesModule,
    CartModule,
    OrdersModule,
    InventoryModule,
    NotificationsModule,
    CouponsModule,
    EngagementModule,
    ReviewsModule,
    BundlesModule,
    RecommendationsModule,
    DeliveryModule,
    LoyaltyModule,
    GiftCardsModule,
    SuppliersModule,
    PurchaseOrdersModule,
    AnalyticsModule,
    AiModule,
    ForecastingModule,
  ],
  controllers: [HealthController],
  providers: [],
})
export class AppModule { }