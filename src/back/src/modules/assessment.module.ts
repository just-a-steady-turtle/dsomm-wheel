import { Module } from "@nestjs/common";
import { DatabaseModule, SQLITE_DATABASE } from "./database.module";
import { AssessmentController } from "../controllers/assessment.controller";

import type Database from "better-sqlite3";
import { AssessmentService } from '../application/services/assessment.service'
import { Sqlite3AssessmentQueries } from "../infrastructure/queries/sqlite3-assessment.queries";

export const ASSESSMENT_QUERIES = Symbol("ASSESSMENT_QUERIES");

@Module({
    imports: [DatabaseModule],

    controllers: [AssessmentController],

    providers: [
        {
            provide: ASSESSMENT_QUERIES,
            useFactory: (db: Database.Database) => {
                return new Sqlite3AssessmentQueries(db);
            },

            inject: [SQLITE_DATABASE]
        },
        {
            provide: AssessmentService,
            useFactory: (assessmentQueries: Sqlite3AssessmentQueries) => {
                return new AssessmentService(assessmentQueries);
            },

            inject: [ASSESSMENT_QUERIES]
        }
    ],

    exports: [AssessmentService]

})
export class AssessmentModule {}