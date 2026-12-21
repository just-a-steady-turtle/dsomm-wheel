import { ComponentFixture, TestBed } from '@angular/core/testing';
import { ActivityWheel } from './activity-wheel';

describe('ActivityWheel', () => {
  let component: ActivityWheel;
  let fixture: ComponentFixture<ActivityWheel>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [ActivityWheel],
    }).compileComponents();

    fixture = TestBed.createComponent(ActivityWheel);
    component = fixture.componentInstance;
    await fixture.whenStable();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
