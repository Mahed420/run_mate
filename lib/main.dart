import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() {
  runApp(const RunMateApp());
}

class RunMateApp extends StatelessWidget {
  const RunMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RunMate',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFD7DDE1),
      ),
      home: const RunMateHome(),
    );
  }
}

/* =========================================================
   COLORS
========================================================= */

const Color bgColor = Color(0xFFD7DDE1);
const Color mint = Color(0xFFB8DFDB);
const Color mintDark = Color(0xFF91CCC7);
const Color black = Color(0xFF101010);
const Color lightGrey = Color(0xFFF7F8F8);
const Color textGrey = Color(0xFF747474);

/* =========================================================
   MAIN APP
========================================================= */

class RunMateHome extends StatefulWidget {
  const RunMateHome({super.key});

  @override
  State<RunMateHome> createState() => _RunMateHomeState();
}

class _RunMateHomeState extends State<RunMateHome> {
  int currentIndex = 1;

  final List<Widget> pages = const [
    DashboardScreen(),
    ChallengeScreen(),
    RunningScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1500),
            child: pages[currentIndex],
          ),
        ),
      ),
      bottomNavigationBar: _desktopNavigation(),
    );
  }

  Widget _desktopNavigation() {
    return Container(
      color: bgColor,
      padding: const EdgeInsets.fromLTRB(20, 5, 20, 15),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _navButton(
              icon: Icons.calendar_month_outlined,
              selected: currentIndex == 0,
              onTap: () {
                setState(() => currentIndex = 0);
              },
            ),

            const SizedBox(width: 12),

            _navButton(
              icon: Icons.home_outlined,
              selected: currentIndex == 1,
              onTap: () {
                setState(() => currentIndex = 1);
              },
            ),

            const SizedBox(width: 12),

            _navButton(
              icon: Icons.directions_run,
              selected: currentIndex == 2,
              onTap: () {
                setState(() => currentIndex = 2);
              },
            ),
          ],
        ),
      ),
    );
  }
  Widget _navButton({
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: selected ? 70 : 60,
        height: 54,
        decoration: BoxDecoration(
          color: black,
          borderRadius: BorderRadius.circular(30),
          border: selected
              ? Border.all(
            color: Colors.white,
            width: 5,
          )
              : null,
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 25,
        ),
      ),
    );
  }
}

/* =========================================================
   DASHBOARD
========================================================= */

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Header(
            name: 'Julia',
            subtitle: "Let's train!",
          ),

          const SizedBox(height: 35),

          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'Check your stats',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -1,
                ),
              ),
              const Spacer(),
              _periodSelector(),
            ],
          ),

          const SizedBox(height: 18),

          SizedBox(
            height: 145,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                StatCard(
                  icon: Icons.directions_walk_outlined,
                  title: 'Steps',
                  value: '9839',
                  maxValue: '/8392',
                  percentage: '15% more',
                ),
                StatCard(
                  icon: Icons.favorite_border,
                  title: 'Heart Rate',
                  value: '72',
                  maxValue: '/105 bpm',
                  percentage: '32% lower',
                ),
                StatCard(
                  icon: Icons.local_fire_department_outlined,
                  title: 'Calories',
                  value: '180',
                  maxValue: '/320 kcal',
                  percentage: '12% lower',
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(34),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Text(
                      'Your Activity',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'For today',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.grey.shade200,
                          width: 5,
                        ),
                      ),
                      child: const Text('More  ›'),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const ActivityChart(),

                const SizedBox(height: 12),

                Divider(color: Colors.grey.shade200),

                const SizedBox(height: 5),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    Text('7:00', style: chartText),
                    Text('7:30', style: chartText),
                    Text('8:00', style: chartText),
                    Text('8:30', style: chartText),
                    Text('9:00', style: chartText),
                    Text('9:30', style: chartText),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _periodSelector() {
    return Row(
      children: const [
        Text(
          'Day',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        SizedBox(width: 12),
        Text('W', style: TextStyle(color: Colors.grey)),
        SizedBox(width: 12),
        Text('M', style: TextStyle(color: Colors.grey)),
        SizedBox(width: 12),
        Text('Y', style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}

const TextStyle chartText = TextStyle(
  fontSize: 10,
  color: Colors.grey,
);

/* =========================================================
   HEADER
========================================================= */

class Header extends StatelessWidget {
  final String name;
  final String subtitle;

  const Header({
    super.key,
    required this.name,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    // Small mobile screen
    if (width < 400) {
      return Row(
        children: [
          const LogoMark(),

          const SizedBox(width: 8),

          Flexible(
            child: Text(
              'RunMate',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withOpacity(.95),
                fontSize: 17,
                letterSpacing: 2.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(width: 8),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Hello, $name',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 9,
                  color: textGrey,
                ),
              ),
            ],
          ),

          const SizedBox(width: 8),

          _headerAvatar(),
        ],
      );
    }

    // Normal / large screen
    return Row(
      children: [
        const LogoMark(),

        const SizedBox(width: 15),

        Text(
          'RunMate',
          style: TextStyle(
            color: Colors.white.withOpacity(.95),
            fontSize: 19,
            letterSpacing: 4,
            fontWeight: FontWeight.w500,
          ),
        ),

        const Spacer(),

        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'Hello, $name',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11,
                color: textGrey,
              ),
            ),
          ],
        ),

        const SizedBox(width: 18),

        _headerAvatar(),
      ],
    );
  }

  Widget _headerAvatar() {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.black,
          width: 1,
        ),
      ),
      child: ClipOval(
        child: Image.network(
          'https://i.pravatar.cc/150?img=47',
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) {
            return const Icon(Icons.person);
          },
        ),
      ),
    );
  }
}
class LogoMark extends StatelessWidget {
  const LogoMark({super.key});

  @override
  Widget build(BuildContext context) {
    return const Icon(
      Icons.directions_run,
      color: Colors.white,
      size: 32,
    );
  }
}

/* =========================================================
   STAT CARD
========================================================= */

class StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String maxValue;
  final String percentage;

  const StatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.maxValue,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 185,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: black,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                ),
              ),
            ],
          ),

          const Spacer(),

          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                maxValue,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 10,
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: .72,
                    minHeight: 7,
                    backgroundColor: Colors.white,
                    valueColor: const AlwaysStoppedAnimation(
                      mintDark,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                percentage,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 8,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/* =========================================================
   ACTIVITY CHART
========================================================= */

class ActivityChart extends StatelessWidget {
  const ActivityChart({super.key});

  @override
  Widget build(BuildContext context) {
    final heights = [
      18.0,
      62.0,
      95.0,
      72.0,
      110.0,
      85.0,
      60.0,
      35.0,
      72.0,
      40.0,
      20.0,
      12.0,
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          height: 170,
          width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(
              heights.length,
                  (index) {
                final isBest = index == 4;

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (isBest)
                        const SizedBox(
                          height: 20,
                          child: Center(
                            child: Text(
                              '✳',
                              style: TextStyle(
                                color: mintDark,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        )
                      else
                        const SizedBox(height: 20),

                      const SizedBox(height: 3),

                      Flexible(
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            width: math.min(
                              30,
                              constraints.maxWidth / 14,
                            ),
                            height: heights[index],
                            decoration: BoxDecoration(
                              color: index == 4
                                  ? mintDark
                                  : mint.withOpacity(
                                .35 + (index % 3) * .12,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
/* =========================================================
   CHALLENGE SCREEN
========================================================= */

class ChallengeScreen extends StatelessWidget {
  const ChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 20),
      child: Column(
        children: [
          Row(
            children: [
              _circleButton(Icons.arrow_back),

              const Spacer(),

              const Text(
                'You get  9 Level',
                style: TextStyle(
                  fontSize: 13,
                  color: textGrey,
                ),
              ),

              const SizedBox(width: 15),

              _avatar('https://i.pravatar.cc/150?img=47'),
            ],
          ),

          const SizedBox(height: 35),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Explore and adjust',
              style: TextStyle(
                fontSize: 31,
                fontWeight: FontWeight.w500,
                letterSpacing: -1,
              ),
            ),
          ),

          const SizedBox(height: 20),

          const ChallengeCard(),

          const SizedBox(height: 20),

          const TeamCard(),

          const SizedBox(height: 20),

          const MapPreviewCard(),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: black),
      ),
      child: Icon(icon),
    );
  }
}

/* =========================================================
   CHALLENGE CARD
========================================================= */

class ChallengeCard extends StatelessWidget {
  const ChallengeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 14),
      decoration: BoxDecoration(
        color: mint,
        borderRadius: BorderRadius.circular(34),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Running Challenge',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 7),
              Text(
                '+1 Level',
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          const Text(
            'Test your strength',
            style: TextStyle(
              color: textGrey,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 20),

          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _dot(false),
                _dot(false),
                _dot(true),
                _dot(false),
                _dot(false),
              ],
            ),
          ),

          const SizedBox(height: 8),

          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.black,
                width: 5,
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Container(
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.7),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Stack(
                children: [
                  FractionallySizedBox(
                    widthFactor: .48,
                    child: Container(
                      decoration: BoxDecoration(
                        color: mintDark,
                        borderRadius: BorderRadius.circular(22),
                      ),
                    ),
                  ),
                  const Center(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '43',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          TextSpan(
                            text: '/90 days',
                            style: TextStyle(
                              fontSize: 12,
                              color: textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3),
      width: 5,
      height: 5,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? black : Colors.grey,
      ),
    );
  }
}

/* =========================================================
   TEAM CARD
========================================================= */

class TeamCard extends StatelessWidget {
  const TeamCard({super.key});

  @override
  Widget build(BuildContext context) {
    final people = [
      'https://i.pravatar.cc/150?img=32',
      'https://i.pravatar.cc/150?img=44',
      'https://i.pravatar.cc/150?img=12',
      'https://i.pravatar.cc/150?img=49',
      'https://i.pravatar.cc/150?img=20',
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(34),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.hub_outlined),
              SizedBox(width: 10),
              Text(
                'Your Team',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const Padding(
            padding: EdgeInsets.only(left: 34),
            child: Text(
              'Invite a friend for a joint run',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            height: 75,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Column(
                  children: [
                    Container(
                      width: 51,
                      height: 51,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFE9EDEF),
                      ),
                      child: const Icon(
                        Icons.add,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Add member',
                      style: TextStyle(fontSize: 10),
                    ),
                  ],
                ),

                const SizedBox(width: 13),

                ...List.generate(
                  people.length,
                      (index) => Padding(
                    padding: const EdgeInsets.only(right: 13),
                    child: Column(
                      children: [
                        _avatar(
                          people[index],
                          size: 51,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          [
                            'Nika',
                            'Lisa',
                            'Chris',
                            'Adel',
                            'Jen',
                          ][index],
                          style: const TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* =========================================================
   MAP PREVIEW
========================================================= */

class MapPreviewCard extends StatelessWidget {
  const MapPreviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: black,
        borderRadius: BorderRadius.circular(34),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: Colors.white,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'View on the map',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),

                const Padding(
                  padding: EdgeInsets.only(left: 32),
                  child: Text(
                    'Best places to run',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ),

                const Spacer(),

                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1519501025264-65ba15a82390?w=300',
                        width: 70,
                        height: 65,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(width: 10),

                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'One Sino Park',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          '2 km from you',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 15),

          Container(
            width: 58,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Center(
              child: Text(
                'View ›',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* =========================================================
   RUNNING SCREEN
========================================================= */

class RunningScreen extends StatefulWidget {
  const RunningScreen({super.key});

  @override
  State<RunningScreen> createState() => _RunningScreenState();
}

class _RunningScreenState extends State<RunningScreen> {
  bool running = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 28, 28, 15),
            child: Row(
              children: [
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '10 km ',
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      TextSpan(
                        text: 'Distance',
                        style: TextStyle(
                          color: textGrey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                _smallCircle(Icons.settings_outlined),
                const SizedBox(width: 10),
                _smallCircle(Icons.share_outlined),
              ],
            ),
          ),

          Row(
            children: [
              _infoChip(
                Icons.favorite_border,
                '95 bpm',
              ),
              _infoChip(
                Icons.local_fire_department_outlined,
                '375 Kcal',
              ),
              _infoChip(
                Icons.access_time,
                '105 Min',
              ),
            ],
          ),

          const SizedBox(height: 5),

          SizedBox(
            height: 530,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: RunningMapPainter(),
                  ),
                ),

                Positioned(
                  top: 120,
                  left: 22,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.08),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: const Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '7.2 ',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: 'Km',
                            style: TextStyle(
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  bottom: 35,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _controlButton(Icons.timer_outlined),

                      const SizedBox(width: 25),

                      GestureDetector(
                        onTap: () {
                          setState(() {
                            running = !running;
                          });
                        },
                        child: Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: black,
                            border: Border.all(
                              color: mintDark,
                              width: 4,
                            ),
                          ),
                          child: Icon(
                            running
                                ? Icons.pause
                                : Icons.play_arrow,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(width: 25),

                      _controlButton(Icons.stop),
                    ],
                  ),
                ),

                Positioned(
                  right: 20,
                  top: 120,
                  bottom: 120,
                  child: Column(
                    children: [
                      const Text('+'),
                      const SizedBox(height: 20),
                      Container(
                        height: 130,
                        width: 3,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text('−'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallCircle(IconData icon) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: Icon(icon),
    );
  }

  Widget _controlButton(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(
          color: black,
          width: 1.5,
        ),
      ),
      child: Icon(icon),
    );
  }

  Widget _infoChip(
      IconData icon,
      String text,
      ) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 7,
        ),
        decoration: BoxDecoration(
          color: mint,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: Colors.white,
            ),
            const SizedBox(width: 5),
            Text(
              text,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* =========================================================
   MAP PAINTER
========================================================= */

class RunningMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = const Color(0xFFE1E3E3)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final routePaint = Paint()
      ..color = mintDark
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final blackRoutePaint = Paint()
      ..color = black
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // background
    final bgPaint = Paint()
      ..color = const Color(0xFFFBFCFC);

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      bgPaint,
    );

    // random city roads
    final random = math.Random(4);

    for (int i = 0; i < 20; i++) {
      final path = Path();

      double x = random.nextDouble() * size.width;
      double y = random.nextDouble() * size.height;

      path.moveTo(x, y);

      for (int j = 0; j < 4; j++) {
        x += random.nextDouble() * 100 - 50;
        y += random.nextDouble() * 100 - 50;

        path.lineTo(
          x.clamp(0, size.width),
          y.clamp(0, size.height),
        );
      }

      canvas.drawPath(path, roadPaint);
    }

    // green route
    final greenRoute = Path();

    greenRoute.moveTo(size.width * .60, size.height * .20);
    greenRoute.cubicTo(
      size.width * .48,
      size.height * .25,
      size.width * .48,
      size.height * .38,
      size.width * .56,
      size.height * .44,
    );

    greenRoute.cubicTo(
      size.width * .67,
      size.height * .54,
      size.width * .54,
      size.height * .62,
      size.width * .62,
      size.height * .78,
    );

    greenRoute.cubicTo(
      size.width * .67,
      size.height * .86,
      size.width * .50,
      size.height * .87,
      size.width * .45,
      size.height * .76,
    );

    canvas.drawPath(
      greenRoute,
      routePaint,
    );

    // black route
    final blackRoute = Path();

    blackRoute.moveTo(size.width * .74, size.height * .12);

    blackRoute.cubicTo(
      size.width * .82,
      size.height * .19,
      size.width * .70,
      size.height * .28,
      size.width * .77,
      size.height * .36,
    );

    blackRoute.cubicTo(
      size.width * .83,
      size.height * .43,
      size.width * .74,
      size.height * .53,
      size.width * .81,
      size.height * .61,
    );

    canvas.drawPath(
      blackRoute,
      blackRoutePaint,
    );

    // Start point
    final pointPaint = Paint()
      ..color = black
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(
        size.width * .74,
        size.height * .12,
      ),
      6,
      pointPaint,
    );

    canvas.drawCircle(
      Offset(
        size.width * .74,
        size.height * .12,
      ),
      2,
      Paint()..color = Colors.white,
    );

    // route end
    canvas.drawCircle(
      Offset(
        size.width * .45,
        size.height * .76,
      ),
      6,
      Paint()
        ..color = mintDark
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

/* =========================================================
   AVATAR
========================================================= */

Widget _avatar(
    String url, {
      double size = 50,
    }) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(
        color: Colors.black,
        width: 1,
      ),
    ),
    child: ClipOval(
      child: Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) {
          return const Icon(Icons.person);
        },
      ),
    ),
  );
}