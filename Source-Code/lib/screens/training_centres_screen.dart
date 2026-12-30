import 'package:material_ui/material_ui.dart';

class TrainingCentresScreen extends StatefulWidget {
  const TrainingCentresScreen({super.key});

  @override
  State<TrainingCentresScreen> createState() => _TrainingCentresScreenState();
}

class _TrainingCentresScreenState extends State<TrainingCentresScreen> {
  bool _showNearby = true;

  final _nearbyCentres = const [
    (
      name: 'SkillHub Academy',
      location: 'Downtown · 2.5 km',
      courses: '12 courses',
      rating: '4.8',
      reviews: '128 reviews',
      review: 'Great instructors and very practical lessons.',
    ),
    (
      name: 'FutureTech Centre',
      location: 'West Campus · 4.1 km',
      courses: '9 courses',
      rating: '4.6',
      reviews: '96 reviews',
      review: 'Helpful staff and a modern learning environment.',
    ),
    (
      name: 'Creative Learning Lab',
      location: 'City Center · 5.8 km',
      courses: '7 courses',
      rating: '4.9',
      reviews: '74 reviews',
      review: 'Excellent design courses with clear projects.',
    ),
  ];

  final _onlineCentres = const [
    (
      name: 'SkillFlow Online',
      location: 'Live and recorded classes',
      courses: '24 courses',
      rating: '4.9',
      reviews: '215 reviews',
      review: 'Flexible schedules and engaging live sessions.',
    ),
    (
      name: 'Global Code Academy',
      location: 'Remote · Worldwide',
      courses: '18 courses',
      rating: '4.7',
      reviews: '162 reviews',
      review: 'Strong coding support and useful course resources.',
    ),
    (
      name: 'Digital Skills Studio',
      location: 'Virtual workshops',
      courses: '14 courses',
      rating: '4.8',
      reviews: '103 reviews',
      review: 'Creative workshops that were easy to follow.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final centres = _showNearby ? _nearbyCentres : _onlineCentres;

    return Scaffold(
      appBar: AppBar(title: const Text('Training Centres')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          children: [
            SegmentedButton<bool>(
              key: const Key('centreTypeSelector'),
              segments: const [
                ButtonSegment(
                  value: true,
                  icon: Icon(Icons.location_on_outlined),
                  label: Text('Nearby'),
                ),
                ButtonSegment(
                  value: false,
                  icon: Icon(Icons.laptop_outlined),
                  label: Text('Online'),
                ),
              ],
              selected: {_showNearby},
              onSelectionChanged: (selection) {
                setState(() => _showNearby = selection.single);
              },
            ),
            const SizedBox(height: 20),
            Text(
              _showNearby ? 'Centres near you' : 'Online training centres',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            for (final centre in centres)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${centre.name} selected')),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 26,
                            child: Icon(
                              _showNearby
                                  ? Icons.location_city
                                  : Icons.videocam_outlined,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  centre.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(centre.location),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    const Icon(Icons.menu_book, size: 16),
                                    const SizedBox(width: 4),
                                    Text(centre.courses),
                                    const Spacer(),
                                    for (var i = 0; i < 5; i++)
                                      Icon(
                                        i < double.parse(centre.rating).round()
                                            ? Icons.star
                                            : Icons.star_border,
                                        size: 16,
                                        color: const Color(0xFFFFB300),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${centre.rating} · ${centre.reviews}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .surfaceContainerHighest,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Student review',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '"${centre.review}"',
                                        style: const TextStyle(height: 1.35),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
