class Device {
  String name;
  String type;
  String room;
  bool isOn;
  double value;

  Device({
    required this.name,
    required this.type,
    required this.room,
    this.isOn = false,
    this.value = 50,
  });
}
