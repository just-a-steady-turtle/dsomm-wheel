import { Component, signal } from '@angular/core';
import { RouterOutlet } from '@angular/router';
import { AssessmentContainer } from './assessment/assessment-container/assessment-container';
import { TopMenu } from './presentation/top-menu/top-menu';

@Component({
  imports: [RouterOutlet, AssessmentContainer, TopMenu],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  protected readonly title = signal('dsomm-front');
}
