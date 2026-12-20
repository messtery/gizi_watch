import 'dart:async';

import 'package:flutter/material.dart';

import '../widgets/food_diary_widgets.dart';

class ReminderItem {
  final String id;
  String category;
  String name;
  int hour;
  int minute;
  Set<int> repeatDays;
  bool enabled;
  bool sound;
  bool vibration;
  bool snooze;
  bool done;

  ReminderItem({
    required this.id,
    required this.category,
    required this.name,
    required this.hour,
    required this.minute,
    required this.repeatDays,
    this.enabled = true,
    this.sound = true,
    this.vibration = true,
    this.snooze = true,
    this.done = false,
  });
}

class ReminderPage extends StatefulWidget {
  const ReminderPage({super.key});

  @override
  State<ReminderPage> createState() => _ReminderPageState();
}

class _ReminderPageState extends State<ReminderPage> {
  static const List<String> _categories = [
    'All',
    'Meals',
    'Workout',
    'Hydration',
    'Sleep',
    'Medication',
    'Other',
  ];

  static const Map<String, IconData> _categoryIcons = {
    'Meals': Icons.restaurant_rounded,
    'Workout': Icons.fitness_center_rounded,
    'Hydration': Icons.water_drop_rounded,
    'Sleep': Icons.bedtime_rounded,
    'Medication': Icons.medication_rounded,
    'Other': Icons.notifications_active_rounded,
  };

  static const Map<String, Color> _categoryColors = {
    'Meals': Color(0xFFE58A36),
    'Workout': Color(0xFFE16D70),
    'Hydration': Color(0xFF399BC5),
    'Sleep': Color(0xFF8874C7),
    'Medication': Color(0xFFD56B9B),
    'Other': Color(0xFF319B87),
  };

  final ScrollController _filterController = ScrollController();
  Timer? _clockTimer;
  String _selectedFilter = 'All';
  int _nextId = 9;

  late final List<ReminderItem> _reminders = [
    ReminderItem(
      id: 'r1',
      category: 'Meals',
      name: 'Breakfast',
      hour: 7,
      minute: 30,
      repeatDays: {1, 2, 3, 4, 5, 6, 7},
      done: true,
    ),
    ReminderItem(
      id: 'r2',
      category: 'Meals',
      name: 'Lunch: Grilled Fish & Rice',
      hour: 12,
      minute: 30,
      repeatDays: {1, 2, 3, 4, 5, 6, 7},
    ),
    ReminderItem(
      id: 'r3',
      category: 'Hydration',
      name: 'Drink Water',
      hour: 14,
      minute: 0,
      repeatDays: {1, 2, 3, 4, 5, 6, 7},
    ),
    ReminderItem(
      id: 'r4',
      category: 'Workout',
      name: 'Evening Workout',
      hour: 17,
      minute: 30,
      repeatDays: {1, 3, 5},
    ),
    ReminderItem(
      id: 'r5',
      category: 'Meals',
      name: 'Afternoon Snack',
      hour: 16,
      minute: 0,
      repeatDays: {1, 2, 3, 4, 5, 6, 7},
    ),
    ReminderItem(
      id: 'r6',
      category: 'Meals',
      name: 'Dinner',
      hour: 19,
      minute: 0,
      repeatDays: {1, 2, 3, 4, 5, 6, 7},
    ),
    ReminderItem(
      id: 'r7',
      category: 'Meals',
      name: 'Evening Snack',
      hour: 21,
      minute: 0,
      repeatDays: {1, 2, 3, 4, 5, 6, 7},
    ),
    ReminderItem(
      id: 'r8',
      category: 'Sleep',
      name: 'Wind Down',
      hour: 22,
      minute: 0,
      repeatDays: {1, 2, 3, 4, 5, 6, 7},
    ),
  ];

  @override
  void initState() {
    super.initState();
    _clockTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_filterController.hasClients) {
        _filterController.jumpTo(
          _filterController.position.maxScrollExtent / 2,
        );
      }
    });
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _filterController.dispose();
    super.dispose();
  }

  List<ReminderItem> get _visibleReminders {
    final list = _selectedFilter == 'All'
        ? _reminders.toList()
        : _reminders.where((item) => item.category == _selectedFilter).toList();
    list.sort((a, b) => _nextOccurrence(a).compareTo(_nextOccurrence(b)));
    return list;
  }

  DateTime _nextOccurrence(ReminderItem item) {
    final now = DateTime.now();
    for (int offset = 0; offset <= 7; offset++) {
      final date = DateTime(now.year, now.month, now.day + offset);
      final weekday = date.weekday;
      final candidate = DateTime(
        date.year,
        date.month,
        date.day,
        item.hour,
        item.minute,
      );
      if (item.repeatDays.contains(weekday) && candidate.isAfter(now)) {
        return candidate;
      }
    }
    return DateTime(now.year, now.month, now.day + 1, item.hour, item.minute);
  }

  String _timeUntil(DateTime date) {
    final difference = date.difference(DateTime.now());
    final totalMinutes = difference.inMinutes;
    if (totalMinutes <= 0) return 'Due now';
    final days = totalMinutes ~/ 1440;
    final hours = (totalMinutes % 1440) ~/ 60;
    final minutes = totalMinutes % 60;
    if (days > 0) return 'in ${days}d ${hours}h';
    if (hours > 0) return 'in ${hours}h ${minutes}m';
    return 'in ${minutes}m';
  }

  List<ReminderItem> get _orderedUpcomingReminders {
    final enabled = _reminders
        .where((item) => item.enabled && !item.done)
        .toList();
    enabled.sort((a, b) {
      final aNext = _nextOccurrence(a);
      final bNext = _nextOccurrence(b);
      return aNext.compareTo(bNext);
    });
    return enabled;
  }

  ReminderItem? get _nextReminder {
    final upcoming = _orderedUpcomingReminders;
    return upcoming.isEmpty ? null : upcoming.first;
  }

  ReminderItem? get _thenReminder {
    final upcoming = _orderedUpcomingReminders;
    return upcoming.length < 2 ? null : upcoming[1];
  }

  String _formatTime(int hour, int minute) =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  String _weekdayName(int weekday) {
    const names = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return names[weekday - 1];
  }

  String _dateLabel(DateTime date) =>
      'Today ${_weekdayName(date.weekday)}, ${date.day} ${_monthName(date.month)}';

  String _monthName(int month) {
    const names = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return names[month - 1];
  }

  void _deleteReminder(ReminderItem item) {
    setState(() => _reminders.removeWhere((entry) => entry.id == item.id));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} reminder deleted.'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: diaryDarkGreen,
      ),
    );
  }

  Future<void> _openEditor({ReminderItem? reminder}) async {
    final result = await showModalBottomSheet<ReminderItem>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ReminderEditorSheet(reminder: reminder),
    );
    if (result == null || !mounted) return;

    setState(() {
      if (reminder == null) {
        _reminders.add(
          ReminderItem(
            id: 'r${_nextId++}',
            category: result.category,
            name: result.name,
            hour: result.hour,
            minute: result.minute,
            repeatDays: result.repeatDays,
            enabled: result.enabled,
            sound: result.sound,
            vibration: result.vibration,
            snooze: result.snooze,
          ),
        );
      } else {
        reminder
          ..category = result.category
          ..name = result.name
          ..hour = result.hour
          ..minute = result.minute
          ..repeatDays = result.repeatDays
          ..enabled = result.enabled
          ..sound = result.sound
          ..vibration = result.vibration
          ..snooze = result.snooze;
      }
    });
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
                'Reminder',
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
          onPressed: () => showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: Colors.white,
              title: const Text(
                'Notifications',
                style: TextStyle(
                  color: diaryDarkGreen,
                  fontWeight: FontWeight.w800,
                ),
              ),
              content: const Text(
                'No new notifications.',
                style: TextStyle(color: diaryDarkGreen),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Close',
                    style: TextStyle(color: diaryGreen),
                  ),
                ),
              ],
            ),
          ),
          icon: const Icon(
            Icons.notifications_none_rounded,
            color: diaryDarkGreen,
            size: 25,
          ),
        ),
        IconButton(
          tooltip: 'Profile',
          onPressed: () => showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: Colors.white,
              title: const Text(
                'My Profile',
                style: TextStyle(
                  color: diaryDarkGreen,
                  fontWeight: FontWeight.w800,
                ),
              ),
              content: const Text(
                'User information for GiziWatch.',
                style: TextStyle(color: diaryDarkGreen),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Close',
                    style: TextStyle(color: diaryGreen),
                  ),
                ),
              ],
            ),
          ),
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

  Widget _buildDashedDivider() {
    return Row(
      children: List.generate(
        32,
        (index) => Expanded(
          child: Container(
            height: 1.2,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            color: index.isEven
                ? const Color(0xFFB9A995).withOpacity(0.75)
                : Colors.transparent,
          ),
        ),
      ),
    );
  }

  Widget _buildNextCard() {
    final next = _nextReminder;
    final then = _thenReminder;
    final completed = _reminders.where((item) => item.done).length;
    final total = _reminders.length;
    final progress = total == 0 ? 0.0 : completed / total;
    final nextTime = next == null
        ? '--:--'
        : _formatTime(next.hour, next.minute);
    final nextCountdown = next == null
        ? '--'
        : _timeUntil(_nextOccurrence(next));
    final nextIcon = next == null
        ? Icons.notifications_none_rounded
        : (_categoryIcons[next.category] ?? Icons.notifications_active_rounded);
    final nextIconColor = next == null
        ? diaryGreen
        : (_categoryColors[next.category] ?? diaryGreen);
    final thenTime = then == null
        ? '--:--'
        : _formatTime(then.hour, then.minute);
    final thenCountdown = then == null
        ? '--'
        : _timeUntil(_nextOccurrence(then));
    final thenIcon = then == null
        ? Icons.notifications_none_rounded
        : (_categoryIcons[then.category] ?? Icons.notifications_active_rounded);
    final thenIconColor = then == null
        ? diaryGreen
        : (_categoryColors[then.category] ?? diaryGreen);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE6F1D9), Color(0xFFFFE8C9), Color(0xFFF9DCD5)],
          stops: [0.0, 0.58, 1.0],
        ),
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: const Color(0xFFE8D9C5)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF9B7650).withOpacity(0.10),
            blurRadius: 17,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFE98A45), Color(0xFFE36D70)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFE27B5E).withOpacity(0.22),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.alarm_rounded, color: Colors.white, size: 14),
                SizedBox(width: 5),
                Text(
                  'NEXT UP',
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 0.6,
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: nextIconColor.withOpacity(0.16),
                  shape: BoxShape.circle,
                ),
                child: Icon(nextIcon, color: nextIconColor, size: 19),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  next?.name ?? 'No upcoming reminder',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    color: diaryDarkGreen,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.78),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFE7BDA2)),
                ),
                child: Text(
                  nextCountdown,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFFB85D42),
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            nextTime,
            style: const TextStyle(
              fontSize: 36,
              height: 1,
              letterSpacing: -1.2,
              color: diaryDarkGreen,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 13),
          _buildDashedDivider(),
          const SizedBox(height: 11),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Expanded(
                flex: 2,
                child: Text(
                  'Then',
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 10,
                    color: diaryDarkGreen,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Center(
                  child: Container(
                    width: 29,
                    height: 29,
                    decoration: BoxDecoration(
                      color: thenIconColor.withOpacity(0.16),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(thenIcon, color: thenIconColor, size: 16),
                  ),
                ),
              ),
              Expanded(
                flex: 5,
                child: Text(
                  then?.name ?? 'No next alarm',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: diaryDarkGreen,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  thenTime,
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 10,
                    color: diaryDarkGreen,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  thenCountdown,
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 9,
                    color: Color(0xFFB85D42),
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 7,
              backgroundColor: Colors.white.withOpacity(0.85),
              valueColor: const AlwaysStoppedAnimation(Color(0xFFE58A48)),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$completed of $total reminders done today',
            style: const TextStyle(
              fontSize: 10,
              color: diaryDarkGreen,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    // A long repeated strip gives the filter row a carousel-like wraparound feel.
    return SizedBox(
      height: 40,
      child: ListView.builder(
        controller: _filterController,
        scrollDirection: Axis.horizontal,
        itemCount: 700,
        itemBuilder: (context, index) {
          final label = _categories[index % _categories.length];
          final selected = _selectedFilter == label;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(label),
              selected: selected,
              onSelected: (_) => setState(() => _selectedFilter = label),
              selectedColor: diaryGreen,
              backgroundColor: Colors.white,
              side: BorderSide(color: selected ? diaryGreen : diaryLine),
              showCheckmark: false,
              labelStyle: TextStyle(
                fontSize: 11,
                color: selected ? Colors.white : diaryDarkGreen,
                fontWeight: FontWeight.w700,
              ),
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 5),
            ),
          );
        },
      ),
    );
  }

  Widget _buildReminderTile(ReminderItem item) {
    final icon =
        _categoryIcons[item.category] ?? Icons.notifications_active_rounded;
    final isCompleted = item.done;
    final iconColor = isCompleted
        ? const Color(0xFF929A94)
        : (_categoryColors[item.category] ?? diaryGreen);
    final primaryTextColor = isCompleted
        ? const Color(0xFF858D87)
        : diaryDarkGreen;
    final secondaryTextColor = isCompleted
        ? const Color(0xFFA0A7A1)
        : Colors.black54;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: isCompleted ? const Color(0xFFF0F2F0) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCompleted
              ? const Color(0xFFDDE1DD)
              : diaryLine.withOpacity(0.85),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: isCompleted
                  ? const Color(0xFFE3E7E3)
                  : iconColor.withOpacity(0.14),
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: isCompleted
                    ? const Color(0xFFD9DFD9)
                    : iconColor.withOpacity(0.18),
              ),
            ),
            child: Icon(icon, color: iconColor, size: 21),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: InkWell(
              onTap: () => _openEditor(reminder: item),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: primaryTextColor,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_formatTime(item.hour, item.minute)}  •  ${item.repeatDays.length == 7 ? 'Everyday' : _repeatSummary(item.repeatDays)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 10, color: secondaryTextColor),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.done
                          ? 'Completed today'
                          : _timeUntil(_nextOccurrence(item)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 9,
                        color: item.done
                            ? const Color(0xFF929A94)
                            : const Color(0xFFB85D42),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Delete ${item.name}',
            onPressed: () => _deleteReminder(item),
            visualDensity: VisualDensity.compact,
            constraints: const BoxConstraints(minWidth: 36, minHeight: 40),
            padding: EdgeInsets.zero,
            icon: Icon(
              Icons.delete_outline_rounded,
              color: isCompleted ? const Color(0xFFA5ACA6) : diaryTerracotta,
              size: 20,
            ),
          ),
          Switch.adaptive(
            value: item.enabled,
            activeColor: isCompleted ? const Color(0xFFAAB2AB) : diaryGreen,
            onChanged: (value) => setState(() => item.enabled = value),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeading(String title, int count, Color color) {
    return Row(
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 7),
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            color: diaryDarkGreen,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(width: 7),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color: color.withOpacity(0.13),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '$count',
            style: TextStyle(
              fontSize: 9,
              color: color,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptySection(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 14),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: diaryLine.withOpacity(0.8)),
      ),
      child: Text(
        message,
        style: const TextStyle(
          fontSize: 10,
          color: Colors.black54,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _repeatSummary(Set<int> days) {
    const labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final result = <String>[];
    for (final day in days.toList()..sort()) {
      result.add(labels[day - 1]);
    }
    return result.isEmpty ? 'Once' : result.join(', ');
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final reminders = _visibleReminders;
    final upcomingReminders = reminders.where((item) => !item.done).toList()
      ..sort((a, b) => _nextOccurrence(a).compareTo(_nextOccurrence(b)));
    final completedReminders = reminders.where((item) => item.done).toList()
      ..sort((a, b) {
        final aTime = a.hour * 60 + a.minute;
        final bTime = b.hour * 60 + b.minute;
        return aTime.compareTo(bTime);
      });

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
                        20,
                      ),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          const Text(
                            'Stay on track',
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
                            'one meal at a time',
                            style: TextStyle(
                              fontSize: 19,
                              height: 1.2,
                              color: diaryGreen,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.4,
                            ),
                          ),
                          const SizedBox(height: 17),
                          _buildNextCard(),
                          const SizedBox(height: 19),
                          _buildFilterChips(),
                          const SizedBox(height: 17),
                          Text(
                            _dateLabel(today),
                            style: const TextStyle(
                              fontSize: 13,
                              color: diaryDarkGreen,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 11),
                          if (reminders.isEmpty)
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(22),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: diaryLine),
                              ),
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.notifications_off_outlined,
                                    color: diaryGreen,
                                    size: 28,
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'No reminders in this category',
                                    style: TextStyle(
                                      color: diaryDarkGreen,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  TextButton(
                                    onPressed: () =>
                                        setState(() => _selectedFilter = 'All'),
                                    child: const Text('Show all reminders'),
                                  ),
                                ],
                              ),
                            )
                          else ...[
                            _buildSectionHeading(
                              'Upcoming',
                              upcomingReminders.length,
                              const Color(0xFFE58A36),
                            ),
                            const SizedBox(height: 9),
                            if (upcomingReminders.isEmpty)
                              _buildEmptySection('No upcoming reminders')
                            else
                              ...upcomingReminders.map(_buildReminderTile),
                            const SizedBox(height: 9),
                            _buildSectionHeading(
                              'Completed',
                              completedReminders.length,
                              const Color(0xFF929A94),
                            ),
                            const SizedBox(height: 9),
                            if (completedReminders.isEmpty)
                              _buildEmptySection('No completed reminders yet')
                            else
                              ...completedReminders.map(_buildReminderTile),
                          ],
                          const SizedBox(height: 5),
                          SizedBox(
                            width: double.infinity,
                            height: 49,
                            child: FilledButton.icon(
                              onPressed: () => _openEditor(),
                              icon: const Icon(Icons.add_rounded, size: 20),
                              label: const Text('New Reminder'),
                              style: FilledButton.styleFrom(
                                backgroundColor: diaryGreen,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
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

class _ReminderEditorSheet extends StatefulWidget {
  final ReminderItem? reminder;

  const _ReminderEditorSheet({this.reminder});

  @override
  State<_ReminderEditorSheet> createState() => _ReminderEditorSheetState();
}

class _ReminderEditorSheetState extends State<_ReminderEditorSheet> {
  static const List<String> _types = [
    'Meals',
    'Workout',
    'Hydration',
    'Sleep',
    'Medication',
    'Other',
  ];

  static const Map<String, IconData> _icons = {
    'Meals': Icons.restaurant_rounded,
    'Workout': Icons.fitness_center_rounded,
    'Hydration': Icons.water_drop_rounded,
    'Sleep': Icons.bedtime_rounded,
    'Medication': Icons.medication_rounded,
    'Other': Icons.add_rounded,
  };

  late String _category = widget.reminder?.category ?? 'Meals';
  late final TextEditingController _nameController = TextEditingController(
    text: widget.reminder?.name ?? '',
  );
  late int _hour = widget.reminder?.hour ?? 12;
  late int _minute = widget.reminder?.minute ?? 30;
  late Set<int> _repeatDays = Set<int>.from(
    widget.reminder?.repeatDays ?? {1, 2, 3, 4, 5, 6, 7},
  );
  late bool _enabled = widget.reminder?.enabled ?? true;
  late bool _sound = widget.reminder?.sound ?? true;
  late bool _vibration = widget.reminder?.vibration ?? true;
  late bool _snooze = widget.reminder?.snooze ?? true;

  final FixedExtentScrollController _hourController =
      FixedExtentScrollController(initialItem: 12);
  final FixedExtentScrollController _minuteController =
      FixedExtentScrollController(initialItem: 30);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _hourController.jumpToItem(_hour);
      _minuteController.jumpToItem(_minute);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _hourController.dispose();
    _minuteController.dispose();
    super.dispose();
  }

  void _save() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter an alarm name.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    Navigator.pop(
      context,
      ReminderItem(
        id: widget.reminder?.id ?? 'temporary',
        category: _category,
        name: name,
        hour: _hour,
        minute: _minute,
        repeatDays: Set<int>.from(_repeatDays),
        enabled: _enabled,
        sound: _sound,
        vibration: _vibration,
        snooze: _snooze,
      ),
    );
  }

  Widget _buildTimeWheel({
    required int count,
    required int selected,
    required FixedExtentScrollController controller,
    required ValueChanged<int> onChanged,
  }) {
    return Container(
      width: 76,
      height: 142,
      decoration: BoxDecoration(
        color: const Color(0xFFEAF0E5),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListWheelScrollView.useDelegate(
        controller: controller,
        itemExtent: 42,
        perspective: 0.002,
        diameterRatio: 1.7,
        physics: const FixedExtentScrollPhysics(),
        onSelectedItemChanged: onChanged,
        childDelegate: ListWheelChildBuilderDelegate(
          childCount: count,
          builder: (context, index) {
            final isSelected = index == selected;
            return Center(
              child: Text(
                index.toString().padLeft(2, '0'),
                style: TextStyle(
                  fontSize: isSelected ? 25 : 17,
                  color: isSelected
                      ? diaryDarkGreen
                      : diaryDarkGreen.withOpacity(0.35),
                  fontWeight: isSelected ? FontWeight.w900 : FontWeight.w600,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildRepeatDays() {
    const labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(7, (index) {
        final day = index + 1;
        final selected = _repeatDays.contains(day);
        final isSunday = day == 7;
        return InkWell(
          onTap: () => setState(() {
            if (selected) {
              _repeatDays.remove(day);
            } else {
              _repeatDays.add(day);
            }
          }),
          customBorder: const CircleBorder(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: 37,
            height: 37,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected
                  ? (isSunday ? diaryTerracotta : diaryGreen)
                  : Colors.white,
              border: Border.all(
                color: selected
                    ? (isSunday ? diaryTerracotta : diaryGreen)
                    : diaryLine,
              ),
            ),
            child: Center(
              child: Text(
                labels[index],
                style: TextStyle(
                  color: selected ? Colors.white : diaryDarkGreen,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSettingRow(
    String title,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                color: diaryDarkGreen,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Switch.adaptive(
            value: value,
            activeColor: diaryGreen,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final isEditing = widget.reminder != null;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.92,
        ),
        decoration: const BoxDecoration(
          color: diaryCream,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: diaryLine,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 13),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        isEditing ? 'Edit Reminder' : 'New Reminder',
                        style: const TextStyle(
                          fontSize: 19,
                          color: diaryDarkGreen,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: diaryDarkGreen,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                const Text(
                  'What is it for?',
                  style: TextStyle(
                    fontSize: 12,
                    color: diaryDarkGreen,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _types.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 9,
                    crossAxisSpacing: 9,
                    childAspectRatio: 1.25,
                  ),
                  itemBuilder: (context, index) {
                    final type = _types[index];
                    final selected = _category == type;
                    return InkWell(
                      onTap: () => setState(() => _category = type),
                      borderRadius: BorderRadius.circular(13),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        decoration: BoxDecoration(
                          color: selected
                              ? const Color(0xFFE4EEE1)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(13),
                          border: Border.all(
                            color: selected ? diaryGreen : diaryLine,
                            width: selected ? 1.5 : 1,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _icons[type],
                              color: selected ? diaryGreen : diaryDarkGreen,
                              size: 21,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              type == 'Meals' ? 'Meals' : type,
                              style: TextStyle(
                                fontSize: 10,
                                color: selected ? diaryGreen : diaryDarkGreen,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 15),
                const Text(
                  'Alarm Name',
                  style: TextStyle(
                    fontSize: 12,
                    color: diaryDarkGreen,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 7),
                TextField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: 'e.g. Lunch: Grilled Fish & Rice',
                    hintStyle: const TextStyle(
                      fontSize: 12,
                      color: Colors.black38,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 13,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: const BorderSide(color: diaryLine),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: const BorderSide(color: diaryLine),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: const BorderSide(
                        color: diaryGreen,
                        width: 1.4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Time',
                  style: TextStyle(
                    fontSize: 12,
                    color: diaryDarkGreen,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 9),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildTimeWheel(
                      count: 24,
                      selected: _hour,
                      controller: _hourController,
                      onChanged: (value) => setState(() => _hour = value),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        ':',
                        style: TextStyle(
                          fontSize: 27,
                          color: diaryDarkGreen,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    _buildTimeWheel(
                      count: 60,
                      selected: _minute,
                      controller: _minuteController,
                      onChanged: (value) => setState(() => _minute = value),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Repeat',
                  style: TextStyle(
                    fontSize: 12,
                    color: diaryDarkGreen,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                _buildRepeatDays(),
                const SizedBox(height: 17),
                Container(
                  padding: const EdgeInsets.fromLTRB(14, 8, 10, 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: diaryLine),
                  ),
                  child: Column(
                    children: [
                      _buildSettingRow(
                        'Sound',
                        _sound,
                        (value) => setState(() => _sound = value),
                      ),
                      const Divider(height: 1, color: diaryLine),
                      _buildSettingRow(
                        'Vibration',
                        _vibration,
                        (value) => setState(() => _vibration = value),
                      ),
                      const Divider(height: 1, color: diaryLine),
                      _buildSettingRow(
                        'Snooze',
                        _snooze,
                        (value) => setState(() => _snooze = value),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 17),
                SizedBox(
                  width: double.infinity,
                  height: 49,
                  child: FilledButton(
                    onPressed: _save,
                    style: FilledButton.styleFrom(
                      backgroundColor: diaryGreen,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    child: Text(isEditing ? 'Save Reminder' : 'Save Reminder'),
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
