import { Category } from "./category.model";
import { Dimension } from "./dimension.model";

/**
 * Model for an Assessed Activity.
 */
export class AssessedActivity {
    public readonly uid: string;

    public readonly dimension: Dimension;
    public readonly category: Category;

    public readonly name: string;
    
    public readonly level: number;

    public readonly status: number;

    public readonly criticality: number;

    constructor(uid: string, 
                dimension: Dimension,
                category: Category,
                name: string,
                level: number,
                status: number, 
                criticality: number) {
        this.uid = uid;
        this.dimension = dimension;
        this.category = category;
        this.name = name;
        this.level = level;
        this.status = status;
        this.criticality = criticality;
    }
}