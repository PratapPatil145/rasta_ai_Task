import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../../view/components/common_text.dart';
import '../../../view/utility/Utils.dart';
import '../../../view/utility/app_images.dart';
import '../model/entry_mdel.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final Uri toLaunch = Uri.parse(
    "https://www.linkedin.com/in/pratap-awachar-3638b61b8/",
  );

  ProfileEntryModel entryModel = ProfileEntryModel();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade100, Colors.yellow.shade300],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 40),

              Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back_ios_new),
                  ),
                ),
              ),
              SizedBox(height: 10),

              SizedBox(
                height: MediaQuery.of(context).size.height * 0.23,
                width: MediaQuery.of(context).size.width * 0.4,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: CachedNetworkImage(
                    imageUrl:
                        entryModel.profileModel.data?.avatar.toString() ?? "",
                    fit: BoxFit.fill,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator.adaptive(),
                    ),
                    errorWidget: (context, url, error) =>
                        Image.asset(AppImage.profileDummy),
                    // Image.asset("assets/profile_dummy.png"),
                  ),
                ),
              ),
              SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    entryModel.profileModel.data?.firstName.toString() ??
                        "Pratap ",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    entryModel.profileModel.data?.lastName.toString() ??
                        " Awachar",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              Text(
                entryModel.profileModel.data?.email.toString() ??
                    "awacharpratap210@gmail.com",
                style: TextStyle(fontSize: 16, color: Colors.grey.shade800),
              ),

              Text(
                "+91 7721028071",
                style: TextStyle(fontSize: 16, color: Colors.grey.shade800),
              ),

              SizedBox(height: 16.0),

              ElevatedButton.icon(
                onPressed: () {
                  Utils.showToast("Coming Soon..");
                },
                icon: Icon(Icons.edit, color: Colors.white),
                label: Text(
                  "Edit Profile",
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff864912),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),

              SizedBox(height: 20),

              ListTile(
                leading: Icon(Icons.info_outline, color: Colors.black),
                title: Text("About Us"),
                onTap: () {
                  Utils.showToast("Coming Soon..");
                },
              ),
              ListTile(
                leading: Icon(Icons.lock_outline, color: Colors.black),
                title: Text("Privacy Policy"),
                onTap: () {
                  Utils.showToast("Coming Soon..");
                },
              ),
              ListTile(
                leading: Icon(Icons.logout, color: Colors.red),
                title: Text("Logout"),
                onTap: () {
                  Utils.showToast("Coming Soon..");
                },
              ),

              Spacer(),

              InkWell(
                onTap: () {
                  _launchInWebView(toLaunch);
                },
                child: Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CommonText(
                        text: "Developed By: ",
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      SizedBox(width: 8.0),
                      CommonText(
                        text: "Pratap Awachar",
                        fontWeight: FontWeight.normal,
                        fontSize: 16,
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

Future<void> _launchInWebView(Uri url) async {
  if (!await launchUrl(url, mode: LaunchMode.inAppWebView)) {
    throw Exception('Could not launch $url');
  }
}
