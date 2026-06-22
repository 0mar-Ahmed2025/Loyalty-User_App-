// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:user_app/shared/models/activity_log_model.dart';
import 'package:user_app/shared/repos/log_repo.dart';

class LogsView extends StatelessWidget {
  const LogsView({super.key});

  @override
  Widget build(BuildContext context) {
    final LogRepo logRepo = LogRepo();

    return FutureBuilder<List<ActivityLogModel>>(
      future: logRepo.getAllLogs(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }

        final logs = snapshot.data ?? [];

        if (logs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.purple[50],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.assignment_turned_in_rounded,
                    size: 60,
                    color: Colors.purple[300],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "No activities recorded yet",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Admin actions will appear here in real-time.",
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: logs.length,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 12),
          itemBuilder: (context, index) {
            final log = logs[index]; // Firestore already ordered it descending

            final String hour = log.timestamp.hour.toString().padLeft(2, '0');
            final String minute =
                log.timestamp.minute.toString().padLeft(2, '0');

            final logStyle = _getLogStyle(log.action);

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: logStyle.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child:
                          Icon(logStyle.icon, color: logStyle.color, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            log.action,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(
                                Icons.person_outline_rounded,
                                size: 14,
                                color: Colors.purple[300],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                log.adminName,
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Spacer(),
                              Icon(
                                Icons.access_time_rounded,
                                size: 14,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "$hour:$minute",
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  _LogStyle _getLogStyle(String action) {
    final lowerAction = action.toLowerCase();
    if (lowerAction.contains('added') || lowerAction.contains('create')) {
      return _LogStyle(Icons.add_circle_outline_rounded, Colors.green[600]!);
    } else if (lowerAction.contains('deleted') ||
        lowerAction.contains('remove')) {
      return _LogStyle(Icons.delete_forever_rounded, Colors.red[600]!);
    } else if (lowerAction.contains('updated') ||
        lowerAction.contains('edit')) {
      return _LogStyle(Icons.edit_note_rounded, Colors.orange[600]!);
    }
    return _LogStyle(Icons.history_toggle_off_rounded, Colors.purple[600]!);
  }
}

class _LogStyle {
  final IconData icon;
  final Color color;
  _LogStyle(this.icon, this.color);
}
