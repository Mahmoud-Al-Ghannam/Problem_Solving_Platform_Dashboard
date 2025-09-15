import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/models/users/user_model.dart';

import '../../../constants.dart';

class UserCardWidget extends StatelessWidget {
  final UserModel user;
  final void Function(UserModel user, bool newActivation)?
      onToggledUserActivation;
  final void Function(UserModel user)? onTap;

  const UserCardWidget({
    super.key,
    required this.user,
    this.onToggledUserActivation,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Colors.black,
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => onTap?.call(user),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // image
              CircleAvatar(
                radius: 40,
                backgroundImage: user.image != null
                    ? NetworkImage(user.image!) as ImageProvider
                    : AssetImage(Constants.defaultProfileImage),
                backgroundColor: Colors.grey.shade200,
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // username and role
                    Row(
                      children: [
                        Text(
                          user.username,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _roleToColor(
                              user.role,
                            ).withAlpha(51),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: _roleToColor(user.role),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            _roleToString(user.role),
                            style: TextStyle(
                              color: _roleToColor(user.role),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    // Created At
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today,
                          size: 16,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          user.createdAt.toString(),
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),

                    const SizedBox(height: 2),

                    // isActive
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: user.isActive ? Colors.green : Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          user.isActive ? 'Active' : 'Inactive',
                          style: TextStyle(
                            color: user.isActive ? Colors.green : Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              PopupMenuButton<String>(
                icon: Icon(Icons.more_vert, color: Colors.grey),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: "activation",
                    child: Text(
                      (user.isActive ? "Deactivate" : "Activate"),
                    ),
                  ),
                ],
                onSelected: (value) {
                  if (value == "activation" &&
                      onToggledUserActivation != null) {
                    onToggledUserActivation!(user, !user.isActive);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _roleToColor(UserRoles role) {
    switch (role) {
      case UserRoles.System:
        return Colors.deepPurple;
      case UserRoles.User:
        return Colors.blue;
    }
  }

  String _roleToString(UserRoles role) {
    switch (role) {
      case UserRoles.System:
        return "System";
      case UserRoles.User:
        return "User";
    }
  }
}
