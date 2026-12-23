export class AssessementUpdate {
    public readonly uid: string;
    public readonly status: number | null;
    public readonly criticality: number | null;

    constructor(uid: string, status: number | null, criticality: number | null) {
        if(status === null && criticality === null) {
            throw Error("If both status and criticality are not mutating, update to assessement is redundant.");
        }
        this.uid = uid;
        this.status = status;
        this.criticality = criticality;
    }
}