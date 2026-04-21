import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/extensions/livemonitoring_status_extension.dart';
import 'package:endpointsaas/ui/desktop/dashboard/dashboard.dart';
import 'package:endpointsaas/ui/desktop/live%20monitoring/livemonitoring_viewmodel.dart';
import 'package:endpointsaas/utilities/constants.dart';
import 'package:endpointsaas/utilities/models/livemonitoring_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LivemonitoringScreen extends StatefulWidget {
  const LivemonitoringScreen({super.key});

  @override
  State<LivemonitoringScreen> createState() => _LivemonitoringScreenState();
}

class _LivemonitoringScreenState extends State<LivemonitoringScreen> {
  @override
  Widget build(BuildContext context) {
  var isLoading = context.watch<LivemonitoringViewmodel>().isLoading;
    return Scaffold(
      backgroundColor: Colors.black,
      body: isLoading ? CircularProgressIndicator() : SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Live Monitoring",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: ColorManager.white,
                    ),
                  ),
                  Row(
                    spacing: 24,
                    children: [
                      MaterialButton(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        onPressed: () {},
                        color: ColorManager.white,
                        child: Text(
                          "Global View",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: ColorManager.black,
                          ),
                        ),
                      ),
                      MaterialButton(
                        padding: EdgeInsets.all(12),
                        shape: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        onPressed: () {},
                        color: ColorManager.blue,
                        child: Text(
                          "Filter",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: ColorManager.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 30),
              Consumer<LivemonitoringViewmodel>(
                builder: (context, state, __) {
                  return Row(
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(
                      4,
                      (i) {
                        var overview = [
                          state.liveMonitoringStats!.activeThreats.toString(),
                          state.liveMonitoringStats!.onlineAgents.toString(),
                          state.liveMonitoringStats!.eventsPerMinutes.toString(),
                          state.liveMonitoringStats!.avgRiskScore.toString(),
                        ];
                        return OverviewTileWidget(
                          values: overview,
                          header: livemonitoringheader[i],
                          footer: livemonitoringfooter, index: i,);
                      }
                    ),
                  );
                }
              ),
              SizedBox(height: 40),
              Row(
                spacing: 20,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxHeight: 400),
                      child: Card(
                        color: ColorManager.white,
                        child: Column(
                          children: [
                            Text(
                              "Risk Distribution",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: ColorManager.black,
                              ),
                            ),
                            Container(
                              color: Colors.red,
                              //height: 400,
                              child: Text("Risk Score Distribution"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxHeight: 400),
                      child: Card(
                        color: ColorManager.white,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Latest Alerts",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: ColorManager.black,
                                  ),
                                ),
                                SizedBox(height: 30),
                                Column(
                                  children: List.generate(
                                    7,
                                    (i) => LatestThreatWidget(),
                                  ),
                                ),
                                SizedBox(height: 16),
                                Center(
                                  child: MaterialButton(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 80,
                                      vertical: 20,
                                    ),
                                    onPressed: () {},
                                    child: Text("View All Logs"),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Live Monitoring",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: ColorManager.black,
                            ),
                          ),
                          Row(
                            spacing: 24,
                            children: [
                              ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth: 300
                                ),
                                child: TextFormField(
                                  cursorColor: ColorManager.black,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    focusedBorder: OutlineInputBorder(),
                                    hintText: "Search devices or events...",
                                  ),
                                )),
                              MaterialButton(
                                padding: EdgeInsets.all(20),
                                shape: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                onPressed: () {},
                                color: ColorManager.white,
                                child: Icon(Icons.filter_alt_outlined),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 30),
                      Consumer<LivemonitoringViewmodel>(
                        builder: (context, state, __) {
                          return LayoutBuilder(
                                  builder: (context, constraints) {
                                   // state.getIncomingEvents();
                                    return ConstrainedBox(
                                      constraints: BoxConstraints(
                                        minWidth: constraints.maxWidth,
                                      ),
                                      child: DataTable(
                                        columnSpacing: 20,
                                        headingRowColor: WidgetStatePropertyAll(ColorManager.blue2),
                                        columns: List.generate(
                                          livedataColumns.length,
                                          (i) => DataColumn(
                                            headingRowAlignment:
                                                MainAxisAlignment.center,
                                            label: Center(
                                              child: Text(
                                                livedataColumns[i],
                                                //textAlign: TextAlign.center,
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
                                        List.generate(
                                          state.liveMonitoringStats!.highRiskEndpoints.length,
                                          (i) {
                                            var highRiskEndpoints =
                                                state.liveMonitoringStats!.highRiskEndpoints[i];
                                            return dataRowMethod(
                                              highRiskEndpoint: highRiskEndpoints,
                                            );
                                          },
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
            ],
          ),
        ),
      ),
    );
  }
}

DataRow dataRowMethod({required HighRiskEndpoint highRiskEndpoint}) {
  return DataRow(
    cells: [
      DataCell(
        Consumer<LivemonitoringViewmodel>(
          builder: (context, state, __) {
            return Center(
              child: Container(
                constraints: BoxConstraints(maxWidth: 90),
                margin: EdgeInsets.symmetric(vertical: 3),
                padding: EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: state.setColor(highRiskEndpoint).withOpacity(.2),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(
                    highRiskEndpoint.severity,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: state.setColor(highRiskEndpoint),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      DataCell(
        Center(
          child: Text(
            highRiskEndpoint.timestamp,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ),
      ),
      DataCell(
        Center(
          child: Text(
            highRiskEndpoint.deviceName,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ),
      ),
      DataCell(
        Center(
          child: Text(
            highRiskEndpoint.eventType,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ),
      ),
      DataCell(
        Center(
          child: Text(
            highRiskEndpoint.action,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ),
      ),
      DataCell(
        Center(
          child: IconButton(
            onPressed: () {},
            icon: Icon(Icons.arrow_forward_ios, size: 20),
          ),
        ),
      ),
    ],
  );
}

class LatestThreatWidget extends StatelessWidget {
  const LatestThreatWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: ColorManager.red,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          Expanded(
            child: Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Malware Blocked",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                Text(
                  "DESKTOP-8821X . 2m ago",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: ColorManager.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
