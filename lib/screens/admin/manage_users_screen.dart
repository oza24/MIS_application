import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../constants/app_constants.dart';
import '../../models/user.dart';
import '../../services/mock_data_service.dart';
import '../../widgets/section_banner.dart';

class ManageUsersScreen extends StatefulWidget {
  const ManageUsersScreen({super.key});

  @override
  State<ManageUsersScreen> createState() => _ManageUsersScreenState();
}

class _ManageUsersScreenState extends State<ManageUsersScreen> {
  String _searchQuery = '';
  UserRole _selectedRole = UserRole.student;

  @override
  Widget build(BuildContext context) {
    final allUsers = MockDataService.getAllMappedUsers();
    final filtered = allUsers.where((u) {
      final matchesSearch = _searchQuery.isEmpty || u.name.toLowerCase().contains(_searchQuery.toLowerCase()) || u.email.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesRole = u.role == _selectedRole;
      return matchesSearch && matchesRole;
    }).toList();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('User Management', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface, fontSize: 22, letterSpacing: -0.5)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
      ),
      body: Column(
        children: [
          // Banner & Role Filter Area
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
            child: Column(
              children: [
                SectionBanner(
                  title: "Identity & Access Control",
                  subtitle: "Manage university-wide user profiles, update credentials, and ensure system integrity through precise role-based oversight.",
                  icon: Icons.person_search_rounded,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(height: 32),
                
                // Role Filter Rail
                SizedBox(
                  height: 44,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: UserRole.values.map((role) {
                      final isSelected = _selectedRole == role;
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: ChoiceChip(
                          label: Text(role.label.toUpperCase(), style: TextStyle(color: isSelected ? Colors.white : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) setState(() => _selectedRole = role);
                          },
                          selectedColor: AppTheme.primaryColor,
                          backgroundColor: Theme.of(context).cardColor,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          side: BorderSide(color: isSelected ? AppTheme.primaryColor : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05)),
                          showCheckmark: false,
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 24),

                // Search Bar
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))],
                    border: Border.all(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05)),
                  ),
                  child: TextField(
                    style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w500),
                    decoration: InputDecoration(
                      hintText: 'Search ${_selectedRole.label.toLowerCase()} members...',
                      hintStyle: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4)),
                      prefixIcon: Icon(Icons.search_rounded, color: AppTheme.primaryColor),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    ),
                    onChanged: (val) => setState(() => _searchQuery = val),
                  ),
                ),
              ],
            ),
          ),

          // Result Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
            child: Row(
              children: [
                Text('SHOWING ${filtered.length} ${_selectedRole.label.toUpperCase()} MEMBERS', 
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              ],
            ),
          ),

          // User List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final user = filtered[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 4))],
                    border: Border.all(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05)),
                  ),
                  child: Row(
                    children: [
                      _buildAvatar(user),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.name, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w900, fontSize: 17, letterSpacing: -0.5)),
                            const SizedBox(height: 4),
                            Text(user.email, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 13, fontWeight: FontWeight.w500)),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                if (user.department.isNotEmpty)
                                  _buildModernBadge(user.department, AppTheme.primaryColor.withValues(alpha: 0.1), AppTheme.primaryColor, Icons.business_rounded),
                                if (user.className.isNotEmpty) ...[
                                  const SizedBox(width: 8),
                                  _buildModernBadge(user.className, AppTheme.successGreen.withValues(alpha: 0.1), AppTheme.successGreen, Icons.groups_rounded),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                      _buildActionMenu(context, user),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppTheme.primaryColor,
        elevation: 8,
        icon: Icon(Icons.person_add_alt_1_rounded, color: Colors.white),
        label: Text('ENROLL ${_selectedRole.label.toUpperCase()}', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1)),
      ),
    );
  }

  Widget _buildAvatar(AppUser user) {
    final color = user.role == UserRole.student ? AppTheme.primaryColor : (user.role == UserRole.faculty ? AppTheme.successGreen : AppTheme.accentGold);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: color.withValues(alpha: 0.1), width: 1.5)),
      child: CircleAvatar(
        radius: 28,
        backgroundColor: color.withValues(alpha: 0.1),
        child: Text(user.name[0], style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 20)),
      ),
    );
  }

  Widget _buildModernBadge(String text, Color bgColor, Color textColor, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          const SizedBox(width: 6),
          Text(text, style: TextStyle(color: textColor, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
        ],
      ),
    );
  }

  Widget _buildActionMenu(BuildContext context, AppUser user) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert_rounded, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.2)),
      elevation: 20,
      offset: const Offset(0, 48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      color: Theme.of(context).cardColor,
      itemBuilder: (context) => [
        _buildPopupItem(context, 'Edit Identity', Icons.edit_rounded, AppTheme.primaryColor),
        _buildPopupItem(context, 'Permissions', Icons.security_rounded, AppTheme.accentGold),
        const PopupMenuDivider(),
        _buildPopupItem(context, 'Revoke Access', Icons.person_off_rounded, AppTheme.dangerRed),
      ],
      onSelected: (val) {},
    );
  }

  PopupMenuItem<String> _buildPopupItem(BuildContext context, String text, IconData icon, Color color) {
    return PopupMenuItem(
      value: text.toLowerCase(),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 14),
          Text(text, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }
}
