import type Database from "better-sqlite3";

import { AssessedActivityQuery } from "@dsomm/application"
import { AssessedActivityReadModel } from "@dsomm/application/dist/readmodels/assessed-activity.readmodel";

import { UUID } from "crypto";

/**
 * SQLITE3 implementation of the Assessment Queries
 */
export class Sqlite3AssessmentQueries implements AssessedActivityQuery {
    constructor(
        private readonly database: Database.Database
    ) { }

    getWheelData(tenantId: UUID): AssessedActivityReadModel[] {
        const statement = this.database.prepare<[string], AssessedActivityReadModel>(
            `
                SELECT 
                    aa.activity_uid as uid,
                    d.name as dimension,
                    d.id as dimension_id,
                    c.name as category,
                    c.id as category_id,
                    a.name as name,
                    a.level as level,
                    aa.status as status, 
                    aa.criticality as criticality
                FROM activity_assessment as aa
                INNER JOIN activity as a
                    ON aa.activity_uid = a.uid
                INNER JOIN category as c
                    ON a.category_id = c.id
                INNER JOIN dimension as d
                    ON c.dimension_id = d.id
                WHERE tenant_uid = ?;
            `
        );

        return statement.all(tenantId);
    }
}