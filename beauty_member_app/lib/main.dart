import 'package:flutter/material.dart';

void main() {
  runApp(const BeautyMemberApp());
}

class BeautyMemberApp extends StatelessWidget {
  const BeautyMemberApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beauty Member',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: BeautyPalette.shell,
        colorScheme: ColorScheme.fromSeed(
          seedColor: BeautyPalette.gold,
          brightness: Brightness.light,
          surface: BeautyPalette.shell,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: BeautyPalette.ink,
            height: 1.1,
          ),
          headlineMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: BeautyPalette.ink,
            height: 1.15,
          ),
          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: BeautyPalette.ink,
            height: 1.2,
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: BeautyPalette.ink,
          ),
          bodyLarge: TextStyle(
            fontSize: 14,
            color: BeautyPalette.ink,
            height: 1.45,
          ),
          bodyMedium: TextStyle(
            fontSize: 13,
            color: BeautyPalette.muted,
            height: 1.45,
          ),
        ),
      ),
      home: const BeautyMemberPrototype(),
    );
  }
}

class BeautyMemberPrototype extends StatefulWidget {
  const BeautyMemberPrototype({super.key});

  @override
  State<BeautyMemberPrototype> createState() => _BeautyMemberPrototypeState();
}

class _BeautyMemberPrototypeState extends State<BeautyMemberPrototype> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      const MembershipHomeScreen(),
      const RedeemDetailsScreen(),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: KeyedSubtree(
          key: ValueKey(_currentIndex),
          child: screens[_currentIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        height: 74,
        backgroundColor: BeautyPalette.card,
        indicatorColor: BeautyPalette.softRose,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.redeem_rounded),
            selectedIcon: Icon(Icons.redeem_rounded),
            label: 'Redeem',
          ),
        ],
      ),
    );
  }
}

class MembershipHomeScreen extends StatelessWidget {
  const MembershipHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [BeautyPalette.shell, BeautyPalette.blushSurface],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const StatusRow(rightText: '● ● ◔', leftWeight: FontWeight.w600),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Luna Beauty Club',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Earn glow points with every purchase',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.transparent,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [BeautyPalette.rose, BeautyPalette.gold],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: SizedBox.expand(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const HeroMembershipCard(),
              const SizedBox(height: 12),
              Row(
                children: const [
                  Expanded(
                    child: QuickActionCard(
                      title: 'Collect',
                      subtitle:
                          '1 point for every RM1 spent on skincare, makeup, and sets.',
                      icon: Icons.card_giftcard_rounded,
                      background: BeautyPalette.card,
                      borderColor: BeautyPalette.border,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: QuickActionCard(
                      title: 'Redeem',
                      subtitle:
                          'Exchange points for deluxe minis, vouchers, and early access gifts.',
                      icon: Icons.favorite_border_rounded,
                      background: BeautyPalette.softRose,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Text(
                    'Member privileges',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontSize: 22,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: BeautyPalette.softSurface,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'Updated today',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: BeautyPalette.ink,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const BenefitTile(
                title: 'Birthday facial gift',
                subtitle:
                    'Enjoy a complimentary express facial during your birthday month.',
                icon: Icons.cake_outlined,
              ),
              const SizedBox(height: 8),
              const BenefitTile(
                title: 'Priority booking',
                subtitle:
                    'Reserve new launches and appointment slots ahead of public release.',
                icon: Icons.event_available_rounded,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: BeautyPalette.softSurface,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recent activity',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const _ActivityRow(
                      label: 'Hydra Dew Serum',
                      meta: 'Purchased today',
                      points: '+480 pts',
                    ),
                    const Divider(height: 20, color: BeautyPalette.border),
                    const _ActivityRow(
                      label: 'Member birthday bonus',
                      meta: 'Added yesterday',
                      points: '+1,000 pts',
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Progress to Platinum',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: const LinearProgressIndicator(
                        value: 0.92,
                        minHeight: 10,
                        backgroundColor: Colors.white,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          BeautyPalette.gold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Only RM126.00 away from your next tier upgrade.',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: BeautyPalette.ink,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Open your rewards wallet',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: BeautyPalette.shell,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Review your points, redemption history, and perks.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: BeautyPalette.shell.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      color: BeautyPalette.gold,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RedeemDetailsScreen extends StatelessWidget {
  const RedeemDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [BeautyPalette.surface, BeautyPalette.blushSurface],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const StatusRow(
                rightText: '▮▮ 100%',
                leftWeight: FontWeight.w700,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: BeautyPalette.softSurface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: BeautyPalette.border),
                    ),
                    child: const Icon(
                      Icons.chevron_left_rounded,
                      color: BeautyPalette.muted,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          'Beauty Circle',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: 10,
                            color: BeautyPalette.gold,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Redeem Reward',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontSize: 17,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      BeautyPalette.surface,
                      BeautyPalette.softRose,
                      Color(0xFFE8CDAE),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: BeautyPalette.border),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x147F5D4A),
                      blurRadius: 26,
                      offset: Offset(0, 14),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _PillLabel(label: 'Luxury pick'),
                              const SizedBox(height: 10),
                              Text(
                                'Rose Renewal Elixir',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Velvet glow serum with peony stem cells and silk oils.',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 72,
                          height: 98,
                          decoration: BoxDecoration(
                            color: BeautyPalette.card,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: BeautyPalette.border),
                          ),
                          alignment: Alignment.center,
                          child: Container(
                            width: 24,
                            height: 64,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [BeautyPalette.ink, BeautyPalette.gold],
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: Container(
                                margin: const EdgeInsets.only(top: 6),
                                width: 14,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: BeautyPalette.ink.withValues(
                                    alpha: 0.25,
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: BeautyPalette.card.withValues(alpha: 0.82),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Your balance',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: 10,
                                  ),
                                ),
                                Text(
                                  '4,860 pts',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontSize: 22,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Redeem from 1,200 pts',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: 11,
                            color: BeautyPalette.accentPlum,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Choose your redemption',
                style: theme.textTheme.titleMedium?.copyWith(fontSize: 14),
              ),
              const SizedBox(height: 10),
              const Row(
                children: [
                  Expanded(
                    child: RedemptionOptionCard(
                      points: '1,200 pts',
                      label: 'Travel mini',
                      highlighted: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: RedemptionOptionCard(
                      points: '2,400 pts',
                      label: 'Full-size reward',
                      highlighted: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: BeautyPalette.softSurface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.workspace_premium_rounded,
                      size: 18,
                      color: BeautyPalette.gold,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Members redeeming today also receive complimentary gift wrap.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Text(
                    'Total redemption',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: BeautyPalette.ink,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '2,400 pts',
                    style: theme.textTheme.titleLarge?.copyWith(fontSize: 24),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                height: 52,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF8A6150), BeautyPalette.gold],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x187F5D4A),
                      blurRadius: 18,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  'Redeem Now',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: BeautyPalette.surface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HeroMembershipCard extends StatelessWidget {
  const HeroMembershipCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF402B35),
            BeautyPalette.accentPlum,
            BeautyPalette.rose,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _PillLabel(
                label: 'Rose Gold Member',
                background: Colors.white.withValues(alpha: 0.15),
                foreground: BeautyPalette.surface,
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '92% to Platinum',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: BeautyPalette.surface,
                    fontWeight: FontWeight.w700,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Alya Sofea',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: BeautyPalette.surface,
              fontSize: 28,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Available points',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: BeautyPalette.surface.withValues(alpha: 0.82),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '12,480',
                style: theme.textTheme.headlineLarge?.copyWith(
                  color: BeautyPalette.surface,
                  fontSize: 40,
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  'Worth RM124.80',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: BeautyPalette.surface,
                    fontSize: 14,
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

class QuickActionCard extends StatelessWidget {
  const QuickActionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.background,
    this.borderColor,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color background;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 170,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
        border: borderColor == null ? null : Border.all(color: borderColor!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: BeautyPalette.gold, size: 20),
          const Spacer(),
          Text(title, style: theme.textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(subtitle, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class BenefitTile extends StatelessWidget {
  const BenefitTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: BeautyPalette.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: BeautyPalette.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: BeautyPalette.softSurface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: BeautyPalette.gold),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(subtitle, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RedemptionOptionCard extends StatelessWidget {
  const RedemptionOptionCard({
    super.key,
    required this.points,
    required this.label,
    required this.highlighted,
  });

  final String points;
  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: highlighted ? const Color(0xFFE8C887) : BeautyPalette.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: highlighted ? const Color(0xFFCFAC67) : BeautyPalette.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            points,
            style: theme.textTheme.titleMedium?.copyWith(fontSize: 20),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: BeautyPalette.ink,
              fontWeight: FontWeight.w600,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class StatusRow extends StatelessWidget {
  const StatusRow({
    super.key,
    required this.rightText,
    required this.leftWeight,
  });

  final String rightText;
  final FontWeight leftWeight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Text(
          '9:41',
          style: theme.textTheme.titleMedium?.copyWith(
            fontSize: 15,
            fontWeight: leftWeight,
          ),
        ),
        const Spacer(),
        Text(
          rightText,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: BeautyPalette.ink,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({
    required this.label,
    required this.meta,
    required this.points,
  });

  final String label;
  final String meta;
  final String points;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(meta, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
        Text(
          points,
          style: theme.textTheme.titleMedium?.copyWith(
            color: BeautyPalette.successText,
          ),
        ),
      ],
    );
  }
}

class _PillLabel extends StatelessWidget {
  const _PillLabel({
    required this.label,
    this.background = BeautyPalette.softSurface,
    this.foreground = BeautyPalette.muted,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: foreground,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class BeautyPalette {
  static const Color shell = Color(0xFFFFF7F2);
  static const Color surface = Color(0xFFFFF9F4);
  static const Color card = Color(0xFFFFFDFC);
  static const Color softSurface = Color(0xFFF8EFE7);
  static const Color blushSurface = Color(0xFFF6E9E1);
  static const Color gold = Color(0xFFC9A46A);
  static const Color rose = Color(0xFFDFA7B2);
  static const Color softRose = Color(0xFFF3D9DF);
  static const Color accentPlum = Color(0xFF8D5C6D);
  static const Color ink = Color(0xFF332722);
  static const Color muted = Color(0xFF7B675C);
  static const Color border = Color(0xFFE9D9CC);
  static const Color successText = Color(0xFF507562);
}
