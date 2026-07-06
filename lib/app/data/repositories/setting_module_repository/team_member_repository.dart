import '../../../../exports.dart';
import '../../models/team_member_model.dart';

class TeamMemberRepository {
  static Future<TeamMemberModel?> getAllTeamMember({required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.getTeamMember,
        queryParameters: {'businessId': id},
      );
      return TeamMemberModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createTeamMember({
    String? businessDetail,
    String? name,
    String? email,
    String? phoneNumber,
    String? role,
  }) async {
    try {
      final res = await ApiController.post(
        ApiEndpoint.createTeamMember,
        data: {
          'business': businessDetail,
          'name': name,
          'email': email,
          'mobileNumber': phoneNumber,
          'role': role,
          'isTeamMember': true
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateTeamMember({
    String? teamMemberId,
    String? businessDetail,
    String? name,
    String? email,
    String? phoneNumber,
    String? role,
  }) async {
    try {
      final res = await ApiController.patch(
        ApiEndpoint.updateTeamMember + teamMemberId!,
        data: {
          // if (businessDetail != null) 'business': businessDetail,
          if (name != null) 'name': name,
          if (email != null) 'email': email,
          if (phoneNumber != null) 'mobileNumber': phoneNumber,
          if (role != null) 'role': role,
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteTeamMember({required String id}) async {
    try {
      Response? res =
          await ApiController.delete('${ApiEndpoint.getTeamMember}/$id');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
