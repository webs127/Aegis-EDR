import 'dart:convert';
import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/extensions/endpoint_status_extension.dart';
import 'package:endpointsaas/utilities/models/endpoint_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DashboardViewmodel with ChangeNotifier {
  EndpointModel? endpointModelObject;
  Color color = ColorManager.black;
  List<EndpointData> highRiskEndpoints = [];

  Future loadApi() async {
    final String jsonString = await rootBundle.loadString(
      'assets/json/endpoint_fake_endpoint_data.json',
    );
    final data = jsonDecode(jsonString);
    endpointModelObject = EndpointModel.fromJson(data);
    notifyListeners();
  }

  DashboardViewmodel() {
    loadApi();
  }

  Color setColor(EndpointData status) {
    switch (status.endpointStatus) {
      case EndpointStatus.secure:
        return ColorManager.green;
      case EndpointStatus.at_risk:
        return ColorManager.yellow;
      case EndpointStatus.medium:
        return Colors.redAccent;
      case EndpointStatus.critical:
        return Colors.deepOrange;
      case EndpointStatus.compromised:
        return ColorManager.red;
      default:
        return color;
    }
  }

  getHighRisksEndpoints() {
    for (var highriskendpoint in endpointModelObject!.endpointData) {
      if (highRiskEndpoints.length < 5) {
        if (highriskendpoint.riskscore > 50) {
          highRiskEndpoints.add(highriskendpoint);
        }
      }
    }
  }
}
