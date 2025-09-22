// ignore: file_names
class Userdetails {
  late String _gender;
  late double _weight;
  late double _height;
  late int _age;
  late double _requiredCalories;

  void setGender(String G) {
    _gender = G;
  }

  void setWeight(double W) {
    _weight = W;
  }

  void setHeight(double H) {
    _height = H;
  }

  void setAge(int A) {
    _age = A;
  }

  String getGender() {
    return _gender;
  }

  double getHeight() {
    return _height;
  }

  double getWeight() {
    return _weight;
  }

  int getAge() {
    return _age;
  }

  // ignore: non_constant_identifier_names
  double calculateCalories(String Gen) {
    if (Gen == "Male") {
      _requiredCalories =
          ((666.47) + (13.75 * _weight) + (5 * _height) - (6.75 * _age));
    } else {
      _requiredCalories =
          ((655.1) + (9.56 * _weight) + (1.85 * _height) - (4.67 * _age));
    }
    return _requiredCalories;
  }
}
