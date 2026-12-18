import { UUID } from "crypto";

/**
 * Simple class for tenants;
 */
export class Tenant {
    constructor(
        public readonly id: UUID,
        public readonly name: string,
    ) {}
}