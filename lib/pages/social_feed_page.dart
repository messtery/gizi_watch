import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SocialFeedPage extends StatefulWidget {
  const SocialFeedPage({super.key});

  @override
  State<SocialFeedPage> createState() => _SocialFeedPageState();
}

class _SocialFeedPageState extends State<SocialFeedPage> {
  // Design Tokens
  static const Color primaryColor = Color(0xFF2F5D3A);
  static const Color primaryLight = Color(0xFFEAF0EC);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color borderColor = Color(0xFFE5E7EB);

  // Default aktif pada index 2 (Community)
  int _currentNavIndex = 2;

  final List<Widget> _pages = const [
    _PlaceholderTabPage(
      title: 'Home',
      subtitle:
          'Ringkasan target kalori harian, makronutrisi, dan progres kesehatanmu.',
      icon: Icons.home_rounded,
    ),
    _PlaceholderTabPage(
      title: 'Food Diary',
      subtitle:
          'Catat asupan makanan harian, jadwal makan, dan konsumsi air putih.',
      icon: Icons.menu_book_rounded,
    ),
    _CommunityFeedView(),
    _PlaceholderTabPage(
      title: 'Other',
      subtitle:
          'Kelola profil fisiologis, target nutrisi, pengingat, dan pengaturan aplikasi.',
      icon: Icons.grid_view_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(
        index: _currentNavIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: borderColor, width: 1),
          ),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            backgroundColor: Colors.white,
            elevation: 0,
            height: 68,
            indicatorColor: primaryLight,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            iconTheme: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return const IconThemeData(color: primaryColor, size: 24);
              }
              return const IconThemeData(color: textSecondary, size: 23);
            }),
            labelTextStyle: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: primaryColor,
                );
              }
              return GoogleFonts.plusJakartaSans(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: textSecondary,
              );
            }),
          ),
          child: NavigationBar(
            selectedIndex: _currentNavIndex,
            onDestinationSelected: (index) {
              setState(() {
                _currentNavIndex = index;
              });
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.menu_book_outlined),
                selectedIcon: Icon(Icons.menu_book_rounded),
                label: 'Diary',
              ),
              NavigationDestination(
                icon: Icon(Icons.people_outline_rounded),
                selectedIcon: Icon(Icons.people_rounded),
                label: 'Community',
              ),
              NavigationDestination(
                icon: Icon(Icons.grid_view_outlined),
                selectedIcon: Icon(Icons.grid_view_rounded),
                label: 'Other',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// PLACEHOLDER TAB PAGES (HOME, DIARY, OTHER)
// ============================================================================

class _PlaceholderTabPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _PlaceholderTabPage({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  static const Color primaryColor = Color(0xFF2F5D3A);
  static const Color textPrimary = Color(0xFF1C1F1A);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color warmSurface = Color(0xFFF6F3EC);
  static const Color borderColor = Color(0xFFE5E7EB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        surfaceTintColor: Colors.white,
        title: Text(
          title,
          style: GoogleFonts.fraunces(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: textPrimary,
            letterSpacing: -0.5,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: borderColor),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(22),
                decoration: const BoxDecoration(
                  color: warmSurface,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 40,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '$title Page',
                style: GoogleFonts.fraunces(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  height: 1.5,
                  color: textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// COMMUNITY FEED VIEW (SOCIAL FEED)
// ============================================================================

class _CommunityFeedView extends StatefulWidget {
  const _CommunityFeedView();

  @override
  State<_CommunityFeedView> createState() => _CommunityFeedViewState();
}

class _CommunityFeedViewState extends State<_CommunityFeedView>
    with SingleTickerProviderStateMixin {
  static const Color primaryColor = Color(0xFF2F5D3A);
  static const Color primaryLight = Color(0xFFEAF0EC);
  static const Color textPrimary = Color(0xFF1C1F1A);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color warmSurface = Color(0xFFF6F3EC);
  static const Color borderColor = Color(0xFFE5E7EB);

  late TabController _tabController;
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Meals',
    'Recipes',
    'Tips',
    'Progress',
  ];

  late List<SocialPost> _posts;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {});
      }
    });

    _posts = [
      SocialPost(
        id: '1',
        userName: 'Nadia Putri',
        userHandle: '@nadiaputri',
        userAvatar:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&q=80',
        timeAgo: '18m ago',
        category: 'Meals',
        isFollowing: true,
        caption:
            'Post-workout lunch bowl! Grilled salmon with quinoa, edamame, avocado, and sesame dressing. Super filling and keeps my energy steady all afternoon.',
        imageUrl:
            'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&q=80',
        nutrition: NutritionSummary(
          calories: 540,
          protein: 38,
          carbs: 42,
          fat: 22,
        ),
        likesCount: 48,
        isLiked: true,
        comments: [
          PostComment(
            userName: 'Raka Pratama',
            avatarUrl:
                'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
            text:
                'Macro-nya pas banget buat habis latihan beban! Dressing wijennya bikin sendiri?',
            timeAgo: '12m ago',
          ),
          PostComment(
            userName: 'Nadia Putri',
            avatarUrl:
                'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&q=80',
            text:
                'Iyaa pakai roasted sesame oil, kecap asin low sodium, sama perasan jeruk nipis sedikit.',
            timeAgo: '8m ago',
          ),
        ],
      ),
      SocialPost(
        id: '2',
        userName: 'Dimas Arya',
        userHandle: '@dimas.fit',
        userAvatar:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&q=80',
        timeAgo: '1h ago',
        category: 'Recipes',
        isFollowing: false,
        caption:
            'Overnight chia & rolled oats dengan topping blueberry segar dan almond panggang. Siapin malamnya 5 menit, paginya tinggal ambil dari kulkas.',
        imageUrl:
            'https://images.unsplash.com/photo-1517673132405-a56a62b18caf?w=800&q=80',
        nutrition: NutritionSummary(
          calories: 385,
          protein: 16,
          carbs: 51,
          fat: 13,
        ),
        likesCount: 112,
        isLiked: false,
        comments: [
          PostComment(
            userName: 'Sari Wulandari',
            avatarUrl:
                'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&q=80',
            text: 'Penyelamat sarapan pas buru-buru berangkat kerja!',
            timeAgo: '45m ago',
          ),
        ],
      ),
      SocialPost(
        id: '3',
        userName: 'Dr. Clara Wijaya',
        userHandle: '@claragizi',
        userAvatar:
            'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=200&q=80',
        timeAgo: '3h ago',
        category: 'Tips',
        isFollowing: true,
        caption:
            'Tips cepat mengontrol lonjakan gula darah setelah makan: mulai santap sayuran berserat terlebih dahulu, lanjutkan dengan sumber protein & lemak sehat, baru konsumsi karbohidrat kompleks di akhir.',
        likesCount: 234,
        isLiked: false,
        comments: [
          PostComment(
            userName: 'Bima Sakti',
            avatarUrl:
                'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200&q=80',
            text:
                'Sudah coba metode meal sequencing ini 2 minggu, beneran nggak gampang ngantuk habis makan siang.',
            timeAgo: '2h ago',
          ),
        ],
      ),
      SocialPost(
        id: '4',
        userName: 'Raka Pratama',
        userHandle: '@rakapratama',
        userAvatar:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
        timeAgo: '5h ago',
        category: 'Progress',
        isFollowing: false,
        caption:
            'Konsisten hit target protein harian 130g selama 30 hari berturut-turut tanpa skip tracking! Ternyata kunci utamanya bukan diet ketat, tapi meal prep yang realistis.',
        imageUrl:
            'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=800&q=80',
        nutrition: NutritionSummary(
          calories: 2150,
          protein: 138,
          carbs: 210,
          fat: 68,
        ),
        likesCount: 89,
        isLiked: false,
        comments: [],
      ),
    ];
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<SocialPost> get _filteredPosts {
    final isFollowingTab = _tabController.index == 1;
    return _posts.where((post) {
      final matchesTab = !isFollowingTab || post.isFollowing;
      final matchesCategory =
          _selectedCategory == 'All' || post.category == _selectedCategory;
      return matchesTab && matchesCategory;
    }).toList();
  }

  void _toggleLike(SocialPost post) {
    setState(() {
      post.isLiked = !post.isLiked;
      post.likesCount += post.isLiked ? 1 : -1;
    });
  }

  void _toggleFollow(SocialPost post) {
    setState(() {
      final targetHandle = post.userHandle;
      final newState = !post.isFollowing;
      for (final p in _posts) {
        if (p.userHandle == targetHandle) {
          p.isFollowing = newState;
        }
      }
    });
  }

  void _openCommentsSheet(SocialPost post) {
    final TextEditingController commentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: DraggableScrollableSheet(
                initialChildSize: 0.65,
                minChildSize: 0.45,
                maxChildSize: 0.9,
                expand: false,
                builder: (context, scrollController) {
                  return Column(
                    children: [
                      const SizedBox(height: 12),
                      Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Comments (${post.comments.length})',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: textPrimary,
                              ),
                            ),
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.close_rounded, size: 22),
                              color: textSecondary,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1, color: borderColor),
                      Expanded(
                        child: post.comments.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.chat_bubble_outline_rounded,
                                      size: 40,
                                      color: Colors.grey.shade400,
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'Belum ada komentar',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Jadilah yang pertama mengapresiasi postingan ini.',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 13,
                                        color: textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : ListView.separated(
                                controller: scrollController,
                                padding: const EdgeInsets.all(20),
                                itemCount: post.comments.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 16),
                                itemBuilder: (context, index) {
                                  final comment = post.comments[index];
                                  return Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CircleAvatar(
                                        radius: 18,
                                        backgroundColor: primaryLight,
                                        backgroundImage:
                                            NetworkImage(comment.avatarUrl),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: warmSurface,
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    comment.userName,
                                                    style: GoogleFonts
                                                        .plusJakartaSans(
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: textPrimary,
                                                    ),
                                                  ),
                                                  Text(
                                                    comment.timeAgo,
                                                    style: GoogleFonts
                                                        .plusJakartaSans(
                                                      fontSize: 11,
                                                      color: textSecondary,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                comment.text,
                                                style:
                                                    GoogleFonts.plusJakartaSans(
                                                  fontSize: 13.5,
                                                  height: 1.4,
                                                  color: textPrimary,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          border: Border(top: BorderSide(color: borderColor)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: commentController,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  color: textPrimary,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'Tulis komentar...',
                                  hintStyle: GoogleFonts.plusJakartaSans(
                                    fontSize: 14,
                                    color: textSecondary,
                                  ),
                                  filled: true,
                                  fillColor: const Color(0xFFF9FAFB),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide:
                                        const BorderSide(color: borderColor),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide:
                                        const BorderSide(color: borderColor),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide:
                                        const BorderSide(color: primaryColor),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            InkWell(
                              onTap: () {
                                final text = commentController.text.trim();
                                if (text.isEmpty) return;
                                setState(() {
                                  post.comments.add(
                                    PostComment(
                                      userName: 'Kamu',
                                      avatarUrl:
                                          'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200&q=80',
                                      text: text,
                                      timeAgo: 'Just now',
                                    ),
                                  );
                                });
                                setModalState(() {});
                                commentController.clear();
                              },
                              borderRadius: BorderRadius.circular(24),
                              child: Container(
                                padding: const EdgeInsets.all(11),
                                decoration: const BoxDecoration(
                                  color: primaryColor,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.send_rounded,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  void _handleShare(SocialPost post) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Tautan postingan ${post.userName} berhasil disalin',
          style: GoogleFonts.plusJakartaSans(fontSize: 13),
        ),
        backgroundColor: textPrimary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visiblePosts = _filteredPosts;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        surfaceTintColor: Colors.white,
        title: Text(
          'Community Feed',
          style: GoogleFonts.fraunces(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: textPrimary,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search_rounded, color: textPrimary),
            tooltip: 'Cari inspirasi',
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              onPressed: () {},
              style: IconButton.styleFrom(
                backgroundColor: primaryLight,
                foregroundColor: primaryColor,
              ),
              icon: const Icon(Icons.add_rounded, size: 22),
              tooltip: 'Buat Postingan',
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(46),
          child: Container(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: borderColor, width: 1)),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorColor: primaryColor,
              indicatorWeight: 2.5,
              indicatorSize: TabBarIndicatorSize.label,
              labelColor: primaryColor,
              unselectedLabelColor: textSecondary,
              labelStyle: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              tabs: const [
                Tab(text: 'For You'),
                Tab(text: 'Following'),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final isSelected = _selectedCategory == category;
                  return ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    showCheckmark: false,
                    labelStyle: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected ? Colors.white : textPrimary,
                    ),
                    backgroundColor: const Color(0xFFF9FAFB),
                    selectedColor: primaryColor,
                    side: BorderSide(
                      color: isSelected ? primaryColor : borderColor,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                  );
                },
              ),
            ),
          ),
          Expanded(
            child: visiblePosts.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                    itemCount: visiblePosts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      return _PostCard(
                        post: visiblePosts[index],
                        onLike: () => _toggleLike(visiblePosts[index]),
                        onComment: () =>
                            _openCommentsSheet(visiblePosts[index]),
                        onShare: () => _handleShare(visiblePosts[index]),
                        onToggleFollow: () =>
                            _toggleFollow(visiblePosts[index]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    final isFollowingEmpty = _tabController.index == 1;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: warmSurface,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.people_outline_rounded,
                size: 40,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              isFollowingEmpty
                  ? 'Belum Ada Postingan dari Teman'
                  : 'Tidak Ada Postingan di Kategori Ini',
              textAlign: TextAlign.center,
              style: GoogleFonts.fraunces(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isFollowingEmpty
                  ? 'Ikuti pengguna lain di tab For You untuk melihat jurnal nutrisi dan progres harian mereka di sini.'
                  : 'Coba pilih kategori lain untuk menemukan inspirasi menu sehat hari ini.',
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                height: 1.5,
                color: textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _tabController.animateTo(0);
                  _selectedCategory = 'All';
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Jelajahi For You',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  final SocialPost post;
  final VoidCallback onLike;
  final VoidCallback onComment;
  final VoidCallback onShare;
  final VoidCallback onToggleFollow;

  const _PostCard({
    required this.post,
    required this.onLike,
    required this.onComment,
    required this.onShare,
    required this.onToggleFollow,
  });

  static const Color primaryColor = Color(0xFF2F5D3A);
  static const Color primaryLight = Color(0xFFEAF0EC);
  static const Color textPrimary = Color(0xFF1C1F1A);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color warmSurface = Color(0xFFF6F3EC);
  static const Color borderColor = Color(0xFFE5E7EB);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 21,
                  backgroundColor: primaryLight,
                  backgroundImage: NetworkImage(post.userAvatar),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              post.userName,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: onToggleFollow,
                            child: Text(
                              post.isFollowing ? '• Following' : '• Follow',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: post.isFollowing
                                    ? textSecondary
                                    : primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        post.timeAgo,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: primaryLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    post.category,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (post.imageUrl != null) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AspectRatio(
                  aspectRatio: 4 / 3,
                  child: Image.network(
                    post.imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: warmSurface,
                      child: const Center(
                        child: Icon(
                          Icons.restaurant_rounded,
                          color: primaryColor,
                          size: 36,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (post.nutrition != null) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _CompactNutritionBar(nutrition: post.nutrition!),
            ),
            const SizedBox(height: 12),
          ],
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              post.caption,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                height: 1.5,
                color: textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: borderColor),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                TextButton.icon(
                  onPressed: onLike,
                  style: TextButton.styleFrom(
                    foregroundColor:
                        post.isLiked ? const Color(0xFFD9383A) : textSecondary,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  icon: Icon(
                    post.isLiked
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    size: 20,
                  ),
                  label: Text(
                    '${post.likesCount}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13.5,
                      fontWeight:
                          post.isLiked ? FontWeight.w700 : FontWeight.w600,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: onComment,
                  style: TextButton.styleFrom(
                    foregroundColor: textSecondary,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  icon: const Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 19,
                  ),
                  label: Text(
                    '${post.comments.length}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: onShare,
                  icon: const Icon(Icons.share_outlined, size: 19),
                  color: textSecondary,
                  tooltip: 'Bagikan',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactNutritionBar extends StatelessWidget {
  final NutritionSummary nutrition;

  const _CompactNutritionBar({required this.nutrition});

  static const Color warmSurface = Color(0xFFF6F3EC);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: warmSurface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _MacroMetric(
            label: 'Calories',
            value: '${nutrition.calories}',
            unit: 'kcal',
            isHighlight: true,
          ),
          _verticalDivider(),
          _MacroMetric(
            label: 'Protein',
            value: '${nutrition.protein}g',
          ),
          _verticalDivider(),
          _MacroMetric(
            label: 'Carbs',
            value: '${nutrition.carbs}g',
          ),
          _verticalDivider(),
          _MacroMetric(
            label: 'Fat',
            value: '${nutrition.fat}g',
          ),
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(
      height: 24,
      width: 1,
      color: const Color(0xFFE2DDD2),
    );
  }
}

class _MacroMetric extends StatelessWidget {
  final String label;
  final String value;
  final String? unit;
  final bool isHighlight;

  const _MacroMetric({
    required this.label,
    required this.value,
    this.unit,
    this.isHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 2),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              value,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isHighlight
                    ? const Color(0xFF2F5D3A)
                    : const Color(0xFF1C1F1A),
              ),
            ),
            if (unit != null) ...[
              const SizedBox(width: 2),
              Text(
                unit!,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF2F5D3A),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class SocialPost {
  final String id;
  final String userName;
  final String userHandle;
  final String userAvatar;
  final String timeAgo;
  final String category;
  bool isFollowing;
  final String caption;
  final String? imageUrl;
  final NutritionSummary? nutrition;
  int likesCount;
  bool isLiked;
  final List<PostComment> comments;

  SocialPost({
    required this.id,
    required this.userName,
    required this.userHandle,
    required this.userAvatar,
    required this.timeAgo,
    required this.category,
    required this.isFollowing,
    required this.caption,
    this.imageUrl,
    this.nutrition,
    required this.likesCount,
    required this.isLiked,
    required this.comments,
  });
}

class NutritionSummary {
  final int calories;
  final int protein;
  final int carbs;
  final int fat;

  NutritionSummary({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });
}

class PostComment {
  final String userName;
  final String avatarUrl;
  final String text;
  final String timeAgo;

  PostComment({
    required this.userName,
    required this.avatarUrl,
    required this.text,
    required this.timeAgo,
  });
}