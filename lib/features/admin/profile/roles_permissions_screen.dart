import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'edit_role_screen.dart';

class RolesPermissionsScreen extends StatefulWidget {
  const RolesPermissionsScreen({super.key});

  @override
  State<RolesPermissionsScreen> createState() => _RolesPermissionsScreenState();
}

class _RolesPermissionsScreenState extends State<RolesPermissionsScreen> {
  final List<Map<String, dynamic>> _roles = [
    {
      'title': 'Super Admin',
      'subtitle': 'Full system access',
      'badge': 'System',
      'badgeColor': const Color(0xFF10B981),
      'permissions': ['All Permissions', 'Manage Billing'],
      'userAvatars': [
        'https://i.pravatar.cc/150?u=1',
        'https://i.pravatar.cc/150?u=2',
      ],
      'userCount': '2 users',
      'isLocked': true,
    },
    {
      'title': 'Career Coach',
      'subtitle': 'Student & Session focus',
      'permissions': ['View Students', 'Edit Sessions', 'Add Feedback'],
      'userAvatars': [
        'https://i.pravatar.cc/150?u=3',
        'https://i.pravatar.cc/150?u=4',
        'https://i.pravatar.cc/150?u=5',
        'https://i.pravatar.cc/150?u=6',
      ],
      'userCount': '+3 others',
      'isLocked': false,
    },
    {
      'title': 'Content Editor',
      'subtitle': 'Services & Announcements',
      'permissions': ['Manage Services', 'Push Notifications'],
      'userAvatars': ['https://i.pravatar.cc/150?u=7'],
      'userCount': '1 user',
      'isLocked': false,
    },
    {
      'title': 'Observer',
      'subtitle': 'Read-only access',
      'permissions': ['View Dashboard', 'View Reports'],
      'userAvatars': [],
      'userCount': 'No active users',
      'isLocked': false,
    },
  ];

  void _editRole(int index) async {
    final role = _roles[index];
    if (role['isLocked'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('System roles cannot be modified')),
      );
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditRoleScreen(role: role),
      ),
    );

    if (result != null) {
      setState(() {
        _roles[index] = {
          ..._roles[index],
          'title': result['title'],
          'subtitle': result['subtitle'],
          'permissions': result['permissions'],
        };
      });
    }
  }

  void _addRole() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const EditRoleScreen(),
      ),
    );

    if (result != null) {
      setState(() {
        _roles.add({
          'title': result['title'],
          'subtitle': result['subtitle'],
          'permissions': result['permissions'],
          'badge': null,
          'badgeColor': null,
          'userAvatars': [],
          'userCount': 'New Role',
          'isLocked': false,
        });
      });
    }
  }

  void _deleteRole(int index) {
    final role = _roles[index];
    if (role['isLocked'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('System roles cannot be deleted')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Role', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to delete the "${role['title']}" role? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: GoogleFonts.inter(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _roles.removeAt(index);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Role deleted successfully')),
              );
            },
            child: Text('Delete', style: GoogleFonts.inter(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1E293B), size: 24),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Role & Permissions',
          style: GoogleFonts.poppins(
            color: const Color(0xFF1E293B),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _roles.length,
        itemBuilder: (context, index) {
          final role = _roles[index];
          return _buildRoleCard(
            index: index,
            title: role['title'],
            subtitle: role['subtitle'],
            badge: role['badge'],
            badgeColor: role['badgeColor'],
            permissionChips: List<String>.from(role['permissions']),
            userAvatars: List<String>.from(role['userAvatars']),
            userCount: role['userCount'],
            isLocked: role['isLocked'] ?? false,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addRole,
        backgroundColor: const Color(0xFFFF6F3D),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _buildRoleCard({
    required int index,
    required String title,
    required String subtitle,
    String? badge,
    Color? badgeColor,
    required List<String> permissionChips,
    required List<String> userAvatars,
    required String userCount,
    bool isLocked = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          title,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1E293B),
                          ),
                        ),
                        if (badge != null) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: (badgeColor ?? Colors.blue).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              badge,
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: badgeColor,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    Text(
                      subtitle,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              if (!isLocked)
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert_rounded, color: Color(0xFF94A3B8), size: 20),
                  onSelected: (value) {
                    if (value == 'edit') {
                      _editRole(index);
                    } else if (value == 'delete') {
                      _deleteRole(index);
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit_outlined, size: 18),
                          SizedBox(width: 8),
                          Text('Edit Role'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete_outline_rounded, size: 18, color: Colors.red),
                          SizedBox(width: 8),
                          Text('Delete Role', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                )
              else
                const Icon(Icons.lock_outline_rounded, color: Color(0xFF94A3B8), size: 18),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: permissionChips.map((chip) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  chip,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF475569),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              if (userAvatars.isNotEmpty)
                SizedBox(
                  height: 24,
                  width: (userAvatars.length * 16).toDouble() + 8,
                  child: Stack(
                    children: List.generate(userAvatars.length, (index) {
                      return Positioned(
                        left: index * 16.0,
                        child: CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 11,
                            backgroundImage: NetworkImage(userAvatars[index]),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              const SizedBox(width: 8),
              Text(
                userCount,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: const Color(0xFF94A3B8),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const Divider(height: 32, color: Color(0xFFF1F5F9)),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              isLocked ? 'Locked' : 'Edit Role',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isLocked ? const Color(0xFFFFBB38) : const Color(0xFFFF6F3D),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
