import '../models/employee.dart';

/// Sample employees used by the demo payroll run.
List<Employee> buildEmployees() => [
      Employee(
        id: 'EMP001',
        firstName: 'Kofi',
        lastName: 'Manu',
        gradeCode: 'G1',
        step: 3,
      ),
      // Employee(
      //   id: 'EMP002',
      //   firstName: 'Brian',
      //   lastName: 'Lee',
      //   gradeCode: 'G1',
      //   step: 2,
      //   payBasis: PayBasis.hourly,
      // ),
      // Employee(
      //   id: 'EMP003',
      //   firstName: 'Carla',
      //   lastName: 'Gomez',
      //   gradeCode: 'G3',
      //   step: 4,
      // ),
    ];
