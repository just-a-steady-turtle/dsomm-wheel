import {
    Controller,
    Get,
    Patch,
    Param,
    Body
} from '@nestjs/common';

import { AssessmentService } from '../appservices/assessment.service'
import { AssessmentDto, PatchAssessmentDto } from '@dsomm/shared'


@Controller('assessment')
export class AssessmentController {
    constructor(
        private readonly assessmentService: AssessmentService
    ) { }

    @Get(':tenantId')
    getAssessment(
        @Param('tenantId') tenantId: string
    ): AssessmentDto {
        return this.assessmentService.getAssessment(tenantId);
    }

    @Patch(':tenantId')
    updateAssessment(
        @Param('tenantId') tenantId: string,
        @Body() body: PatchAssessmentDto
    ) {
        return this.assessmentService.updateAssessment(tenantId, body.patchedActivities);
    }
}