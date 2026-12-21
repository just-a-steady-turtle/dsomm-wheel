import { Injectable } from "@angular/core"
import { HttpClient } from "@angular/common/http"
import { Observable } from "rxjs"

import type { AssessedActivityDto } from "@dsomm/shared"

@Injectable({
    providedIn: "root"
})
export class AssessmentApiService {
    constructor(
        private readonly httpClient: HttpClient
    ) { }

    public getAssessment(tenantUid: string): Observable<AssessedActivityDto[]> {
        return this.httpClient.get<AssessedActivityDto[]>(
            `/api/assessment/${encodeURIComponent(tenantUid)}`
        )
    }
}