import { Component, input, signal, WritableSignal, inject  } from '@angular/core';
import { ActivityWheel } from '../activity-wheel/activity-wheel';
import { ActivityDetail } from '../activity-detail/activity-detail';
import { WheelSegmentSelection } from '../models/wheel-segment-selection';
import { WheelCategory } from '../models/wheel-segment';
import { AssessedActivity } from '../../../domain/models/assessed-activity.model';
import { AssessmentApiService } from '../../../infrastructure/http/assessment-api.service';
import { Observable } from 'rxjs';
import { AssessementModel } from '../../../domain/models/assessement-model';

@Component({
  imports: [ActivityWheel, ActivityDetail],
  selector: 'app-assessment-container',
  styleUrl: './assessment-container.css',
  templateUrl: './assessment-container.html',
})
export class AssessmentContainer {
  tenantId = input<string>("94839371-f311-42f7-82b1-75c1e1998f6c");

  private readonly assessementApiService = inject(AssessmentApiService);

  private selectedActivities: AssessedActivity[];
  private assessementModel: AssessementModel;

  /**
   * Callback provided to select a segment.
   * @param selectedSegment 
   */
  private selectSegment(selectedSegment: WheelSegmentSelection): void {
      this.selectedActivities = this.filterActivitiesBySegmentSelection(selectedSegment);
  }

  /**
   * @param segment Filters the list of activities based on the give WheelSegmentSelection.
   * @returns The filtered AsssessedActivity list.
   */
  filterActivitiesBySegmentSelection(segment: WheelSegmentSelection): AssessedActivity[] {
      return this.assessementModel.getActivities().filter(
          activity => 
              activity.category_id === segment.categoryId &&
              activity.level === segment.level
      )
  }
}
