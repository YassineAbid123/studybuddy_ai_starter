import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../../../auth/domain/usecases/sign_out.dart';
import '../../../auth/domain/usecases/watch_auth_state.dart';

class SubjectsPage extends StatelessWidget {
  const SubjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AppUser?>(
      stream: sl<WatchAuthState>()(),
      initialData: sl<AuthRepository>().currentUser,
      builder: (context, snapshot) {
        final user = snapshot.data;
        return _SubjectsScaffold(name: user?.displayName ?? 'étudiant');
      },
    );
  }
}

class _SubjectsScaffold extends StatelessWidget {
  const _SubjectsScaffold({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('StudyBuddy'),
        actions: [
          IconButton(
            tooltip: 'Se déconnecter',
            onPressed: () => sl<SignOut>()(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('Matière'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            HomeHeader(name: name),
            const SizedBox(height: 16),
            const SubjectFilters(),
            const SizedBox(height: 16),
            const SubjectCard(
              name: 'Flutter',
              notes: 4,
              color: Color(0xFF0F6E6B),
              preview: 'Layouts, contraintes, Row et Column.',
            ),
            const SubjectCard(
              name: 'Réseaux',
              notes: 2,
              color: Color(0xFF3D5A80),
              preview: 'Adressage IP et masques de sous-réseau.',
            ),
            const SubjectCard(
              name: 'Bases de données',
              notes: 3,
              color: Color(0xFF9A3412),
              preview: 'Modèle relationnel et clés étrangères.',
            ),
          ],
        ),
      ),
    );
  }
}

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bonjour $name',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const Text('Tes matières, au même endroit.'),
            ],
          ),
        ),
        const StudyBadge(label: '120 XP'),
      ],
    );
  }
}

class StudyBadge extends StatelessWidget {
  const StudyBadge({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Theme.of(context).colorScheme.primary),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Text(label),
      ),
    );
  }
}

class SubjectFilters extends StatelessWidget {
  const SubjectFilters({super.key});

  static const filters = ['Toutes', 'En cours', 'À réviser', 'Quiz'];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final filter in filters) FilterChipLabel(filter),
      ],
    );
  }
}

class FilterChipLabel extends StatelessWidget {
  const FilterChipLabel(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final selected = label == 'Toutes';
    return DecoratedBox(
      decoration: BoxDecoration(
        color: selected
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          label,
          style: TextStyle(
            color: selected
                ? Theme.of(context).colorScheme.onPrimary
                : Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}

class SubjectCard extends StatelessWidget {
  const SubjectCard({
    super.key,
    required this.name,
    required this.notes,
    required this.color,
    required this.preview,
  });

  final String name;
  final int notes;
  final Color color;
  final String preview;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              SubjectMark(color: color, notes: notes),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      preview,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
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

class SubjectMark extends StatelessWidget {
  const SubjectMark({super.key, required this.color, required this.notes});

  final Color color;
  final int notes;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SizedBox.square(
          dimension: 48,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        Positioned(
          right: -4,
          top: -4,
          child: NoteCount(count: notes),
        ),
      ],
    );
  }
}

class NoteCount extends StatelessWidget {
  const NoteCount({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 18,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: Color(0xFF0F6E6B),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            '$count',
            style: const TextStyle(color: Colors.white, fontSize: 10),
          ),
        ),
      ),
    );
  }
}
