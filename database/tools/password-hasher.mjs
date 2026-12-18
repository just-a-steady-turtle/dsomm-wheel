import * as argon2 from 'argon2';

export async function hashPassword(password) {
    return argon2.hash(
        password, {
            type: argon2.argon2id,
            memoryCost: 64 * 1024, // Maybe to see if this is memory intensive for now.
            timeCost: 3,
            parallelism: 1
        }
    );
}

export async function verifyPassword(password, passwordHash) {
    return argon2.verify(passwordHash, password);
}