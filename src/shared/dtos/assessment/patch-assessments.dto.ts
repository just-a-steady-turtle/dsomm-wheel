export class PatchAssessedActivityDto {
    uid!: string;
    status?: number;
    criticality?:number;
}

export class PatchAssessmentDto {
    patchedActivities!: PatchAssessedActivityDto[];
}