import { Category } from "../../../domain/models/category.model";

export interface WheelLabel {
    readonly id: string;
    readonly text: string;
    readonly path: string;
}

export interface WheelSegment {
    category_tuple: Category;
    level: number;
    color: string;
    path: string;
    labels?: WheelLabel[]
}