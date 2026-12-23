/**
 * Defines a simple Category. 
 */
export class Category {
    public readonly category: string;
    public readonly categoryId: number;

    constructor(category: string, categoryId: number) {
        if(category.trim().length === 0) {
            throw Error("Category name cannot be empty.")
        }
        this.category = category;

        if(categoryId < 0) {
            throw Error("categoryId name cannot be negative.")
        }
        this.categoryId = categoryId;
    }
}