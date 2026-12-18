import { UUID } from "crypto";
import { ActivityAssessment } from "../entities/activity-assessment";

/**
 * Domain contract for what the AssessmentRepository should implement.
 */
export interface AssessmentRepository {
    /**
     * Returns the assessment ID for the given tenantId.
     * Null if it doesn't exist.
     * @param tenantId The tenant ID of the activity assessment.
     */
    getAssessments(tenantId: UUID): ActivityAssessment | null;

    /**
     * Saves an assessment for a given tenantId.
     * @param tenantId The tenant ID to save the assessment to.
     * @param assessment Assessment to persist.
     * @returns true if the operation succeeded, false otherwise.
     */
    save(tenantId: UUID, assessment: ActivityAssessment): boolean;

    /**
     * Tries to save all the given activity assessments.
     * @param tenantId The tenant ID in which to save the assessments.
     * @param assessments Assessments to save.
     * @returns List of failed registrations.
     */
    saveAll(tenantId: UUID, assessments: ActivityAssessment[]): [[UUID, boolean]];
}