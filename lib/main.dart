import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'helper/appColors.dart';
import 'helper/responsive.dart';

void main() {
  runApp(const MyApp());
}

/// =====================
/// APP
/// =====================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fahim Portfolio',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.transparent,
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => HomePage(),
        );
      },
    );
  }
}

/// =====================
/// HOME
/// =====================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static final GlobalKey heroKey     = GlobalKey();
  static final GlobalKey projectsKey = GlobalKey();
  static final GlobalKey contactKey  = GlobalKey();

  static void scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff0F172A),
              Color(0xff111827),
              Color(0xff1E293B),
              Color(0xff0F172A),
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Navbar(
                onHome:     () => scrollTo(heroKey),
                onProjects: () => scrollTo(projectsKey),
                onContact:  () => scrollTo(contactKey),
              ),
              HeroSection(key: heroKey),
              const AboutSection(),
              const SkillsSection(),
              const EducationSection(),
              ProjectsSection(key: projectsKey),
              ContactSection(key: contactKey),
              const FooterSection(),
            ],
          ),
        ),
      ),
    );
  }
}

/// =====================
/// NAVBAR
/// =====================
class Navbar extends StatelessWidget {
  final VoidCallback onHome;
  final VoidCallback onProjects;
  final VoidCallback onContact;

  const Navbar({
    super.key,
    required this.onHome,
    required this.onProjects,
    required this.onContact,
  });

  Widget _navItem(String label, VoidCallback onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Text(label, style: const TextStyle(color: AppColors.text)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "FAHIM",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            Row(
              children: [
                _navItem("Home",     onHome),
                const SizedBox(width: 20),
                _navItem("Projects", onProjects),
                const SizedBox(width: 20),
                _navItem("Contact",  onContact),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// =====================
/// HERO SECTION
/// =====================
class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _text() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Hello, I'm", style: TextStyle(color: AppColors.text)),
        const SizedBox(height: 10),
        const Text(
          "MD. FAHIM MEHEMMOD",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 10),
        const Text("Flutter Developer",
            style: TextStyle(color: AppColors.primary)),
        const SizedBox(height: 10),
        const Text(
          "Flutter developer with published apps on Play Store & App Store.",
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: downloadCV,
          child: Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.blue, Colors.purple, Colors.cyan],
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.download_rounded, color: Colors.white),
                SizedBox(width: 10),
                Text(
                  "Download CV",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _image() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 12 * _controller.value),
          child: Transform.scale(
            scale: 1 + (_controller.value * 0.05),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 230,
                  height: 230,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.blue.withOpacity(0.35),
                        Colors.purple.withOpacity(0.25),
                        Colors.cyan.withOpacity(0.15),
                        Colors.transparent,
                      ],
                      stops: const [0.2, 0.5, 0.8, 1.0],
                    ),
                  ),
                ),
                Container(
                  width: 270,
                  height: 270,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.cyan.withOpacity(0.15),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Colors.blue, Colors.purple, Colors.cyan],
                    ),
                  ),
                  child: const CircleAvatar(
                    radius: 90,
                    backgroundImage:
                    AssetImage('assets/profile/fahim.png'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Responsive.isMobile(context)
          ? Column(
        children: [
          _text(),
          const SizedBox(height: 30),
          _image(),
        ],
      )
          : Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _text(),
          _image(),
        ],
      ),
    );
  }
}

/// =====================
/// CV DOWNLOAD
/// =====================
Future<void> downloadCV() async {
  const url =
      "https://drive.google.com/uc?export=download&id=1nyl3K2M8f2b3D3ejSzlhcRtYPsW6ZdSt";
  final Uri uri = Uri.parse(url);
  try {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (e) {
    debugPrint("CV download failed: $e");
  }
}

/// =====================
/// ABOUT SECTION
/// =====================
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(40),
      child: Column(
        children: [
          Text("About Me",
              style: TextStyle(fontSize: 28, color: AppColors.text)),
          SizedBox(height: 20),
          Text(
            "I am a student and Flutter developer with 5 months of experience.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

/// =====================
/// SKILLS DATA
/// =====================
final List<Map<String, dynamic>> skills = [
  {"title": "Flutter",  "desc": "Cross-platform apps",  "icon": Icons.phone_android_rounded},
  {"title": "Firebase", "desc": "Backend & Auth",        "icon": Icons.local_fire_department_rounded},
  {"title": "REST API", "desc": "API Integration",       "icon": Icons.api_rounded},
  {"title": "Provider", "desc": "State Management",      "icon": Icons.settings_input_component_rounded},
  {"title": "GitHub",   "desc": "Version Control",       "icon": Icons.code_rounded},
  {"title": "UI/UX",    "desc": "Design Skills",         "icon": Icons.palette_rounded},
];

/// =====================
/// SKILLS SECTION
/// =====================
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    int crossAxisCount = Responsive.isMobile(context)
        ? 1
        : Responsive.isTablet(context)
        ? 2
        : 3;

    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          const Text("Skills",
              style: TextStyle(fontSize: 28, color: AppColors.text)),
          const SizedBox(height: 30),
          GridView.builder(
            itemCount: skills.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: 3.2,
            ),
            itemBuilder: (context, index) {
              return SkillCard(
                skills[index]["title"] as String,
                skills[index]["desc"]  as String,
                skills[index]["icon"]  as IconData,
              );
            },
          ),
        ],
      ),
    );
  }
}

/// =====================
/// SKILL CARD
/// =====================
class SkillCard extends StatelessWidget {
  final String   title;
  final String   desc;
  final IconData icon;

  const SkillCard(this.title, this.desc, this.icon, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: AppColors.text)),
                const SizedBox(height: 4),
                Text(desc,
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// =====================
/// EDUCATION SECTION
/// =====================
class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          const Text("Education",
              style: TextStyle(fontSize: 28, color: AppColors.text)),
          const SizedBox(height: 30),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: const [
              EducationCard(
                title: "Diploma in Engineering",
                institute: "Munshiganj Polytechnic Institute",
                desc: "CST\nPassing Year: 2026",
              ),
              EducationCard(
                title: "SSC (Vocational)",
                institute: "Technical School & College",
                desc: "RAC\nPassing Year: 2021",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class EducationCard extends StatelessWidget {
  final String title;
  final String institute;
  final String desc;

  const EducationCard({
    super.key,
    required this.title,
    required this.institute,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.school, color: AppColors.primary),
          const SizedBox(height: 10),
          Text(title,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text)),
          const SizedBox(height: 8),
          Text(institute, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text(desc, style: const TextStyle(color: Colors.white54)),
        ],
      ),
    );
  }
}

/// =====================
/// PROJECT MODEL
/// =====================
class ProjectModel {
  final String title;
  final String image;
  final String description;

  const ProjectModel({
    required this.title,
    required this.image,
    required this.description,
  });
}

final List<ProjectModel> projects = [
  ProjectModel(
    title: "Smart Rent App",
    image: "https://images.unsplash.com/photo-1522708323590-d24dbb6b0267",
    description:
    "A full-featured rental management app that allows landlords to list properties, "
        "manage tenants, collect rent payments, and track maintenance requests — all in one place. "
        "Built with Flutter and Firebase for real-time data sync.",
  ),
  ProjectModel(
    title: "E-Commerce App",
    image: "https://images.unsplash.com/photo-1523275335684-37898b6baf30",
    description:
    "A modern shopping app with product listings, cart management, order tracking, "
        "and secure checkout. Integrated with REST APIs for product data and Provider "
        "for state management. Published on the Google Play Store.",
  ),
  ProjectModel(
    title: "Task Manager",
    image: "https://images.unsplash.com/photo-1551288049-bebda4e38f71",
    description:
    "A productivity app to create, organise, and track daily tasks with priority levels, "
        "due dates, and completion status. Features local notifications and offline support "
        "using Flutter and Firebase Firestore.",
  ),
];

/// =====================
/// PROJECTS SECTION
/// =====================
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          const Text("Projects",
              style: TextStyle(fontSize: 28, color: AppColors.text)),
          const SizedBox(height: 30),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: projects
                .map((p) => ProjectCard(project: p))
                .toList(),
          ),
        ],
      ),
    );
  }
}

/// =====================
/// PROJECT CARD (hover + tap → modal)
/// =====================
class ProjectCard extends StatefulWidget {
  final ProjectModel project;

  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard>
    with SingleTickerProviderStateMixin {
  bool _hovered = false;
  late AnimationController _animController;
  late Animation<double> _scaleAnim;
  late Animation<double> _overlayAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 1.04).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
    _overlayAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _onHover(bool hover) {
    setState(() => _hovered = hover);
    if (hover) {
      _animController.forward();
    } else {
      _animController.reverse();
    }
  }

  void _openModal(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (_) => ProjectModal(project: widget.project),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => _onHover(true),
      onExit:  (_) => _onHover(false),
      child: GestureDetector(
        onTap: () => _openModal(context),
        child: AnimatedBuilder(
          animation: _animController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnim.value,
              child: Container(
                width: 300,
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _hovered
                        ? AppColors.primary.withOpacity(0.6)
                        : Colors.white12,
                  ),
                  boxShadow: _hovered
                      ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.25),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ]
                      : [],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Image with hover overlay
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16)),
                          child: Image.network(
                            widget.project.image,
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        /// Gradient overlay on hover
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16)),
                          child: AnimatedOpacity(
                            opacity: _overlayAnim.value,
                            duration: const Duration(milliseconds: 200),
                            child: Container(
                              height: 160,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    Colors.black.withOpacity(0.7),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                              alignment: Alignment.center,
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.open_in_full_rounded,
                                      color: Colors.white, size: 18),
                                  SizedBox(width: 6),
                                  Text(
                                    "View Details",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    /// Title + short description
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.project.title,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: AppColors.text,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.project.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                          /// "Read more" hint
                          Row(
                            children: [
                              Text(
                                "Tap to read more",
                                style: TextStyle(
                                  color: AppColors.primary.withOpacity(0.8),
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(Icons.arrow_forward_rounded,
                                  size: 12,
                                  color: AppColors.primary.withOpacity(0.8)),
                            ],
                          ),
                        ],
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

/// =====================
/// PROJECT MODAL
/// =====================
class ProjectModal extends StatelessWidget {
  final ProjectModel project;

  const ProjectModal({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: SingleChildScrollView(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 560),
          decoration: BoxDecoration(
            color: const Color(0xff1E293B),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Hero image
              ClipRRect(
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.network(
                  project.image,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
        
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Title row with close button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            project.title,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppColors.text,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.white10,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.close_rounded,
                                color: Colors.white70, size: 18),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
        
                    /// Accent divider
                    Container(
                      width: 40,
                      height: 3,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.blue, Colors.purple],
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 16),
        
                    /// Full description
                    Text(
                      project.description,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.7,
                      ),
                    ),
                    const SizedBox(height: 24),
        
                    /// Close button
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Colors.white10,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Close",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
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

/// =====================
/// CONTACT SECTION
/// =====================
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(40),
      child: Column(
        children: [
          Text("Contact",
              style: TextStyle(fontSize: 28, color: AppColors.text)),
          SizedBox(height: 20),
          Text("Email: mdfahimmehemmod@gmail.com",
              style: TextStyle(color: Colors.white70)),
          SizedBox(height: 8),
          Text("Phone / WhatsApp: +8801600237552",
              style: TextStyle(color: Colors.white70)),
          SizedBox(height: 8),
          Text("LinkedIn: MD. Fahim Mehemmod",
              style: TextStyle(color: Colors.white70)),
          SizedBox(height: 8),
          Text("GitHub: mdfahimmehemmod2005",
              style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

/// =====================
/// FOOTER
/// =====================
class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Text("© 2026 Fahim",
          style: TextStyle(color: Colors.white54)),
    );
  }
}