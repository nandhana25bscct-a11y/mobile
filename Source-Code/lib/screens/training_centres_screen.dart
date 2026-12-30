import 'package:material_ui/material_ui.dart';

class TrainingCentresScreen extends StatefulWidget {
  const TrainingCentresScreen({super.key});

  @override
  State<TrainingCentresScreen> createState() => _TrainingCentresScreenState();
}

class _ContactDetail extends StatelessWidget {
  const _ContactDetail({
    required this.icon,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Icon(icon, size: 17),
            const SizedBox(width: 7),
            Expanded(child: Text(value, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }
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
      phone: '+1 555 0101',
      email: 'hello@skillhub.edu',
      address: '24 Market Street, Downtown',
    ),
    (
      name: 'FutureTech Centre',
      location: 'West Campus · 4.1 km',
      courses: '9 courses',
      rating: '4.6',
      reviews: '96 reviews',
      review: 'Helpful staff and a modern learning environment.',
      phone: '+1 555 0102',
      email: 'info@futuretech.edu',
      address: '80 Innovation Avenue, West Campus',
    ),
    (
      name: 'Creative Learning Lab',
      location: 'City Center · 5.8 km',
      courses: '7 courses',
      rating: '4.9',
      reviews: '74 reviews',
      review: 'Excellent design courses with clear projects.',
      phone: '+1 555 0103',
      email: 'contact@creativelearning.edu',
      address: '15 Arts Lane, City Center',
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
      phone: '+1 555 0201',
      email: 'learn@skillflow.online',
      address: 'Online Campus, Remote',
    ),
    (
      name: 'Global Code Academy',
      location: 'Remote · Worldwide',
      courses: '18 courses',
      rating: '4.7',
      reviews: '162 reviews',
      review: 'Strong coding support and useful course resources.',
      phone: '+1 555 0202',
      email: 'support@globalcode.online',
      address: 'Virtual Campus, Worldwide',
    ),
    (
      name: 'Digital Skills Studio',
      location: 'Virtual workshops',
      courses: '14 courses',
      rating: '4.8',
      reviews: '103 reviews',
      review: 'Creative workshops that were easy to follow.',
      phone: '+1 555 0203',
      email: 'hello@digitalstudio.online',
      address: 'Virtual Studio, Worldwide',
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
                                      _ContactDetail(
                                        icon: Icons.phone_outlined,
                                        value: centre.phone,
                                        onTap: () {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Call ${centre.phone}',
                                                  ),
                                                ),
                                              );
                                        },
                                      ),
                                      const SizedBox(height: 6),
                                      _ContactDetail(
                                        icon: Icons.email_outlined,
                                        value: centre.email,
                                        onTap: () {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Email ${centre.email}',
                                                  ),
                                                ),
                                              );
                                        },
                                      ),
                                      const SizedBox(height: 6),
                                      _ContactDetail(
                                        icon: Icons.location_on_outlined,
                                        value: centre.address,
                                        onTap: () {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Open ${centre.address}',
                                                  ),
                                                ),
                                              );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton.icon(
                                    key: Key('view_location_${centre.name}'),
                                    onPressed: () {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            '${centre.name}: ${centre.address}',
                                          ),
                                          action: SnackBarAction(
                                            label: 'OK',
                                            onPressed: () {},
                                          ),
                                        ),
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.map_outlined,
                                      size: 19,
                                    ),
                                    label: const Text(
                                      'View Location',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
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
