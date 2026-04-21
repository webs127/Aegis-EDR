import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/ui/desktop/auth/auth_controller.dart';
import 'package:endpointsaas/ui/desktop/landing/landing_controller.dart';
import 'package:endpointsaas/utilities/constants.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  @override
  Widget build(BuildContext context) {
    var landing = context.watch<LandingController>();
    GlobalKey key = GlobalKey();
    return Scaffold(
      backgroundColor: ColorManager.appbar,
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(top: 8, bottom: 8),
        backgroundColor: ColorManager.appbar,
        title: Row(
          spacing: 33,
          children: [
            Text(
              "Dashboard",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: ColorManager.white,
              ),
            ),
            Text(
              "Overview",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: ColorManager.grey,
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: 300,
            child: TextFormField(
              decoration: InputDecoration(
                hintText: "Search Endpoints",
                hintStyle: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: ColorManager.white,
                ),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(width: 40),
          IconButton(
            onPressed: () {},
            tooltip: "Notifications",
            icon: Icon(Icons.notifications, color: ColorManager.white),
          ),
          InkWell(
            key: key,
            onTap: () async {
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
                items: [
                  PopupMenuItem(child: Text("Profile")),
                  PopupMenuItem(
                    onTap: () {
                    context.read<AuthController>().signout();
                    },
                    child: Text("Signout"),
                  ),
                ],
              );
            },
            child: CircleAvatar(child: Icon(Icons.person)),
          ),
          SizedBox(width: 20),
        ],
      ),
      drawer: Drawer(
        shape: BeveledRectangleBorder(borderRadius: BorderRadiusGeometry.zero),
        backgroundColor: ColorManager.primary,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 21,
                  vertical: 25,
                ),
                child: Row(
                  spacing: 17,
                  children: [
                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: ColorManager.blue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    Text(
                      "Aegis",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: ColorManager.white,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(color: ColorManager.grey, height: .3),
              SizedBox(height: 25),
              ...List.generate(
                tabs.length,
                (i) => ListTile(
                  onTap: () {
                    landing.onChanged(i);
                    context.pop();
                  },
                  shape: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    //borderRadius: BorderRadiusGeometry.circular(10)
                  ),
                  tileColor: landing.currentIndex == i
                      ? ColorManager.blue
                      : null,
                  title: Text(
                    tabs[i],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: ColorManager.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: landing.view,
    );
  }
}
