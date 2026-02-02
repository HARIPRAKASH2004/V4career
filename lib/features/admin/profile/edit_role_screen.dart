import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EditRoleScreen extends StatefulWidget {
  final Map<String, dynamic>? role;
  const EditRoleScreen({super.key, this.role});

  @override
  State<EditRoleScreen> createState() => _EditRoleScreenState();
}

class _EditRoleScreenState extends State<EditRoleScreen> {
  late TextEditingController _titleController;
  late TextEditingController _subtitleController;
  late List<String> _selectedPermissions;

  final List<String> _allPermissions = [
    'View Dashboard',
    'View Reports',
    'Manage Billing',
    'View Students',
    'Edit Sessions',
    'Add Feedback',
    'Manage Services',
    'Push Notifications',
    'All Permissions',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.role?['title'] ?? '');
    _subtitleController = TextEditingController(text: widget.role?['subtitle'] ?? '');
    _selectedPermissions = List<String>.from(widget.role?['permissions'] ?? []);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _subtitleController.dispose();
    super.dispose();
  }

  void _togglePermission(String permission) {
    setState(() {
      if (_selectedPermissions.contains(permission)) {
        _selectedPermissions.remove(permission);
      } else {
        _selectedPermissions.add(permission);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF1E293B)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.role == null ? 'Create New Role' : 'Edit Role',
          style: GoogleFonts.poppins(
            color: const Color(0xFF1E293B),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (_titleController.text.isNotEmpty) {
                Navigator.pop(context, {
                  'title': _titleController.text,
                  'subtitle': _subtitleController.text,
                  'permissions': _selectedPermissions,
                });
              }
            },
            child: Text(
              'Save',
              style: GoogleFonts.inter(
                color: const Color(0xFFFF6F3D),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Role Details',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Role Title',
                hintText: 'e.g. Content Manager',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _subtitleController,
              decoration: InputDecoration(
                labelText: 'Description',
                hintText: 'e.g. Manages blog and sessions',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Permissions',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _allPermissions.map((permission) {
                final isSelected = _selectedPermissions.contains(permission);
                return GestureDetector(
                  onTap: () => _togglePermission(permission),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFFFF6F3D) : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? const Color(0xFFFF6F3D) : Colors.transparent,
                      ),
                    ),
                    child: Text(
                      permission,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : const Color(0xFF475569),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
