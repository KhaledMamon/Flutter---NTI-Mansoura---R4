
void main() {
  
  // 1. Defines Variables
  String name = "Khaled Gamal";
  int age = 22;
  List<String> gender = ["male", "femal"];
  String fevoColor = "Black";
  double height = 1.75;
  bool isStudent = true;

  print(""" 
  Name: $name 
  Age: $age
  Gender: ${gender[0]}
  Fevorits color: $fevoColor
  Height: $height
  Are you a student? \n  $isStudent""");

}
