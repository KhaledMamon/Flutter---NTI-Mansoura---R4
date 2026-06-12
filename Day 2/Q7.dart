void main() {
  /// 7. Create a class called 'Employee' with properties name and salary,
  /// and a method work(),
  /// Then create two classes 'Developer' and 'Designer'
  /// that inherit from Employee and add their own methods.
  /// Create objects from both classes and call all available methods.

  Employee employee = Employee('Khaled', 40000);
  employee.work();
  print('');

  Developer developer = Developer('gamal', 60000);
  developer.work();
  developer.dev();

  Designer designer = Designer('mamon', 80000);
  designer.work();
  designer.design();
}

class Employee {
  String name;
  double salary;

  Employee(this.name, this.salary);

  void work() {
    print('$name is working and earns \$$salary per year.');
  }
}

class Developer extends Employee {
  Developer(String name, double salary) : super(name, salary);

  void dev() {
    print('$name is developer.\n');
  }
}

class Designer extends Employee {
  Designer(String name, double salary) : super(name, salary);

  void design() {
    print('$name is designer.\n');
  }
}
