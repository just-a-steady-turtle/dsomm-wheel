import { Module } from '@nestjs/common';
import { AssessmentModule } from './modules/assessment.module';

@Module({
  imports: [
      AssessmentModule
  ]
})
export class AppModule {}