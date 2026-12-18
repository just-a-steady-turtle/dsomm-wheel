import { Criticality } from "../valueobjects/criticality";
import { ActivityStatus } from "../valueobjects/status";
import { Activity } from "./activity";

/**
 * Domain object for the Activity Assessment.
 */
export class ActivityAssessment {
    constructor(
        public readonly activity: Activity,
        public readonly criticality: Criticality,
        public readonly status: ActivityStatus
    ) {}
}