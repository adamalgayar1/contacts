import 'dart:io';
import 'package:contact/core/theme/app_color.dart';
import 'package:contact/core/theme/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/layout';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String userName = '';
  String userEmail = '';
  String userPhone = '';

  File? selectedImage;

  List <Map<String, dynamic>> users = [];

  final ImagePicker picker = ImagePicker();

  Future pickImage() async {

    final XFile? image =
    await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backGroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: SvgPicture.asset(
                  AppImages.route,
                  width: 117,
                  height: 39,
                ),
              ),
            ),
            users.isEmpty ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(
                    'assets/animation/empty_list.json',
                    width: 220,
                    height: 220,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "There is No Contacts Added Here",
                    style: TextStyle(color: AppColor.buttonColor, fontSize: 18),
                  ),
                ],
              ),
            ) : GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 50),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.65,
              ),
              itemCount: users.length,
              itemBuilder: (context, index) {
                return userCard(users[index], index);
              },
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: FloatingActionButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: AppColor.backGroundColor,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(30),
                        ),
                      ),
                      builder: (context) {
                        return Padding(
                          padding: EdgeInsets.only(
                            left: 20,
                            right: 20,
                            top: 20,
                            bottom: MediaQuery.of(context).viewInsets.bottom,
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              pickImage();
                                            },
                                            child: Container(
                                              width: 143,
                                              height: 146,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(28),
                                                border: Border.all(
                                                  color: AppColor.buttonColor,
                                                ),
                                              ),
                                              child: selectedImage == null ? Lottie.asset(
                                                'assets/animation/image_picker.json',
                                              ):ClipRRect(
                                                borderRadius: BorderRadius.circular(28),
                                                child: Image.file(
                                                  selectedImage!,
                                                  fit: BoxFit.fill,
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 8),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                userName.isEmpty ? 'User Name' : userName,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  color: AppColor.buttonColor,
                                                ),
                                              ),
                                            ),
                                            Divider(
                                              color: AppColor.buttonColor,
                                            ),
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                userEmail.isEmpty ? 'example@email.com' : userEmail,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  color: AppColor.buttonColor,
                                                ),
                                              ),
                                            ),
                                            Divider(
                                              color: AppColor.buttonColor,
                                            ),
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                userPhone.isEmpty ? '+200000000000' : userPhone,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  color: AppColor.buttonColor,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 15),

                                SizedBox(
                                  height: 60,
                                  child: TextFormField(
                                    onChanged: (value) {
                                      setState(() {
                                        userName = value;
                                      });
                                    },
                                    decoration: InputDecoration(
                                      hintText: "Enter User Name",
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        borderSide: const BorderSide(
                                          color: AppColor.buttonColor,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        borderSide: const BorderSide(
                                          color: AppColor.buttonColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                SizedBox(
                                  height: 60,
                                  child: TextField(
                                    onChanged: (value) {
                                      setState(() {
                                        userEmail = value;
                                      });
                                    },
                                    decoration: InputDecoration(
                                      hintText: "Enter User Email",
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        borderSide: const BorderSide(
                                          color: AppColor.buttonColor,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        borderSide: const BorderSide(
                                          color: AppColor.buttonColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                SizedBox(
                                  height: 60,
                                  child: TextField(
                                    onChanged: (value) {
                                      setState(() {
                                        userPhone = value;
                                      });
                                    },
                                    decoration: InputDecoration(
                                      hintText: "Enter User Phone",
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        borderSide: const BorderSide(
                                          color: AppColor.buttonColor,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        borderSide: const BorderSide(
                                          color: AppColor.buttonColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 15),

                                SizedBox(
                                  width: double.infinity,
                                  height: 60,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      setState(() {
                                        users.add({
                                          'image': selectedImage,
                                          'name': userName,
                                          'email': userEmail,
                                          'phone': userPhone,
                                        });
                                      });
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColor.buttonColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 18,
                                      ),
                                      child: const Text(
                                        "Enter User",
                                        style: TextStyle(
                                          color: AppColor.backGroundColor,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  backgroundColor: AppColor.buttonColor,
                  child: const Icon(Icons.add, color: AppColor.backGroundColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget userCard(Map user, int index) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.buttonColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 5,
            child: Stack(
              children:[
                ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                child: user['image'] != null ? Image.file(
                  user["image"],
                  fit: BoxFit.fill,
                  width: double.infinity,
                ): Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: AppColor.backGroundColor,
                    child: Lottie.asset(
                      'assets/animation/image_picker.json',
                    ),
                  ),
                ),
              ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColor.buttonColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(user["name"],style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColor.backGroundColor,
                      ),),
                    ),
                  ),
                ),
              ]
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  children: [
                    Icon(Icons.email, size: 25, color: AppColor.backGroundColor),
                    SizedBox(width: 5),
                    Expanded(child: Text(user["email"],style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColor.backGroundColor,
                    ),)),
                  ],
                ),

                SizedBox(height: 5),

                Row(
                  children: [
                    Icon(Icons.phone, size: 25, color: AppColor.backGroundColor),
                    SizedBox(width: 5),
                    Text(user["phone"], style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColor.backGroundColor,
                    ),),
                  ],
                ),

                SizedBox(height: 10),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    minimumSize: Size(double.infinity, 40),
                  ),
                  onPressed: () {
                    setState(() {
                      users.removeAt(index);
                    });
                  },
                  icon: Icon(Icons.delete, color: AppColor.buttonColor),
                  label: Text("Delete",style: TextStyle(
                    color: AppColor.buttonColor
                  ),),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}


