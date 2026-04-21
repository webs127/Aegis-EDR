import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/extensions/endpoint_status_extension.dart';
import 'package:endpointsaas/ui/desktop/dashboard/dashboard_viewmodel.dart';
import 'package:endpointsaas/utilities/constants.dart';
import 'package:endpointsaas/utilities/models/endpoint_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DashboardSCreen extends StatefulWidget {
  const DashboardSCreen({super.key});

  @override
  State<DashboardSCreen> createState() => _DashboardSCreenState();
}

class _DashboardSCreenState extends State<DashboardSCreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.appbar,

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "System Overview",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.white,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Real-time insights into your organization's endpoint security posture",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: ColorManager.grey,
                ),
              ),
              SizedBox(height: 30),
              Row(
                //crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                  4,
                  (i) => OverviewTileWidget(
                    header: overviewData[i],
                    index: i,
                    footer: [
                      " from last week",
                      " online",
                      "Require immediate attention",
                      " this month",
                    ],
                    values: ["72", "1284", "5", "98%"],
                  ),
                ),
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
                                  "Risk Alerts",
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
                                    (i) => RiskAlertWidget(),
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
                                    child: Text("View Alert History"),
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
              Row(
                children: [
                  Expanded(
                    child: Card(
                      shape: OutlineInputBorder(
                        borderSide: BorderSide(color: ColorManager.border),
                      ),
                      color: ColorManager.white,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 25,
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "High Risk Endpoints",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: ColorManager.black,
                                  ),
                                ),
                                InkWell(
                                  borderRadius: BorderRadius.circular(6),
                                  onTap: () {},
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      "View all endpoints",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: ColorManager.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Consumer<DashboardViewmodel>(
                              builder: (context, state, __) {
                                List<EndpointData>? endpointData =
                                    state.endpointModelObject?.endpointData;
                                return endpointData == null
                                    ? Text("data")
                                    : LayoutBuilder(
                                        builder: (context, constraints) {
                                          state.getHighRisksEndpoints();
                                          return ConstrainedBox(
                                            constraints: BoxConstraints(
                                              minWidth: constraints.maxWidth,
                                            ),
                                            child: DataTable(
                                              columnSpacing: 20,
                                              columns: List.generate(
                                                dataColumns.length,
                                                (i) => DataColumn(
                                                  label: Expanded(
                                                    child: Text(
                                                      dataColumns[i],
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 16,
                                                        color:
                                                            ColorManager.grey,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              rows: List.generate(
                                                state.highRiskEndpoints.length,
                                                (i) {
                                                  var endpoint = state
                                                      .highRiskEndpoints[i];
                                                  return dataRowMethod(
                                                    endpointData: endpoint,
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
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

DataRow dataRowMethod({required EndpointData endpointData}) {
  return DataRow(
    cells: [
      DataCell(
        Row(
          spacing: 12,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: 15,
              height: 15,
              decoration: BoxDecoration(
                color: ColorManager.lightBlue,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            Text(
              endpointData.deviceName,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
          ],
        ),
      ),
      DataCell(
        Center(
          child: Text(
            endpointData.userEmail,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
        ),
      ),
      DataCell(
        Center(
          child: Text(
            endpointData.platform,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
        ),
      ),
      DataCell(
        Center(
          child: Text(
            endpointData.riskscore.toString(),
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: ColorManager.green2,
            ),
          ),
        ),
      ),
      DataCell(
        Consumer<DashboardViewmodel>(
          builder: (context, state, __) {
            return Center(
              child: Material(
                type: MaterialType.button,
                shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: state.setColor(endpointData)),
                ),
                color: state.setColor(endpointData).withOpacity(.2),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: Text(
                    endpointData.endpointStatus.toJson(),
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: state.setColor(endpointData),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ],
  );
}

class RiskAlertWidget extends StatelessWidget {
  const RiskAlertWidget({super.key});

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
                  "Malware Signature Detected",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                Text(
                  "High severity threat identified on workstation DESKTOP-8821X",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: ColorManager.grey,
                  ),
                ),
              ],
            ),
          ),
          Text(
            "2m ago",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: ColorManager.grey,
            ),
          ),
        ],
      ),
    );
  }
}

class OverviewTileWidget extends StatelessWidget {
  final String header;
  final List<String> values;
  final int index;
  final List<String> footer;
  const OverviewTileWidget({
    super.key,
    required this.header,
    required this.index,
    required this.footer,
    required this.values,
  });

  @override
  Widget build(BuildContext context) {
    final List<Color> color = [
      ColorManager.red,
      ColorManager.green,
      ColorManager.red,
      ColorManager.green,
    ];

    return Expanded(
      child: Card(
        shape: OutlineInputBorder(
          borderSide: BorderSide(color: ColorManager.border),
        ),
        color: ColorManager.white,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 25),
          margin: EdgeInsets.only(right: 10),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                header,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: ColorManager.grey,
                ),
              ),
              SizedBox(height: 20),
              index != 0
                  ? Text(
                      values[index],
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: ColorManager.black,
                      ),
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          values[index],
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: ColorManager.black,
                          ),
                        ),
                        Text(
                          "/100",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: ColorManager.grey,
                          ),
                        ),
                      ],
                    ),
              SizedBox(height: 20),
              Text(
                footer[index],
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: color[index],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

double desktopWidthSize(
  BuildContext context,
  double designsize, {
  double basewidth = 1440,
  double min = 36,
  double max = 90,
}) {
  final scaled = (designsize / basewidth) * MediaQuery.of(context).size.width;
  return scaled.clamp(min, max);
}

double desktopHeightSize(
  BuildContext context,
  double designsize, {
  double basewidth = 1440,
  double min = 56,
  double max = 90,
}) {
  final scaled = (designsize / basewidth) * MediaQuery.of(context).size.height;
  return scaled.clamp(min, max);
}
