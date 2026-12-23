import { Component, input, inject, signal, WritableSignal  } from '@angular/core';

import { ActivityWheel } from '../activity-wheel/activity-wheel';
import { ActivityDetail } from '../activity-detail/activity-detail';
import { AssessmentApiService } from '../../../infrastructure/http/assessment-api.service';
import { AssessementModel } from '../../../domain/models/assessement-model';
import { AssessementSelectionState } from '../state/assessment-selection.state';

@Component({
  providers: [AssessementSelectionState],
  imports: [ActivityWheel, ActivityDetail],
  selector: 'app-assessment-container',
  styleUrl: './assessment-container.css',
  templateUrl: './assessment-container.html',
})
export class AssessmentContainer {
  /**
   * Provided tenant ID for the assessment container.
   */
  tenantId = input<string>("94839371-f311-42f7-82b1-75c1e1998f6c");

  /**
   * Injected API service to retrieve the different elements.
   */
  private readonly assessementApiService = inject(AssessmentApiService);

  /**
   * Current assessment models.
   */
  private assessementModel: WritableSignal<AssessementModel | null> = signal<AssessementModel | null>(null);

  /**
   * Initializes this component.
   */
  ngOnInit() {
    this.assessementApiService.get(this.tenantId())
      .subscribe({
        next: (assessementModel) => {
          this.assessementModel.set(assessementModel);
        },
        error: error => {
          console.error(error);
        }
      });
  }
}