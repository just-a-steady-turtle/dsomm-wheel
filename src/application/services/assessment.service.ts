import { AssessedActivityDto, PatchAssessedActivityDto } from '@dsomm/shared';
import { AssessedActivityQuery } from "../ports/assessment.queries";
import { AssessmentMapper } from "../adapters/assessment-readmodel.adapter";

import { validate } from "uuid";

import type { UUID } from "crypto";

export class AssessmentService {
    constructor(
        private readonly assessedActivityQuery: AssessedActivityQuery
    ) { }

    public getAssessment(tenantId: string): AssessedActivityDto[] {
        if(!validate(tenantId)) {
            throw new Error("Invalid UUID");
        }

        const tenantIdAsUUID = tenantId as UUID;

        const assessedActivities = this.assessedActivityQuery.getWheelData(tenantIdAsUUID);

        return AssessmentMapper.toDTO(assessedActivities);
    }

    public updateAssessment(tenantId: string, patchedActivities: PatchAssessedActivityDto[]) {
        // Validate STRING into UUID
        // Call database to retrieve objects
        // Return ?
    }
}