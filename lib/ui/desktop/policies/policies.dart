import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/extensions/rick_policies_extension.dart';
import 'package:endpointsaas/ui/desktop/policies/policies_viewmodel.dart';
import 'package:endpointsaas/utilities/models/rick_policy_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PoliciesScreen extends StatefulWidget {
  const PoliciesScreen({super.key});

  @override
  State<PoliciesScreen> createState() => _PoliciesScreenState();
}

class _PoliciesScreenState extends State<PoliciesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.appbar,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Risk Policies",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: ColorManager.white,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Manage security rules, risk thresholds, and compliance checks across your fleet.",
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
                      return MaterialButton(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        shape: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        color: ColorManager.blue,
                        onPressed: () {
                          //state.addPolicy();
                        },
                        child: Text(
                          "Create New Policy",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: ColorManager.white,
                          ),
                        ),
                      );
                    }
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                spacing: 10,
                //crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(3, (i) => RiskOverviewWidget(index: i)),
              ),
              SizedBox(height: 30),

              Consumer<PoliciesViewmodel>(
                builder: (context, state, __) {
                  return state.policyModelObject?.policyData == null
                      ? Text("data")
                      : LayoutBuilder(
                          builder: (context, constraints) {
                            //state.getHighRisksEndpoints();
                            return ConstrainedBox(
                              constraints: BoxConstraints(
                                minWidth: constraints.maxWidth,
                              ),
                              child: Card(
                                color: ColorManager.white,
                                child: DataTable(
                                  columnSpacing: 20,
                                  dataRowMinHeight: 92,
                                  dataRowMaxHeight: 92,
                                  columns: List.generate(
                                    state.policyModelObject!.headers.length,
                                    (i) => DataColumn(
                                      //columnWidth: FixedColumnWidth(30),
                                      label: Expanded(
                                        child: Text(
                                          state.policyModelObject?.headers[i],
                                          textAlign: i < 2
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
                                  rows: List.generate(
                                    state.policyModelObject!.policyData.length,
                                    (i) {
                                      var policy = state
                                          .policyModelObject!
                                          .policyData[i];
                                      return dataRowMethod(policy, i);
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
}

class RiskOverviewWidget extends StatelessWidget {
  final int index;
  const RiskOverviewWidget({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    List<String> data = [
      "Total Policies",
      "Active & Enforced",
      "Devices Covered",
    ];
    return Expanded(
      child: Card(
        color: ColorManager.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
          child: Row(
            spacing: 15,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "5",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    data[index],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: ColorManager.grey,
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

DataRow dataRowMethod(PolicyData policyData, int index) {
  return DataRow(
    cells: [
      DataCell(
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Column(
            spacing: 6,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                policyData.policyName.name,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: policyData.status
                      ? ColorManager.black
                      : ColorManager.grey,
                ),
              ),
              Text(
                policyData.policyName.description,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: ColorManager.grey,
                ),
              ),
            ],
          ),
        ),
      ),
      DataCell(
        Text(
          policyData.scope,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: policyData.status ? ColorManager.black : ColorManager.grey,
          ),
        ),
      ),
      DataCell(
        Center(
          child: Text(
            policyData.enforcementMode.toJson(),
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: policyData.status ? ColorManager.black : ColorManager.grey,
            ),
          ),
        ),
      ),
      DataCell(
        Center(
          child: Text(
            policyData.lastUpdated,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: policyData.status ? ColorManager.black : ColorManager.grey,
            ),
          ),
        ),
      ),
      DataCell(
        Consumer<PoliciesViewmodel>(
          builder: (context, state, __) {
            return Center(
              child: Switch(
                activeThumbColor: ColorManager.blue,
                inactiveThumbColor: ColorManager.grey,
                value: policyData.status,
                onChanged: (value) {
                  state.onChanged(value, index);
                },
              ),
            );
          },
        ),
      ),
      DataCell(
        Consumer<PoliciesViewmodel>(
          builder: (context, state, __) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                InkWell(
                  onTap: () {
                    state.editPolicy(index, context);
                  },
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: Colors.blue,
                    ),
                    child: Icon(Icons.edit, color: Colors.white),
                  ),
                ),
                InkWell(
                  onTap: () {
                   // state.deletePolicy();
                  },
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: Colors.red,
                    ),
                    child: Icon(Icons.delete_outline, color: Colors.white),
                  ),
                ),
              ],
            );
          }
        ),
      ),
    ],
  );
}
