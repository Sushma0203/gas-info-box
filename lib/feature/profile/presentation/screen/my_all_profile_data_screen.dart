import 'dart:io';
import 'package:flutter/material.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';

class ProfileData {
  final String fullName;
  final String phone;
  final DateTime? dob;
  final String permAddr;
  final String permCity;
  final String permZip;
  final bool sameAsPerm;
  final String? tempAddr;
  final String? tempCity;
  final String? tempZip;
  final String? citizenshipFrontPath;
  final String? citizenshipBackPath;

  const ProfileData({
    required this.fullName,
    required this.phone,
    required this.dob,
    required this.permAddr,
    required this.permCity,
    required this.permZip,
    required this.sameAsPerm,
    this.tempAddr,
    this.tempCity,
    this.tempZip,
    this.citizenshipFrontPath,
    this.citizenshipBackPath,
  });

  factory ProfileData.fake() => ProfileData(
        fullName: 'Aayush Ali',
        phone: '+977 9812345678',
        dob: DateTime(1998, 7, 15),
        permAddr: 'Ward No. 5, New Road',
        permCity: 'Kathmandu',
        permZip: '44600',
        sameAsPerm: false,
        tempAddr: 'Jhamsikhel 3',
        tempCity: 'Lalitpur',
        tempZip: '44700',
        citizenshipFrontPath: null,
        citizenshipBackPath: null,
      );
}

class ProfileDetailsPage extends StatelessWidget {
  final ProfileData data;

  const ProfileDetailsPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final primary = AppColors.primaryColor.lightModeColor;
    final onPrimary = _on(primary);
    final t = Theme.of(context).textTheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: primary,
            foregroundColor: onPrimary,
            title: const Text('My Profile'),
            actions: [
              IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
            ],
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _HeaderCard(name: data.fullName),
                      const SizedBox(height: 16),
                      _Section(
                        title: 'Personal Information',
                        icon: Icons.person,
                        children: [
                          _RowItem('Full name', data.fullName),
                          _RowItem('Phone', data.phone),
                          _RowItem('Date of birth', _fmtDate(data.dob)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _Section(
                        title: 'Addresses',
                        icon: Icons.home_work_rounded,
                        children: [
                          _RowItem('Permanent',
                              '${data.permAddr}, ${data.permCity} ${data.permZip}'),
                          if (!data.sameAsPerm)
                            _RowItem('Temporary',
                                '${data.tempAddr ?? '-'}, ${data.tempCity ?? ''} ${data.tempZip ?? ''}'),
                          if (data.sameAsPerm)
                            _NoteChip(
                                text: 'Temporary address same as permanent'),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _Section(
                        title: 'Citizenship Documents',
                        icon: Icons.badge,
                        children: [
                          _Docs(
                              front: data.citizenshipFrontPath,
                              back: data.citizenshipBackPath),
                          if (data.citizenshipFrontPath == null ||
                              data.citizenshipBackPath == null)
                            const _NoteChip(
                                text: 'One or more documents missing'),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.ios_share),
                              label: const Text('Share'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.edit),
                              label: const Text('Edit'),
                              style: FilledButton.styleFrom(
                                backgroundColor: primary,
                                foregroundColor: onPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Color _on(Color c) => c.computeLuminance() > 0.5 ? Colors.black : Colors.white;

String _fmtDate(DateTime? d) {
  if (d == null) return '-';
  final m = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '${d.year}-$m-$day';
}

class _HeaderCard extends StatelessWidget {
  final String name;

  const _HeaderCard({required this.name});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final initials = name.trim().isEmpty
        ? '?'
        : name
            .trim()
            .split(RegExp(r'\s+'))
            .take(2)
            .map((e) => e[0])
            .join()
            .toUpperCase();

    return ShadowBorderContainer(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 16, 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: cs.primaryContainer,
              child: Text(
                initials,
                style: TextStyle(
                  color: cs.onPrimaryContainer,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name.isEmpty ? '-' : name,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                const _NoteChip(text: 'Profile complete'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _Section({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, color: cs.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const Spacer(),
              ],
            ),
            const SizedBox(height: 12),
            ..._withDividers(children),
          ],
        ),
      ),
    );
  }

  List<Widget> _withDividers(List<Widget> kids) {
    final out = <Widget>[];
    for (var i = 0; i < kids.length; i++) {
      out.add(kids[i]);
      if (i != kids.length - 1) out.add(const Divider(height: 18));
    }
    return out;
  }
}

class _RowItem extends StatelessWidget {
  final String label;
  final String value;

  const _RowItem(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final labelStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          fontWeight: FontWeight.w600,
        );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 160, child: Text(label, style: labelStyle)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value.isEmpty ? '-' : value,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

class _Docs extends StatelessWidget {
  final String? front;
  final String? back;

  const _Docs({required this.front, required this.back});

  @override
  Widget build(BuildContext context) {
    Widget tile(String label, String? path) {
      final cs = Theme.of(context).colorScheme;
      final has = path != null && path.isNotEmpty;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style:
                  const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          AspectRatio(
            aspectRatio: 4 / 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHighest,
                  border: Border.all(color: cs.outlineVariant),
                ),
                child: has
                    ? Image.file(File(path!), fit: BoxFit.cover)
                    : Center(
                        child: Icon(Icons.image_not_supported_outlined,
                            color: cs.outline)),
              ),
            ),
          ),
        ],
      );
    }

    return LayoutBuilder(
      builder: (_, c) {
        final wide = c.maxWidth >= 560;
        return wide
            ? Row(
                children: [
                  Expanded(child: tile('Front side', front)),
                  const SizedBox(width: 12),
                  Expanded(child: tile('Back side', back)),
                ],
              )
            : Column(
                children: [
                  tile('Front side', front),
                  const SizedBox(height: 12),
                  tile('Back side', back),
                ],
              );
      },
    );
  }
}

class _NoteChip extends StatelessWidget {
  final String text;

  const _NoteChip({required this.text});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: cs.primary.withOpacity(0.08),
        border: Border.all(color: cs.primary.withOpacity(0.18)),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .labelSmall
            ?.copyWith(color: cs.primary, fontWeight: FontWeight.w700),
      ),
    );
  }
}
