import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../utils/constants.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.settings),
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          _buildSectionHeader('앱 정보'),
          _buildInfoTile(
            icon: Icons.info,
            title: AppStrings.appName,
            subtitle: '버전 ${AppConstants.appVersion}',
            onTap: () => _showAboutDialog(context),
          ),
          
          const Divider(),
          
          _buildSectionHeader('데이터 관리'),
          _buildActionTile(
            icon: Icons.delete_sweep,
            title: '완료된 할 일 삭제',
            subtitle: '완료된 모든 할 일을 삭제합니다',
            onTap: () => _showDeleteCompletedDialog(context),
          ),
          _buildActionTile(
            icon: Icons.delete_forever,
            title: '모든 데이터 삭제',
            subtitle: '모든 할 일과 카테고리를 삭제합니다',
            onTap: () => _showDeleteAllDialog(context),
          ),
          
          const Divider(),
          
          _buildSectionHeader('통계'),
          Consumer<TodoProvider>(
            builder: (context, todoProvider, child) {
              return _buildStatsTile(todoProvider);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppConstants.textSecondaryColor,
        ),
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppConstants.primaryColor),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: onTap,
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppConstants.errorColor),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: onTap,
    );
  }

  Widget _buildStatsTile(TodoProvider todoProvider) {
    final totalTodos = todoProvider.totalTodos;
    final completedTodos = todoProvider.completedTodos;
    final pendingTodos = todoProvider.pendingTodos;
    final completionRate = totalTodos > 0 ? (completedTodos / totalTodos * 100).round() : 0;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '할 일 통계',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    '전체',
                    totalTodos.toString(),
                    AppConstants.primaryColor,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    '완료',
                    completedTodos.toString(),
                    AppConstants.successColor,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    '대기',
                    pendingTodos.toString(),
                    AppConstants.warningColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('완료율: '),
                Expanded(
                  child: LinearProgressIndicator(
                    value: completionRate / 100,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(
                      completionRate >= 80 
                          ? AppConstants.successColor 
                          : completionRate >= 50 
                              ? AppConstants.warningColor 
                              : AppConstants.errorColor,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text('$completionRate%'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppConstants.textSecondaryColor,
          ),
        ),
      ],
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: AppStrings.appName,
      applicationVersion: AppConstants.appVersion,
      applicationIcon: const Icon(
        Icons.checklist,
        size: 48,
        color: AppConstants.primaryColor,
      ),
      children: [
        const Text(
          '간단하고 직관적인 할 일 관리 앱입니다.\n'
          'Flutter로 개발되었으며, 로컬 데이터베이스를 사용합니다.',
        ),
      ],
    );
  }

  void _showDeleteCompletedDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('완료된 할 일 삭제'),
        content: const Text('완료된 모든 할 일을 삭제하시겠습니까?\n이 작업은 되돌릴 수 없습니다.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await context.read<TodoProvider>().deleteCompletedTodos();
              if (success && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('완료된 할 일이 삭제되었습니다'),
                    backgroundColor: AppConstants.successColor,
                  ),
                );
              } else if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('삭제 중 오류가 발생했습니다'),
                    backgroundColor: AppConstants.errorColor,
                  ),
                );
              }
            },
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );
  }

  void _showDeleteAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('모든 데이터 삭제'),
        content: const Text(
          '모든 할 일과 카테고리를 삭제하시겠습니까?\n'
          '이 작업은 되돌릴 수 없습니다.\n'
          '기본 카테고리는 유지됩니다.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              
              // 확인 다이얼로그 한 번 더
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('정말 삭제하시겠습니까?'),
                  content: const Text('이 작업은 되돌릴 수 없습니다.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text(AppStrings.cancel),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text(AppStrings.delete),
                    ),
                  ],
                ),
              );
              
              if (confirmed == true) {
                final success = await context.read<TodoProvider>().deleteAllTodos();
                if (success && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('모든 데이터가 삭제되었습니다'),
                      backgroundColor: AppConstants.successColor,
                    ),
                  );
                } else if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('삭제 중 오류가 발생했습니다'),
                      backgroundColor: AppConstants.errorColor,
                    ),
                  );
                }
              }
            },
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );
  }
}
