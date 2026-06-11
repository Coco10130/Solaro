import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_constants.dart';
import '../../model/notification_item_model.dart';

class NotificationRemoteDatasource {
  final ApiClient apiClient;

  NotificationRemoteDatasource({required this.apiClient});

  Future<List<NotificationItemModel>> getNotifications() async {
    final response = await apiClient.get(
      ApiConstants.getNotifications,
      auth: true,
    );
    final data = response.data['data'] as List<dynamic>;

    return data
        .map(
          (json) =>
              NotificationItemModel.fromJson(json as Map<String, dynamic>),
        )
        .toList();
  }

  Future<int> getUnreadCount() async {
    final response = await apiClient.get(
      ApiConstants.getUnreadCount,
      auth: true,
    );
    return response.data['unreadCount'] as int;
  }

  Future<void> markAllAsRead() async {
    await apiClient.put(ApiConstants.markAllAsRead, auth: true);
  }

  Future<void> markAsRead(String id) async {
    await apiClient.put(ApiConstants.markAsRead(id), auth: true);
  }
}
