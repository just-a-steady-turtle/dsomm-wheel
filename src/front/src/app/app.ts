import { Component, signal } from '@angular/core';
import { RouterOutlet } from '@angular/router';
import { ActivityWheel } from './assessment/activity-wheel/activity-wheel';

@Component({
  imports: [RouterOutlet, ActivityWheel],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  protected readonly title = signal('dsomm-front');
}
