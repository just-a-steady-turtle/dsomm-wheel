import * as d3 from 'd3';
import { AssessedActivityDto } from '@dsomm/shared';
import { uniqBy } from 'lodash-es';

function convertToColor(level: number) {
    switch(level){
        case 1:
            return "#008ca4";
        case 2:
            return "#007398";
        case 3:
            return "#1a5a86";
        case 4:
            return "#28436f";
        case 5:
            return "#292f56";
        default:
            throw new Error("Could not convert number");
    }
}

function wrapLabel(text: string, maxLength: number) {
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


function generatePaths(sectors: d3.PieArcDatum<WheelCategory>[], scaleBands :d3.ScaleBand<number>, levels: number[]) : WheelSegment[]{
    const arc = d3.arc();
    const result: WheelSegment[] = [];
   

    for(const category of sectors) {
        const lines = wrapLabel(category.data.name, 20);
        const labels = lines.map((text, index) => {
            const path = d3.path();

            path.arc(
                0,
                0,
                260 + 10 * index,
                category.startAngle,
                category.endAngle
            )

            return {
                id: `label-${category.data.name}-${category.data.categoryId}-${index}`,
                text,
                path: path.toString()
            };
        });

        for(const level of levels) {

            const path = arc({
                startAngle: category.startAngle,
                endAngle: category.endAngle,
                innerRadius: scaleBands(level)!,
                outerRadius: scaleBands(level)! + scaleBands.bandwidth()
            });

            if(path != null) {
                result.push({
                    category_tuple: category.data,
                    level: level,
                    color: convertToColor(level),
                    path: path,
                    labels: level === 5 ? labels : undefined
                });
            }
        }
    }

    return result;
}

export function createWheelSegments(
    activities: AssessedActivityDto[]
): WheelSegment[] {
    const categories: WheelCategory[] = uniqBy(activities, 'category_id').map(
        activity => ({
            name: activity.category,
            categoryId: activity.category_id
        })
    );

    const levels = [1, 2, 3, 4, 5];

    console.log(levels);

    const categorySectors = d3.pie<WheelCategory>()
        .value(() => 1)
        .sort(null)(categories);

    const levelRadialScale = d3.scaleBand<number>()
        .domain(levels)
        .range([20, 250]);

    const paths = generatePaths(categorySectors, levelRadialScale, levels);

    return paths;
}