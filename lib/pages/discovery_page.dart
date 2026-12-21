import 'package:flutter/material.dart';

import '../widgets/food_diary_widgets.dart';

class DiscoveryUser {
  final String name;
  final String username;
  final String reason;
  final String role;
  final String bio;
  final List<String> interests;
  final int followers;
  final int posts;
  final int mutual;
  final bool verified;

  const DiscoveryUser({
    required this.name,
    required this.username,
    required this.reason,
    required this.role,
    required this.bio,
    required this.interests,
    required this.followers,
    required this.posts,
    required this.mutual,
    this.verified = false,
  });
}

class DiscoveryPost {
  final String title;
  final String author;
  final String category;
  final String calories;
  final String likes;
  final String comments;
  final IconData icon;
  final Color color;
  final List<String> keywords;

  const DiscoveryPost({
    required this.title,
    required this.author,
    required this.category,
    required this.calories,
    required this.likes,
    required this.comments,
    required this.icon,
    required this.color,
    required this.keywords,
  });
}

class DiscoveryPage extends StatefulWidget {
  const DiscoveryPage({super.key});

  @override
  State<DiscoveryPage> createState() => _DiscoveryPageState();
}

class _DiscoveryPageState extends State<DiscoveryPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late final TabController _tabController;

  String _query = '';
  String _postCategory = 'All';
  String _enthusiastInterest = 'All';
  String _filterSort = 'Most popular';
  final Set<String> _filterInterests = {};
  final Set<String> _following = {};
  final Set<String> _dismissed = {};
  final Set<String> _savedPosts = {};
  final Set<String> _likedPosts = {};
  bool _verifiedOnly = false;
  bool _hideFollowing = false;
  RangeValues _calorieRange = const RangeValues(0, 1000);

  static const List<String> _postCategories = [
    'All',
    'Recipes',
    'Tips',
    'Workout meals',
    'Fitness enthusiast',
  ];

  static const List<String> _enthusiastCategories = [
    'All',
    'Low-carb',
    'Vegan',
    'Meal prep',
    'Diabetes-friendly',
  ];

  static const List<String> _interestOptions = [
    'Low-carb',
    'Vegan',
    'High-protein',
    'Diabetes-friendly',
    'Meal prep',
  ];

  final List<String> _recentSearches = [
    'diet sehat',
    '@budi_fit',
    'high protein',
    'meal prep',
  ];

  final List<DiscoveryUser> _users = const [
    DiscoveryUser(
      name: 'Sari Rahma',
      username: 'sari.nutrition',
      reason: 'Followed by Budi + 2 others',
      role: 'Dietitian',
      bio: 'Registered dietitian sharing practical balanced meals.',
      interests: ['Low-carb', 'High-protein', 'Meal prep'],
      followers: 12400,
      posts: 86,
      mutual: 3,
      verified: true,
    ),
    DiscoveryUser(
      name: 'Budi Santoso',
      username: 'budi_fit',
      reason: 'Similar interest: high-protein',
      role: 'Fitness enthusiast',
      bio: 'Simple workout meals and sustainable fitness habits.',
      interests: ['High-protein', 'Workout meals'],
      followers: 9800,
      posts: 124,
      mutual: 5,
    ),
    DiscoveryUser(
      name: 'Nadia Putri',
      username: 'nadia.plants',
      reason: 'Similar interest: vegan',
      role: 'Nutrition creator',
      bio: 'Plant-based recipes that are easy to prepare.',
      interests: ['Vegan', 'Meal prep'],
      followers: 7600,
      posts: 92,
      mutual: 2,
      verified: true,
    ),
    DiscoveryUser(
      name: 'Raka Pratama',
      username: 'raka.mealprep',
      reason: 'Followed by Dinda + 4 others',
      role: 'Meal prep creator',
      bio: 'Weekly meal plans, grocery tips, and food inspiration.',
      interests: ['Meal prep', 'High-protein'],
      followers: 6100,
      posts: 71,
      mutual: 4,
    ),
    DiscoveryUser(
      name: 'Dinda Ayu',
      username: 'dinda.sehat',
      reason: 'Similar interest: diabetes-friendly',
      role: 'Health educator',
      bio: 'Making everyday nutrition easier to understand.',
      interests: ['Diabetes-friendly', 'Low-carb'],
      followers: 5300,
      posts: 64,
      mutual: 6,
    ),
    DiscoveryUser(
      name: 'Maya Lestari',
      username: 'maya.greens',
      reason: 'Popular in your community',
      role: 'Vegan home cook',
      bio: 'Colorful plant-based meals and mindful eating.',
      interests: ['Vegan', 'Meal prep'],
      followers: 4200,
      posts: 58,
      mutual: 1,
    ),
  ];

  final List<DiscoveryPost> _posts = const [
    DiscoveryPost(
      title: 'Salad bowl 420 kcal',
      author: 'Sari Rahma',
      category: 'Recipes',
      calories: '420 kcal',
      likes: '2.4k',
      comments: '128',
      icon: Icons.eco_rounded,
      color: Color(0xFFDDEBCF),
      keywords: ['salad', 'bowl', 'healthy', 'sari'],
    ),
    DiscoveryPost(
      title: 'Telur rebus 3 cara',
      author: 'Budi Santoso',
      category: 'Tips',
      calories: '155 kcal',
      likes: '1.8k',
      comments: '86',
      icon: Icons.egg_alt_rounded,
      color: Color(0xFFFFE4D2),
      keywords: ['telur', 'egg', 'protein', 'budi'],
    ),
    DiscoveryPost(
      title: 'Hidrasi harian',
      author: 'Dinda Ayu',
      category: 'Tips',
      calories: '0 kcal',
      likes: '980',
      comments: '42',
      icon: Icons.water_drop_rounded,
      color: Color(0xFFDCEEF5),
      keywords: ['hidrasi', 'air', 'water', 'dinda'],
    ),
    DiscoveryPost(
      title: 'Meal prep Minggu',
      author: 'Raka Pratama',
      category: 'Recipes',
      calories: '510 kcal',
      likes: '3.1k',
      comments: '204',
      icon: Icons.rice_bowl_rounded,
      color: Color(0xFFFFE8C9),
      keywords: ['meal prep', 'minggu', 'raka', 'recipe'],
    ),
    DiscoveryPost(
      title: 'Protein snack sebelum gym',
      author: 'Budi Santoso',
      category: 'Workout meals',
      calories: '280 kcal',
      likes: '1.2k',
      comments: '67',
      icon: Icons.fitness_center_rounded,
      color: Color(0xFFF5DDE0),
      keywords: ['protein', 'snack', 'gym', 'workout'],
    ),
    DiscoveryPost(
      title: 'Post-workout protein plate',
      author: 'Budi Santoso',
      category: 'Fitness enthusiast',
      calories: '390 kcal',
      likes: '1.6k',
      comments: '93',
      icon: Icons.sports_gymnastics_rounded,
      color: Color(0xFFE5E0F1),
      keywords: ['fitness', 'enthusiast', 'workout', 'protein', 'budi'],
    ),
    DiscoveryPost(
      title: 'Menu rendah gula',
      author: 'Dinda Ayu',
      category: 'Recipes',
      calories: '360 kcal',
      likes: '870',
      comments: '51',
      icon: Icons.spa_rounded,
      color: Color(0xFFE8E1F4),
      keywords: ['gula', 'diabetes', 'low carb', 'dinda'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  bool get _isSearching => _query.trim().isNotEmpty;

  List<DiscoveryUser> get _suggestedUsers => _users
      .where((user) => !_dismissed.contains(user.username))
      .take(4)
      .toList();

  List<String> get _sortOptionsForTab {
    if (_tabController.index == 1) {
      return ['Most liked', 'Most commented', 'Latest'];
    }
    if (_tabController.index == 2) {
      return ['Most followers', 'Most posts', 'Most mutual'];
    }
    return ['Popular users', 'Most followers', 'Most posts'];
  }

  int _compactCount(String value) {
    final text = value.toLowerCase().trim();
    if (text.endsWith('k')) {
      return ((double.tryParse(text.substring(0, text.length - 1)) ?? 0) * 1000)
          .round();
    }
    return int.tryParse(text) ?? 0;
  }

  DiscoveryUser? _userForPost(DiscoveryPost post) {
    for (final user in _users) {
      if (user.name == post.author) return user;
    }
    return null;
  }

  List<DiscoveryUser> get _filteredUsers {
    final q = _query.toLowerCase().trim().replaceAll('@', '');
    final result = _users.where((user) {
      final matches =
          q.isEmpty ||
          user.name.toLowerCase().contains(q) ||
          user.username.toLowerCase().contains(q) ||
          user.role.toLowerCase().contains(q) ||
          user.interests.any((interest) => interest.toLowerCase().contains(q));
      final interestMatch =
          _filterInterests.isEmpty ||
          _filterInterests.any(user.interests.contains);
      final verifiedMatch = !_verifiedOnly || user.verified;
      final followingMatch =
          !_hideFollowing || !_following.contains(user.username);
      return matches && interestMatch && verifiedMatch && followingMatch;
    }).toList();

    if (_filterSort == 'Most followers' || _filterSort == 'Popular users') {
      result.sort((a, b) => b.followers.compareTo(a.followers));
    } else if (_filterSort == 'Most posts') {
      result.sort((a, b) => b.posts.compareTo(a.posts));
    }
    return result;
  }

  List<DiscoveryPost> get _filteredPosts {
    final q = _query.toLowerCase().trim();
    final result = _posts.where((post) {
      final matchesQuery =
          q.isEmpty ||
          post.title.toLowerCase().contains(q) ||
          post.author.toLowerCase().contains(q) ||
          post.category.toLowerCase().contains(q) ||
          post.keywords.any((word) => word.contains(q));
      final categoryMatch =
          _postCategory == 'All' || post.category == _postCategory;
      final calories = int.tryParse(post.calories.split(' ').first) ?? 0;
      final calorieMatch =
          calories >= _calorieRange.start && calories <= _calorieRange.end;
      final author = _userForPost(post);
      final interestMatch =
          _filterInterests.isEmpty ||
          (author != null && _filterInterests.any(author.interests.contains));
      final verifiedMatch = !_verifiedOnly || (author?.verified ?? false);
      final followingMatch =
          !_hideFollowing ||
          !(author != null && _following.contains(author.username));
      return matchesQuery &&
          categoryMatch &&
          calorieMatch &&
          interestMatch &&
          verifiedMatch &&
          followingMatch;
    }).toList();

    if (_filterSort == 'Most liked') {
      result.sort(
        (a, b) => _compactCount(b.likes).compareTo(_compactCount(a.likes)),
      );
    } else if (_filterSort == 'Most commented') {
      result.sort(
        (a, b) =>
            _compactCount(b.comments).compareTo(_compactCount(a.comments)),
      );
    } else if (_filterSort == 'Latest') {
      result.sort((a, b) => _posts.indexOf(b).compareTo(_posts.indexOf(a)));
    }
    return result;
  }

  List<DiscoveryUser> get _filteredEnthusiasts {
    final q = _query.toLowerCase().trim();
    final result = _users.where((user) {
      final matchesQuery =
          q.isEmpty ||
          user.name.toLowerCase().contains(q) ||
          user.username.toLowerCase().contains(q) ||
          user.bio.toLowerCase().contains(q) ||
          user.interests.any((interest) => interest.toLowerCase().contains(q));
      final interestMatch =
          _enthusiastInterest == 'All' ||
          user.interests.contains(_enthusiastInterest);
      final filterMatch =
          _filterInterests.isEmpty ||
          _filterInterests.any(user.interests.contains);
      final verifiedMatch = !_verifiedOnly || user.verified;
      final followingMatch =
          !_hideFollowing || !_following.contains(user.username);
      return matchesQuery &&
          interestMatch &&
          filterMatch &&
          verifiedMatch &&
          followingMatch;
    }).toList();

    if (_filterSort == 'Most posts') {
      result.sort((a, b) => b.posts.compareTo(a.posts));
    } else if (_filterSort == 'Most mutual') {
      result.sort((a, b) => b.mutual.compareTo(a.mutual));
    } else {
      result.sort((a, b) => b.followers.compareTo(a.followers));
    }
    return result;
  }

  int get _activeFilterCount {
    int count = _filterInterests.length;
    if (_verifiedOnly) count++;
    if (_hideFollowing) count++;
    if (_filterSort != _sortOptionsForTab.first) count++;
    if (_tabController.index == 1 &&
        (_calorieRange.start > 0 || _calorieRange.end < 1000))
      count++;
    return count;
  }

  void _onSearchChanged(String value) {
    setState(() => _query = value);
    if (value.trim().isNotEmpty && _recentSearches.contains(value.trim())) {
      _recentSearches.remove(value.trim());
      _recentSearches.insert(0, value.trim());
    }
  }

  void _selectRecent(String value) {
    _searchController.text = value;
    _searchController.selection = TextSelection.collapsed(offset: value.length);
    setState(() => _query = value);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  void _toggleFollow(String username) {
    setState(() {
      if (_following.contains(username)) {
        _following.remove(username);
      } else {
        _following.add(username);
      }
    });
  }

  void _openFilterSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        final sortOptions = _sortOptionsForTab;
        String sort = sortOptions.contains(_filterSort)
            ? _filterSort
            : sortOptions.first;
        Set<String> interests = Set<String>.from(_filterInterests);
        bool verified = _verifiedOnly;
        bool hideFollowing = _hideFollowing;
        RangeValues calories = _calorieRange;

        return StatefulBuilder(
          builder: (context, setSheetState) {
            final postsTab = _tabController.index == 1;
            final sortOptions = _sortOptionsForTab;
            final active =
                interests.length +
                (verified ? 1 : 0) +
                (hideFollowing ? 1 : 0) +
                (sort != sortOptions.first ? 1 : 0) +
                (postsTab && (calories.start > 0 || calories.end < 1000)
                    ? 1
                    : 0);

            Widget choiceChip(String label, bool selected, VoidCallback onTap) {
              return FilterChip(
                label: Text(label),
                selected: selected,
                onSelected: (_) => onTap(),
                showCheckmark: false,
                backgroundColor: const Color(0xFFF5F0E7),
                selectedColor: const Color(0xFFDDEBCF),
                side: BorderSide(color: selected ? diaryGreen : diaryLine),
                labelStyle: TextStyle(
                  color: selected ? diaryDarkGreen : const Color(0xFF6D766B),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 3),
                visualDensity: VisualDensity.compact,
              );
            }

            return SafeArea(
              top: false,
              child: Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.88,
                ),
                padding: EdgeInsets.fromLTRB(
                  20,
                  12,
                  20,
                  MediaQuery.of(context).viewInsets.bottom + 18,
                ),
                decoration: const BoxDecoration(
                  color: diaryCream,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: diaryLine,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Filter',
                            style: TextStyle(
                              color: diaryDarkGreen,
                              fontSize: 21,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.close_rounded,
                            color: diaryDarkGreen,
                          ),
                        ),
                      ],
                    ),
                    Flexible(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 5),
                            _sheetLabel('Sort by'),
                            Wrap(
                              spacing: 7,
                              runSpacing: 2,
                              children: sortOptions
                                  .map(
                                    (item) => choiceChip(
                                      item,
                                      sort == item,
                                      () => setSheetState(() => sort = item),
                                    ),
                                  )
                                  .toList(),
                            ),
                            const SizedBox(height: 15),
                            _sheetLabel('Nutrition interest'),
                            Wrap(
                              spacing: 7,
                              runSpacing: 2,
                              children: _interestOptions
                                  .map(
                                    (item) => choiceChip(
                                      item,
                                      interests.contains(item),
                                      () => setSheetState(() {
                                        if (interests.contains(item)) {
                                          interests.remove(item);
                                        } else {
                                          interests.add(item);
                                        }
                                      }),
                                    ),
                                  )
                                  .toList(),
                            ),
                            if (postsTab) ...[
                              const SizedBox(height: 15),
                              _sheetLabel('Calories per serving'),
                              Center(
                                child: Text(
                                  '${calories.start.round()} – ${calories.end.round() >= 1000 ? '1000+' : calories.end.round()} kcal',
                                  style: const TextStyle(
                                    color: diaryGreen,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              RangeSlider(
                                values: calories,
                                min: 0,
                                max: 1000,
                                divisions: 20,
                                activeColor: diaryGreen,
                                inactiveColor: diaryLine,
                                onChanged: (value) =>
                                    setSheetState(() => calories = value),
                              ),
                              const Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '0 kcal',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: diaryDarkGreen,
                                    ),
                                  ),
                                  Text(
                                    '1000+ kcal',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: diaryDarkGreen,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            const SizedBox(height: 12),
                            _sheetSwitch(
                              'Verified accounts only',
                              verified,
                              (value) => setSheetState(() => verified = value),
                            ),
                            _sheetSwitch(
                              'Hide accounts I follow',
                              hideFollowing,
                              (value) =>
                                  setSheetState(() => hideFollowing = value),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: OutlinedButton(
                            onPressed: () {
                              setSheetState(() {
                                sort = sortOptions.first;
                                interests.clear();
                                verified = false;
                                hideFollowing = false;
                                calories = const RangeValues(0, 1000);
                              });
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: diaryGreen,
                              side: const BorderSide(color: diaryGreen),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 13),
                            ),
                            child: const Text(
                              'Reset',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 3,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _filterSort = sort;
                                _filterInterests
                                  ..clear()
                                  ..addAll(interests);
                                _verifiedOnly = verified;
                                _hideFollowing = hideFollowing;
                                _calorieRange = calories;
                              });
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: diaryGreen,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 13),
                            ),
                            child: Text(
                              'Apply filters ($active)',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _sheetLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 7),
    child: Text(
      text,
      style: const TextStyle(
        color: diaryDarkGreen,
        fontSize: 12,
        fontWeight: FontWeight.w900,
      ),
    ),
  );

  Widget _sheetSwitch(String title, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      title: Text(
        title,
        style: const TextStyle(
          color: diaryDarkGreen,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
      value: value,
      activeColor: diaryGreen,
      onChanged: onChanged,
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: diaryCream,
      surfaceTintColor: Colors.transparent,
      elevation: 3,
      scrolledUnderElevation: 3,
      shadowColor: diaryDarkGreen.withOpacity(0.14),
      toolbarHeight: 76,
      titleSpacing: 16,
      title: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: diaryGreen,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.eco_outlined,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 11),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'GiziWatch',
                style: TextStyle(
                  fontSize: 12,
                  color: diaryGreen,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Discover',
                style: TextStyle(
                  fontSize: 23,
                  color: diaryDarkGreen,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.6,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: 'Notifications',
          onPressed: () {},
          icon: const Icon(
            Icons.notifications_none_rounded,
            color: diaryDarkGreen,
            size: 25,
          ),
        ),
        IconButton(
          tooltip: 'Profile',
          onPressed: () {},
          icon: const Icon(
            Icons.account_circle_outlined,
            color: diaryDarkGreen,
            size: 26,
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _sectionTitle(String title, {String? trailing}) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: diaryDarkGreen,
              fontSize: 16,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.3,
            ),
          ),
        ),
        if (trailing != null)
          Text(
            trailing,
            style: const TextStyle(
              color: diaryGreen,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
      ],
    );
  }

  Widget _buildSearchRow() {
    return Row(
      children: [
        Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 49,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _isSearching ? diaryGreen : diaryLine,
                width: _isSearching ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                const SizedBox(width: 13),
                const Icon(Icons.search_rounded, color: diaryGreen, size: 21),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: _onSearchChanged,
                    style: const TextStyle(
                      color: diaryDarkGreen,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'Search users or topics',
                      hintStyle: TextStyle(
                        color: Color(0xFF9A9D91),
                        fontSize: 12,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
                if (_isSearching)
                  IconButton(
                    onPressed: _clearSearch,
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(
                      Icons.close_rounded,
                      color: diaryGreen,
                      size: 19,
                    ),
                  )
                else
                  const SizedBox(width: 8),
              ],
            ),
          ),
        ),
        const SizedBox(width: 9),
        Material(
          color: const Color(0xFFDDEBCF),
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => _selectRecent('@sari.nutrition'),
            child: const SizedBox(
              width: 49,
              height: 49,
              child: Icon(
                Icons.person_add_alt_1_rounded,
                color: diaryGreen,
                size: 22,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTrendingCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: diaryDarkGreen,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.local_fire_department_rounded,
                color: diaryTerracotta,
                size: 17,
              ),
              SizedBox(width: 5),
              Text(
                'TRENDING',
                style: TextStyle(
                  color: diaryTerracotta,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          const Text(
            '#HighProtein dipakai 2.3k kali minggu ini',
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              height: 1.25,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.35,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Lihat resep dan tips dari komunitas',
            style: TextStyle(
              color: Colors.white.withOpacity(0.76),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.favorite_rounded, color: diaryTerracotta, size: 15),
              const SizedBox(width: 5),
              Text(
                '2.3k likes',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.88),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 14),
              Icon(
                Icons.mode_comment_rounded,
                color: Colors.white.withOpacity(0.78),
                size: 14,
              ),
              const SizedBox(width: 5),
              Text(
                '186 comments',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.88),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPopularPosts() {
    final popular = _posts.take(4).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Popular nutrition posts'),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: popular.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.48,
          ),
          itemBuilder: (context, index) {
            final post = popular[index];
            return Material(
              color: post.color,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  _searchController.text = post.title;
                  _onSearchChanged(post.title);
                  _tabController.animateTo(1);
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Icon(
                          post.icon,
                          color: diaryDarkGreen.withOpacity(0.8),
                          size: 25,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        post.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: diaryDarkGreen,
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _avatar(String name, {double size = 42, Color? color}) {
    final parts = name.trim().split(' ');
    final initials = parts.length > 1
        ? '${parts[0][0]}${parts[1][0]}'
        : name.substring(0, 1);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color ?? const Color(0xFFDDEBCF),
        shape: BoxShape.circle,
      ),
      child: Text(
        initials.toUpperCase(),
        style: TextStyle(
          color: diaryDarkGreen,
          fontSize: size * 0.31,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Widget _followButton(String username) {
    final following = _following.contains(username);
    return SizedBox(
      height: 33,
      child: following
          ? OutlinedButton(
              onPressed: () => _toggleFollow(username),
              style: OutlinedButton.styleFrom(
                foregroundColor: diaryGreen,
                side: const BorderSide(color: diaryGreen),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Following',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800),
              ),
            )
          : ElevatedButton(
              onPressed: () => _toggleFollow(username),
              style: ElevatedButton.styleFrom(
                backgroundColor: diaryGreen,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Follow',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800),
              ),
            ),
    );
  }

  Widget _buildSuggestedAccounts() {
    final suggestions = _suggestedUsers;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Suggested accounts'),
        const SizedBox(height: 5),
        ...suggestions.map(
          (user) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                _avatar(user.name, size: 42),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name,
                        style: const TextStyle(
                          color: diaryDarkGreen,
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        user.reason,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF858B7D),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                _followButton(user.username),
                IconButton(
                  tooltip: 'Dismiss suggestion',
                  visualDensity: VisualDensity.compact,
                  onPressed: () =>
                      setState(() => _dismissed.add(user.username)),
                  icon: const Icon(
                    Icons.close_rounded,
                    color: Color(0xFF9A9D91),
                    size: 17,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentSearches() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Recent searches'),
        const SizedBox(height: 9),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _recentSearches
              .map(
                (search) => ActionChip(
                  onPressed: () => _selectRecent(search),
                  avatar: const Icon(
                    Icons.history_rounded,
                    size: 15,
                    color: diaryGreen,
                  ),
                  label: Text(search),
                  backgroundColor: Colors.white,
                  side: BorderSide(color: diaryLine),
                  labelStyle: const TextStyle(
                    color: diaryDarkGreen,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildSearchTabs() {
    return Column(
      children: [
        TabBar(
          controller: _tabController,
          labelColor: diaryGreen,
          unselectedLabelColor: const Color(0xFF92968B),
          indicatorColor: diaryGreen,
          indicatorWeight: 3,
          labelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w900,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
          tabs: const [
            Tab(text: 'Users'),
            Tab(text: 'Posts'),
            Tab(text: 'Enthusiasts'),
          ],
        ),
        const SizedBox(height: 13),
        if (_tabController.index == 0) _buildUsersResults(),
        if (_tabController.index == 1) _buildPostsResults(),
        if (_tabController.index == 2) _buildEnthusiastResults(),
      ],
    );
  }

  Widget _buildResultHeader(String text) {
    return Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: diaryDarkGreen,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        TextButton.icon(
          onPressed: _openFilterSheet,
          style: TextButton.styleFrom(
            foregroundColor: diaryGreen,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            visualDensity: VisualDensity.compact,
          ),
          icon: const Icon(Icons.tune_rounded, size: 15),
          label: const Text(
            'Filter',
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }

  Widget _buildUsersResults() {
    final users = _filteredUsers;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildResultHeader('${users.length} results for \'$_query\''),
        if (users.isEmpty) ...[
          _emptySearch(
            'No users found',
            'Try another name or nutrition interest.',
          ),
          const SizedBox(height: 17),
          _buildRecentSearches(),
        ] else
          ...users.map(
            (user) => Container(
              padding: const EdgeInsets.symmetric(vertical: 9),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: diaryLine, width: 0.7),
                ),
              ),
              child: Row(
                children: [
                  _avatar(user.name, size: 44),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.name,
                          style: const TextStyle(
                            color: diaryDarkGreen,
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '@${user.username} • ${_formatFollowers(user.followers)} followers',
                          style: const TextStyle(
                            color: Color(0xFF858B7D),
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(height: 4),
                        _smallTag(user.role, const Color(0xFFDDEBCF)),
                      ],
                    ),
                  ),
                  _followButton(user.username),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPostsResults() {
    final posts = _filteredPosts;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _postCategories
                .map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(right: 7),
                    child: _filterChip(
                      category,
                      _postCategory == category,
                      () => setState(() => _postCategory = category),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 9),
        _buildResultHeader('${posts.length} posts'),
        const SizedBox(height: 8),
        if (posts.isEmpty) ...[
          _emptySearch('No posts found', 'Try a different topic or category.'),
          const SizedBox(height: 17),
          _buildRecentSearches(),
        ] else
          ...posts.map(_postCard),
      ],
    );
  }

  Widget _postCard(DiscoveryPost post) {
    final saved = _savedPosts.contains(post.title);
    final liked = _likedPosts.contains(post.title);
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: diaryLine.withOpacity(0.8)),
      ),
      child: Row(
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: post.color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(post.icon, color: diaryDarkGreen, size: 32),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: diaryDarkGreen,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _avatar(post.author, size: 20),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        post.author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF777E70),
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    _smallTag(post.calories, const Color(0xFFFFE8C9)),
                  ],
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    InkWell(
                      onTap: () => setState(() {
                        if (liked) {
                          _likedPosts.remove(post.title);
                        } else {
                          _likedPosts.add(post.title);
                        }
                      }),
                      child: Row(
                        children: [
                          Icon(
                            liked
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: liked
                                ? diaryTerracotta
                                : const Color(0xFF92968B),
                            size: 14,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            post.likes,
                            style: const TextStyle(
                              color: Color(0xFF777E70),
                              fontSize: 9,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(
                      Icons.mode_comment_outlined,
                      color: Color(0xFF92968B),
                      size: 13,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      post.comments,
                      style: const TextStyle(
                        color: Color(0xFF777E70),
                        fontSize: 9,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: () => setState(() {
                        if (saved) {
                          _savedPosts.remove(post.title);
                        } else {
                          _savedPosts.add(post.title);
                        }
                      }),
                      child: Row(
                        children: [
                          Icon(
                            saved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: diaryGreen,
                            size: 14,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            saved ? 'Saved' : 'Save',
                            style: const TextStyle(
                              color: diaryGreen,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnthusiastResults() {
    final users = _filteredEnthusiasts;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _enthusiastCategories
                .map(
                  (interest) => Padding(
                    padding: const EdgeInsets.only(right: 7),
                    child: _filterChip(
                      interest,
                      _enthusiastInterest == interest,
                      () => setState(() => _enthusiastInterest = interest),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 9),
        _buildResultHeader('${users.length} enthusiasts'),
        const SizedBox(height: 2),
        const Text(
          'Active this week • sorted by selected filter',
          style: TextStyle(
            color: Color(0xFF858B7D),
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 9),
        if (users.isEmpty) ...[
          _emptySearch(
            'No enthusiasts found',
            'Try another nutrition interest.',
          ),
          const SizedBox(height: 17),
          _buildRecentSearches(),
        ] else
          ...users.map(_enthusiastCard),
      ],
    );
  }

  Widget _enthusiastCard(DiscoveryUser user) {
    final top = user.followers >= 9000;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: diaryLine.withOpacity(0.8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _avatar(user.name, size: 47, color: const Color(0xFFDDEBCF)),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            user.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: diaryDarkGreen,
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        if (user.verified) ...[
                          const SizedBox(width: 3),
                          const Icon(
                            Icons.verified_rounded,
                            color: Color(0xFF4C9BB9),
                            size: 14,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '@${user.username}',
                      style: const TextStyle(
                        color: Color(0xFF858B7D),
                        fontSize: 9,
                      ),
                    ),
                    const SizedBox(height: 4),
                    _smallTag(
                      top ? 'Top contributor' : 'Rising',
                      top ? const Color(0xFFF5DCD4) : const Color(0xFFFFE8C9),
                    ),
                  ],
                ),
              ),
              _followButton(user.username),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            user.bio,
            style: const TextStyle(
              color: Color(0xFF687164),
              fontSize: 10,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 9),
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: user.interests
                .map((interest) => _smallTag(interest, const Color(0xFFEAF0E3)))
                .toList(),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1, color: diaryLine),
          ),
          Row(
            children: [
              _stat('Posts', '${user.posts}'),
              _stat('Followers', _formatFollowers(user.followers)),
              _stat('Mutual', '${user.mutual}'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: diaryDarkGreen,
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF858B7D),
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label, bool selected, VoidCallback onTap) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      showCheckmark: false,
      backgroundColor: Colors.white,
      selectedColor: const Color(0xFFDDEBCF),
      side: BorderSide(color: selected ? diaryGreen : diaryLine),
      labelStyle: TextStyle(
        color: selected ? diaryDarkGreen : const Color(0xFF777E70),
        fontSize: 10,
        fontWeight: FontWeight.w800,
      ),
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(horizontal: 3),
    );
  }

  Widget _smallTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: diaryDarkGreen,
          fontSize: 8,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _emptySearch(String title, String subtitle) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: diaryLine),
      ),
      child: Column(
        children: [
          const Icon(Icons.search_off_rounded, color: diaryGreen, size: 27),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: diaryDarkGreen,
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFF858B7D), fontSize: 10),
          ),
        ],
      ),
    );
  }

  String _formatFollowers(int value) {
    if (value >= 1000) {
      final result = (value / 1000).toStringAsFixed(1);
      return '${result}k';
    }
    return '$value';
  }

  Widget _buildExploreMode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTrendingCard(),
        const SizedBox(height: 19),
        _buildPopularPosts(),
        const SizedBox(height: 21),
        _buildSuggestedAccounts(),
      ],
    );
  }

  Widget _buildSearchMode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedBuilder(
          animation: _tabController,
          builder: (context, _) => _buildSearchTabs(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: diaryCream,
      appBar: _buildAppBar(),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 700;
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: CustomScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        wide ? 28 : 16,
                        15,
                        wide ? 28 : 16,
                        24,
                      ),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          const Text(
                            'Discover',
                            style: TextStyle(
                              fontSize: 23,
                              height: 1.15,
                              color: diaryDarkGreen,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.7,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'find people who eat like you',
                            style: TextStyle(
                              fontSize: 17,
                              height: 1.2,
                              color: diaryGreen,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 17),
                          _buildSearchRow(),
                          const SizedBox(height: 18),
                          if (_isSearching)
                            _buildSearchMode()
                          else
                            _buildExploreMode(),
                        ]),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
