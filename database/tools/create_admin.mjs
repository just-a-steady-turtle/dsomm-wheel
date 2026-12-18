import { input, password } from '@inquirer/prompts';
import { DatabaseSync } from 'node:sqlite';
import { hashPassword } from './password-hasher.mjs';

const organizationName = process.argv[2];

const username = await input({
    message: 'Administrator account :',
    validate: value => 
        value.trim().length > 0 || 'Username is required'
});

const plainPassword = await password({
    message: 'Administrator password  :',
    mask: '*',
    validate: value => 
        value.trim().length > 14 || 'Plain password too weak'
});

const confirmation = await password({
    message: 'Confirm password  :',
    mask: '*'
});

if(plainPassword !== confirmation) {
    throw new Error("Passwords do not match");
}

const passwordHash = await hashPassword(plainPassword);

const db = new DatabaseSync(
    'database/data/dsomm.db'
);

try {
    const result = db.prepare(`
        SELECT uid
        FROM tenant
        WHERE name = ?
    `).get(organizationName);

    const statement = db.prepare(
        `INSERT INTO admin (username, tenant_uid, password_hash)
        VALUES (?, ?, ?)`
    );

    statement.run(username.trim(), result.uid, passwordHash);

    console.log('Administrator created successfully');
}
finally {
    db.close();
}