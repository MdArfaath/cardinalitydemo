using demo as d from '../db/schema';

service OneToManyService {
  entity Departments as projection on d.Departments;
  entity Employees   as projection on d.Employees;
}

service OneToNCompositionService {
  entity EmployeesWithTasks as projection on d.EmployeesWithTasks;
  entity Tasks              as projection on d.Tasks;
}

service OneToOneService {

  entity Employees        as projection on d.Employees;
  entity EmployeeProfile  as projection on d.EmployeeProfile;

}
