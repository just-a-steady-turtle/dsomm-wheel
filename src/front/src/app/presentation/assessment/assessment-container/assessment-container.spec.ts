import { ComponentFixture, TestBed } from '@angular/core/testing';
import { AssessmentContainer } from './assessment-container';

describe('AssessmentContainer', () => {
  let component: AssessmentContainer;
  let fixture: ComponentFixture<AssessmentContainer>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [AssessmentContainer],
    }).compileComponents();

    fixture = TestBed.createComponent(AssessmentContainer);
    component = fixture.componentInstance;
    await fixture.whenStable();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
