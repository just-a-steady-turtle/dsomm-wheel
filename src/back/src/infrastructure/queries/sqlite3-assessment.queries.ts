import type Database from "better-sqlite3";

import { UUID } from "crypto";
import { AssessedActivityQuery } from "../../application/ports/assessment.queries";
import { AssessedActivityReadModel } from "../../application/readmodels/assessed-activity.readmodel";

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
                    aa.status as status, 
                    aa.criticality as criticality,
                    a.level as level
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