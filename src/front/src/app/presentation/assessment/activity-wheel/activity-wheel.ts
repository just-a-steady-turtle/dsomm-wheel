import { Component, output, OutputEmitterRef } from '@angular/core';
import { AsyncPipe, JsonPipe } from '@angular/common';
import { map } from 'rxjs';
import { createWheelSegments } from './wheel-layout';
import { WheelSegment } from '../models/wheel-segment';
import type { WheelSegmentSelection } from '../models/wheel-segment-selection';
import { Observable } from 'rxjs';


import * as d3 from 'd3';

@Component({
  imports: [AsyncPipe, JsonPipe],
  selector: 'app-activity-wheel',
  styleUrl: './activity-wheel.css',
  templateUrl: './activity-wheel.html',
})
export class ActivityWheel {
  /**
   * Output provided by parent when a segment is clicked.
   */
  selectedSegment: OutputEmitterRef<WheelSegmentSelection> = output<WheelSegmentSelection>();

  public readonly segments$: Observable<WheelSegment[]> = this.activities$.pipe(
      map(activities => createWheelSegments(activities))
  );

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
    const segmentSelection = this.selectedSegment.emit({
      categoryId: segment.category_tuple.categoryId,
      level: segment.level
    });
  }
}