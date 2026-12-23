import { AssessementModel } from "../../domain/models/assessement-model";
import { Observable } from "rxjs";
import { AssessementUpdate } from "../models/assessement-update";

export interface AssessementGateway {
    get(tenantId: string): Observable<AssessementModel>;

    update(tenantId: string, changes: AssessementUpdate): Observable<void>;
}