import { computed, Injectable, signal } from "@angular/core";
import { CategoryLevelKey } from "../../models/category-level-key";

@Injectable()
export class AssessementSelectionState {
    private readonly selection = signal<CategoryLevelKey | null>(null);

    public readonly current = this.selection.asReadonly();

    public readonly category = computed(() => {
        this.selection()?.category ?? null;
    })

    public readonly level = computed(() => {
        this.selection()?.level ?? null;
    })

    public select(value: CategoryLevelKey): void {
        this.selection.set(value);
    }
}