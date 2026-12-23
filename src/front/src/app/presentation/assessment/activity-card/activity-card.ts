import { Component, input, InputSignal } from '@angular/core';
import { AssessedActivity } from '../../../domain/models/assessed-activity.model';

@Component({
  imports: [],
  selector: 'app-activity-card',
  styleUrl: './activity-card.css',
  templateUrl: './activity-card.html',
})
export class ActivityCard {
  activity: InputSignal<AssessedActivity> = input.required<AssessedActivity>();
}
