import { Component, signal } from '@angular/core';
import { RouterOutlet } from '@angular/router';
import { TopMenu } from './presentation/top-menu/top-menu';
import { AssessmentContainer } from './presentation/assessment/assessment-container/assessment-container';

@Component({
  imports: [RouterOutlet, AssessmentContainer, TopMenu],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  protected readonly title = signal('dsomm-front');
}
