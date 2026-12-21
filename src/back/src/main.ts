import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { ValidationPipe } from '@nestjs/common';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  // Set global /api prefix for all controllers.
  app.setGlobalPrefix('api');

  // Activate DTO validation
  app.useGlobalPipes(
    new ValidationPipe({
      whitelist: true,
      forbidNonWhitelisted: true,
      transform: true
    })
  );

  // Listens on the configured port.
  await app.listen(process.env.PORT ?? 3000);
}
void bootstrap();
