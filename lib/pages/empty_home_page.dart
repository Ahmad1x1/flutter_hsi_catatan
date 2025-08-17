import 'dart:ui';
import 'package:flutter/material.dart';

/// Empty state yang fresh: app bar minimalis, glass card ilustratif,
/// CTA utama Create Note, dan quick actions dalam bentuk chips.
class EmptyHomePage extends StatelessWidget {
  const EmptyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final primary = cs.primary;

    return Scaffold(
      // ===== App Bar minimalis + ikon-ikon berguna =====
      appBar: AppBar(
        elevation: 0,
        titleSpacing: 16,
        title: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: primary,
              child: const Icon(Icons.edit_note_rounded, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 8),
            Text('HSI Notes', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Search',
            icon: const Icon(Icons.search_rounded),
            onPressed: () {},
          ),
          IconButton(
            tooltip: 'Filters',
            icon: const Icon(Icons.tune_rounded),
            onPressed: () {},
          ),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: Stack(
        children: [
          // ===== Dekorasi lembut (blobs transparan) agar modern tapi tetap minimal ====
          Positioned(
            top: -40,
            right: -30,
            child: _Blob(color: primary.withOpacity(0.08), size: 160),
          ),
          Positioned(
            bottom: 80,
            left: -20,
            child: _Blob(color: primary.withOpacity(0.06), size: 120),
          ),

          // ===== Konten utama (center) =====
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ---- Ilustrasi: glass card + ikon melayang ----
                    _GlassIllustration(),

                    const SizedBox(height: 28),

                    // ---- Judul & subjudul (baru, beda copy) ----
                    Text(
                      'Start Something Great',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Turn your ideas into clean, searchable notes.\nKeep it simple — one tap to begin.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.35),
                    ),

                    const SizedBox(height: 24),

                    // ---- CTA utama dan sekunder ----
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FilledButton.icon(
                          icon: const Icon(Icons.note_add_rounded),
                          label: const Text('Create Note'),
                          onPressed: () => Navigator.pushNamed(context, '/note'),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton.icon(
                          icon: const Icon(Icons.upload_file_rounded),
                          label: const Text('Import'),
                          onPressed: () {},
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ---- Quick actions (ikon-ikon konteks) ----
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: const [
                        _QuickChip(icon: Icons.checklist_rounded, label: 'Checklist'),
                        _QuickChip(icon: Icons.mic_none_rounded, label: 'Voice'),
                        _QuickChip(icon: Icons.photo_outlined, label: 'Photo'),
                        _QuickChip(icon: Icons.label_outline_rounded, label: 'Tags'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ===== Ilustrasi glassmorphism minimal =====
class _GlassIllustration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final primary = cs.primary;

    return SizedBox(
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // garis tipis vertikal sebagai aksen
          Positioned(
            right: 40,
            top: 24,
            child: Container(width: 1.4, height: 88, color: cs.outlineVariant),
          ),

          // kartu kaca
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                width: 280,
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: cs.surface.withOpacity(0.65),
                  border: Border.all(color: cs.outlineVariant),
                ),
              ),
            ),
          ),

          // square utama
          Container(
            width: 92,
            height: 92,
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: primary.withOpacity(0.28), blurRadius: 24, offset: const Offset(0, 8)),
              ],
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.lightbulb_rounded, color: Colors.white, size: 38),
          ),

          // ikon-ikon melayang
          const Positioned(left: 28, top: 64, child: _FloatingMini(icon: Icons.text_snippet_rounded)),
          const Positioned(right: 24, top: 18, child: _FloatingMini(icon: Icons.bookmarks_rounded)),
          const Positioned(right: 26, bottom: 18, child: _FloatingMini(icon: Icons.check_circle_rounded, emphasis: true)),
        ],
      ),
    );
  }
}

class _FloatingMini extends StatelessWidget {
  const _FloatingMini({required this.icon, this.emphasis = false});
  final IconData icon;
  final bool emphasis;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: cs.outlineVariant),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 6))],
      ),
      child: Icon(icon, size: 20, color: emphasis ? cs.primary : cs.onSurface.withOpacity(0.75)),
    );
  }
}

/// ===== Quick chip dengan ikon =====
class _QuickChip extends StatelessWidget {
  const _QuickChip({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      onPressed: () {},
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    );
  }
}

/// ===== Dekorasi blob (lingkaran lembut transparan) =====
class _Blob extends StatelessWidget {
  const _Blob({required this.color, required this.size});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color, blurRadius: 40, spreadRadius: 10)],
      ),
    );
  }
}
