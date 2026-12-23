import { Injectable } from "@angular/core"
import { HttpClient } from "@angular/common/http"
import { Observable, map } from "rxjs"

import type { AssessedActivityDto } from "@dsomm/shared"
import { AssessementGateway } from "../../application/ports/assessement.gateway"
import { AssessementUpdate } from "../../application/models/assessement-update"
import { AssessementModel } from "../../domain/models/assessement-model"
import { AssessedActivityAdapter } from "./adapters/assessed-activity.adapter"
import { AssessementUpdateAdapter } from "./adapters/assessement-update.adapter"

@Injectable({
    providedIn: "root"
})
export class AssessmentApiService implements AssessementGateway {
    constructor(
        private readonly httpClient: HttpClient
    ) { }

    get(tenantId: string): Observable<AssessementModel> {
        return this.httpClient.get<AssessedActivityDto[]>(
            `/api/assessment/${encodeURIComponent(tenantId)}`
        ).pipe(
            map(dtos => AssessedActivityAdapter.toModels(dtos))
        )
    }

    update(tenantId: string, changes: AssessementUpdate): Observable<void> {
        return this.httpClient.patch<void>(
            `/api/assessment/${encodeURIComponent(tenantId)}`,
            AssessementUpdateAdapter.toDto(changes)
        );
    }
}