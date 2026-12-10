import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/home/domain/models/fitness_category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({
    super.key,
    required this.categories,
    required this.onCategoryTap,
  });

  final List<FitnessCategory> categories;
  final ValueChanged<FitnessCategory> onCategoryTap;

  static const _columns = 2;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cellWidth =
            (constraints.maxWidth - 12.w) / _columns;
        final cellHeight = cellWidth * 0.72;

        return Wrap(
          spacing: 12.w,
          runSpacing: 12.h,
          children: categories.map((category) {
            return SizedBox(
              width: cellWidth,
              height: cellHeight,
              child: _CategoryCard(
                category: category,
                onTap: () => onCategoryTap(category),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onTap});

  final FitnessCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: category.gradientColors,
            ),
            boxShadow: [
              BoxShadow(
                color: category.gradientColors.first.withValues(alpha: 0.22),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    category.icon,
                    color: Colors.white,
                    size: 22.sp,
                  ),
                ),
                const Spacer(),
                Text(
                  category.name,
                  style: Styles.textWeight600.copyWith(
                    color: Colors.white,
                    fontSize: 14.sp,
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (category.coachCount > 0) ...[
                  SizedBox(height: 4.h),
                  Text(
                    context.l10n.catCoaches(category.coachCount),
                    style: Styles.labelSm.copyWith(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 11.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
