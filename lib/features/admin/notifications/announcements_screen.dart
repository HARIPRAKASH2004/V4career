import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:v4career/state/announcement_provider.dart';
import 'package:v4career/features/admin/notifications/create_announcement_screen.dart';

class AnnouncementsScreen extends StatefulWidget {
  final bool isEmbedded;
  const AnnouncementsScreen({super.key, this.isEmbedded = false});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  String _activeFilter = 'All';
  bool _isSearching = false;
  final _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AnnouncementProvider>();
    final filteredAnnouncements = provider.announcements.where((a) {
      bool matchesFilter = true;
      if (_activeFilter == 'Pinned') matchesFilter = a.isPinned;
      else if (_activeFilter == 'Drafts') matchesFilter = a.isDraft;
      
      bool matchesSearch = true;
      if (_isSearching && _searchController.text.isNotEmpty) {
        matchesSearch = a.title.toLowerCase().contains(_searchController.text.toLowerCase()) || 
                      a.content.toLowerCase().contains(_searchController.text.toLowerCase());
      }
      
      return matchesFilter && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: widget.isEmbedded ? null : AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: _isSearching 
          ? TextField(
              controller: _searchController,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Search announcements...',
                border: InputBorder.none,
              ),
              onChanged: (_) => setState(() {}),
            )
          : Text(
              'Announcements',
              style: GoogleFonts.poppins(
                color: const Color(0xFF1E293B),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              decoration: BoxDecoration(
                color: _isSearching ? const Color(0xFFFF6F3D) : const Color(0xFF1E3A4B),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: Icon(_isSearching ? Icons.close : Icons.search, color: Colors.white, size: 20),
                onPressed: () {
                  setState(() {
                    if (_isSearching) {
                      _searchController.clear();
                    }
                    _isSearching = !_isSearching;
                  });
                },
              ),
            ),
          ),
        ],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1E293B), size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),

                  // Filter Chips and Archive
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          _buildFilterChip('All'),
                          _buildFilterChip('Pinned'),
                          _buildFilterChip('Drafts'),
                        ],
                      ),
                      Text(
                        'Archive',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFFF6F3D),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Announcement Cards
                  if (filteredAnnouncements.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 60),
                        child: Column(
                          children: [
                            Icon(Icons.campaign_outlined, size: 60, color: Colors.grey.shade200),
                            const SizedBox(height: 16),
                            Text(
                              'No announcements found',
                              style: GoogleFonts.inter(color: Colors.grey.shade400, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...filteredAnnouncements.map((a) => _buildAnnouncementCard(
                      id: a.id,
                      title: a.title,
                      author: a.author,
                      time: a.timeText,
                      content: a.content,
                      icon: IconData(a.iconCodePoint, fontFamily: 'MaterialIcons'),
                      iconBgColor: a.iconBgColor,
                      isPinned: a.isPinned,
                      isDraft: a.isDraft,
                      status: a.isDraft ? 'DRAFT' : 'POSTED',
                      statusColor: a.isDraft ? const Color(0xFF64748B) : const Color(0xFF10B981),
                    )),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateAnnouncementScreen()),
          );

          if (result != null && result is Map<String, dynamic>) {
            provider.addAnnouncement(Announcement(
              id: '', // Will be generated by Firestore
              title: result['title'],
              content: result['content'],
              author: 'Admin',
              timeText: result['time'] ?? 'Just now',
              createdAt: DateTime.now(),
              isPinned: result['isPinned'] ?? false,
            ));
          }
        },
        backgroundColor: const Color(0xFFFF6F3D),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }


  Widget _buildFilterChip(String label) {
    bool isSelected = _activeFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _activeFilter = label),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFF6F3D) : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : Colors.grey.shade500,
          ),
        ),
      ),
    );
  }

  Widget _buildAnnouncementCard({
    required String id,
    required String title,
    required String author,
    required String time,
    required String content,
    required IconData icon,
    required Color iconBgColor,
    Color iconColor = Colors.white,
    bool isPinned = false,
    bool isDraft = false,
    String? views,
    String? comments,
    required String status,
    required Color statusColor,
    String? footerLeft,
  }) {
    final provider = context.read<AnnouncementProvider>();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isPinned)
                      Container(
                        margin: const EdgeInsets.only(bottom: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.push_pin_rounded, color: Color(0xFF10B981), size: 12),
                            const SizedBox(width: 4),
                            Text(
                              'Pinned',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF10B981),
                              ),
                            ),
                          ],
                        ),
                      ),
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                    Text(
                      'Posted by $author • $time',
                      style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert_rounded, color: Colors.grey, size: 20),
                onSelected: (value) async {
                  if (value == 'pin') {
                    provider.togglePin(id);
                  } else if (value == 'delete') {
                    provider.removeAnnouncement(id);
                  } else if (value == 'edit') {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CreateAnnouncementScreen(
                          initialTitle: title,
                          initialContent: content,
                          initialPinned: isPinned,
                        ),
                      ),
                    );
                    if (result != null && result is Map<String, dynamic>) {
                      provider.updateAnnouncement(
                        id,
                        result['title'],
                        result['content'],
                        result['isPinned'],
                      );
                    }
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'pin',
                    child: Row(
                      children: [
                        Icon(isPinned ? Icons.push_pin_outlined : Icons.push_pin, size: 18),
                        const SizedBox(width: 8),
                        Text(isPinned ? 'Unpin' : 'Pin to top'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        const Icon(Icons.edit_outlined, size: 18),
                        const SizedBox(width: 8),
                        const Text('Edit Announcement'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        const Icon(Icons.delete_outline_rounded, size: 18, color: Colors.red),
                        const SizedBox(width: 8),
                        const Text('Delete', style: TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: const Color(0xFF475569),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (footerLeft != null)
                Row(
                  children: [
                    const Icon(Icons.person_outline_rounded, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      footerLeft,
                      style: GoogleFonts.inter(fontSize: 11, color: Colors.grey.shade500),
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.visibility_outlined, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          '${views ?? '0'} Views',
                          style: GoogleFonts.inter(fontSize: 11, color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Row(
                      children: [
                        const Icon(Icons.chat_bubble_outline_rounded, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          '${comments ?? '0'} Comments',
                          style: GoogleFonts.inter(fontSize: 11, color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                  ],
                ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
