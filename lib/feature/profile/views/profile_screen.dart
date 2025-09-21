import 'package:flutter/material.dart';
import 'package:sy_task/constants/widgets/custom_container.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton.filled(
            onPressed: () {},
            icon: Icon(Icons.notifications_on_outlined),
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(Colors.grey.shade300),
            ),
          ),
        ],
        automaticallyImplyLeading: false,
        title: Text(
          'Profile',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              customContainer(
                borderColor: Colors.black12,
                bRadius: 12,
                vPadding: 12,
                child: Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.black87,
                        radius: 70,
                        child: Center(
                          child: Text(
                            'S',
                            style: TextStyle(
                              fontSize: 100,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      Text(
                        'SY Group',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Guest',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: height * 0.01),
              Row(
                children: [
                  _newTabs(title: 'Past Trips', height: height, width: width),
                  Spacer(),
                  _newTabs(title: 'Connections', height: height, width: width),
                ],
              ),

              SizedBox(height: height * 0.01),
              customContainer(
                bRadius: 12,
                child: Row(
                  children: [
                    customContainer(
                      bRadius: 12,
                      vMargin: 10,
                      hMargin: 10,
                      height: height * 0.1,
                      width: 90,
                      containerColor: Colors.blue.shade300,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Become a host',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Lorem Ipsum is a dummy text commonly used in the printing and typesetting industry.',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.01),
              customContainer(
                bRadius: 12,
                vPadding: 10,

                child: Column(
                  children: [
                    _rowSettingsOptions(
                      icon: Icons.settings_outlined,
                      title: 'Account Settings',
                    ),
                    _rowSettingsOptions(
                      icon: Icons.help_outline,
                      title: 'Get help',
                    ),
                    _rowSettingsOptions(
                      icon: Icons.person_2_outlined,
                      title: 'View Profile',
                    ),
                    _rowSettingsOptions(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Privacy',
                    ),
                    SizedBox(height: height * 0.01),
                    Divider(thickness: 0.2),
                    SizedBox(height: height * 0.01),
                    _rowSettingsOptions(
                      icon: Icons.people_alt,
                      title: 'Refer a Friend',
                    ),
                    _rowSettingsOptions(
                      icon: Icons.person_add_disabled_outlined,
                      title: 'Find a co-host',
                    ),
                    _rowSettingsOptions(icon: Icons.gif_box, title: 'Privacy'),
                    _rowSettingsOptions(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Gift Cards',
                    ),
                    _rowSettingsOptions(
                      icon: Icons.leaderboard,
                      title: 'Legal',
                    ),
                    _rowSettingsOptions(icon: Icons.logo_dev, title: 'Logout'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _newTabs({required String title, required height, required width}) {
  return Stack(
    children: [
      customContainer(
        bRadius: 12,
        width: width * 0.47,
        height: height * 0.15,
        vPadding: 5,
        child: Column(
          children: [
            customContainer(
              vPadding: 10,
              bRadius: 12,
              width: width * 0.41,
              height: height * 0.10,
              containerColor: Colors.blueGrey.shade100,
            ),
            Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
      Positioned(right: 2, top: 2, child: _newTab()),
    ],
  );
}

Widget _newTab() {
  return customContainer(
    vPadding: 2,
    hPadding: 5,
    bRadius: 12,
    containerColor: const Color.fromARGB(255, 15, 119, 203),
    child: Text('NEW', style: TextStyle(fontSize: 10, color: Colors.white)),
  );
}

Widget _rowSettingsOptions({required IconData icon, required String title}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.black54),
            SizedBox(width: 20),
            Text(
              title,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        Icon(Icons.arrow_forward_ios_outlined, color: Colors.black54, size: 20),
      ],
    ),
  );
}
