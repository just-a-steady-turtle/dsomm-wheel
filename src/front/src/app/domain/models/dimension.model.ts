/**
 * Defines a simple Dimension.
 */
export class Dimension {
    public readonly dimension: string;
    public readonly dimensionId: number;

    constructor(dimension: string, dimensionId: number) {
        if(dimension.trim().length === 0) {
            throw Error("Category name cannot be empty.")
        }
        this.dimension = dimension;

        if(dimensionId < 0) {
            throw Error("categoryId name cannot be negative.")
        }
        this.dimensionId = dimensionId;
    }
}