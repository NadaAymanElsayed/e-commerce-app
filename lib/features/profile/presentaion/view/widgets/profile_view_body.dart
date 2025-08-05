import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../manager/theme_cubit.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {

    bool notificationOnChange = true;
    final isDark = context.watch<ThemeCubit>().state;

    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios),
        title: Text('My Profile'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart_outlined)),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 50,
                    child: Icon(Icons.perm_identity,
                      size: 60,),

                  ),
                  CircleAvatar(
                      radius: 15,
                      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                      child: Icon(Icons.camera_alt_outlined,
                        size: 20,))
                ],
              ),
              Text('User Name'),
              SizedBox(height: 2,),
              Text('user'),
              SizedBox(height: 15,),
              Divider(),
              ListTile(
                leading: Icon(Icons.perm_identity),
                title: Text('Account Preferences'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.credit_card),
                title: Text('Subscription & Payment '),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.notifications_none_outlined),
                title: Text('App Notifications '),
                trailing: Switch(value: notificationOnChange, onChanged:(bool value) {
                }, ),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.dark_mode_outlined),
                title: Text('Dark Mode'),
                trailing:Switch(
                  value: isDark,
                  onChanged:(_) {
                    context.read<ThemeCubit>().toggleTheme();
                  },),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.star_border),
                title: Text('Rate Us '),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.feedback_outlined),
                title: Text('Provide Feedback '),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.logout),
                title: Text('Log Out'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: (){},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
