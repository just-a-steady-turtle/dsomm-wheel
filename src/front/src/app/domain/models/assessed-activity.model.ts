/**
 * Model for an Assessed Activity.
 */
export class AssessedActivity {
    public readonly uid: string;

    public readonly dimension: string;

    public readonly dimension_id: number;

    public readonly category: string;

    public readonly category_id: number;

    public readonly name: string;
    
    public readonly status: number;

    public readonly criticality: number;

    public readonly level: number;

    constructor(uid: string, 
                dimension: string,
                dimension_id: number,
                category: string,
                category_id: number,
                name: string,
                status: number, 
                criticality: number, 
                level: number) {
        this.uid = uid;
        this.dimension = dimension;
        this.dimension_id = dimension_id;
        this.category = category;
        this.category_id = category_id;
        this.name = name;
        this.status = status;
        this.criticality = criticality;
        this.level = level;
    }
}