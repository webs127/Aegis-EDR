import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/fakeservice/models/device.model.dart';
import 'package:endpointsaas/ui/desktop/devices/devices_viewmodel.dart';
import 'package:endpointsaas/ui/desktop/policies/policies_viewmodel.dart';
import 'package:endpointsaas/utilities/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DevicesScreen extends StatefulWidget {
  const DevicesScreen({super.key});

  @override
  State<DevicesScreen> createState() => _DevicesScreenState();
}

class _DevicesScreenState extends State<DevicesScreen> {
  @override
  Widget build(BuildContext context) {
    GlobalKey key = GlobalKey();
    return Scaffold(
      backgroundColor: ColorManager.appbar,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(22),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Device Inventory",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: ColorManager.white,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Manage and monitor all enrolled endpoints across your organization",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: ColorManager.grey,
                        ),
                      ),
                    ],
                  ),
                  Consumer<PoliciesViewmodel>(
                    builder: (context, state, __) {
                      return Row(
                        spacing: 12,
                        children: [
                          MaterialButton(
                            padding: EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 16,
                            ),
                            shape: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: ColorManager.border,
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            color: ColorManager.white,
                            onPressed: () {
                              //state.addPolicy();
                            },
                            child: Row(
                              spacing: 6,
                              children: [
                                Icon(Icons.download, color: ColorManager.black),
                                Text(
                                  "Export CSV",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: ColorManager.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          MaterialButton(
                            padding: EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 16,
                            ),
                            shape: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            color: ColorManager.blue,
                            onPressed: () {
                              //state.addPolicy();
                            },
                            child: Row(
                              spacing: 6,
                              children: [
                                Icon(Icons.add, color: ColorManager.white),
                                Text(
                                  "Add Device",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: ColorManager.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
              SizedBox(height: 30),
              Card(
                shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide(color: ColorManager.border),
                ),
                color: ColorManager.white,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 9,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: 300),
                            child: TextFormField(
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.search),
                                hintText: "Search by device name, ip address",
                                border: OutlineInputBorder(),
                                focusedBorder: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          MaterialButton(onPressed: () {}, child: Text("OS")),
                          MaterialButton(onPressed: () {}, child: Text("Risk")),
                          MaterialButton(
                            onPressed: () {},
                            child: Text("Status"),
                          ),
                        ],
                      ),
                      Consumer<DevicesViewModel>(
                        builder: (context, state, __) {
                          return IconButton(
                            onPressed: () {
                              state.refreshDevices();
                            },
                            icon: Icon(Icons.refresh),
                            tooltip: "Refresh Devices",
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              Consumer<DevicesViewModel>(
                builder: (context, state, _) {
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      //state.getHighRisksEndpoints();
                      return ConstrainedBox(
                        constraints: BoxConstraints(
                          minWidth: constraints.maxWidth,
                        ),
                        child: Card(
                          shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: BorderSide(color: ColorManager.border),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 4),
                          color: ColorManager.white,
                          child: DataTable(
                            columnSpacing: 0,
                            dataRowMinHeight: 85,
                            dataRowMaxHeight: 85,
                            columns: List.generate(
                              devicesColumns.length,
                              (i) => DataColumn(
                                label: Expanded(
                                  child: i == 0
                                      ? Checkbox.adaptive(
                                          value: state.selectAllDevices,
                                          onChanged: (value) {
                                            state.onSelectAllDevices(value!);
                                          },
                                        )
                                      : Text(
                                          devicesColumns[i],
                                          textAlign: i == 1 || i == 2
                                              ? null
                                              : TextAlign.center,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                            color: ColorManager.grey,
                                          ),
                                        ),
                                ),
                              ),
                            ),
                            rows:
                                state.devices == null ||
                                    state.devices!.deviceInfoList.isEmpty
                                ? []
                                : List.generate(
                                    state.devices!.deviceInfoList.length,
                                    (i) {
                                      return dataRowMethod(
                                        state.devices!.deviceInfoList[i],
                                        state,
                                        i,
                                      );
                                    },
                                  ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  DataRow dataRowMethod(
    DeviceInfo deviceInfo,
    DevicesViewModel state,
    int index,
  ) {
    GlobalKey key = GlobalKey();
    return DataRow(
      cells: [
        DataCell(
          Center(
            child: Checkbox.adaptive(
              value: state.checkboxes[index],
              onChanged: (value) {
                setState(() {
                  state.onCheckBoxChanged(value!, index);
                });
              },
            ),
          ),
        ),
        DataCell(
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Column(
              spacing: 6,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  deviceInfo.deviceName ?? "",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: ColorManager.grey,
                  ),
                ),
                Text(
                  deviceInfo.ipAddress ?? "",
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: ColorManager.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
        DataCell(
          Row(
            spacing: 10,
            children: [
              CircleAvatar(child: Icon(Icons.person)),
              Text(
                deviceInfo.userName ?? "",
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
        DataCell(
          Consumer<DevicesViewModel>(
            builder: (context, state, __) {
              return Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(state.setDeviceType(deviceInfo.deviceType!), size: 20),
                  Text(
                    deviceInfo.deviceType!,
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              );
            },
          ),
        ),
        DataCell(
          Consumer<DevicesViewModel>(
            builder: (context, state, __) {
              return Center(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: state.setRiskScore(deviceInfo.riskScore!),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "${deviceInfo.riskScore!} / 100",
                    style: TextStyle(
                      fontSize: 14,
                      color: ColorManager.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        DataCell(
          Consumer<DevicesViewModel>(
            builder: (context, state, __) {
              return Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: state.setStatusColor(deviceInfo.status!),
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  Text(
                    deviceInfo.status!,
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              );
            },
          ),
        ),
        DataCell(
          Center(
            child: Text(
              "Just Now",
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ),
        DataCell(
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                key: key,
                onPressed: () async {
                  final RenderBox box =
                      key.currentContext?.findRenderObject() as RenderBox;
                  final Offset position = box.localToGlobal(
                    Offset(0, box.size.height),
                  );
                  await showMenu(
                    context: context,
                    position: RelativeRect.fromLTRB(
                      position.dx,
                      position.dy,
                      position.dx + box.size.width,
                      position.dy + 100,
                    ),
                    color: ColorManager.appbar,
                    items: [
                      PopupMenuItem(
                        onTap: () {
                          showModalBottomSheet(
                            elevation: 20,
                            backgroundColor: ColorManager.appbar,
                            shape: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: BorderSide.none,
                            ),
                            context: context,
                            builder: (_) {
                              return Container(
                                padding: EdgeInsets.all(16),
                                constraints: BoxConstraints(
                                  maxHeight: 400,
                                  maxWidth: 450,
                                ),
                                child: Column(
                                  spacing: 10,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Center(
                                      child: Text(
                                        "Device Details",
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: ColorManager.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      "Username: ${deviceInfo.userName}",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: ColorManager.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SelectableText(
                                      "Device Id: ${deviceInfo.id}",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: ColorManager.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "Device Name: ${deviceInfo.deviceName}",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: ColorManager.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SelectableText(
                                      "Device IP Address: ${deviceInfo.ipAddress}",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: ColorManager.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "Device Type: ${deviceInfo.deviceType}",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: ColorManager.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "OS Version: ${deviceInfo.osVersion}",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: ColorManager.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "Device Status: ${deviceInfo.status}",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: ColorManager.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        child: Text(
                          "View Details",
                          style: TextStyle(color: ColorManager.white),
                        ),
                      ),
                      PopupMenuItem(
                        child: Text(
                          "Isolate Device",
                          style: TextStyle(color: ColorManager.white),
                        ),
                      ),
                      PopupMenuItem(
                        child: Text(
                          "Lock Device",
                          style: TextStyle(color: ColorManager.white),
                        ),
                      ),
                      PopupMenuItem(
                        child: Text(
                          "Block Device",
                          style: TextStyle(color: ColorManager.white),
                        ),
                      ),
                      PopupMenuItem(
                        child: Text(
                          "Send Message",
                          style: TextStyle(color: ColorManager.white),
                        ),
                      ),
                    ],
                  );
                },
                icon: Icon(Icons.more_vert),
                tooltip: "More",
              ),
            ],
          ),
        ),
      ],
    );
  }
}
