import { Component, computed, Input, input, InputSignal, Signal } from '@angular/core';
import { ActivityCard } from '../activity-card/activity-card';
import { CategoryAggregate } from '../../../domain/models/category-aggregate.model';
import { AssessementModel } from '../../../domain/models/assessement-model';

@Component({
  imports: [ActivityCard],
  selector: 'app-activity-detail',
  styleUrl: './activity-detail.css',
  templateUrl: './activity-detail.html',
})
export class ActivityDetail {
  assessmentModel: InputSignal<AssessementModel | null> = input.required<AssessementModel | null>();
}