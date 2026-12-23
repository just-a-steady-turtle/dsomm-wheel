/**
 * Class defining what's the criticality.
 */
export class Criticality {

    /**
     * Simple constructor.
     * @param criticality The criticalioty as a number.
     */
    constructor(
        public readonly criticality: number
    ) {
        if(criticality > 10 || criticality < 0) {
            throw new Error("Bad criticality.");
        }
    }
}