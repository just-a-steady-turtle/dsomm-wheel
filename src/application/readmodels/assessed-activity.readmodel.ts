import { UUID } from "crypto";

/**
 * Projection of an activity assessment.
 */
export interface AssessedActivityReadModel {
    uid: UUID;
    dimension: string;
    category: string;
    name: string;
    level: number;
    status: number;
    criticality: number;
}