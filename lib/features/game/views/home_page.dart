import 'package:core_ui/core_ui.dart';
import 'package:flutter/material.dart';
import 'package:gym_quest_app/features/game/widgets/container_text.dart';
import 'package:gym_quest_app/features/game/widgets/glow_card.dart';
import 'package:gym_quest_app/features/game/widgets/ranking_card.dart';
import 'package:ionicons/ionicons.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        automaticallyImplyActions: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Olá 👋', style: textTheme.bodyLarge),
            Text('Usuário', style: textTheme.titleLarge),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color.primary, width: 3),
              boxShadow: [
                BoxShadow(
                  color: color.primary.withValues(alpha: 0.08),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: CoreAvatar.network(
              size: const Size(60, 60),
              placeholder: Center(child: Text('J')),
              fit: BoxFit.cover,
              'https://avatars.githubusercontent.com/u/124533?v=3&_rq_delayed=true',
              border: Border.all(color: color.primary, width: 3),
            ),
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              _cardExp(color, textTheme),
              const SizedBox(height: 20),
              _missionsCard(textTheme, color),
              const SizedBox(height: 20),
              _consecuteveDays(color, textTheme),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Ranking da Academia', style: textTheme.titleSmall),
                  Text(
                    'Ver todas',
                    style: textTheme.bodyMedium!.copyWith(color: color.primary),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              RankingCard(
                name: 'Usuário',
                xp: '1000 XP',
                streak: '🔥 34',
                avatar: 'https://avatars.githubusercontent.com/u/124532?v=3&_rq_delayed=true',
                position: '1',
              ),
              const SizedBox(height: 10),
              RankingCard(
                name: 'Usuário',
                xp: '1000 XP',
                streak: '🔥 34',
                avatar: 'https://avatars.githubusercontent.com/u/124532?v=3&_rq_delayed=true',
                position: '2',
              ),
            ],
          ),
        ),
      ),
    );
  }

  //! Dias consecutivos
  Widget _consecuteveDays(ColorScheme color, TextTheme textTheme) {
    return CoreGlowCard(
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(Ionicons.flame, color: color.error, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '7 dias consecutivos',
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Sua melhor sequência: 14 dias',
                  style: textTheme.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                const Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ContainerText(text: '+200 moedas'),
                    ContainerText(text: '+500 XP'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Column _missionsCard(TextTheme textTheme, ColorScheme color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Missão diária', style: textTheme.titleMedium),
            Text(
              '12h restantes',
              style: textTheme.bodyMedium!.copyWith(color: color.primary),
            ),
          ],
        ),
        const SizedBox(height: 20),

        //! Card de missão diária
        CoreGlowCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Ionicons.flash, color: Colors.amber),
                  const SizedBox(width: 10),

                  //! Titulo da missão
                  Text(
                    'Complete o treino A',
                    style: textTheme.titleSmall!.copyWith(color: color.primary),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Ionicons.chevron_forward_outline,
                      size: 16,
                      color: color.primary.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              //! Descrição da missão
              Text(
                'Peito e tríceps  - 6 exercícios - 45 min',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 10),

              //! Recompensas
              Row(
                children: [
                  ContainerText(text: '+50 moedas'),
                  const SizedBox(width: 10),
                  ContainerText(text: '+120 XP'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  //! card de experiecia
  Widget _cardExp(ColorScheme color, TextTheme textTheme) {
    return CoreGlowCard(
      child: Row(
        children: [
          //! nivel do usuário
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: color.primary.withValues(alpha: 0.15),
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: color.primary.withValues(alpha: 0.5),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.primary.withValues(alpha: 0.3),
                  blurRadius: 12,
                  spreadRadius: -2,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '12',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: color.primary,
                  ),
                ),
                Text(
                  'Nível',
                  style: textTheme.labelSmall?.copyWith(
                    color: color.primary,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 20),
          //! titulo e porcentagem do usuário
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Usuário',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const ContainerText(text: 'Top 8%'),
                  ],
                ),
                const SizedBox(height: 12),
                //! barra de progresso
                Stack(
                  children: [
                    Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: color.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: 0.8,
                      child: Container(
                        height: 8,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              color.primary,
                              color.primary.withValues(alpha: 0.8),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(4),
                          boxShadow: [
                            BoxShadow(
                              color: color.primary.withValues(alpha: 0.4),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '3.750 / 5.000 XP',
                  style: textTheme.bodySmall?.copyWith(
                    color: color.onSurface.withValues(alpha: 0.6),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
