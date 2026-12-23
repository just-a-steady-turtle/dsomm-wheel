export class PatchAssessmentDto {
    public readonly uid: string;
    public readonly status: number | null;
    public readonly criticality: number | null;

    constructor(uid: string, status: number | null, criticality: number | null) {
        this.uid = uid;
        this.status = status;
        this.criticality = criticality;
    }
}