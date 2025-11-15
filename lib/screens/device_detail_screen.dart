import 'package:flutter/material.dart';
import '../models/device.dart';

class DeviceDetailScreen extends StatefulWidget {
  final Device device;

  DeviceDetailScreen({required this.device});

  @override
  _DeviceDetailScreenState createState() => _DeviceDetailScreenState();
}

class _DeviceDetailScreenState extends State<DeviceDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.device.name),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.devices, size: 120),
            SizedBox(height: 20),

            Text(widget.device.isOn ? "Device is ON" : "Device is OFF",
                style: TextStyle(fontSize: 22)),

            Switch(
              value: widget.device.isOn,
              onChanged: (v) => setState(() => widget.device.isOn = v),
            ),

            SizedBox(height: 20),

            Text("Control Level"),
            Slider(
              value: widget.device.value,
              min: 0,
              max: 100,
              onChanged: (val) => setState(() => widget.device.value = val),
            ),

            Text("Value: ${widget.device.value.toInt()}"),
          ],
        ),
      ),
    );
  }
}
