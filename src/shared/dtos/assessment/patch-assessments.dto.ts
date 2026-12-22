export class PatchAssessmentDto {
    public readonly uid: string;
    public readonly status?: number;
    public readonly criticality?: number;

    constructor(uid: string, status?: number, criticality?: number) {
        this.uid = uid;
        this.status = status;
        this.criticality = criticality;
    }
}