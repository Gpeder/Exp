import 'package:core_ui/core_ui.dart';
import 'package:flutter/material.dart';
import 'package:gym_quest_app/features/game/widgets/glow_card.dart';
import 'package:ionicons/ionicons.dart';

class RankingCard extends StatelessWidget {
  final String name;
  final String xp;
  final String streak;
  final String avatar;
  final String position;
  const RankingCard({
    super.key,
    required this.name,
    required this.xp,
    required this.streak,
    required this.avatar,
    required this.position,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return CoreGlowCard(
      child: Row(
        children: [
          Container(
            height: 50,
            width: 50,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.amber,
            ),
            child: Icon(Ionicons.medal_outline, color: color.surface),
          ),
          const SizedBox(width: 10),
          CoreAvatar.network(
            size: const Size(50, 50),
            placeholder: Center(
              child: Text(name[0].toUpperCase(), style: textTheme.titleMedium),
            ),
            fit: BoxFit.cover,
            avatar,
            border: Border.all(color: color.primary, width: 3),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Row(
                children: [
                  Text(xp, style: textTheme.bodyMedium),
                  const SizedBox(width: 10),
                  Text(streak, style: textTheme.bodyMedium),
                ],
              ),
            ],
          ),
          const Spacer(),
          Icon(Ionicons.trending_up, color: color.primary),
        ],
      ),
    );
  }
}
