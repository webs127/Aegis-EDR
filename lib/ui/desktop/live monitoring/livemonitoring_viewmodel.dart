import 'dart:convert';
import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/extensions/livemonitoring_status_extension.dart';
import 'package:endpointsaas/fakeservice/service.dart';
import 'package:endpointsaas/utilities/models/livemonitoring_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

class LivemonitoringViewmodel with ChangeNotifier {
  final AppService _appService = AppService();
  bool isLoading = false;
  LivemonitoringModel? livemonitoringModel;
  List<LivemonitoringData> incomingEvents = [];
  LiveMonitoringStats? liveMonitoringStats;

  Future loadApi() async {
    final String jsonString = await rootBundle.loadString(
      'assets/json/live_monitoring_endpoint_data.json',
    );
    final data = jsonDecode(jsonString);
    livemonitoringModel = LivemonitoringModel.fromJson(data);
    print(livemonitoringModel!.livemonitoringData.length);
    notifyListeners();
  }

  LivemonitoringViewmodel() {
    //loadApi();
    getLiveMonitoringStats();
  }

  Color setColor(HighRiskEndpoint severity) {
    switch (severity.severity) {
      case "High":
        return ColorManager.red;
      case "Medium":
        return ColorManager.yellow;
      case "Info":
        return ColorManager.blue;
      default:
        return ColorManager.green;
    }
  }

  getIncomingEvents() {
    for (var incomingEvent in livemonitoringModel!.livemonitoringData) {
      if (incomingEvents.length < 5) {
        incomingEvents.add(incomingEvent);
      }
    }
  }

  getLiveMonitoringStats() async {
    try {
      isLoading = true;
      notifyListeners();
      liveMonitoringStats = await _appService.get<LiveMonitoringStats>(
        "http://localhost:5500/api/v1/live-monitoring",
        fromJson: LiveMonitoringStats.fromJson,
        headers: {'Content-Type': 'application/json',}
      );

      isLoading = false;
      notifyListeners();
    } catch (e) {
      print(e.toString());
    }
  }
}
