import { Component, output, OutputEmitterRef, input, InputSignal, computed, inject } from '@angular/core';
import { createWheelSegments } from './wheel-layout';
import { WheelSegment } from './models/wheel-segment';
import * as d3 from 'd3';
import { AssessementModel } from '../../../domain/models/assessement-model';
import { AssessementSelectionState } from '../state/assessment-selection.state';

@Component({
  imports: [],
  selector: 'app-activity-wheel',
  styleUrl: './activity-wheel.css',
  templateUrl: './activity-wheel.html',
})
export class ActivityWheel {
  /**
   * Unique levels used to generate the wheel.
   */
  assessmentModel: InputSignal<AssessementModel> = input.required<AssessementModel>();

  protected readonly selectionState = inject(AssessementSelectionState);
  /**
   * Computed wheel segments for the given wheel.
   */
  public readonly segments = computed(() => {
    return createWheelSegments(this.assessmentModel().categories, this.assessmentModel().levels)
  });

  
  public selectedKey = computed(() => {
    const selection = this.selectionState.current();

    if(selection == null) {
      return "";
    }

    return this.selectionState.current()?.toKey()
  });
  
  /**
   * Raises a segment to the foreground.
   * Acts in accord wiht HOVER to make selected element appear in the foreground.
   * @param event The event containing the path.
   */
  public raiseSegment(event: MouseEvent) {
    d3.select(event.currentTarget as SVGPathElement).raise();
  }

  /**
   * Selects a segment to be displayed.
   * @param segment The segment to be displayed.
   */
  public selectSegment(segment: WheelSegment) {
    this.selectionState.select(segment.category);
  }
}