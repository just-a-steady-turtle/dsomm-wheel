import { Component, input, InputSignal } from '@angular/core';
import { AssessedActivity as AssessedActivity } from '../../../domain/models/assessed-activity.model';

@Component({
  imports: [],
  selector: 'app-activity-detail',
  styleUrl: './activity-detail.css',
  templateUrl: './activity-detail.html',
})
export class ActivityDetail {
  selectedSegment: InputSignal<AssessedActivity[]> = input.required<AssessedActivity[]>();
}
