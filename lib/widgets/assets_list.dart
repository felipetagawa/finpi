import 'package:flutter/material.dart';

class AssetsList extends StatelessWidget {
  const AssetsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.1),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          'Total de Ativos',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.visibility_outlined,
                        color: Theme.of(
                          context,
                        ).iconTheme.color?.withValues(alpha: 0.7),
                        size: 20,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.grey.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Ações',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.keyboard_arrow_down, size: 16),
                    ],
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Atualizado há 15 minutos',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 10,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Asset Groups
            _buildAssetGroup(
              context,
              'Renda Variável',
              '25% • R\$ 7.900,00 • 12 Ativos',
              Colors.blueGrey,
            ),
            const SizedBox(height: 8),
            _buildAssetGroup(
              context,
              'Criptomoeda',
              '10% • R\$ 7.500,00 • 7 Ativos',
              const Color(0xFF26A69A),
            ),
            const SizedBox(height: 8),
            _buildAssetGroup(
              context,
              'Renda Fixa',
              '50% • R\$ 5.800,00 • 2 Ativos',
              const Color(0xFF7E57C2),
            ),
            const SizedBox(height: 8),
            _buildAssetGroup(
              context,
              'Previdência Privada',
              '10% • R\$ 4.900,00 • 1 Ativos',
              const Color(0xFF5C6BC0),
            ),
            const SizedBox(height: 8),
            _buildAssetGroup(
              context,
              'Exterior',
              '5% • R\$ 3.700,00 • 4 Ativos',
              const Color(0xFFEC407A),
            ),

            const SizedBox(height: 16),
            Center(
              child: TextButton.icon(
                onPressed: () {},
                style: TextButton.styleFrom(foregroundColor: Colors.blue),
                icon: const Text('Risco e Limites'),
                label: const Icon(Icons.keyboard_arrow_down, size: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssetGroup(
    BuildContext context,
    String title,
    String subtitle,
    Color color,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.05),
        ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          collapsedIconColor: Theme.of(context).colorScheme.primary,
          iconColor: Theme.of(context).colorScheme.primary,
          leading: Container(
            width: 4,
            height: 24,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          title: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            subtitle,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Colors.grey, fontSize: 11),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: Text(
                  'Detalhes de $title em breve...',
                  style: const TextStyle(color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
