import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/helper_methods.dart';
import 'package:problem_solving_dashboard/models/statistics/user_statistics_model.dart';
import 'package:problem_solving_dashboard/models/users/user_model.dart';
import 'package:problem_solving_dashboard/ui/widgets/users/change_password_widget.dart';

import '../../../constants.dart';

class ProfileUserCardWidget extends StatelessWidget {
  final UserModel user;
  final UserStatisticsModel userStatistics;
  final Function()? onEditImage, onClearImage;
  final bool showChangePasswordSection;

  const ProfileUserCardWidget({
    super.key,
    required this.user,
    this.onEditImage,
    this.onClearImage,
    required this.userStatistics,
    this.showChangePasswordSection = false,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: Card(
        elevation: 5,
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 16),
                _buildImageProfile(),
                SizedBox(height: 8),
                Text(
                  user.userID.toString(),
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  user.username,
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 4),
                Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.green.shade400,
                  ),
                  child: Text(
                    user.role.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Creation Date:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(formatDateTime(user.createdAt, "YYYY-MM-dd")),
                  ],
                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Activation:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    user.isActive
                        ? Text("Active", style: TextStyle(color: Colors.green))
                        : Text("Inactive", style: TextStyle(color: Colors.red)),
                  ],
                ),
                SizedBox(height: 32),
                Wrap(
                  children: [
                    Expanded(
                      child: _buildStatisticItem(
                        "Problems Added",
                        userStatistics.numberOfCreatedProblem.toString(),
                      ),
                    ),
                    Expanded(
                      child: _buildStatisticItem(
                        "Problems Solved",
                        userStatistics.numberOfSolvedProblem.toString(),
                      ),
                    ),
                    Expanded(
                      child: _buildStatisticItem(
                        "Total Submissions",
                        userStatistics.numberOfSubmissions.toString(),
                      ),
                    ),
                    Expanded(
                      child: _buildStatisticItem(
                        "Acceptance Rate",
                        "${(userStatistics.acceptanceRate * 100).round()}%",
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                if (showChangePasswordSection)
                  ExpansionTile(
                    title: Text("Change Password"),
                    children: [ChangePasswordWidget()],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageProfile() {
    return Column(
      children: [
        CircleAvatar(
          radius: 65,
          backgroundColor: Colors.blue,
          child: CircleAvatar(
            radius: 60,
            backgroundColor: Colors.lightBlue.shade100,
            backgroundImage: user.image == null
                ? AssetImage(Constants.defaultProfileImage) as ImageProvider
                : NetworkImage(user.image!),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (onEditImage != null)
              IconButton(icon: Icon(Icons.edit), onPressed: onEditImage),
            if (onClearImage != null)
              IconButton(icon: Icon(Icons.clear), onPressed: onClearImage),
          ],
        ),
      ],
    );
  }

  Widget _buildStatisticItem(String title, String value) {
    return Card(
      color: Colors.blueGrey.shade50,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              value,
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(title, style: TextStyle(fontSize: 10), softWrap: true),
          ],
        ),
      ),
    );
  }
}
