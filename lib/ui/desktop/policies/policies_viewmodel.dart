import 'dart:convert';
import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/extensions/endpoint_status_extension.dart';
import 'package:endpointsaas/extensions/rick_policies_extension.dart';
import 'package:endpointsaas/utilities/models/endpoint_model.dart';
import 'package:endpointsaas/utilities/models/rick_policy_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PoliciesViewmodel with ChangeNotifier {
  PolicyModel? policyModelObject;
  Color color = ColorManager.black;
  bool isOn = false;
  //List<EndpointData> highRiskEndpoints = [];

  Future loadApi() async {
    final String jsonString = await rootBundle.loadString(
      'assets/json/risk_policies_fake_data.json',
    );
    final data = jsonDecode(jsonString);
    policyModelObject = PolicyModel.fromJson(data);
    notifyListeners();
    print(policyModelObject?.policyData.length);
  }

  PoliciesViewmodel() {
    loadApi();
  }

  onChanged(bool value, int index) {
    policyModelObject!.policyData[index].status = value;
    notifyListeners();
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

  editPolicy(int index, BuildContext context) {
    var policyEdit = policyModelObject!.policyData[index];
    List<String> scope = ["Desktop", "Android", "IOS", "Linux", "Ubuntu"];
    List<String> enforcementModes = ["Strict Block", "Block & Alert", "Monitor Only", "Standard", "Suspended"];
    TextEditingController policyName = TextEditingController(
      text: policyEdit.policyName.name,
    );
    TextEditingController policyDescription = TextEditingController(
      text: policyEdit.policyName.description,
    );
    String targetScope = policyEdit.scope;
    String enforcementMode = policyEdit.enforcementMode.toJson();
    showModalBottomSheet(
      context: context,
      builder: (_) => SingleChildScrollView(
        child: Container(
          constraints: BoxConstraints(maxWidth: 500),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
            child: Column(
              spacing: 12,
              //mainAxisSize: MainAxisSize.min,
              children: [
                Text("Edit Policy Data"),
                TextFormField(
                  controller: policyName,
                  decoration: InputDecoration(
                    hintText: "Policy Name",
                    border: OutlineInputBorder(),
                    focusedBorder: OutlineInputBorder(),
                  ),
                ),
                TextFormField(
                  controller: policyDescription,
                  minLines: 1,
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: "Policy Description",
                    border: OutlineInputBorder(),
                    focusedBorder: OutlineInputBorder(),
                  ),
                ),
                Text(
                  "Target Scope:",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: ColorManager.black,
                  ),
                ),
                Wrap(
                  children: List.generate(
                    scope.length,
                    (i) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextButton(
                        style: ButtonStyle(
                          side: WidgetStatePropertyAll(
                            BorderSide(
                              color: targetScope == scope[i]
                                  ? ColorManager.blueBorder
                                  : ColorManager.border,
                            ),
                          ),
                          backgroundColor: WidgetStatePropertyAll(
                            targetScope == scope[i]
                                ? ColorManager.blue3
                                : ColorManager.white,
                          ),
                          padding: WidgetStatePropertyAll(
                            const EdgeInsets.all(12.0),
                          ),
                        ),
                        onPressed: () {
                          targetScope = scope[i];
                          notifyListeners();
                        },
                        child: Text(scope[i]),
                      ),
                    ),
                  ),
                ),
                Text(
                  "Enforcement Mode:",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: ColorManager.black,
                  ),
                ),
                Wrap(
                  children: List.generate(
                    enforcementModes.length,
                    (i) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextButton(
                        style: ButtonStyle(
                          side: WidgetStatePropertyAll(
                            BorderSide(
                              color: enforcementMode == enforcementModes[i]
                                  ? ColorManager.blueBorder
                                  : ColorManager.border,
                            ),
                          ),
                          backgroundColor: WidgetStatePropertyAll(
                            enforcementMode == enforcementModes[i]
                                ? ColorManager.blue3
                                : ColorManager.white,
                          ),
                          padding: WidgetStatePropertyAll(
                            const EdgeInsets.all(12.0),
                          ),
                        ),
                        onPressed: () {
                          enforcementMode = enforcementModes[i];
                          notifyListeners();
                        },
                        child: Text(enforcementModes[i]),
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MaterialButton(onPressed: () {}, child: Text("Edit")),
                    MaterialButton(onPressed: () {}, child: Text("Close")),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
