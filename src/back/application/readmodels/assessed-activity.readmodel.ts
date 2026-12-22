import { UUID } from "crypto";

/**
 * Projection of an activity assessment.
 */
export interface AssessedActivityReadModel {
    uid: UUID;
    dimension: string;
    dimension_id: number;
    category: string;
    category_id: number;
    name: string;
    level: number;
    status: number;
    criticality: number;
}