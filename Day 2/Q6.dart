void main() {
  /// 6. Create a class called Car with properties like make, model, and year.
  /// Include a method to display the car's details.

  Car myCar = Car('Toyota', 'Camry', 2020);
  myCar.displayDetails();
}

class Car {
  String make;
  String model;
  int year;

  Car(this.make, this.model, this.year);

  void displayDetails() {
    print('Car Details:');
    print('Make: $make');
    print('Model: $model');
    print('Year: $year');
  }
}
