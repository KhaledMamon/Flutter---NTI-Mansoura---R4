void main() {
  /// 8. Create an abstract class 'Shape'
  /// with an abstract method area().
  /// Create two classes 'Circle' and 'Rectangle'
  /// that implement the Shape and area() method.

  Circle circle = Circle(5);
  Rectangle rectangle = Rectangle(4, 6);

  print('Circle area: ${circle.area()}');
  print('Rectangle area: ${rectangle.area()}');
}

abstract class Shape {
  double area();
}

class Circle implements Shape {
  double radius;

  Circle(this.radius);

  @override
  double area() {
    return 3.14 * radius * radius;
  }
}

class Rectangle implements Shape {
  double width;
  double height;

  Rectangle(this.width, this.height);

  @override
  double area() {
    return width * height;
  }
}
