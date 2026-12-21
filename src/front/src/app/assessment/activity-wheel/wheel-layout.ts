import * as d3 from 'd3';
import { AssessedActivityDto } from '@dsomm/shared';

export interface WheelSegment {
    name: string;
    level: number;
    color: string;
    path: string;
    labels?: WheelLabel[]
}

export interface WheelLabel {
    readonly id: string;
    readonly text: string;
    readonly path: string;
}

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


function generatePaths(sectors: d3.PieArcDatum<string>[], scaleBands :d3.ScaleBand<number>, levels: number[]) : WheelSegment[]{
    const arc = d3.arc();
    const result: WheelSegment[] = [];
   

    for(const category of sectors) {
        const lines = wrapLabel(category.data, 20);
        console.log(lines);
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
                id: `label-${category.index}-${index}`,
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
                    name: category.data,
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
    console.log(activities[0]);
    const categories = new Set(activities.map(activity => activity.dimension));
    const levels = [1, 2, 3, 4, 5];
    
    const categorySectors = d3.pie<string>()
        .value(() => 1)
        .sort(null)(Array.from(categories));

    const levelRadialScale = d3.scaleBand<number>()
        .domain(levels)
        .range([20, 250]);

    const paths = generatePaths(categorySectors, levelRadialScale, levels);

    return paths;
}