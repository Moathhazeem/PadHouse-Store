import { NestFactory } from '@nestjs/core';
import { ValidationPipe } from '@nestjs/common';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import { AppModule } from './app.module';
import { join } from 'path';
import * as express from 'express';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  // Global API Prefix
  app.setGlobalPrefix('api/v1');

  // Input Validation & Serialization
  app.useGlobalPipes(
    new ValidationPipe({
      whitelist: true,
      transform: true,
      forbidNonWhitelisted: true,
      transformOptions: {
        enableImplicitConversion: true,
      },
    }),
  );

  // CORS for Mobile App and Web Admin
  app.enableCors({
    origin: true,
    methods: 'GET,HEAD,PUT,PATCH,POST,DELETE,OPTIONS',
    allowedHeaders: ['Accept', 'Authorization', 'Content-Type'],
    credentials: true,
  });

  // Swagger OpenAPI Documentation
  const config = new DocumentBuilder()
    .setTitle('PadHouse REST API')
    .setDescription(
      'Enterprise Backend API for PadHouse: Palestinian E-Commerce for iPad Accessories, Inventory, Competitor Intelligence, and AI Copilot',
    )
    .setVersion('1.0.0')
    .addBearerAuth()
    .build();

  const document = SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('api/docs', app, document);

  // Serve built React/Vite frontend from padhouse_backend/public
  const publicDir = join(__dirname, '..', 'public');
  app.use(express.static(publicDir));
  app.use((req, res, next) => {
    if (
      req.method === 'GET' &&
      !req.path.startsWith('/api') &&
      !req.path.startsWith('/health')
    ) {
      return res.sendFile(join(publicDir, 'index.html'));
    }
    next();
  });

  const port = process.env.PORT || 4000;
  await app.listen(port, '0.0.0.0');
  console.log(`[PadHouse API] Server running on http://localhost:${port}/api/v1`);
  console.log(`[PadHouse API] Swagger docs available at http://localhost:${port}/api/docs`);
}

bootstrap();