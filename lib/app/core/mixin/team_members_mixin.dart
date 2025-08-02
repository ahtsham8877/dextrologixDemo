// import 'dart:convert';

// import 'package:get/get.dart';
// import 'package:hris_system/domain/repository/home_repository.dart';
// import 'package:hris_system/presentation/model/attendance_summary_model.dart';
// import 'package:hris_system/presentation/model/work_log_summary_model.dart';

// import '../../../presentation/global_widget/custom_snackbar.dart';
// import '../../../presentation/model/team_members_model.dart';

// mixin TeamMembersMixin {
//   final isLoading = false.obs;
//   final loading = false.obs;
//   final summaryLoading = false.obs;
//   final teamMembers = <TeamMember>[].obs;
//   final attSummary = <AttSummary>[].obs;
//   final workLogSummary = <WlSummary>[].obs;

//   Future<void> fetchData() async {
//     try {
//       await Future.wait([
//         fetchTeamMembers(),
//         fetchAttendanceSummary(),
//         fetchWorkLogSummary()
//       ]);
//     } catch (e) {
//       print("Error: $e");
//     } finally {}
//   }

//   Future fetchTeamMembers() async {
//     try {
//       isLoading.value = true;
//       await HomeRepository.instance.fetchTeamMembers().then((value) {
//         if (value != null) {
//           final resStr = jsonDecode(value);
//           if (resStr['success'] && resStr['statusCode'] == 200) {
//             teamMembers.clear();
//             for (var k in resStr['data']['teamMember']) {
//               teamMembers.add(TeamMember.fromJson(k));
//             }
//             print("Length of team members ${teamMembers.length}");
//           } else {
//             failedSnackBar(title: "Error!", message: "${resStr['message']}");
//           }
//         }
//       });
//     } catch (err) {
//       print("Exception while fetch team members $err");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future fetchAttendanceSummary() async {
//     try {
//       loading.value = true;
//       // attSummary.clear();
//       await HomeRepository.instance.fetchAttendanceSummary().then((value) {
//         if (value != null) {
//           final resStr = jsonDecode(value);
//           if (resStr['success'] && resStr['statusCode'] == 200) {
//             for (var k in resStr['data']['attSummary']) {
//               attSummary.add(AttSummary.fromJson(k));
//             }
//             print("Length of attSummary ${attSummary.length}");
//           } else {
//             failedSnackBar(title: "Error!", message: "${resStr['message']}");
//           }
//         }
//       });
//     } catch (err) {
//       print("Exception in attendance summary $err");
//     } finally {
//       loading.value = false;
//     }
//   }

//   Future fetchWorkLogSummary() async {
//     try {
//       summaryLoading.value = true;
//       await HomeRepository.instance.fetchWorkLogSummary().then((value) {
//         if (value != null) {
//           final resStr = jsonDecode(value);
//           if (resStr['success'] && resStr['statusCode'] == 200) {
//             // attSummary.clear();
//             for (var k in resStr['data']['wlSummary']) {
//               workLogSummary.add(WlSummary.fromJson(k));
//             }
//             print("Length of workLogSummary ${workLogSummary.length}");
//           } else {
//             failedSnackBar(title: "Error!", message: "${resStr['message']}");
//           }
//         }
//       });
//     } catch (err) {
//       print("Exception in Work log summary $err");
//     } finally {
//       summaryLoading.value = false;
//     }
//   }
// }
