import 'package:flutter/material.dart';
import 'package:cyber_lab/core/responsive/responsive_layout.dart';
import 'package:cyber_lab/theme/spacing.dart';

class EncryptionScreen extends StatelessWidget {
  const EncryptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = CyberLabSpacing.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Encryption Explorer'),
      ),
      body: Padding(
        padding: EdgeInsets.all(spacing.lg),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = ResponsiveLayout.isMedium(context) ||
                ResponsiveLayout.isLarge(context);

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.key,
                          size: spacing.xl * 2.5,
                        ),
                        SizedBox(width: spacing.lg),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Understand how encryption protects your data.',
                                style: textTheme.headlineSmall,
                              ),
                              SizedBox(height: spacing.sm),
                              Text(
                                'Explore symmetric and asymmetric encryption, keys, and why strong cryptography matters for security.',
                                style: textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: spacing.xl),

                    Text(
                      'What you\'ll learn',
                      style: textTheme.titleLarge,
                    ),
                    SizedBox(height: spacing.md),
                    Wrap(
                      spacing: spacing.md,
                      runSpacing: spacing.md,
                      children: const [
                        _InfoChip(label: 'Symmetric vs asymmetric'),
                        _InfoChip(label: 'Keys and key length'),
                        _InfoChip(label: 'Real-world use cases'),
                        _InfoChip(label: 'Why encryption matters'),
                      ],
                    ),

                    SizedBox(height: spacing.xl),

                    if (isWide)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _ContentCard(
                              title: 'Symmetric Encryption',
                              description:
                                  'One key is used to both encrypt and decrypt data. Fast and efficient, used for bulk data.',
                              icon: Icons.lock,
                            ),
                          ),
                          SizedBox(width: spacing.lg),
                          Expanded(
                            child: _ContentCard(
                              title: 'Asymmetric Encryption',
                              description:
                                  'Uses a public key to encrypt and a private key to decrypt. Great for key exchange and identity.',
                              icon: Icons.vpn_key,
                            ),
                          ),
                        ],
                      )
                    else
                      Column(
                        children: const [
                          _ContentCard(
                            title: 'Symmetric Encryption',
                            description:
                                'One key is used to both encrypt and decrypt data. Fast and efficient, used for bulk data.',
                            icon: Icons.lock,
                          ),
                          SizedBox(height: 16),
                          _ContentCard(
                            title: 'Asymmetric Encryption',
                            description:
                                'Uses a public key to encrypt and a private key to decrypt. Great for key exchange and identity.',
                            icon: Icons.vpn_key,
                          ),
                        ],
                      ),

                    SizedBox(height: spacing.xl),

                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  'Interactive Encryption Explorer coming soon.'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Start exploring'),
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

class _InfoChip extends StatelessWidget {
  final String label;

  const _InfoChip({required this.label});

  @override
  Widget build(BuildContext context) {
    final spacing = CyberLabSpacing.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: spacing.md,
        vertical: spacing.sm,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(spacing.lg),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

class _ContentCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const _ContentCard({
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final spacing = CyberLabSpacing.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(spacing.md),
      ),
      child: Padding(
        padding: EdgeInsets.all(spacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: spacing.xl * 1.4),
            SizedBox(height: spacing.md),
            Text(
              title,
              style: textTheme.titleMedium,
            ),
            SizedBox(height: spacing.sm),
            Text(
              description,
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}