import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/fakeservice/models/user.model.dart';
import 'package:endpointsaas/ui/desktop/policies/policies_viewmodel.dart';
import 'package:endpointsaas/ui/desktop/users/users_viewmodel.dart';
import 'package:endpointsaas/utilities/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  @override
  Widget build(BuildContext context) {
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
                        "Users & Access",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: ColorManager.white,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Manage team members. roles and platform permissions",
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
                          children: [
                            Icon(Icons.add, color: ColorManager.white),
                            Text(
                              "Add User",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: ColorManager.white,
                              ),
                            ),
                          ],
                        ),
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
                                hintText: "Search users by name or email...",
                                border: OutlineInputBorder(),
                                focusedBorder: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          MaterialButton(onPressed: () {}, child: Text("Role")),
                          MaterialButton(
                            onPressed: () {},
                            child: Text("Status"),
                          ),
                        ],
                      ),
                      Consumer<UsersViewModel>(
                        builder: (context, state, __) {
                          return IconButton(onPressed: () {
                            state.refreshUsers();
                          }, icon: Icon(Icons.refresh), tooltip: "Refresh Users",);
                        }
                      )
                      //PaginationWidget(),
                    ],
                  ),
                ),
              ),

              Consumer<UsersViewModel>(
                builder: (context, state, __) {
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
                                  borderSide: BorderSide(
                                    color: ColorManager.border,
                                  ),
                                ),
                                margin: EdgeInsets.symmetric(horizontal: 4),
                                color: ColorManager.white,
                                child: DataTable(
                                  columnSpacing: 0,
                                  dataRowMinHeight: 85,
                                  dataRowMaxHeight: 85,
                                  columns: List.generate(
                                    userAccessColumns.length,
                                    (i) => DataColumn(
                                      // columnWidth: i < 2
                                      //     ? FixedColumnWidth(10)
                                      //     : FixedColumnWidth(10),
                                      label: Expanded(
                                        child: i == 0
                                            ? Checkbox.adaptive(
                                                value: false,
                                                onChanged: (onChanged) {},
                                              )
                                            : Text(
                                                userAccessColumns[i],
                                                textAlign: i == 1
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
                                  rows: state.isLoading || state.user == null || state.user!.users.isEmpty ? [] :
                                  List.generate(state.user!.users.length, (i) {
                                    return dataRowMethod(state.user!.users[i]);
                                  }),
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

  DataRow dataRowMethod(UserModel user) {
    return DataRow(
      cells: [
        DataCell(
          Center(
            child: Checkbox.adaptive(
              value: true,
              onChanged: (value) {
                setState(() {
                  //user.selected = value!;
                });
              },
            ),
          ),
        ),
        DataCell(
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 10,
              children: [
                CircleAvatar(radius: 20, child: Icon(Icons.person)),
                Column(
                  spacing: 6,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      user.username!,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: ColorManager.grey,
                      ),
                    ),
                    Text(
                      user.emailAddress!,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: ColorManager.grey,
                      ),
                      overflow: TextOverflow.clip,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        DataCell(
          Builder(
            builder: (context) {
              String role = "";
              Color color = Colors.black;
              switch (user.role) {
                case "admin":
                  role = "Admin";
                  color = ColorManager.green;
                  break;
                case "auditor":
                  role = "Auditor";
                  color = ColorManager.green;
                  break;
                case "securityanalyst":
                  role = "Security Analyst";
                  color = ColorManager.green;
                  break;
                case "viewer":
                  role = "Viewer";
                  color = ColorManager.grey;
                  break;
              }
              return Center(
                child: Material(
                  type: MaterialType.button,
                  color: color.withOpacity(.1),
                  shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(color: color.withOpacity(.3)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: Text(
                      role,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: color,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        DataCell(
          Builder(
            builder: (context) {
              String status;
              Color color;
              IconData iconData;
              switch ("disabled") {
                case "disabled":
                  status = "Disabled";
                  iconData = Icons.dangerous;
                  color = ColorManager.red;
                  break;
                default:
                  status = "Enabled";
                  color = ColorManager.green;
                  iconData = Icons.shield;
              }
              return Row(
                spacing: 5,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(iconData, color: color),
                  Text(
                    status,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: ColorManager.grey,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        DataCell(
          Builder(
            builder: (context) {
              Color color;
              String status;
              print("Status: ${user.status}");
              switch (user.status) {
                case "active":
                  color = ColorManager.green;
                  status = "Active";
                  break;
                default:
                  color = ColorManager.grey;
                  status = "Offline";
              }
              return Row(
                spacing: 5,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: color,
                    ),
                  ),
                  Text(
                    status,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: ColorManager.grey,
                    ),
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
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: ColorManager.grey,
              ),
            ),
          ),
        ),
        DataCell(
          Row(
            spacing: 5,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {},
                child: Transform.rotate(angle: -70, child: Icon(Icons.send)),
              ),
              InkWell(onTap: () {}, child: Icon(Icons.more_vert_outlined)),
            ],
          ),
        ),
      ],
    );
  }
}

class PaginationWidget extends StatelessWidget {
  const PaginationWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        Text(
          "Showing 1-6 of 24 users",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        Row(
          spacing: 8,
          children: [
            InkWell(
              onTap: () {},
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: ColorManager.border,
                  ),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Center(
                  child: Icon(Icons.arrow_back_ios, size: 18),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                border: Border.all(
                  color: ColorManager.border,
                ),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Center(child: Text("1")),
            ),
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                border: Border.all(
                  color: ColorManager.border,
                ),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Center(child: Text("2")),
            ),
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                border: Border.all(
                  color: ColorManager.border,
                ),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Center(child: Text("...")),
            ),
            InkWell(
              onTap: () {},
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: ColorManager.border,
                  ),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Center(
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// class Users {
//   bool selected;
//   final String name;
//   final String email;
//   final Role role;
//   final MFAStatus mfaStatus;
//   final Status status;
//   final String lastActive;

//   Users({
//     required this.selected,
//     required this.name,
//     required this.email,
//     required this.role,
//     required this.mfaStatus,
//     required this.status,
//     required this.lastActive,
//   });
// }

// enum Role { viewer, securityanalyst, admin, auditor }

// enum MFAStatus { enabled, disabled }

// enum Status { active, invited, suspended }

// List<Users> users = [
//   Users(
//     selected: false,
//     name: "Shittu David",
//     email: "davidshittu20@gmail.com",
//     role: Role.admin,
//     mfaStatus: MFAStatus.enabled,
//     status: Status.active,
//     lastActive: "Just Now",
//   ),
//   Users(
//     selected: false,
//     name: "Morakinyo Damilare",
//     email: "morakinyodare@io.com",
//     role: Role.viewer,
//     mfaStatus: MFAStatus.disabled,
//     status: Status.suspended,
//     lastActive: "Just Now",
//   ),
//   Users(
//     selected: false,
//     name: "Alex Moshi",
//     email: "alexmoshi@securepoin.io",
//     role: Role.securityanalyst,
//     mfaStatus: MFAStatus.disabled,
//     status: Status.invited,
//     lastActive: "Just Now",
//   ),
//   Users(
//     selected: false,
//     name: "Karen Mallab",
//     email: "karenmal@securepoint.io",
//     role: Role.admin,
//     mfaStatus: MFAStatus.disabled,
//     status: Status.active,
//     lastActive: "Just Now",
//   ),
//   Users(
//     selected: false,
//     name: "Mark Stevenson",
//     email: "mark@securepoint.io",
//     role: Role.securityanalyst,
//     mfaStatus: MFAStatus.disabled,
//     status: Status.suspended,
//     lastActive: "Just Now",
//   ),
//   Users(
//     selected: false,
//     name: "Prof Idris",
//     email: "idrisismaila@external-audit.com",
//     role: Role.auditor,
//     status: Status.suspended,
//     mfaStatus: MFAStatus.enabled,
//     lastActive: "Just Now",
//   ),
//   Users(
//     selected: false,
//     name: "Kings Seth",
//     email: "kingsseth@gmail.com",
//     role: Role.auditor,
//     status: Status.invited,
//     mfaStatus: MFAStatus.disabled,
//     lastActive: "Just Now",
//   ),
//   Users(
//     selected: false,
//     name: "Layla Morningstar",
//     email: "layla@gmail.com",
//     role: Role.viewer,
//     status: Status.active,
//     mfaStatus: MFAStatus.disabled,
//     lastActive: "Just Now",
//   ),
// ];
