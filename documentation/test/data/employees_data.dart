import '../models/employee.dart';

/// Sample employees used by the demo payroll run.
List<Employee> buildEmployees() => [
      Employee(
        id: 'EMP001',
        firstName: 'Alice',
        lastName: 'Johnson',
        gradeCode: 'G2',
        step: 3,
      ),
      Employee(
        id: 'EMP002',
        firstName: 'Brian',
        lastName: 'Lee',
        gradeCode: 'G1',
        step: 2,
        payBasis: PayBasis.hourly,
      ),
      Employee(
        id: 'EMP003',
        firstName: 'Carla',
        lastName: 'Gomez',
        gradeCode: 'G3',
        step: 4,
      ),
    ];
