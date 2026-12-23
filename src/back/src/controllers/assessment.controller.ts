import {
    Controller,
    Get,
    Patch,
    Param,
    Body
} from '@nestjs/common';

import { AssessedActivityDto, PatchAssessmentDto } from '@dsomm/shared'
import { AssessmentService } from '../application/services/assessment.service'


@Controller('assessment')
export class AssessmentController {
    constructor(
        private readonly assessmentService: AssessmentService
    ) { }

    @Get(':tenantId')
    getAssessment(
        @Param('tenantId') tenantId: string
    ): AssessedActivityDto[] {
        return this.assessmentService.getAssessment(tenantId);
    }

    @Patch(':tenantId')
    updateAssessment(
        @Param('tenantId') tenantId: string,
        @Body() body: PatchAssessmentDto
    ): boolean {
        return false;
        //return this.assessmentService.updateAssessment(tenantId, body.patchedActivities);
    }
}