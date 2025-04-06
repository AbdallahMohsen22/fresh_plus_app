import 'package:flutter/material.dart';
import 'package:new_fresh_plus/presentation/admin_screens/see_users/show_users.dart';

import '../../../core/utils/alert/firebase_constants.dart';
import '../../widget/widgets/material_widgets/default_line_widget.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';


class SeeAllUsers extends StatefulWidget {
  const SeeAllUsers({super.key});
  @override
  State<SeeAllUsers> createState() => _SeeAllUsersState();
}

class _SeeAllUsersState extends State<SeeAllUsers> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(30.0),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const Text(
                  'السعودية',
                  style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.green),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          navigateTo(
                              context, ShowUser(FirebaseConstants.gadaId));
                        },
                        child: const Text('السعوديه - جدة')),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          navigateTo(
                              context, ShowUser(FirebaseConstants.riyadId));
                        },
                        child: const Text('السعوديه - الرياض')),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          navigateTo(
                              context, ShowUser(FirebaseConstants.dammamId));
                        },
                        child: const Text('السعوديه - الدمام')),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          navigateTo(
                              context, ShowUser(FirebaseConstants.makaId));
                        },
                        child: const Text('السعوديه - مكه')),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          navigateTo(
                              context, ShowUser(FirebaseConstants.madinaId));
                        },
                        child: const Text('السعوديه - المدينة')),
                  ),
                ),

                const SizedBox(
                  height: 10.0,
                ),
                defaultLine(),
                const SizedBox(
                  height: 10.0,
                ),
                defaultLine(),
                const SizedBox(
                  height: 10.0,
                ),

                ///مصر
                const Text(
                  'مصر',
                  style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.green),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          navigateTo(
                              context, ShowUser(FirebaseConstants.cairoId));
                        },
                        child: const Text('مصر - القاهره')),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          navigateTo(
                              context, ShowUser(FirebaseConstants.alexId));
                        },
                        child: const Text('مصر - الاسكندرية')),
                  ),
                ),

                const SizedBox(
                  height: 10.0,
                ),
                defaultLine(),
                const SizedBox(
                  height: 10.0,
                ),
                defaultLine(),
                const SizedBox(
                  height: 10.0,
                ),

                ///اﻷمارات
                const Text(
                  'اﻷمارات',
                  style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.green),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          navigateTo(
                              context, ShowUser(FirebaseConstants.abuZabiId));
                        },
                        child: const Text('اﻷمارات - أبوظبي')),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          navigateTo(
                              context, ShowUser(FirebaseConstants.dubaiId));
                        },
                        child: const Text('اﻷمارات - دبي')),
                  ),
                ),

                const SizedBox(
                  height: 10.0,
                ),
                defaultLine(),
                const SizedBox(
                  height: 10.0,
                ),
                defaultLine(),
                const SizedBox(
                  height: 10.0,
                ),

                ///الكويت
                const Text(
                  'الكويت',
                  style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.green),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          navigateTo(context,
                              ShowUser(FirebaseConstants.kuwaitCityId));
                        },
                        child: const Text('الكويت - الكويت')),
                  ),
                ),

                const SizedBox(
                  height: 10.0,
                ),
                defaultLine(),
                const SizedBox(
                  height: 10.0,
                ),
                defaultLine(),
                const SizedBox(
                  height: 10.0,
                ),

                ///قطر
                const Text(
                  'قطر',
                  style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.green),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          navigateTo(
                              context, ShowUser(FirebaseConstants.eldohaId));
                        },
                        child: const Text('قطر - الدوحه')),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
