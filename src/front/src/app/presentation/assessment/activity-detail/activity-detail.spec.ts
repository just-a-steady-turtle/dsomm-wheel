import { ComponentFixture, TestBed } from '@angular/core/testing';
import { AssessmentDetail } from './activity-detail';

describe('AssessmentDetail', () => {
  let component: AssessmentDetail;
  let fixture: ComponentFixture<AssessmentDetail>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [AssessmentDetail],
    }).compileComponents();

    fixture = TestBed.createComponent(AssessmentDetail);
    component = fixture.componentInstance;
    await fixture.whenStable();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
