import 'package:flutter/material.dart';
import 'package:memo_book/auth/auth_gate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeContent(),
    const ProfileContent(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F2027),
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF203A43), Color(0xFF2C5364)]),
          boxShadow: [BoxShadow(color: const Color(0xFF00D4FF).withOpacity(0.1), blurRadius: 20, offset: const Offset(0, -4))],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: () => setState(() => _selectedIndex = 0),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    decoration: BoxDecoration(
                      color: _selectedIndex == 0 ? const Color(0xFF00D4FF) : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: _selectedIndex == 0 ? [BoxShadow(color: const Color(0xFF00D4FF).withOpacity(0.5), blurRadius: 15)] : [],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.home_rounded, color: _selectedIndex == 0 ? const Color(0xFF0F2027) : Colors.white70, size: 26),
                        if (_selectedIndex == 0) ...[const SizedBox(width: 8), const Text('Home', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF0F2027)))],
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => setState(() => _selectedIndex = 1),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    decoration: BoxDecoration(
                      color: _selectedIndex == 1 ? const Color(0xFF00D4FF) : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: _selectedIndex == 1 ? [BoxShadow(color: const Color(0xFF00D4FF).withOpacity(0.5), blurRadius: 15)] : [],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.person_rounded, color: _selectedIndex == 1 ? const Color(0xFF0F2027) : Colors.white70, size: 26),
                        if (_selectedIndex == 1) ...[const SizedBox(width: 8), const Text('Profile', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF0F2027)))],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  const HomeContent({Key? key}) : super(key: key);

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  String userName = 'User';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    try {
      final user = supabase.auth.currentUser;
      if (user != null) {
        final response = await supabase.from('profiles').select('name').eq('id', user.id).single();
        setState(() {
          userName = response['name'] ?? 'User';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)])),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [const Color(0xFF00D4FF).withOpacity(0.2), const Color(0xFF2C5364).withOpacity(0.3)]),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFF00D4FF).withOpacity(0.3), width: 1.5),
                  boxShadow: [BoxShadow(color: const Color(0xFF00D4FF).withOpacity(0.2), blurRadius: 30, offset: const Offset(0, 10))],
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
                            Text('Welcome Back! 👋', style: TextStyle(fontSize: 16, color: const Color(0xFF00D4FF).withOpacity(0.8), fontWeight: FontWeight.w500)),
                            const SizedBox(height: 6),
                            Text(isLoading ? 'Loading...' : userName, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 0.5)),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: const Color(0xFF00D4FF).withOpacity(0.15), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFF00D4FF).withOpacity(0.3))),
                          child: const Icon(Icons.notifications_outlined, color: Color(0xFF00D4FF), size: 24),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(children: [Expanded(child: _buildStatCard('156', 'Total Memos', Icons.receipt_long, const Color(0xFF00D4FF))), const SizedBox(width: 12), Expanded(child: _buildStatCard('23', 'This Month', Icons.calendar_today, const Color(0xFF10B981)))]),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(width: 4, height: 24, decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF00D4FF), Color(0xFF0099CC)]), borderRadius: BorderRadius.circular(2), boxShadow: [BoxShadow(color: const Color(0xFF00D4FF).withOpacity(0.5), blurRadius: 10)])),
                        const SizedBox(width: 12),
                        const Text('Quick Actions', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 1.8,
                      children: [
                        _buildNeonActionCard('Create\nMemo', const Color(0xFF00D4FF), Icons.add_circle_outline),
                        _buildNeonActionCard('View\nMemos', const Color(0xFF8B5CF6), Icons.list_alt),
                        _buildNeonActionCard('Search\nMemos', const Color(0xFFEC4899), Icons.search),
                        _buildNeonActionCard('Reports', const Color(0xFFF59E0B), Icons.assessment),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(width: 4, height: 24, decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF00D4FF), Color(0xFF0099CC)]), borderRadius: BorderRadius.circular(2), boxShadow: [BoxShadow(color: const Color(0xFF00D4FF).withOpacity(0.5), blurRadius: 10)])),
                            const SizedBox(width: 12),
                            const Text('Recent Activity', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
                          ],
                        ),
                        TextButton(onPressed: () {}, child: const Row(children: [Text('View All', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF00D4FF))), SizedBox(width: 4), Icon(Icons.arrow_forward_ios, size: 14, color: Color(0xFF00D4FF))])),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildDarkActivityItem('INV-2024-001', 'Office Supplies Purchase', '₹2,450', '2 hours ago', const Color(0xFF10B981), Icons.shopping_bag),
                    _buildDarkActivityItem('INV-2024-002', 'Computer Hardware', '₹1,580', '3 hours ago', const Color(0xFF00D4FF), Icons.computer),
                    _buildDarkActivityItem('INV-2024-003', 'Stationery Items', '₹890', 'Yesterday', const Color(0xFFF59E0B), Icons.edit),
                    _buildDarkActivityItem('INV-2024-004', 'Office Furniture', '₹32,500', '2 days ago', const Color(0xFF8B5CF6), Icons.chair),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [color.withOpacity(0.15), const Color(0xFF2C5364).withOpacity(0.2)]), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.3)), boxShadow: [BoxShadow(color: color.withOpacity(0.15), blurRadius: 15, offset: const Offset(0, 5))]),
      child: Column(
        children: [
          Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]), borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: color.withOpacity(0.5), blurRadius: 15)]), child: Icon(icon, color: Colors.white, size: 28)),
          const SizedBox(height: 12),
          Text(value, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(color: color, blurRadius: 15)])),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.6), fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildNeonActionCard(String label, Color color, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color.withOpacity(0.2), const Color(0xFF2C5364).withOpacity(0.3)]
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.4), width: 1.5),
        boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$label clicked!'), backgroundColor: color, duration: const Duration(seconds: 1))
          ),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [color, color.withOpacity(0.6)]),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [BoxShadow(color: color.withOpacity(0.5), blurRadius: 12)],
                  ),
                  child: Icon(icon, color: Colors.white, size: 18),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDarkActivityItem(String id, String title, String amount, String time, Color color, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(gradient: LinearGradient(colors: [const Color(0xFF203A43).withOpacity(0.6), const Color(0xFF2C5364).withOpacity(0.4)]), borderRadius: BorderRadius.circular(16), border: Border.all(color: color.withOpacity(0.3), width: 1), boxShadow: [BoxShadow(color: color.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))]),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(gradient: LinearGradient(colors: [color, color.withOpacity(0.6)]), borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: color.withOpacity(0.4), blurRadius: 10)]), child: Icon(icon, color: Colors.white, size: 24)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 4),
                Row(children: [Text(id, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.5))), Container(margin: const EdgeInsets.symmetric(horizontal: 8), width: 4, height: 4, decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), shape: BoxShape.circle)), Text(time, style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.5)))]),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(color: Color(0xFF00D4FF), blurRadius: 10)])),
              const SizedBox(height: 4),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(gradient: LinearGradient(colors: [color, color.withOpacity(0.6)]), borderRadius: BorderRadius.circular(6), boxShadow: [BoxShadow(color: color.withOpacity(0.4), blurRadius: 8)]), child: const Text('PAID', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.white))),
            ],
          ),
        ],
      ),
    );
  }
}

class ProfileContent extends StatefulWidget {
  const ProfileContent({Key? key}) : super(key: key);

  @override
  State<ProfileContent> createState() => _ProfileContentState();
}

class _ProfileContentState extends State<ProfileContent> {
  Map<String, dynamic>? userData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final user = supabase.auth.currentUser;
      if (user != null) {
        final response = await supabase.from('profiles').select().eq('id', user.id).single();
        setState(() {
          userData = response;
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  String _getInitials(String? name) {
    if (name == null || name.isEmpty) return 'U';
    final names = name.split(' ');
    if (names.length >= 2) return '${names[0][0]}${names[1][0]}'.toUpperCase();
    return name.substring(0, 1).toUpperCase();
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return 'Not available';
    try {
      final date = DateTime.parse(dateStr);
      final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      return '${months[date.month - 1]} ${date.day}, ${date.year}';
    } catch (e) {
      return 'Not available';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)])), child: const Center(child: CircularProgressIndicator(color: Color(0xFF00D4FF))));
    }

    final name = userData?['name'] ?? 'User';
    final email = userData?['email'] ?? 'No email';
    final phone = userData?['phone'] ?? 'Not provided';
    final businessName = userData?['business_name'] ?? 'Not provided';
    final address = userData?['address'] ?? 'Not provided';
    final createdAt = userData?['created_at'];

    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)])),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Container(width: 120, height: 120, decoration: BoxDecoration(shape: BoxShape.circle, gradient: const LinearGradient(colors: [Color(0xFF00D4FF), Color(0xFF0099CC)]), boxShadow: [BoxShadow(color: const Color(0xFF00D4FF).withOpacity(0.5), blurRadius: 30, offset: const Offset(0, 8))]), child: Center(child: Text(_getInitials(name), style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: Colors.white)))),
                const SizedBox(height: 20),
                Text(name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white)),
                const SizedBox(height: 8),
                Text(email, style: TextStyle(fontSize: 15, color: Colors.white.withOpacity(0.6))),
                const SizedBox(height: 30),
                _buildInfoCard(Icons.phone, 'Phone', phone),
                _buildInfoCard(Icons.business, 'Business Name', businessName),
                _buildInfoCard(Icons.location_on, 'Address', address),
                _buildInfoCard(Icons.calendar_today, 'Member Since', _formatDate(createdAt)),
                const SizedBox(height: 20),
                _buildProfileOption(context, Icons.person_outline, 'Edit Profile', 'Update your personal information'),
                _buildProfileOption(context, Icons.settings_outlined, 'Settings', 'App preferences and configurations'),
                _buildProfileOption(context, Icons.security_outlined, 'Security', 'Password and security settings'),
                _buildProfileOption(context, Icons.help_outline, 'Help & Support', 'Get help and contact support'),
                _buildProfileOption(context, Icons.info_outline, 'About', 'App version and information'),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () => _showLogoutDialog(context),
                  child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 16), decoration: BoxDecoration(gradient: LinearGradient(colors: [const Color(0xFFEF4444).withOpacity(0.2), const Color(0xFFDC2626).withOpacity(0.2)]), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.4))), child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.logout, color: Color(0xFFEF4444)), SizedBox(width: 12), Text('Logout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFFEF4444)))])),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(gradient: LinearGradient(colors: [const Color(0xFF203A43).withOpacity(0.6), const Color(0xFF2C5364).withOpacity(0.4)]), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFF00D4FF).withOpacity(0.2))),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(gradient: LinearGradient(colors: [const Color(0xFF00D4FF).withOpacity(0.3), const Color(0xFF0099CC).withOpacity(0.2)]), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: const Color(0xFF00D4FF), size: 24)),
          const SizedBox(width: 16),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.5), fontWeight: FontWeight.w600)), const SizedBox(height: 4), Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white))])),
        ],
      ),
    );
  }

  Widget _buildProfileOption(BuildContext context, IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(gradient: LinearGradient(colors: [const Color(0xFF203A43).withOpacity(0.6), const Color(0xFF2C5364).withOpacity(0.4)]), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFF00D4FF).withOpacity(0.2)), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 2))]),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(gradient: LinearGradient(colors: [const Color(0xFF00D4FF).withOpacity(0.3), const Color(0xFF0099CC).withOpacity(0.2)]), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: const Color(0xFF00D4FF), size: 24)),
          const SizedBox(width: 16),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)), const SizedBox(height: 4), Text(subtitle, style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.5)))])),
          Icon(Icons.chevron_right, color: Colors.white.withOpacity(0.3)),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF203A43),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: const Color(0xFF00D4FF).withOpacity(0.3))),
        title: const Text('Logout', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to logout?', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                await supabase.auth.signOut();
                if (dialogContext.mounted) Navigator.pop(dialogContext);
                if (context.mounted) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const AuthGate()),
                        (route) => false,
                  );
                }
              } catch (e) {
                if (dialogContext.mounted) Navigator.pop(dialogContext);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Error: $e'),
                      backgroundColor: const Color(0xFFEF4444),
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}