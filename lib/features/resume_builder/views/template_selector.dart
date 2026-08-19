import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../../../models/resume_model.dart';
import '../../../services/mock_data_service.dart';

class TemplateSelector extends StatelessWidget {
  final String selectedTemplate;
  final void Function(String) onSelect;

  const TemplateSelector({
    super.key,
    required this.selectedTemplate,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final List<ResumeTemplate> templates = MockDataService.getResumeTemplates();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Choose a Template',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.deepGray,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.7,
            ),
            itemCount: templates.length,
            itemBuilder: (context, index) {
              final template = templates[index];
              final isSelected = template.name == selectedTemplate;
              
              return GestureDetector(
                onTap: () => onSelect(template.name),
                child: Card(
                  elevation: isSelected ? 5 : 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: isSelected
                        ? const BorderSide(color: AppColors.tealBlue, width: 2)
                        : BorderSide.none,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Stack(
                            children: [
                              Image.asset(
                                template.thumbnailUrl,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                              if (template.isPremium)
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.amber,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'PREMIUM',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              if (isSelected)
                                Positioned.fill(
                                  child: Container(
                                    color: AppColors.tealBlue.withOpacity(0.2),
                                    child: const Center(
                                      child: Icon(
                                        Icons.check_circle,
                                        color: AppColors.tealBlue,
                                        size: 40,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              template.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.deepGray,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              template.isPremium ? 'Premium Template' : 'Free Template',
                              style: TextStyle(
                                fontSize: 12,
                                color: template.isPremium ? Colors.amber : Colors.green,
                              ),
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
      ],
    );
  }
}
