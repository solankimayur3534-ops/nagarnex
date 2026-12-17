import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../core/constants.dart';
import '../widgets/animated_logo.dart';

class _TeamMemberSpec {
  final String initials;
  final String name;
  final String role;
  final String trackTag;
  final String bio;
  final List<String> deliverables;
  final Color accent;
  final Color softAccent;

  const _TeamMemberSpec({
    required this.initials,
    required this.name,
    required this.role,
    required this.trackTag,
    required this.bio,
    required this.deliverables,
    required this.accent,
    required this.softAccent,
  });
}

class _FeatureJumpSpec {
  final String title;
  final String route;
  final IconData icon;

  const _FeatureJumpSpec({
    required this.title,
    required this.route,
    required this.icon,
  });
}

class TeamPortfolioScreen extends StatelessWidget {
  const TeamPortfolioScreen({super.key});

  static const String _repoUrl =
      'https://github.com/solankimayur3534-ops/nagarnex';

  static const List<_TeamMemberSpec> _members = [
    _TeamMemberSpec(
      initials: 'MS',
      name: 'Mayur Solanki',
      role: 'System Architecture, AI Vision & Geo-Engine',
      trackTag: 'Architecture · Slides 4–6',
      bio:
          'Architected the end-to-end 5-step waste accountability pipeline, browser EXIF privacy stripping, serverless Vision AI proxy, and spatial clustering.',
      deliverables: [
        'POST /api/vision proxy',
        '150 m Haversine clustering',
        '50 m GPS verification',
        'Supabase & security rules',
      ],
      accent: AppColors.forest,
      softAccent: AppColors.emeraldSoft,
    ),
    _TeamMemberSpec(
      initials: 'SU',
      name: 'Surmila',
      role: 'Problem Research, Waste Validation & Compliance',
      trackTag: 'Research · Slides 1–3, 9',
      bio:
          'Led Bengaluru MSW shortfall research, legacy complaint failure analysis, non-government initiative positioning, and transparent Demo Data governance.',
      deliverables: [
        'TPD & blackspot research',
        'Gap & closure analysis',
        'Demo Data labelling',
        'Citizen privacy compliance',
      ],
      accent: AppColors.emeraldDark,
      softAccent: AppColors.emeraldSoft,
    ),
    _TeamMemberSpec(
      initials: 'AK',
      name: 'Azim Khan',
      role: 'UI/UX Design System, 4-Tab PWA & Roadmap',
      trackTag: 'Product UI · Slides 7, 10',
      bio:
          'Designed the Warm Daylight Civic interface, responsive mobile & desktop shells, interactive Judge Tour, and the phased civic adoption roadmap.',
      deliverables: [
        '4-tab PWA interface',
        'Warm Daylight design tokens',
        '4-Step Judge Tour',
        'Neighborhood pilot roadmap',
      ],
      accent: AppColors.info,
      softAccent: AppColors.infoSoft,
    ),
    _TeamMemberSpec(
      initials: 'FS',
      name: 'Farhan Sheikh',
      role: 'QA Verification, Bengaluru Dataset & Launch Outreach',
      trackTag: 'QA & Data · Slide 8',
      bio:
          'Verified cross-device mobile camera & UI flows, curated Bengaluru ward/collection-center & Power BI CSV tables, and coordinated launch outreach.',
      deliverables: [
        'Cross-device mobile QA',
        'Bengaluru ward CSVs',
        'Power BI analytics checks',
        'Launch film & outreach',
      ],
      accent: AppColors.warning,
      softAccent: AppColors.warningSoft,
    ),
  ];

  static const List<_FeatureJumpSpec> _modules = [
    _FeatureJumpSpec(
      title: 'Live Map',
      route: '/map',
      icon: Icons.map_outlined,
    ),
    _FeatureJumpSpec(
      title: '15s AI Intake',
      route: '/intake',
      icon: Icons.add_a_photo_outlined,
    ),
    _FeatureJumpSpec(
      title: 'Ward Index',
      route: '/ward-index',
      icon: Icons.analytics_outlined,
    ),
    _FeatureJumpSpec(
      title: 'Micro-Drives',
      route: '/drives',
      icon: Icons.groups_outlined,
    ),
    _FeatureJumpSpec(
      title: 'Rectified Board',
      route: '/board',
      icon: Icons.qr_code_2_rounded,
    ),
    _FeatureJumpSpec(
      title: 'BI Dashboard',
      route: '/bi-dashboard',
      icon: Icons.bar_chart_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dark forest-emerald portfolio hero banner matching Landing aesthetics
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF041F17),
                      AppColors.forest,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.forest.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const AnimatedLogo(size: 36, darkBackground: true),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.emeraldMint.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color:
                                  AppColors.emeraldMint.withValues(alpha: 0.45),
                            ),
                          ),
                          child: const Text(
                            'TEAM BYTES WARRIOR · TUTEDUDE BUILDATHON',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                              color: AppColors.emeraldMint,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Meet the Builders Behind NagarNex',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Four complementary owners across architecture, urban research, UI/UX engineering, and QA verification — building citizen-verified waste accountability for Bengaluru.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Color(0xFFE2E8F0),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton.icon(
                          onPressed: () => context.go('/map'),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.emeraldMint,
                            foregroundColor: const Color(0xFF041F17),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: const Icon(Icons.map_outlined, size: 17),
                          label: const Text(
                            'Explore Live App',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {
                            Clipboard.setData(
                                const ClipboardData(text: _repoUrl));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    'GitHub link copied: $_repoUrl'),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.4)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: const Icon(Icons.code_rounded, size: 17),
                          label: const Text('Copy GitHub Repo'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Section heading
              const Text(
                'CORE TEAM ROSTER & RESPONSIBILITIES',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.7,
                  color: AppColors.emeraldDark,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                '4 Members · Non-Overlapping Ownership',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 14),

              // Responsive 2-column desktop / 1-column mobile member grid
              LayoutBuilder(
                builder: (context, constraints) {
                  final twoCols = constraints.maxWidth >= 740;
                  final cardWidth = twoCols
                      ? (constraints.maxWidth - 16) / 2
                      : constraints.maxWidth;
                  return Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: _members
                        .map((m) => SizedBox(
                              width: cardWidth,
                              child: _TeamMemberCard(member: m),
                            ))
                        .toList(),
                  );
                },
              ),
              const SizedBox(height: 20),

              // Interactive Platform Showcase Strip
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Shipped Modules — Click to Inspect Live',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Built with Flutter Web, Riverpod, GoRouter, flutter_map, Vercel Serverless Vision AI & Supabase.',
                      style:
                          TextStyle(fontSize: 12.5, color: AppColors.inkMuted),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _modules
                          .map(
                            (mod) => ActionChip(
                              avatar: Icon(mod.icon,
                                  size: 16, color: AppColors.forest),
                              label: Text(
                                mod.title,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ink,
                                ),
                              ),
                              backgroundColor: AppColors.surfaceMuted,
                              side: const BorderSide(color: AppColors.border),
                              onPressed: () => context.go(mod.route),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Compliance disclaimer bar
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Text(
                  AppConstants.disclaimerText,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.inkSecondary,
                    height: 1.4,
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

class _TeamMemberCard extends StatelessWidget {
  final _TeamMemberSpec member;

  const _TeamMemberCard({required this.member});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.forest.withValues(alpha: 0.05),
            blurRadius: 12,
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
              CircleAvatar(
                radius: 24,
                backgroundColor: member.softAccent,
                child: Text(
                  member.initials,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: member.accent,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      member.name,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      member.role,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: member.accent,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
            decoration: BoxDecoration(
              color: member.softAccent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              member.trackTag,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: member.accent,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            member.bio,
            style: const TextStyle(
              fontSize: 12.5,
              color: AppColors.inkSecondary,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: member.deliverables
                .map(
                  (d) => Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(
                      d,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
