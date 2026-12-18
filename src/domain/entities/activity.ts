import type { UUID } from "node:crypto";

/**
 * Domain class for an activity.
 */
export class Activity {
    constructor(
        public readonly uid: UUID,
        public readonly name: string,
        public readonly domain: string,
        public readonly category: string,
        public readonly level: number
    ) {
        if(level < 0 || level > 5) {
            throw new Error("Level superior to 5");
        }
        
        if(name.trim().length == 0) {
            throw new Error("Name value cannot be blank");
        }

        if(domain.trim().length == 0) {
            throw new Error("Domain value cannot be blank");
        }

        if(category.trim().length == 0) {
            throw new Error("Category value cannot be blank");
        }
    }
}