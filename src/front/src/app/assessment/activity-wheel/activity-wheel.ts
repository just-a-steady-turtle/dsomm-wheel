import { Component, inject } from '@angular/core';
import { AsyncPipe, JsonPipe } from '@angular/common';
import { map } from 'rxjs';
import { AssessmentApiService } from '../../services/assessment-api.service';
import { createWheelSegments } from './wheel-layout';
import * as d3 from 'd3';

@Component({
  imports: [AsyncPipe, JsonPipe],
  selector: 'app-activity-wheel',
  styleUrl: './activity-wheel.css',
  templateUrl: './activity-wheel.html',
})
export class ActivityWheel {
  private readonly assessmentService = inject(AssessmentApiService);

  public readonly activities$ = this.assessmentService
    .getAssessment("94839371-f311-42f7-82b1-75c1e1998f6c");

  public readonly segments$ = this.activities$.pipe(
      map(activities => createWheelSegments(activities))
  );

  public readonly testPath = d3.arc()({
    innerRadius: 50,
    outerRadius: 90,
    startAngle: 0,
    endAngle: Math.PI / 2
});
}