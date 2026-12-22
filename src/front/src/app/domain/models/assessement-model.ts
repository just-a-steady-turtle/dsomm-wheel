import { AssessedActivity } from "./assessed-activity.model";
import { Category } from "./category.model";

export class AssessementModel {
  private readonly activities: AssessedActivity[];

  constructor(activities: AssessedActivity[]) {
    this.activities = activities;
  }
  /*
  public getCategories(): Category[]{
    return this.activities.
  }

  public getLevels(): number[] {

  }
  */
  public getActivities(): AssessedActivity[] {
    return this.activities;
  }  
}