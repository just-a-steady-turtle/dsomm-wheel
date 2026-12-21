import { readFileSync } from 'node:fs';
import { parseAllDocuments } from 'yaml';

import { randomUUID } from 'crypto';

const tenantUid = randomUUID();

const statements = [
    'PRAGMA foreign_keys = ON;',
    'BEGIN TRANSACTION;',
    `INSERT INTO tenant (uid, name) VALUES (${quote(tenantUid)}, "Accolades");`
];

const content = readFileSync("tools/dsomm-model.yaml", "utf8");
const documents = parseAllDocuments(content);

let dimensionId = 0;
let categoryId = 0;

function quote(value) {
    return "'" + value.replaceAll("'", "''") + "'"
}

for(const document of documents) {
    if(document.errors.length > 0) {
        throw document.errors[0];
    }

    const dimensions = document.toJS();

    for(const [dimension, categories] of Object.entries(dimensions)) {
        if(dimension === 'meta') {
            continue;
        }

        statements.push(
            `INSERT INTO dimension (id, name)
            VALUES (${dimensionId}, ${quote(dimension)});`
        );

        for(const [category, activities] of Object.entries(categories)) {
            statements.push(
                `INSERT INTO category (id, dimension_id, name)
                VALUES (${categoryId}, ${dimensionId}, ${quote(category)});`
            );

            for(const [name, activity] of Object.entries(activities)) {
                statements.push(
                    `INSERT INTO activity (uid, category_id, name, level)
                    VALUES (${quote(activity.uuid)}, ${categoryId}, ${quote(name)}, ${activity.level});`
                );

                statements.push(
                    `INSERT INTO activity_assessment (tenant_uid, activity_uid, status, criticality)
                    VALUES (${quote(tenantUid)}, ${quote(activity.uuid)}, ${0}, ${1});`
                );
            }

            categoryId++;
        }

        dimensionId++;
    }
}

statements.push("COMMIT;");

console.log(statements.join("\n"));