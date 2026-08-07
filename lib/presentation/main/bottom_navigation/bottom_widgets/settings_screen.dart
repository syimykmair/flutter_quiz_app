import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/data/database/app_database.dart';

@RoutePage()
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final AppDatabase database = AppDatabase();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Padding(
              padding: EdgeInsets.all(24),

              child: Text(
                'Settings',

                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),

            settingsItem(
              context,

              title: 'Share this app',

              onTap: () {
                print('Share clicked');
              },
            ),

            settingsItem(
              context,

              title: 'Rate us',

              onTap: () {
                print('Rate clicked');
              },
            ),

            settingsItem(
              context,

              title: 'Leave feedback',

              onTap: () {
                print('Feedback clicked');
              },
            ),

            settingsItem(
              context,

              title: 'Clear history',



              onTap: () {
                showDialog(
                  context: context,

                  builder: (context) {
                    return AlertDialog(
                      title: const Text('Clear history?'),

                      content: const Text('All quiz history will be deleted.'),

                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: const Text('Cancel'),
                        ),

                        TextButton(
                          onPressed: () async {
                            Navigator.pop(context);

                            await database.clearHistory();

                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('History cleared'),
                                ),
                              );
                            }
                          },

                          child: const Text('Clear'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),

            const Spacer(),

            Center(
              child: Text(
                'v1.0.0',

                style: TextStyle(color: Colors.grey.shade400),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget settingsItem(
    BuildContext context, {

    required String title,

    required VoidCallback onTap,

    Color color = Colors.black,
  }) {
    return InkWell(
      onTap: onTap,

      child: Container(
        height: 70,

        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
        ),

        padding: const EdgeInsets.symmetric(horizontal: 24),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Text(title, style: TextStyle(fontSize: 18, color: color)),

            const Icon(Icons.chevron_right, color: Color(0xFFBE52F2)),
          ],
        ),
      ),
    );
  }
}
