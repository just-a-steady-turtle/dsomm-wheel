import { Category } from "../../../../domain/models/category.model";
import { CategoryLevelKey } from "../../../models/category-level-key";

export interface WheelLabel {
    readonly id: string;
    readonly text: string;
    readonly path: string;
}

export interface WheelSegment {
    category: CategoryLevelKey;
    path: string;
    labels?: WheelLabel[]
}