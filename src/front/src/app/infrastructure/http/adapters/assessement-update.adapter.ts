import { PatchAssessmentDto } from "@dsomm/shared";
import { AssessementUpdate } from "../../../application/models/assessement-update";

export class AssessementUpdateAdapter {
    public static toDto(assessementUpdate: AssessementUpdate): PatchAssessmentDto {
        return new PatchAssessmentDto(
            assessementUpdate.uid,
            assessementUpdate.status,
            assessementUpdate.criticality
        )
    }
}