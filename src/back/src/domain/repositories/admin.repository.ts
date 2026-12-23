import { Admin } from "../entities/admin";

/**
 * Domain contract for what the AdminRepository should implement.
 */
export interface AdminRepository {
    /**
     * Gets an admin from the database.
     * @param username Username to search by.
     * @returns The admin object, or null if it didn't succeed.
     */
    getAdmin(username: string): Admin | null;
}