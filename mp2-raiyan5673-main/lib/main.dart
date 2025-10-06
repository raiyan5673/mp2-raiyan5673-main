<<<<<<< HEAD
import 'package:flutter/material.dart';

void main() {
  runApp(const Placeholder());
}
=======
// =============================
// CS 442 – MP2: Profile Page
// Single‑screen Flutter app that shows a static profile using a clean
// widget hierarchy and a simple data model separated from layout.
// =============================
import 'package:flutter/material.dart';

void main() {
  // ---- Build the (static) data model
  final user = UserInfo(
    name: 'Raiyan Siddiqui',
    headline: 'Computer Science Student',
    companyOrSchool: 'Illinois Institute of Technology',
    phone: '(224)-666-3893',
    email: 'rsiddiqui3@hawk.illinoistech.edu',
    address1: '10 W 35st St.',
    address2: 'Chicago, IL 60616',
    about:
        'CS Student who enjoys mobile dev, cloud security, and pick‑up basketball. Always down to learn something new and ship small improvements every day.',
    interests: const ['Work', 'Cloud', 'Basketball', 'Chicago Food', 'Travel'],
    photos: const [
      'assets/images/profile.jpg',
      'assets/images/action.jpg',
      'assets/images/hobby.jpg',
    ],
    education: [
      EducationEntry(
        logo: 'assets/images/illinois-tech-logo.png',
        institution: 'Illinois Tech',
        degree: 'B.S. Computer Science (’26)',
        gpa: 3.8,
      ),
    ],
    projects: [
      ProjectInfo(
        title: 'Safety Navigation Assistant',
        description:
            'Prototype mobile app that surfaces safer walking routes using live incident data and SOS workflows.',
        technologies: const ['Flutter', 'Firebase', 'Maps'],
      ),
      ProjectInfo(
        title: 'Queueing System Simulator',
        description:
            'Academic simulator for resource control blocks and event‑driven workloads; YAML‑configured experiments.',
        technologies: const ['Python', 'Pandas'],
      ),
    ],
  );

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: UserInfoPage(user: user),
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
      useMaterial3: true,
    ),
  ));
}

// =============================
// Data Model 
// =============================
class UserInfo {
  final String name;
  final String headline;
  final String companyOrSchool;
  final String phone;
  final String email;
  final String address1;
  final String address2;
  final String about;
  final List<String> interests;
  final List<String> photos; 
  final List<EducationEntry> education;
  final List<ProjectInfo> projects;

  UserInfo({
    required this.name,
    required this.headline,
    required this.companyOrSchool,
    required this.phone,
    required this.email,
    required this.address1,
    required this.address2,
    required this.about,
    required this.interests,
    required this.photos,
    required this.education,
    required this.projects,
  });
}

class EducationEntry {
  final String logo; 
  final String institution;
  final String degree;
  final double gpa;
  EducationEntry({
    required this.logo,
    required this.institution,
    required this.degree,
    required this.gpa,
  });
}

class ProjectInfo {
  final String title;
  final String description;
  final List<String> technologies;
  ProjectInfo({
    required this.title,
    required this.description,
    required this.technologies,
  });
}

// =============================
// UI Widgets
// =============================
class UserInfoPage extends StatelessWidget {
  final UserInfo user;
  const UserInfoPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Raiyan Siddiqui Profile'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          
          _Section(
            title: 'About',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        user.photos.first,
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.name,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text('${user.headline} · ${user.companyOrSchool}'),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: -8,
                            children: user.interests
                                .map((i) => Chip(label: Text(i)))
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(user.about),
              ],
            ),
          ),

          // SECTION 2: Contact (with a nested Row/Column grid)
          _Section(
            title: 'Contact Info: ',
            child: Column(
              children: [
                _ContactRow(icon: Icons.phone, label: 'Phone', value: user.phone),
                const SizedBox(height: 8),
                _ContactRow(icon: Icons.email, label: 'Email', value: user.email),
                const SizedBox(height: 8),
                _ContactRow(
                  icon: Icons.location_on,
                  label: 'Address',
                  value: '${user.address1}\n${user.address2}',
                ),
              ],
            ),
          ),

          // SECTION 3: Education
          _Section(
            title: 'Education',
            child: Column(
              children: user.education
                  .map((e) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          children: [
                            Image.asset(e.logo, width: 48, height: 48),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(e.institution,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium),
                                  const SizedBox(height: 2),
                                  Text(e.degree),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Theme.of(context)
                                    .colorScheme
                                    .primaryContainer,
                              ),
                              child: Text('GPA ${e.gpa.toStringAsFixed(2)}'),
                            ),
                          ],
                        ),
                      ))
                  .toList(),
            ),
          ),

          // SECTION 4: Projects
          _Section(
            title: 'Projects',
            child: Column(
              children: user.projects
                  .map((p) => _ProjectTile(project: p))
                  .toList(),
            ),
          ),

          // SECTION 5: Photos (ensures >= 3 images appear on page)
          _Section(
            title: 'Photos',
            child: Row(
              children: user.photos
                  .take(3)
                  .map((p) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(p, height: 100, fit: BoxFit.cover),
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _ContactRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon),
        const SizedBox(width: 12),
        
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Text(value),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProjectTile extends StatelessWidget {
  final ProjectInfo project;
  const _ProjectTile({required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).colorScheme.primaryContainer.withOpacity(.35),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(project.title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(project.description),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: project.technologies
                .map((t) => Chip(label: Text(t)))
                .toList(),
          )
        ],
      ),
    );
  }
}

>>>>>>> 661a2ca (Initial commit for MP2 Flutter profile page)
