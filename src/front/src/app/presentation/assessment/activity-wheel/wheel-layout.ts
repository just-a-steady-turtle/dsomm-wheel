import * as d3 from 'd3';
import { Category } from '../../../domain/models/category.model';
import { WheelSegment } from './models/wheel-segment';
import { CategoryLevelKey } from '../../models/category-level-key';

/**
 * Converts a a line into several if it passes a g iven number.
 * @param text The text to wrap.
 * @param maxLength The text's max length.
 * @returns The array of generated lines. 
 */
function wrapLabel(text: string, maxLength: number): string[] {
    const words = text.trim().split(/\s+/);
    const lines: string[] = [];
    let currentLine = '';

    for(const word of words) {
        const candidate = currentLine ?
            `${currentLine} ${word}`
            : word;

        if(currentLine && candidate.length > maxLength) {
            lines.push(currentLine);
            currentLine = word;
        } else {
            currentLine = candidate;
        }
    }

    if(currentLine) {
        lines.push(currentLine);
    }

    return lines;
}
/**
 * Generate the labels for the wheel.
 * @param sector Given sector the generate the labels from.
 * @returns The generated lables.
 */
function generateLabels(sector: d3.PieArcDatum<Category>) {
    const lines = wrapLabel(sector.data.category, 20);
    const labels = lines.map((text, index) => {
        const path = d3.path();

        path.arc(
            0,
            0,
            260 + 10 * index,
            sector.startAngle,
            sector.endAngle
        );

        return {
            id: `label-${sector.data.category}-${sector.data.categoryId}-${index}`,
            text,
            path: path.toString()
        };
    });
    return labels;
}

/**
 * Use D3 pie and Scaledband to combine angular and radial properties to create a heatmap.
 * @param sectors Angular sectors.
 * @param scaleBands Radial sectors.
 * @param levels Levels.
 * @returns A list of generetaed wheel segments.
 */
function generatePaths(sectors: d3.PieArcDatum<Category>[], scaleBands :d3.ScaleBand<number>, levels: number[]) : WheelSegment[]{
    const arc = d3.arc();
    const result: WheelSegment[] = [];
   
    for(const sector of sectors) {
        const labels = generateLabels(sector);

        for(const level of levels) {

            const path = arc({
                startAngle: sector.startAngle,
                endAngle: sector.endAngle,
                innerRadius: scaleBands(level)!,
                outerRadius: scaleBands(level)! + scaleBands.bandwidth()
            });

            if(path != null) {
                const categoryLevelKey = new CategoryLevelKey(
                    sector.data,
                    level
                );

                result.push({
                    category: categoryLevelKey,
                    path: path,
                    labels: level === 5 ? labels : undefined
                });
            }
        }
    }

    return result;
}


/**
 * Transforms the categories and levels into a collection of WheelSegments ready to be drawn.
 * @param categories Categories to transforms.
 * @param levels Levels to transforms.
 * @returns An array of wheel segments ready to be drawn.
 */
export function createWheelSegments(
    categories: Category[],
    levels: number[]
): WheelSegment[] {

    const categorySectors = d3.pie<Category>()
        .value(() => 1)
        .sort(null)(categories);

    const levelRadialScale = d3.scaleBand<number>()
        .domain(levels)
        .range([20, 250]);

    return generatePaths(categorySectors, levelRadialScale, levels);
}