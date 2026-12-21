import { UUID } from "crypto";
import { AssessedActivityReadModel } from "../readmodels/assessed-activity.readmodel";


/**
 * Query returning the wheel data.
 */
export interface AssessedActivityQuery {
    /**
     * Return structured data to display.
     * @param tenantId Specifies which tenant's wheel to retrieve.
     */
    getWheelData(tenantId: UUID): AssessedActivityReadModel[];
}