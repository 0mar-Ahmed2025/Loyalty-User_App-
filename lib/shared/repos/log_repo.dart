import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/activity_log_model.dart';

class LogRepo {
  final CollectionReference _logsCollection =
      FirebaseFirestore.instance.collection('logs');

  Future<void> logAction(String adminName, String action) async {
    final log = ActivityLogModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      adminName: adminName,
      action: action,
      timestamp: DateTime.now(),
    );
    await _logsCollection.doc(log.id).set(log.toJson());
  }

  Future<List<ActivityLogModel>> getAllLogs() async {
    final querySnapshot =
        await _logsCollection.orderBy('timestamp', descending: true).get();
    return querySnapshot.docs
        .map(
          (doc) => ActivityLogModel.fromJson(doc.data() as Map<String, dynamic>),
        )
        .toList();
  }
}
