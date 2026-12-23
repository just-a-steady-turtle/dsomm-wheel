import { AssessedActivityDto } from "@dsomm/shared";
import { AssessementModel } from "../../../domain/models/assessement-model";
import { AssessedActivity } from "../../../domain/models/assessed-activity.model";
import { Dimension } from "../../../domain/models/dimension.model";
import { Category } from "../../../domain/models/category.model";

export class AssessedActivityAdapter {

    /**
     * Adapts a list of asssed activity dtos to an assessement model.
     * @param assessedActivityDtos Assessed activity DTOs.
     * @returns The converted assessement model.
     */
    public static toModels(assessedActivityDtos: AssessedActivityDto[]): AssessementModel {
        const activities: AssessedActivity[] = [];

        assessedActivityDtos.forEach(activity => (
            activities.push(this.toModel(activity))
        ));

        return new AssessementModel(activities);
    }

    /**
     * Converts an activity into a model.
     * @param assessedActivityDto The AssessedACtivityDto to convert from.
     * @returns The converted AssessedActivity.
     */
    public static toModel(assessedActivityDto: AssessedActivityDto): AssessedActivity {
        return new AssessedActivity(
            assessedActivityDto.uid,
            new Dimension(assessedActivityDto.dimension, assessedActivityDto.dimension_id),
            new Category(assessedActivityDto.category, assessedActivityDto.category_id),
            assessedActivityDto.name,
            assessedActivityDto.level,
            assessedActivityDto.status,
            assessedActivityDto.criticality
        );
    }
}