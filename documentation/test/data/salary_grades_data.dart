import '../models/salary_grade.dart';

/// Sample salary grades and their numbered steps.
List<SalaryGrade> buildSalaryGrades() => [
      SalaryGrade(
        code: 'G1',
        name: 'Junior Officer',
        steps: const [
          SalaryStep(number: 1, monthlyBasic: 1300),
          SalaryStep(number: 2, monthlyBasic: 1400),
          SalaryStep(number: 3, monthlyBasic: 1500),
        ],
      ),
      SalaryGrade(
        code: 'G2',
        name: 'Officer',
        steps: const [
          SalaryStep(number: 1, monthlyBasic: 1800),
          SalaryStep(number: 2, monthlyBasic: 1950),
          SalaryStep(number: 3, monthlyBasic: 2100),
          SalaryStep(number: 4, monthlyBasic: 2250),
        ],
      ),
      SalaryGrade(
        code: 'G3',
        name: 'Senior Officer',
        steps: const [
          SalaryStep(number: 1, monthlyBasic: 2800),
          SalaryStep(number: 2, monthlyBasic: 3050),
          SalaryStep(number: 3, monthlyBasic: 3300),
          SalaryStep(number: 4, monthlyBasic: 3550),
        ],
      ),
    ];
