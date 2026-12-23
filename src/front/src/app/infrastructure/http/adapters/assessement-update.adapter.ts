import { PatchAssessmentDto } from "@dsomm/shared";
import { AssessementUpdate } from "../../../application/models/assessement-update";

/**
 * Adapter for an assessment update.
 */
export class AssessementUpdateAdapter {
    /**
     * 
     * @param assessementUpdate The assessment update front model object to convert.
     * @returns The PatchAssessmentDto 
     */
    public static toDto(assessementUpdate: AssessementUpdate): PatchAssessmentDto {
        return new PatchAssessmentDto(
            assessementUpdate.uid,
            assessementUpdate.status,
            assessementUpdate.criticality
        )
    }
}