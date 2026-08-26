class FeedRecipe {
  const FeedRecipe({
    required this.id,
    required this.title,
    required this.author,
    required this.region,
    required this.emoji,
    required this.time,
    this.isHeritage = false,
  });

  final String id;
  final String title;
  final String author;
  final String region;
  final String emoji;
  final String time;
  final bool isHeritage;
}

const kFeedRecipes = [
  FeedRecipe(
    id: '1',
    title: "Amma's Hyderabadi Biryani",
    author: 'Meera K.',
    region: 'South',
    emoji: '🍚',
    time: '90 min',
    isHeritage: true,
  ),
  FeedRecipe(
    id: '2',
    title: "Dadi's Yellow Dal Tadka",
    author: 'Ananya S.',
    region: 'North',
    emoji: '🥘',
    time: '35 min',
    isHeritage: true,
  ),
  FeedRecipe(
    id: '3',
    title: 'Goan Prawn Curry',
    author: 'Rohan P.',
    region: 'West',
    emoji: '🦐',
    time: '50 min',
  ),
];

const kStoryLabels = [
  'Your story',
  'Heritage',
  'Bengal',
  'Punjab',
  'Kerala',
  'AI Chef',
];
