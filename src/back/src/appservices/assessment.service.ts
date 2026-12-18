import { AssessmentDto, PatchAssessedActivityDto } from '@dsomm/shared';
import type { UUID } from "node:crypto";

export class AssessmentService {
    public getAssessment(tenantId: string): AssessmentDto {
        // Validate STRING into UUID
        // Call database to retrieve objects
        // Return correctly built object
        return new AssessmentDto();
    }

    public updateAssessment(tenantId: string, patchedActivities: PatchAssessedActivityDto[]) {
        // Validate STRING into UUID
        // Call database to retrieve objects
        // Return ?
    }
}