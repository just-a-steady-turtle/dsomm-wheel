import { AssessedActivity } from "./assessed-activity.model";
import { CategoryAggregate } from "./category-aggregate.model";
import { Category } from "./category.model";
import { uniq, uniqBy } from 'lodash-es';

/**
 * Front model an assessment.
 */
export class AssessementModel {
  /**
   * The activities as a composition.
   */
  private readonly categoryAggregates: Map<number, CategoryAggregate>;

  public readonly levels: number[];

  public readonly categories: Category[];

  /**
  * Constructs this object from activities.
  * @param activities Activities to construct the model from.
  */
  constructor(activities: AssessedActivity[]) {
      this.categories = uniqBy(activities, activity => activity.category.categoryId)
                          .map(activity => (activity.category));

      this.levels = uniq(activities.map(activity => activity.level))
                .sort((a, b) => a - b);
                
      this.categoryAggregates = new Map<number, CategoryAggregate>();

      for(const category of this.categories) {
        const categoryAggregate = new CategoryAggregate(category, this.levels, activities);
        this.categoryAggregates.set(category.categoryId, categoryAggregate);
      }
  }
}