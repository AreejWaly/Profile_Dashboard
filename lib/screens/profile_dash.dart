import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:profile_dashboard/helpers/constants.dart';
import 'package:profile_dashboard/widgets/feedback_widget.dart';
import 'package:profile_dashboard/widgets/house_widget.dart';
import 'package:profile_dashboard/widgets/section_widget.dart';
import 'package:profile_dashboard/widgets/service_widget.dart';

class ProfileDash extends StatelessWidget {
  ProfileDash({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).canPop();
        },
        child: Icon(Icons.help),
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        actionsPadding: EdgeInsets.only(right: 20),
        title: Text(
          'Profile',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        actions: [
          InkWell(
            onTap: () => showMessgae(context, "Hello Reema!"),
            child: Image.asset('icons/menu.png', height: 20, width: 20),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              // Profile Row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppConstants.light_primary_color,
                        width: 10,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: InkWell(
                      child: Image.asset(
                        'icons/profile.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Adewale Taiwo', style: TextStyle(fontSize: 20)),
                      SizedBox(height: 8),
                      Text(
                        'House Manager',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppConstants.primaryColor,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Wallet & Card Row
              Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(10),
                      padding: const EdgeInsets.all(20),
                      height: 180,
                      decoration: BoxDecoration(
                        color: AppConstants.light_primary_color,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Wallet Balance:',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                '\$5046.57',
                                style: AppConstants.primary_numbers_text_style,
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: const [
                              Text(
                                'Total Service',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '24',
                                style: AppConstants.primary_numbers_text_style,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(10),
                      padding: const EdgeInsets.all(20),
                      height: 180,
                      decoration: BoxDecoration(
                        color: AppConstants.primaryColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Align(
                            alignment: Alignment.topRight,
                            child: Text(
                              'Master Card ',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          SizedBox(height: 30),
                          Text(
                            '5999-XXXX',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Adewale T.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SectionWidget(title: 'Houses'),
              const SizedBox(height: 10),

              Column(
                children: [
                  SingleChildScrollView(
                    padding: const EdgeInsets.all(10),
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Card(
                          margin: const EdgeInsets.only(right: 15),
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          shadowColor: Colors.grey,
                          elevation: 5,
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                CircleAvatar(
                                  radius: 30,
                                  backgroundColor: AppConstants.primaryColor,
                                  child: AppConstants.addIcon,
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Add\nWorker',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        HouseWidget(
                          house_name: 'Tobi\n Lateef',
                          house_manager_icon_path: 'profile.png',
                        ),
                        HouseWidget(
                          house_name: 'Queen\n Needle',
                          house_manager_icon_path: 'elec.png',
                        ),
                        HouseWidget(house_name: 'Joan\n Blessing'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SectionWidget(title: 'Services'),
                  const SizedBox(height: 10),
                  Column(
                    children: [
                      ServiceWidget(
                        icon: Image.asset('icons/elec.png'),
                        title: 'Electrical',
                        description: 'Description',
                      ),
                      SizedBox(height: 10),
                      ServiceWidget(
                        icon: Image.asset('icons/head.png'),
                        title: 'Others',
                        description: 'Description',
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SectionWidget(title: 'Feedback'),
                  const SizedBox(height: 10),
                ],
              ),
              Column(
                children: [
                  FeedbackWidget(
                    background_img: const NetworkImage(
                      'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcRaSwhf0oRqmJfzP269M7JbdwD-CX2QtGhCu1ThBh7_tYX-YxWp',
                    ),
                    feedback_text: 'Perfect Work through all June month',
                    profile_img: 'profile.png',
                  ),
                  SizedBox(height: 15),
                  FeedbackWidget(
                    background_img: const NetworkImage(
                      'https://scontent.fjrs2-2.fna.fbcdn.net/v/t39.30808-6/467864354_595377612839847_968471612411607246_n.jpg?_nc_cat=105&ccb=1-7&_nc_sid=cc71e4&_nc_ohc=5BPK7rGizMoQ7kNvwEJI0fx&_nc_oc=AdljsKzA7HRjpWX8XbjTDbO7Uvu51WctZTnDi4hDQwnxVQxvKblfcOEHDsgGMO7KdPA&_nc_zt=23&_nc_ht=scontent.fjrs2-2.fna&_nc_gid=vvZiS75URwWs5yBHOt6qcQ&oh=00_AfXiSdPkKaqkM3Bz19hSIx0baoKjnurVnPG9JTnkBSL0_A&oe=68B0E17A',
                    ),
                    feedback_text: 'Perfect Work through all June month',
                    profile_img: 'profile.png',
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
