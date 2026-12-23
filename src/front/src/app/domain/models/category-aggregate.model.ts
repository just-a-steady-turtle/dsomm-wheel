import { CategoryLevelKey } from "../../presentation/models/category-level-key";
import { AssessedActivity } from "./assessed-activity.model";
import { Category } from "./category.model";

/**
 * An aggregated representation of a category.
 */
export class CategoryAggregate {
    /**
     * The current selected key.
     */
    private currentKey: CategoryLevelKey | null;

    /**
     * Map of the aggregates.
     */
    private readonly aggregates: Map<string, AssessedActivity[]>;

    /**
     * Available levels;
     */
    public readonly levels: number[];

    /**
     * Creates a conform CategoryAggregat.
     * @param currentKey The current key.
     * @param activities All the available AssessedActivities.
     * @param levels Available levels.
     */
    constructor(category: Category, levels: number[], activities: AssessedActivity[], ) {
        if(activities.length === 0 || levels.length === 0) {
            throw Error("Cannot have empty initializers for CateoryAggregate");
        }
        this.levels = levels;
        
        const categorizedActivities = activities.filter((activity) => category.categoryId === activity.category.categoryId);

        this.aggregates = new Map<string, AssessedActivity[]>()
        levels.forEach((value) => {
            const leveledActivities: AssessedActivity[] = categorizedActivities.filter((activity) => value === activity.level);

            this.aggregates.set(new CategoryLevelKey(category, value).toKey(), leveledActivities);
        });

        this.currentKey = null;
    }

    /**
     * Gets the current aggregate.
     * @returns The current aggregate.
     */
    public getCurrentKey(): CategoryLevelKey | null{
        return this.currentKey;
    }

    /**
     * Gets the current aggregate.
     * @returns The current aggregate if it exists or an empty array.
     */
    public getCurrentAggregate(): AssessedActivity[] {
        if(this.currentKey !== null) {
            return this.aggregates.get(this.currentKey.toKey())!;
        }

        return [];
    }

    /**
     * Switches aggregates.
     * @param categoryLevelKey The aggregate to switch to. 
     */
    public switchAggregate(categoryLevelKey: CategoryLevelKey) {
        this.currentKey = categoryLevelKey;
    }
}