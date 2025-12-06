using { cuid, managed } from '@sap/cds/common';

namespace demo;

entity Departments : cuid, managed {
  name        : String(50);

  // ASSOCIATION 1 → N
  employees   : Association to many Employees
                  on employees.department = $self;
}

entity Employees : cuid, managed {
  name        : String(80);
  email       : String(80);

  // ASSOCIATION N → 1
  department  : Association to Departments;
}


entity EmployeesWithTasks : cuid, managed {
  name        : String(80);

  // COMPOSITION 1 → N
  tasks       : Composition of many Tasks
                  on tasks.employee = $self;
}

entity Tasks : cuid, managed {
  title       : String(100);
  completed   : Boolean;

  employee    : Association to EmployeesWithTasks;
}


entity EmployeeProfile : cuid, managed {
  employee    : Association to one Employees;   // 1:1
  age         : Integer;
  address     : String(100);
}