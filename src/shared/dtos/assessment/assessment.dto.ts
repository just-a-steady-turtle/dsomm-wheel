import { IsUUID, IsInt, Min, Max } from 'class-validator';
import { UUID } from 'crypto';

export class  AssessedActivityDto {
    @IsUUID()
    public readonly uid: string;

    public readonly name: string;

    public readonly dimension: string;

    public readonly category: string;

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

    constructor(uid: UUID, name: string, dimension: string, category: string, status: number, criticality: number, level: number) {
        this.uid = uid;
        this.name = name;
        this.dimension = dimension;
        this.category = category;
        this.status = status;
        this.criticality = criticality;
        this.level = level;
    }
}

export class AssessmentDto {
    tenantUid!: string;
    activities!: AssessedActivityDto[];
}