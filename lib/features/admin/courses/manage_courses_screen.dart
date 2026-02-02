import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../state/service_provider.dart';

class AdminServicesScreen extends StatefulWidget {
  final bool isEmbedded;
  const AdminServicesScreen({super.key, this.isEmbedded = false});

  @override
  State<AdminServicesScreen> createState() => _AdminServicesScreenState();
}

class _AdminServicesScreenState extends State<AdminServicesScreen> {
  int _activeTopTab = 0; // 0: Services List, 1: Service Detail
  int _activeStatusFilter = 0; // 0: Active, 1: Draft, 2: Archived
  String _searchQuery = '';
  Service? _selectedService;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _studentsController = TextEditingController();
  final TextEditingController _ratingController = TextEditingController();
  String _selectedCategory = 'Career foundation';
  String _selectedStatus = 'Active';
  bool _showOnApp = true;
  bool _allowSelfEnrolment = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _studentsController.dispose();
    _ratingController.dispose();
    super.dispose();
  }

  void _loadService(Service service) {
    setState(() {
      _selectedService = service;
      _nameController.text = service.title;
      _descController.text = service.description;
      _studentsController.text = service.activeStudents;
      _ratingController.text = service.rating;
      _selectedCategory = service.category;
      _selectedStatus = service.status;
      _showOnApp = service.showOnApp;
      _allowSelfEnrolment = service.allowSelfEnrolment;
      _activeTopTab = 1;
    });
  }

  void _saveService() {
    if (_selectedService == null) return;

    final updated = _selectedService!.copyWith(
      title: _nameController.text,
      description: _descController.text,
      activeStudents: _studentsController.text,
      rating: _ratingController.text,
      category: _selectedCategory,
      status: _selectedStatus,
      showOnApp: _showOnApp,
      allowSelfEnrolment: _allowSelfEnrolment,
    );

    context.read<ServiceProvider>().updateService(updated);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Service updated successfully')),
    );
    setState(() => _activeTopTab = 0);
  }

  @override
  Widget build(BuildContext context) {
    final serviceProvider = context.watch<ServiceProvider>();
    final List<Service> allServices = serviceProvider.services;

    final filteredServices = allServices.where((s) {
      final matchesSearch = s.title.toLowerCase().contains(_searchQuery.toLowerCase());
      final statusMap = {0: 'Active', 1: 'Draft', 2: 'Archived'};
      final matchesStatus = s.status == statusMap[_activeStatusFilter];
      return matchesSearch && matchesStatus;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: widget.isEmbedded
            ? null
            : IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 18),
                onPressed: () {
                  if (_activeTopTab == 1) {
                    setState(() => _activeTopTab = 0);
                  } else {
                    Navigator.pop(context);
                  }
                },
              ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _activeTopTab == 0 ? 'Services' : 'Edit Service',
              style: const TextStyle(color: Color(0xFF1E293B), fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              _activeTopTab == 0 ? 'Manage all student-facing services' : 'Configure service settings and visibility',
              style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Toggle Tabs
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  _buildTopTab('Services List', 0),
                  _buildTopTab('Service Detail', 1),
                ],
              ),
            ),
            const SizedBox(height: 24),

            if (_activeTopTab == 0) ...[
              _buildListView(allServices, filteredServices),
            ] else if (_selectedService != null) ...[
              _buildDetailView(),
            ] else ...[
              const Center(child: Padding(
                padding: EdgeInsets.all(40.0),
                child: Text('Select a service from the list to view details'),
              )),
            ],
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildListView(List<Service> all, List<Service> filtered) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('All Services', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
              const SizedBox(height: 4),
              Text(
                '${all.where((s) => s.status == 'Active').length} active • ${all.where((s) => s.status == 'Draft').length} drafts • ${all.where((s) => s.status == 'Archived').length} archived',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildStatusFilter('Active', 0),
                  const SizedBox(width: 8),
                  _buildStatusFilter('Draft', 1),
                  const SizedBox(width: 8),
                  _buildStatusFilter('Archived', 2),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(8)),
                      child: TextField(
                        onChanged: (val) => setState(() => _searchQuery = val),
                        decoration: const InputDecoration(
                          hintText: 'Search services',
                          hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
                          prefixIcon: Icon(Icons.search, size: 18, color: Colors.grey),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200), borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.tune_rounded, size: 18, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ...filtered.map((service) => _buildServiceCard(service)).toList(),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              // Add simple placeholder service for demo
              context.read<ServiceProvider>().addService(Service(
                id: 'SERV-NEW',
                title: 'New Coaching',
                category: 'Development',
                stats: 'New',
                updated: 'Just now',
                status: 'Draft',
                iconCodePoint: Icons.school_outlined.codePoint,
                colorValue: const Color(0xFF1E293B).value,
              ));
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('New draft service added')));
            },
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add new service', style: TextStyle(fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6F3D),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 0,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailView() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Service details', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                  const SizedBox(height: 4),
                  Text('View, add or edit service configuration', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFF0EA5E9), borderRadius: BorderRadius.circular(8)),
                child: const Text('Edit Mode', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildInputField('Service name', _nameController),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildDropdownField('Category', _selectedCategory, ['Career foundation', 'Interview readiness', 'Pathway planning tool', 'Development'], (val) => setState(() => _selectedCategory = val!))),
              const SizedBox(width: 16),
              Expanded(child: _buildDropdownField('Status', _selectedStatus, ['Active', 'Draft', 'Archived'], (val) => setState(() => _selectedStatus = val!))),
            ],
          ),
          const SizedBox(height: 16),
          _buildInputField('Description', _descController, maxLines: 4),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildInputField('Active students', _studentsController)),
              const SizedBox(width: 16),
              Expanded(child: _buildInputField('Avg. rating', _ratingController, suffixIcon: Icons.star_border_rounded)),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Visibility', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
          const SizedBox(height: 12),
          _buildSwitchTile('Show on student app', 'Make this service discoverable to eligible students', _showOnApp, (val) => setState(() => _showOnApp = val)),
          _buildSwitchTile('Allow self-enrolment', 'Students can request access without admin assignment', _allowSelfEnrolment, (val) => setState(() => _allowSelfEnrolment = val)),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    context.read<ServiceProvider>().archiveService(_selectedService!.id);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Service archived')));
                    setState(() => _activeTopTab = 0);
                  },
                  icon: const Icon(Icons.archive_outlined, size: 18),
                  label: const Text('Archive'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.grey.shade600,
                    side: BorderSide(color: Colors.grey.shade200),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _saveService,
                  icon: const Icon(Icons.save_outlined, size: 18),
                  label: const Text('Save changes'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6F3D),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopTab(String label, int index) {
    bool isSelected = _activeTopTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeTopTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFF6F3D) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : Colors.grey.shade500),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusFilter(String label, int index) {
    bool isSelected = _activeStatusFilter == index;
    return GestureDetector(
      onTap: () => setState(() => _activeStatusFilter = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : Colors.grey.shade600),
        ),
      ),
    );
  }

  Widget _buildServiceCard(Service service) {
    return GestureDetector(
      onTap: () => _loadService(service),
      child: Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Color(service.colorValue).withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                IconData(service.iconCodePoint, fontFamily: 'MaterialIcons'),
                color: Color(service.colorValue),
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(service.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: service.status == 'Active' ? const Color(0xFF10B981).withOpacity(0.1) : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          service.status,
                          style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: service.status == 'Active' ? const Color(0xFF10B981) : Colors.grey.shade600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text('${service.category} • ${service.stats}', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Updated ${service.updated}', style: TextStyle(fontSize: 10, color: Colors.grey.shade400)),
                      const Row(
                        children: [
                          Text('Edit', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFFF6F3D))),
                          SizedBox(width: 4),
                          Icon(Icons.chevron_right_rounded, size: 14, color: Color(0xFFFF6F3D)),
                        ],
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
  }

  Widget _buildInputField(String label, TextEditingController controller, {int maxLines = 1, IconData? suffixIcon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade500, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(8)),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF1E293B)),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              suffixIcon: suffixIcon != null ? Icon(suffixIcon, size: 18, color: const Color(0xFF0EA5E9)) : null,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label, String value, List<String> items, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade500, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(8)),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey, size: 20),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF1E293B)),
              items: items.map((String item) {
                return DropdownMenuItem<String>(value: item, child: Text(item));
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10)),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                  const SizedBox(height: 2),
                  Text(subtitle, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: const Color(0xFFFF6F3D),
              activeTrackColor: const Color(0xFFFF6F3D).withOpacity(0.2),
            ),
          ],
        ),
      ),
    );
  }
}
