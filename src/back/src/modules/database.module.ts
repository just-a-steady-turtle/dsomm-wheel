import { Module } from "@nestjs/common";
import Database from "better-sqlite3";

export const SQLITE_DATABASE = Symbol("SQLITE_DATABASE");

@Module({
    providers: [
        {
            provide: SQLITE_DATABASE,
            useFactory: () => {
                const db = new Database(
                    process.env.DSOMM_DB_PATH ?? "/workspace/database/data/dsomm.db",
                    { fileMustExist: true }
                );

                db.pragma("foreign_keys = ON");

                return db;
            }
        }
    ],
    exports: [SQLITE_DATABASE]
})
export class DatabaseModule { }