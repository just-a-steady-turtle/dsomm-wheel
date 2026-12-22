import { IsUUID, IsInt, Min, Max } from 'class-validator';
import { UUID } from 'crypto';

export class  AssessedActivityDto {
    @IsUUID()
    public readonly uid: string;

    public readonly dimension: string;

    public readonly dimension_id: number;

    public readonly category: string;

    public readonly category_id: number;

    public readonly name: string;
    
    @IsInt()
    @Min(0)
    @Max(6)
    public readonly status: number;

    @IsInt()
    @Min(1)
    @Max(10)
    public readonly criticality: number;

    @IsInt()
    @Min(1)
    @Max(5)
    public readonly level: number;

    constructor(uid: UUID, 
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

export class AssessmentDto {
    tenantUid!: string;
    activities!: AssessedActivityDto[];
}