
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ======================================================
// COLORS
// ======================================================

const Color cream = Color(0xFFFAF7F0);
const Color forestGreen = Color(0xFF234B3B);
const Color lightGreen = Color(0xFFE7EDE5);
const Color mutedText = Color(0xFF88877F);
const Color white = Colors.white;

// ======================================================
// MODEL
// ======================================================

class UserProfile {
  final String name;
  final String username;
  final String bio;
  final String avatar;
  bool isFollowing;

  UserProfile({
    required this.name,
    required this.username,
    required this.bio,
    required this.avatar,
    this.isFollowing = false,
  });
}

class Post {
  final String image;
  final String caption;
  final String date;
  final int likes;

  const Post({
    required this.image,
    required this.caption,
    required this.date,
    required this.likes,
  });
}

// ======================================================
// DUMMY DATA
// ======================================================

final UserProfile sarahProfile = UserProfile(
  name: 'Sarah Jenkins',
  username: 'sarah.jenkins',
  bio: 'Eating well, living better 🌿\nSharing my healthy food journey.',
  avatar: 'SJ',
);

final List<UserProfile> dummyFollowers = [
  UserProfile(
    name: 'Emma Wilson',
    username: 'emma.wilson',
    bio: 'Healthy lifestyle enthusiast',
    avatar: 'EW',
  ),
  UserProfile(
    name: 'Olivia Brown',
    username: 'olivia.brown',
    bio: 'Food lover & wellness journey',
    avatar: 'OB',
  ),
  UserProfile(
    name: 'James Miller',
    username: 'james.miller',
    bio: 'Eat healthy, stay happy',
    avatar: 'JM',
  ),
  UserProfile(
    name: 'Sophia Davis',
    username: 'sophia.davis',
    bio: 'Plant-based food lover',
    avatar: 'SD',
  ),
];

final List<UserProfile> dummyFollowing = [
  UserProfile(
    name: 'Healthy Kitchen',
    username: 'healthy.kitchen',
    bio: 'Simple and healthy recipes',
    avatar: 'HK',
    isFollowing: true,
  ),
  UserProfile(
    name: 'Daniel Lee',
    username: 'daniel.lee',
    bio: 'Fitness & nutrition',
    avatar: 'DL',
    isFollowing: true,
  ),
  UserProfile(
    name: 'Green Meals',
    username: 'green.meals',
    bio: 'Daily healthy inspiration',
    avatar: 'GM',
    isFollowing: true,
  ),
];

final List<Post> dummyPosts = [
  const Post(
    image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=600',
    caption: 'Fresh green salad for a healthy day!',
    date: 'December 2, 2026',
    likes: 128,
  ),
  const Post(
    image: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=600',
    caption: 'A fresh and nourishing breakfast.',
    date: 'November 28, 2026',
    likes: 96,
  ),
  const Post(
    image: 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=600',
    caption: 'A colorful bowl of fresh fruits.',
    date: 'November 24, 2026',
    likes: 85,
  ),
  const Post(
    image: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=600',
    caption: 'A simple and healthy breakfast.',
    date: 'November 20, 2026',
    likes: 112,
  ),
  const Post(
    image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=600',
    caption: 'A nourishing bowl full of goodness.',
    date: 'November 15, 2026',
    likes: 74,
  ),
  const Post(
    image: 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=600',
    caption: 'Fresh ingredients for healthy meals.',
    date: 'November 10, 2026',
    likes: 103,
  ),
];

// ======================================================
// SOCIAL PROFILE PAGE
// ======================================================

class SocialProfilePage extends StatefulWidget {
  const SocialProfilePage({super.key});

  @override
  State<SocialProfilePage> createState() =>
      _SocialProfilePageState();
}

class _SocialProfilePageState extends State<SocialProfilePage> {
  bool isFollowing = false;

  int get followersCount =>
      dummyFollowers.length + (isFollowing ? 1 : 0);

  void toggleFollow() {
    setState(() {
      isFollowing = !isFollowing;
    });
  }

  void openUserList(
    String title,
    List<UserProfile> users,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UserListPage(
          title: title,
          users: users,
        ),
      ),
    );
  }

  void openPost(Post post) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PostDetailPage(post: post),
      ),
    );
  }

  void showProfileAction(String action) {
    if (action == 'Share Profile') {
      Clipboard.setData(
        const ClipboardData(
          text: 'https://giziwatch.app/profile/sarah.jenkins',
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile link copied!'),
        ),
      );
      return;
    }

    final bool isBlock = action == 'Block Profile';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: cream,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Text(
            isBlock ? 'Block Sarah?' : 'Report Profile?',
            style: const TextStyle(
              color: forestGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            isBlock
                ? 'Are you sure you want to block this user?'
                : 'Are you sure you want to report this profile?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(color: mutedText),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isBlock
                          ? 'Profile blocked (demo).'
                          : 'Profile reported (demo).',
                    ),
                  ),
                );
              },
              child: Text(
                isBlock ? 'Block' : 'Report',
                style: const TextStyle(
                  color: forestGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void openMessagePage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const MessagePage(
          userName: 'Sarah Jenkins',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: forestGreen,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(
              Icons.more_vert,
              color: forestGreen,
            ),
            color: white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            onSelected: showProfileAction,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'Share Profile',
                child: _MenuItem(
                  icon: Icons.share_outlined,
                  title: 'Share Profile',
                ),
              ),
              const PopupMenuItem(
                value: 'Block Profile',
                child: _MenuItem(
                  icon: Icons.block_outlined,
                  title: 'Block Profile',
                ),
              ),
              const PopupMenuItem(
                value: 'Report Profile',
                child: _MenuItem(
                  icon: Icons.flag_outlined,
                  title: 'Report Profile',
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileInformation(),
            _buildStatistics(),
            _buildFollowActions(),
            _buildPostsSection(),
          ],
        ),
      ),
    );
  }

  // ====================================================
  // PROFILE INFORMATION
  // Foto profil kiri, informasi pengguna kanan
  // ====================================================

  Widget _buildProfileInformation() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _Avatar(
            initials: sarahProfile.avatar,
            size: 86,
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sarahProfile.name,
                  style: const TextStyle(
                    color: forestGreen,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '@${sarahProfile.username}',
                  style: const TextStyle(
                    color: mutedText,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  sarahProfile.bio,
                  style: const TextStyle(
                    color: forestGreen,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ====================================================
  // COMPACT STATISTICS
  // ====================================================

  Widget _buildStatistics() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 5,
        ),
        decoration: BoxDecoration(
          color: forestGreen,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Row(
          children: [
            Expanded(
              child: _StatisticItem(
                value: '${dummyPosts.length}',
                label: 'Posts',
              ),
            ),
            Expanded(
              child: _StatisticItem(
                value: '$followersCount',
                label: 'Followers',
                isClickable: true,
                onTap: () => openUserList(
                  'Followers',
                  dummyFollowers,
                ),
              ),
            ),
            Expanded(
              child: _StatisticItem(
                value: '${dummyFollowing.length}',
                label: 'Following',
                isClickable: true,
                onTap: () => openUserList(
                  'Following',
                  dummyFollowing,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ====================================================
  // FOLLOW & MESSAGE BUTTONS
  // ====================================================

  Widget _buildFollowActions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 40,
              child: ElevatedButton(
                onPressed: toggleFollow,
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor:
                      isFollowing ? lightGreen : forestGreen,
                  foregroundColor:
                      isFollowing ? forestGreen : white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  isFollowing ? 'Following' : 'Follow',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),

          if (isFollowing) ...[
            const SizedBox(width: 10),
            Expanded(
              child: SizedBox(
                height: 40,
                child: OutlinedButton.icon(
                  onPressed: openMessagePage,
                  icon: const Icon(
                    Icons.chat_bubble_outline,
                    size: 16,
                  ),
                  label: const Text(
                    'Message',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: forestGreen,
                    side: const BorderSide(
                      color: forestGreen,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ====================================================
  // POSTS GRID
  // ====================================================

  Widget _buildPostsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: Text(
            'Posts',
            style: TextStyle(
              color: forestGreen,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 2),
          itemCount: dummyPosts.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 2,
            mainAxisSpacing: 2,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final post = dummyPosts[index];

            return GestureDetector(
              onTap: () => openPost(post),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.network(
                  post.image,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: lightGreen,
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          color: mutedText,
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

// ======================================================
// REUSABLE WIDGETS
// ======================================================

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const _MenuItem({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: forestGreen,
          size: 20,
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            color: forestGreen,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  final String initials;
  final double size;

  const _Avatar({
    required this.initials,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: lightGreen,
        border: Border.all(
          color: forestGreen.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            color: forestGreen,
            fontWeight: FontWeight.bold,
            fontSize: size * 0.28,
          ),
        ),
      ),
    );
  }
}

class _StatisticItem extends StatelessWidget {
  final String value;
  final String label;
  final bool isClickable;
  final VoidCallback? onTap;

  const _StatisticItem({
    required this.value,
    required this.label,
    this.isClickable = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isClickable ? onTap : null,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: white,
                    fontSize: 9,
                  ),
                ),
                if (isClickable) ...[
                  const SizedBox(width: 1),
                  const Icon(
                    Icons.chevron_right,
                    color: white,
                    size: 11,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// FOLLOWERS / FOLLOWING PAGE
// ======================================================

class UserListPage extends StatefulWidget {
  final String title;
  final List<UserProfile> users;

  const UserListPage({
    super.key,
    required this.title,
    required this.users,
  });

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        iconTheme: const IconThemeData(
          color: forestGreen,
        ),
        title: Text(
          widget.title,
          style: const TextStyle(
            color: forestGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 12,
        ),
        itemCount: widget.users.length,
        separatorBuilder: (_, __) => const Divider(
          color: lightGreen,
          height: 20,
        ),
        itemBuilder: (context, index) {
          final user = widget.users[index];

          return Row(
            children: [
              _Avatar(
                initials: user.avatar,
                size: 48,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.name,
                      style: const TextStyle(
                        color: forestGreen,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '@${user.username}',
                      style: const TextStyle(
                        color: mutedText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 105,
                height: 35,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      user.isFollowing = !user.isFollowing;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor:
                        user.isFollowing ? lightGreen : forestGreen,
                    foregroundColor:
                        user.isFollowing ? forestGreen : white,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  child: Text(
                    user.isFollowing ? 'Following' : 'Follow',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ======================================================
// POST DETAIL PAGE
// ======================================================

class PostDetailPage extends StatelessWidget {
  final Post post;

  const PostDetailPage({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        iconTheme: const IconThemeData(
          color: forestGreen,
        ),
        title: const Text(
          'Post',
          style: TextStyle(
            color: forestGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const _Avatar(
                    initials: 'SJ',
                    size: 44,
                  ),
                  const SizedBox(width: 10),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sarah Jenkins',
                        style: TextStyle(
                          color: forestGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '@sarah.jenkins',
                        style: TextStyle(
                          color: mutedText,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Image.network(
              post.image,
              width: double.infinity,
              height: 340,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 340,
                  color: lightGreen,
                  child: const Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: mutedText,
                    ),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.favorite_border,
                        color: forestGreen,
                        size: 23,
                      ),
                      const SizedBox(width: 7),
                      Text(
                        '${post.likes} likes',
                        style: const TextStyle(
                          color: forestGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    post.caption,
                    style: const TextStyle(
                      color: forestGreen,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    post.date,
                    style: const TextStyle(
                      color: mutedText,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// MESSAGE PAGE
// ======================================================

class MessagePage extends StatelessWidget {
  final String userName;

  const MessagePage({
    super.key,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        iconTheme: const IconThemeData(
          color: forestGreen,
        ),
        title: Text(
          userName,
          style: const TextStyle(
            color: forestGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              color: forestGreen,
              size: 48,
            ),
            SizedBox(height: 14),
            Text(
              'Your conversation starts here',
              style: TextStyle(
                color: forestGreen,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Chat feature is ready for integration.',
              style: TextStyle(
                color: mutedText,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
