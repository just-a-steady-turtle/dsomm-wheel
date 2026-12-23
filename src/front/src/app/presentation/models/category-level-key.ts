import { Category } from "../../domain/models/category.model";

/**
 * Simple key for a category level.
 */
export class CategoryLevelKey {
    public readonly category: Category;
    public readonly level: number;

    constructor(category: Category, level: number) {
        this.category = category;

        if(level < 0 || level > 5) {
            throw Error("Level cannot be inferior to 0 or superior to 5");
        }
        this.level = level;
    }

    public toKey(): string {
        return `${this.category.categoryId}:${this.level}`;
    }
}