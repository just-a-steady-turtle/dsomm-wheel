import { AssessedActivityDto } from "@dsomm/shared";
import { AssessedActivityReadModel } from "../readmodels/assessed-activity.readmodel";

/**
 * Applicative mapper for the assessments.
 */
export class AssessmentMapper {
    /**
     * Maps a list of assessed activity readmodels to a list of assessed activity dtos.
     * @param assessedActivityReadmodels The readmodels to convert.
     * @returns The converted list of DTOs.
     */
    public static toDTO(assessedActivityReadmodels: AssessedActivityReadModel[]): AssessedActivityDto[] {
        const asssedActivityDtos: AssessedActivityDto[] = [];

        assessedActivityReadmodels.forEach(value => {
            asssedActivityDtos.push(
                new AssessedActivityDto(
                    value.uid,
                    value.dimension,
                    value.dimension_id,
                    value.category,
                    value.category_id,
                    value.name,
                    value.level,
                    value.status,
                    value.criticality
                )
            );
        });

        return asssedActivityDtos;
    }
}