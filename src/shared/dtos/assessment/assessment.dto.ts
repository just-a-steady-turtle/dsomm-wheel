import { IsUUID } from 'class-validator';

export class  AssessedActivityDto {
    @IsUUID()
    uid!: string;
    name!: string;
    dimension!: string;
    category!: string;
    status!: number;
    criticality!: number;
    level!: number;
}

export class AssessmentDto {
    tenantUid!: string;
    activities!: AssessedActivityDto[];
}