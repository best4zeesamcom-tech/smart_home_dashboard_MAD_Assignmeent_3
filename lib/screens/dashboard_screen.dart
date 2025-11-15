import 'package:flutter/material.dart';
import '../models/device.dart';
import 'device_detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Device> devices = [
    Device(name: "Living Room Light", type: "Light", room: "Living Room"),
    Device(name: "Bedroom Fan", type: "Fan", room: "Bedroom"),
    Device(name: "AC Unit", type: "AC", room: "Hall"),
  ];

  void addDeviceDialog() {
    TextEditingController nameCtrl = TextEditingController();
    TextEditingController roomCtrl = TextEditingController();
    String type = "Light";

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Add Device"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: InputDecoration(labelText: "Device Name")),
            DropdownButton<String>(
              value: type,
              items: ["Light", "Fan", "AC", "Camera"]
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) => setState(() => type = v!),
            ),
            TextField(controller: roomCtrl, decoration: InputDecoration(labelText: "Room Name")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Cancel")),
          ElevatedButton(
            child: Text("Add"),
            onPressed: () {
              setState(() {
                devices.add(Device(name: nameCtrl.text, type: type, room: roomCtrl.text));
              });
              Navigator.pop(ctx);
            },
          )
        ],
      ),
    );
  }

  IconData getIcon(String type) {
    switch (type) {
      case "Light":
        return Icons.lightbulb;
      case "Fan":
        return Icons.toys;
      case "AC":
        return Icons.ac_unit;
      case "Camera":
        return Icons.camera_alt;
      default:
        return Icons.devices;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Smart Home Dashboard"),
        leading: Icon(Icons.menu),
        actions: [
          CircleAvatar(backgroundImage: NetworkImage("https://i.pravatar.cc/150")),
          SizedBox(width: 10),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: devices.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, i) {
            var d = devices[i];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DeviceDetailScreen(device: d)),
              ),
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(getIcon(d.type), size: 40),
                    SizedBox(height: 10),
                    Text(d.name, textAlign: TextAlign.center),
                    Switch(
                      value: d.isOn,
                      onChanged: (v) => setState(() => d.isOn = v),
                    ),
                    Text(d.isOn ? "ON" : "OFF"),
                  ],
                ),
              ),
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: addDeviceDialog,
      ),
    );
  }
}
