import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

// CineBox — a fresh, ad-free demo OTT app.
// No ad SDK, no ads, no external streaming/download sources.
// All catalogue entries below are fictional demo placeholders built
// into the app; nothing is fetched from any movie service.

const kBg = Color(0xFF0B0E1A);
const kSurface = Color(0xFF161B30);
const kSurface2 = Color(0xFF1E2542);
const kAccent = Color(0xFFFF2D55);
const kAccent2 = Color(0xFFFF8A00);
const kCyan = Color(0xFF00D1FF);
const kMuted = Color(0xFF9AA3C0);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );
  runApp(const CineBoxApp());
}

class CineBoxApp extends StatelessWidget {
  const CineBoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CineBox',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBg,
        colorScheme: const ColorScheme.dark(
          primary: kAccent,
          secondary: kAccent2,
          surface: kSurface,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kBg,
          elevation: 0,
          foregroundColor: Colors.white,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFF10142A),
          indicatorColor: kAccent.withValues(alpha: 0.22),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              fontSize: 12,
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500,
              color: states.contains(WidgetState.selected)
                  ? Colors.white
                  : kMuted,
            ),
          ),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: kSurface2,
          selectedColor: kAccent,
          labelStyle: const TextStyle(color: Colors.white, fontSize: 13),
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// ---------------------------------------------------------------------------
// Demo catalogue (fictional placeholders, no copyrighted artwork)
// ---------------------------------------------------------------------------

class TitleItem {
  const TitleItem({
    required this.id,
    required this.title,
    required this.category,
    required this.genre,
    required this.year,
    required this.rating,
    required this.duration,
    required this.synopsis,
    required this.colors,
    required this.icon,
    this.episodes = 0,
  });

  final String id;
  final String title;
  final String category; // Movie, TV, Anime, ShortTV, Kids
  final String genre;
  final int year;
  final double rating;
  final String duration;
  final String synopsis;
  final List<Color> colors;
  final IconData icon;
  final int episodes;
}

const catalog = <TitleItem>[
  TitleItem(
    id: 'neon-harbor',
    title: 'Neon Harbor',
    category: 'Movie',
    genre: 'Action Thriller',
    year: 2026,
    rating: 8.7,
    duration: '2h 08m',
    synopsis:
        'A retired harbour pilot is pulled back for one last night run when a '
        'mysterious cargo ship docks with no crew and every light in the port '
        'goes dark. Demo synopsis for layout preview.',
    colors: [Color(0xFF0F3D5C), Color(0xFF00A8CC)],
    icon: Icons.directions_boat_filled,
  ),
  TitleItem(
    id: 'last-monsoon',
    title: 'The Last Monsoon',
    category: 'Movie',
    genre: 'Drama',
    year: 2025,
    rating: 8.9,
    duration: '1h 54m',
    synopsis:
        'Three generations of one family return to their flooded village '
        'home and rebuild more than walls. Demo synopsis for layout preview.',
    colors: [Color(0xFF134E5E), Color(0xFF71B280)],
    icon: Icons.water_drop,
  ),
  TitleItem(
    id: 'midnight-circuit',
    title: 'Midnight Circuit',
    category: 'Movie',
    genre: 'Sci-Fi',
    year: 2026,
    rating: 8.4,
    duration: '2h 21m',
    synopsis:
        'Street racers in a neon megacity discover their cars are replaying '
        'races that have not happened yet. Demo synopsis for layout preview.',
    colors: [Color(0xFF3A1C71), Color(0xFFFF2D55)],
    icon: Icons.bolt,
  ),
  TitleItem(
    id: 'paper-kingdom',
    title: 'Paper Kingdom',
    category: 'TV',
    genre: 'Fantasy Series',
    year: 2026,
    rating: 9.1,
    duration: '2 Seasons',
    episodes: 16,
    synopsis:
        'A mapmaker\'s daughter redraws the borders of a kingdom that '
        'changes every time the ink dries. Demo synopsis for layout preview.',
    colors: [Color(0xFF5B2A86), Color(0xFFF15BB5)],
    icon: Icons.castle,
  ),
  TitleItem(
    id: 'signal-lost',
    title: 'Signal Lost',
    category: 'TV',
    genre: 'Mystery Series',
    year: 2025,
    rating: 8.6,
    duration: '1 Season',
    episodes: 8,
    synopsis:
        'A late-night radio host receives calls from listeners describing '
        'tomorrow\'s news. Demo synopsis for layout preview.',
    colors: [Color(0xFF141E30), Color(0xFF35577D)],
    icon: Icons.radio,
  ),
  TitleItem(
    id: 'spice-route',
    title: 'Spice Route',
    category: 'TV',
    genre: 'Adventure Series',
    year: 2026,
    rating: 8.8,
    duration: '3 Seasons',
    episodes: 24,
    synopsis:
        'Rival trading families race caravans across desert and sea for a '
        'legendary spice that cures any fever. Demo synopsis for preview.',
    colors: [Color(0xFF8E2DE2), Color(0xFFFF8A00)],
    icon: Icons.explore,
  ),
  TitleItem(
    id: 'starfall-academy',
    title: 'Starfall Academy',
    category: 'Anime',
    genre: 'Anime Fantasy',
    year: 2026,
    rating: 9.3,
    duration: '24 Episodes',
    episodes: 24,
    synopsis:
        'Students at a sky academy catch falling stars before they hit the '
        'city below — and one star starts talking back. Demo synopsis.',
    colors: [Color(0xFF1A2980), Color(0xFF26D0CE)],
    icon: Icons.auto_awesome,
  ),
  TitleItem(
    id: 'ronin-of-rain',
    title: 'Ronin of Rain',
    category: 'Anime',
    genre: 'Anime Action',
    year: 2025,
    rating: 9.0,
    duration: '12 Episodes',
    episodes: 12,
    synopsis:
        'A wandering swordsman who only duels when it rains takes on a '
        'student who is afraid of thunder. Demo synopsis for preview.',
    colors: [Color(0xFF232526), Color(0xFF414345)],
    icon: Icons.umbrella,
  ),
  TitleItem(
    id: 'mecha-monsoon',
    title: 'Mecha Monsoon',
    category: 'Anime',
    genre: 'Anime Mecha',
    year: 2026,
    rating: 8.5,
    duration: '13 Episodes',
    episodes: 13,
    synopsis:
        'Coastal cities pilot giant storm-breaker robots against living '
        'cyclones. Demo synopsis for layout preview.',
    colors: [Color(0xFF000428), Color(0xFF004E92)],
    icon: Icons.precision_manufacturing,
  ),
  TitleItem(
    id: 'sixty-second-chef',
    title: '60-Second Chef',
    category: 'ShortTV',
    genre: 'Short Comedy',
    year: 2026,
    rating: 8.2,
    duration: '40 Shorts',
    episodes: 40,
    synopsis:
        'One recipe, one minute, total kitchen chaos. Bite-size demo '
        'episodes for vertical viewing.',
    colors: [Color(0xFFF83600), Color(0xFFF9D423)],
    icon: Icons.restaurant,
  ),
  TitleItem(
    id: 'tiny-detective',
    title: 'Tiny Detective',
    category: 'ShortTV',
    genre: 'Short Mystery',
    year: 2026,
    rating: 8.4,
    duration: '30 Shorts',
    episodes: 30,
    synopsis:
        'A kid detective solves one neighbourhood mystery per short '
        'episode. Demo synopsis for layout preview.',
    colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
    icon: Icons.search,
  ),
  TitleItem(
    id: 'rooftop-diaries',
    title: 'Rooftop Diaries',
    category: 'ShortTV',
    genre: 'Short Drama',
    year: 2025,
    rating: 8.1,
    duration: '25 Shorts',
    episodes: 25,
    synopsis:
        'Neighbours meet on one rooftop every evening; each short is one '
        'sunset, one secret. Demo synopsis for preview.',
    colors: [Color(0xFF654EA3), Color(0xFFEAAFC8)],
    icon: Icons.wb_sunny,
  ),
  TitleItem(
    id: 'bubbles-and-co',
    title: 'Bubbles & Co.',
    category: 'Kids',
    genre: 'Kids Animation',
    year: 2026,
    rating: 8.9,
    duration: '52 Episodes',
    episodes: 52,
    synopsis:
        'A soap bubble, a sponge and a rubber duck run a tiny bath-time '
        'rescue team. Demo synopsis for layout preview.',
    colors: [Color(0xFF56CCF2), Color(0xFF2F80ED)],
    icon: Icons.bubble_chart,
  ),
  TitleItem(
    id: 'little-astronaut',
    title: 'Little Astronaut',
    category: 'Kids',
    genre: 'Kids Adventure',
    year: 2026,
    rating: 9.0,
    duration: '26 Episodes',
    episodes: 26,
    synopsis:
        'Mira builds a cardboard rocket and visits a new planet in every '
        'episode, learning one space fact at a time. Demo synopsis.',
    colors: [Color(0xFF0F2027), Color(0xFF2C5364)],
    icon: Icons.rocket_launch,
  ),
  TitleItem(
    id: 'singing-forest',
    title: 'The Singing Forest',
    category: 'Kids',
    genre: 'Kids Musical',
    year: 2025,
    rating: 8.7,
    duration: '1h 32m',
    synopsis:
        'When the forest forgets its song, a shy firefly and a loud frog '
        'must teach it again. Demo synopsis for layout preview.',
    colors: [Color(0xFF1D976C), Color(0xFF93F9B9)],
    icon: Icons.forest,
  ),
  TitleItem(
    id: 'crimson-tide-line',
    title: 'Crimson Tideline',
    category: 'Movie',
    genre: 'Crime',
    year: 2025,
    rating: 8.3,
    duration: '2h 02m',
    synopsis:
        'A coast-guard investigator and a smuggler keep saving each '
        'other\'s lives on the same stretch of shore. Demo synopsis.',
    colors: [Color(0xFF870000), Color(0xFF190A05)],
    icon: Icons.waves,
  ),
  TitleItem(
    id: 'clockwork-city',
    title: 'Clockwork City',
    category: 'Movie',
    genre: 'Animation',
    year: 2026,
    rating: 8.8,
    duration: '1h 47m',
    synopsis:
        'A young clockmaker discovers the city\'s great tower is counting '
        'down to something. Demo synopsis for layout preview.',
    colors: [Color(0xFFB24592), Color(0xFFF15F79)],
    icon: Icons.watch_later,
  ),
  TitleItem(
    id: 'desert-empire',
    title: 'Desert Empire',
    category: 'TV',
    genre: 'Historical Series',
    year: 2026,
    rating: 9.2,
    duration: '2 Seasons',
    episodes: 20,
    synopsis:
        'Two rival oasis cities, one underground river, and a treaty '
        'written in disappearing ink. Demo synopsis for preview.',
    colors: [Color(0xFFC79081), Color(0xFF7A4E2D)],
    icon: Icons.temple_buddhist,
  ),
  TitleItem(
    id: 'galaxy-postman',
    title: 'Galaxy Postman',
    category: 'Anime',
    genre: 'Anime Sci-Fi',
    year: 2026,
    rating: 8.9,
    duration: '12 Episodes',
    episodes: 12,
    synopsis:
        'Delivering letters across the galaxy is easy — unless the '
        'address is a black hole. Demo synopsis for preview.',
    colors: [Color(0xFF41295A), Color(0xFF2F0743)],
    icon: Icons.mail,
  ),
  TitleItem(
    id: 'grandmas-garden',
    title: 'Grandma\'s Garden',
    category: 'Kids',
    genre: 'Kids Family',
    year: 2026,
    rating: 8.6,
    duration: '39 Episodes',
    episodes: 39,
    synopsis:
        'Every vegetable in Grandma\'s garden has a job, a song and a '
        'small problem to solve together. Demo synopsis.',
    colors: [Color(0xFF56AB2F), Color(0xFFA8E063)],
    icon: Icons.local_florist,
  ),
];

List<TitleItem> byCategory(String category) =>
    catalog.where((t) => t.category == category).toList();

// ---------------------------------------------------------------------------
// Logo (base64 text asset so it can travel through text-only pushes)
// ---------------------------------------------------------------------------

class CineBoxLogo extends StatelessWidget {
  const CineBoxLogo({super.key, this.size = 64});

  final double size;

  static Future<Uint8List?>? _cache;

  static Future<Uint8List?> _load() async {
    try {
      final text = await rootBundle.loadString('assets/logo/cinebox_icon.b64');
      return base64Decode(text.replaceAll(RegExp(r'\s'), ''));
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    _cache ??= _load();
    return FutureBuilder<Uint8List?>(
      future: _cache,
      builder: (context, snapshot) {
        final bytes = snapshot.data;
        if (bytes != null) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(size * 0.24),
            child: Image.memory(
              bytes,
              width: size,
              height: size,
              fit: BoxFit.cover,
            ),
          );
        }
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size * 0.24),
            gradient: const LinearGradient(colors: [kAccent, kAccent2]),
          ),
          child: Icon(
            Icons.play_arrow_rounded,
            size: size * 0.6,
            color: Colors.white,
          ),
        );
      },
    );
  }
}

class Wordmark extends StatelessWidget {
  const Wordmark({super.key, this.fontSize = 26});

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.4,
          color: Colors.white,
        ),
        children: const [
          TextSpan(text: 'Cine'),
          TextSpan(
            text: 'Box',
            style: TextStyle(color: kAccent),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Splash
// ---------------------------------------------------------------------------

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();
    _scale = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    Timer(const Duration(milliseconds: 1900), () {
      if (!mounted) return;
      Navigator.of(context)
          .pushReplacement(MaterialPageRoute(builder: (_) => const AppShell()));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.25),
            radius: 1.15,
            colors: [Color(0xFF2A1440), kBg],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ScaleTransition(
                scale: _scale,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(34),
                    boxShadow: [
                      BoxShadow(
                        color: kAccent.withValues(alpha: 0.55),
                        blurRadius: 52,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: const CineBoxLogo(size: 132),
                ),
              ),
              const SizedBox(height: 26),
              const Wordmark(fontSize: 40),
              const SizedBox(height: 10),
              const Text(
                'Movies • TV • Anime — 100% Ad-Free',
                style: TextStyle(color: kMuted, fontSize: 14),
              ),
              const SizedBox(height: 34),
              const SizedBox(
                width: 26,
                height: 26,
                child: CircularProgressIndicator(
                  strokeWidth: 2.6,
                  color: kAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shell with bottom navigation + shared wishlist/download state
// ---------------------------------------------------------------------------

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _tab = 0;
  final Set<String> _wishlist = {'paper-kingdom', 'starfall-academy'};
  final Set<String> _downloads = {'neon-harbor', 'little-astronaut'};

  void _toggleWishlist(String id) => setState(() {
    _wishlist.contains(id) ? _wishlist.remove(id) : _wishlist.add(id);
  });

  void _toggleDownload(String id) => setState(() {
    _downloads.contains(id) ? _downloads.remove(id) : _downloads.add(id);
  });

  void _openDetail(TitleItem item) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DetailPage(
          item: item,
          isWishlisted: () => _wishlist.contains(item.id),
          isDownloaded: () => _downloads.contains(item.id),
          onToggleWishlist: () => _toggleWishlist(item.id),
          onToggleDownload: () => _toggleDownload(item.id),
          onOpenDetail: _openDetail,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        onOpenDetail: _openDetail,
        onSearch: () => setState(() => _tab = 1),
      ),
      SearchPage(onOpenDetail: _openDetail),
      DownloadsPage(
        downloads: _downloads,
        onOpenDetail: _openDetail,
        onRemove: _toggleDownload,
        onBrowse: () => setState(() => _tab = 0),
      ),
      ProfilePage(
        wishlist: _wishlist,
        downloads: _downloads,
        onOpenDetail: _openDetail,
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, color: kMuted),
            selectedIcon: Icon(Icons.home, color: kAccent),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined, color: kMuted),
            selectedIcon: Icon(Icons.search, color: kAccent),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.download_outlined, color: kMuted),
            selectedIcon: Icon(Icons.download, color: kAccent),
            label: 'Downloads',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline, color: kMuted),
            selectedIcon: Icon(Icons.person, color: kAccent),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Poster artwork (generated gradients + typography, no external images)
// ---------------------------------------------------------------------------

class PosterArt extends StatelessWidget {
  const PosterArt({super.key, required this.item, this.showTitle = true});

  final TitleItem item;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: item.colors,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            right: -18,
            top: -18,
            child: Icon(
              item.icon,
              size: 110,
              color: Colors.white.withValues(alpha: 0.16),
            ),
          ),
          Positioned(
            left: 10,
            top: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, size: 11, color: Color(0xFFFFC107)),
                  const SizedBox(width: 3),
                  Text(
                    item.rating.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (showTitle)
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(item.icon, size: 26, color: Colors.white),
                  const SizedBox(height: 6),
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      height: 1.12,
                      color: Colors.white,
                      shadows: [Shadow(color: Colors.black54, blurRadius: 6)],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${item.year} • ${item.genre}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10.5,
                      color: Colors.white.withValues(alpha: 0.85),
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

class PosterCard extends StatelessWidget {
  const PosterCard({
    super.key,
    required this.item,
    required this.onTap,
    this.width = 128,
  });

  final TitleItem item;
  final VoidCallback onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.45),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: AspectRatio(
            aspectRatio: 2 / 3,
            child: PosterArt(item: item),
          ),
        ),
      ),
    );
  }
}

class SectionRow extends StatelessWidget {
  const SectionRow({
    super.key,
    required this.title,
    required this.items,
    required this.onOpenDetail,
    this.ranked = false,
  });

  final String title;
  final List<TitleItem> items;
  final void Function(TitleItem) onOpenDetail;
  final bool ranked;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 12),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 18,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [kAccent, kAccent2]),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 9),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: ranked ? 204 : 192,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            itemBuilder: (context, i) {
              final item = items[i];
              if (!ranked) {
                return PosterCard(item: item, onTap: () => onOpenDetail(item));
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${i + 1}',
                    style: TextStyle(
                      fontSize: 74,
                      fontWeight: FontWeight.w900,
                      height: 0.9,
                      color: Colors.transparent,
                      shadows: [
                        Shadow(
                          color: kAccent.withValues(alpha: 0.9),
                          offset: const Offset(0, 0),
                          blurRadius: 0,
                        ),
                      ],
                      // Outlined rank number look via stroke paint fallback:
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 2.2
                        ..color = kAccent,
                    ),
                  ),
                  const SizedBox(width: 2),
                  PosterCard(
                    item: item,
                    width: 118,
                    onTap: () => onOpenDetail(item),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Home
// ---------------------------------------------------------------------------

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.onOpenDetail,
    required this.onSearch,
  });

  final void Function(TitleItem) onOpenDetail;
  final VoidCallback onSearch;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const categories = [
    'Trending',
    'Movie',
    'TV',
    'Anime',
    'ShortTV',
    'Kids',
  ];
  String _category = 'Trending';
  final PageController _heroController = PageController();
  int _heroIndex = 0;
  Timer? _heroTimer;

  List<TitleItem> get _heroItems =>
      catalog.where((t) => t.rating >= 8.8).take(5).toList();

  @override
  void initState() {
    super.initState();
    _heroTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_heroController.hasClients) return;
      final next = (_heroIndex + 1) % _heroItems.length;
      _heroController.animateToPage(
        next,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _heroTimer?.cancel();
    _heroController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final trending = [...catalog]..sort((a, b) => b.rating.compareTo(a.rating));
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _header()),
          SliverToBoxAdapter(child: _hero()),
          SliverToBoxAdapter(child: _chips()),
          if (_category == 'Trending') ...[
            SliverToBoxAdapter(
              child: SectionRow(
                title: 'Top 10 Trending',
                items: trending.take(10).toList(),
                onOpenDetail: widget.onOpenDetail,
                ranked: true,
              ),
            ),
            SliverToBoxAdapter(child: _continueWatching()),
            SliverToBoxAdapter(
              child: SectionRow(
                title: 'Movies For You',
                items: byCategory('Movie'),
                onOpenDetail: widget.onOpenDetail,
              ),
            ),
            SliverToBoxAdapter(
              child: SectionRow(
                title: 'TV Shows',
                items: byCategory('TV'),
                onOpenDetail: widget.onOpenDetail,
              ),
            ),
            SliverToBoxAdapter(
              child: SectionRow(
                title: 'Anime',
                items: byCategory('Anime'),
                onOpenDetail: widget.onOpenDetail,
              ),
            ),
            SliverToBoxAdapter(
              child: SectionRow(
                title: 'ShortTV',
                items: byCategory('ShortTV'),
                onOpenDetail: widget.onOpenDetail,
              ),
            ),
            SliverToBoxAdapter(
              child: SectionRow(
                title: 'Kids & Family',
                items: byCategory('Kids'),
                onOpenDetail: widget.onOpenDetail,
              ),
            ),
          ] else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 12,
                  childAspectRatio: 2 / 3,
                ),
                delegate: SliverChildBuilderDelegate((context, i) {
                  final item = byCategory(_category)[i];
                  return GestureDetector(
                    onTap: () => widget.onOpenDetail(item),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: PosterArt(item: item),
                    ),
                  );
                }, childCount: byCategory(_category).length),
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 28)),
        ],
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 8, 6),
      child: Row(
        children: [
          const CineBoxLogo(size: 38),
          const SizedBox(width: 10),
          const Wordmark(fontSize: 24),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [kAccent, kAccent2]),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'AD-FREE',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.8,
                color: Colors.white,
              ),
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: widget.onSearch,
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('No new notifications')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _hero() {
    final items = _heroItems;
    return Column(
      children: [
        SizedBox(
          height: 300,
          child: PageView.builder(
            controller: _heroController,
            itemCount: items.length,
            onPageChanged: (i) => setState(() => _heroIndex = i),
            itemBuilder: (context, i) {
              final item = items[i];
              return GestureDetector(
                onTap: () => widget.onOpenDetail(item),
                child: Container(
                  margin: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: item.colors.first.withValues(alpha: 0.55),
                        blurRadius: 26,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        PosterArt(item: item, showTitle: false),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.82),
                              ],
                              stops: const [0.35, 1],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 18,
                          right: 18,
                          bottom: 16,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${item.year} • ${item.genre} • ${item.duration} • ★ ${item.rating.toStringAsFixed(1)}',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: Colors.white.withValues(alpha: 0.88),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  FilledButton.icon(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: kAccent,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 11,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () => widget.onOpenDetail(item),
                                    icon: const Icon(Icons.play_arrow_rounded),
                                    label: const Text(
                                      'Play',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      side: BorderSide(
                                        color: Colors.white.withValues(
                                          alpha: 0.55,
                                        ),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 11,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () => widget.onOpenDetail(item),
                                    icon: const Icon(
                                      Icons.info_outline,
                                      size: 18,
                                    ),
                                    label: const Text('Details'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < items.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _heroIndex ? 22 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: i == _heroIndex ? kAccent : kSurface2,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _chips() {
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 2),
        children: [
          for (final c in categories)
            Padding(
              padding: const EdgeInsets.only(right: 9),
              child: ChoiceChip(
                label: Text(c),
                selected: _category == c,
                showCheckmark: false,
                onSelected: (_) => setState(() => _category = c),
              ),
            ),
        ],
      ),
    );
  }

  Widget _continueWatching() {
    final items = catalog.take(4).toList();
    const progress = [0.68, 0.32, 0.85, 0.14];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Text(
            'Continue Watching',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
        ),
        SizedBox(
          height: 118,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            itemBuilder: (context, i) {
              final item = items[i];
              return GestureDetector(
                onTap: () => widget.onOpenDetail(item),
                child: Container(
                  width: 196,
                  margin: const EdgeInsets.only(right: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: SizedBox(
                          height: 86,
                          width: 196,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              PosterArt(item: item, showTitle: false),
                              Center(
                                child: Container(
                                  padding: const EdgeInsets.all(9),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.5),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.7,
                                      ),
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.play_arrow_rounded,
                                    color: Colors.white,
                                    size: 22,
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 0,
                                right: 0,
                                bottom: 0,
                                child: LinearProgressIndicator(
                                  value: progress[i],
                                  minHeight: 4,
                                  backgroundColor: Colors.white24,
                                  valueColor: const AlwaysStoppedAnimation(
                                    kAccent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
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

// ---------------------------------------------------------------------------
// Search
// ---------------------------------------------------------------------------

class SearchPage extends StatefulWidget {
  const SearchPage({super.key, required this.onOpenDetail});

  final void Function(TitleItem) onOpenDetail;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String _query = '';
  String? _genre;

  List<String> get _genres =>
      catalog.map((t) => t.genre).toSet().toList()..sort();

  List<TitleItem> get _results => catalog.where((t) {
    final q = _query.trim().toLowerCase();
    final matchesQuery =
        q.isEmpty ||
        t.title.toLowerCase().contains(q) ||
        t.genre.toLowerCase().contains(q) ||
        t.category.toLowerCase().contains(q);
    final matchesGenre = _genre == null || t.genre == _genre;
    return matchesQuery && matchesGenre;
  }).toList();

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Text(
              'Search',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search movies, TV, anime…',
                hintStyle: const TextStyle(color: kMuted),
                prefixIcon: const Icon(Icons.search, color: kMuted),
                filled: true,
                fillColor: kSurface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 9),
                  child: ChoiceChip(
                    label: const Text('All'),
                    selected: _genre == null,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _genre = null),
                  ),
                ),
                for (final g in _genres)
                  Padding(
                    padding: const EdgeInsets.only(right: 9),
                    child: ChoiceChip(
                      label: Text(g),
                      selected: _genre == g,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _genre = g),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.movie_filter_outlined,
                          size: 54,
                          color: kMuted,
                        ),
                        SizedBox(height: 14),
                        Text(
                          'No titles found',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Try a different search or genre.',
                          style: TextStyle(color: kMuted),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 12,
                          childAspectRatio: 2 / 3,
                        ),
                    itemCount: results.length,
                    itemBuilder: (context, i) {
                      final item = results[i];
                      return GestureDetector(
                        onTap: () => widget.onOpenDetail(item),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: PosterArt(item: item),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Downloads (demo list only — nothing is actually downloaded)
// ---------------------------------------------------------------------------

class DownloadsPage extends StatelessWidget {
  const DownloadsPage({
    super.key,
    required this.downloads,
    required this.onOpenDetail,
    required this.onRemove,
    required this.onBrowse,
  });

  final Set<String> downloads;
  final void Function(TitleItem) onOpenDetail;
  final void Function(String) onRemove;
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    final items = catalog.where((t) => downloads.contains(t.id)).toList();
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Text(
              'Downloads',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Text(
              'Demo list — titles you save appear here.',
              style: TextStyle(color: kMuted, fontSize: 13),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.download_for_offline_outlined,
                          size: 56,
                          color: kMuted,
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Nothing downloaded yet',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: kAccent,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: onBrowse,
                          child: const Text('Browse titles'),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final item = items[i];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: kSurface,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(10),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SizedBox(
                              width: 52,
                              height: 72,
                              child: PosterArt(item: item, showTitle: false),
                            ),
                          ),
                          title: Text(
                            item.title,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                          subtitle: Text(
                            '${item.duration} • Demo • ${(420 + i * 135)} MB',
                            style: const TextStyle(
                              color: kMuted,
                              fontSize: 12.5,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.check_circle,
                                color: Color(0xFF2ECC71),
                                size: 20,
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: kMuted,
                                ),
                                onPressed: () => onRemove(item.id),
                              ),
                            ],
                          ),
                          onTap: () => onOpenDetail(item),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Profile / settings
// ---------------------------------------------------------------------------

class ProfilePage extends StatefulWidget {
  const ProfilePage({
    super.key,
    required this.wishlist,
    required this.downloads,
    required this.onOpenDetail,
  });

  final Set<String> wishlist;
  final Set<String> downloads;
  final void Function(TitleItem) onOpenDetail;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _notifications = true;
  bool _autoplay = false;
  bool _wifiOnly = true;

  @override
  Widget build(BuildContext context) {
    final wishlistItems = catalog
        .where((t) => widget.wishlist.contains(t.id))
        .toList();
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Text(
              'Profile',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2A1440), kSurface],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: kSurface2),
              ),
              child: Row(
                children: [
                  const CineBoxLogo(size: 62),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Guest Viewer',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'CineBox Demo • Version 1.0.0',
                          style: TextStyle(color: kMuted, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [kAccent, kAccent2],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'AD-FREE',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _statCard(
                  Icons.favorite,
                  '${widget.wishlist.length}',
                  'Wishlist',
                ),
                const SizedBox(width: 12),
                _statCard(
                  Icons.download_done,
                  '${widget.downloads.length}',
                  'Downloads',
                ),
                const SizedBox(width: 12),
                _statCard(Icons.block, '0', 'Ads shown'),
              ],
            ),
          ),
          if (wishlistItems.isNotEmpty)
            SectionRow(
              title: 'My Wishlist',
              items: wishlistItems,
              onOpenDetail: widget.onOpenDetail,
            ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
            child: Text(
              'Settings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
          ),
          _settingsTile(
            icon: Icons.notifications_none,
            title: 'Notifications',
            subtitle: 'New demo titles and updates',
            trailing: Switch(
              value: _notifications,
              activeThumbColor: kAccent,
              onChanged: (v) => setState(() => _notifications = v),
            ),
          ),
          _settingsTile(
            icon: Icons.play_circle_outline,
            title: 'Autoplay previews',
            subtitle: 'Play previews while browsing',
            trailing: Switch(
              value: _autoplay,
              activeThumbColor: kAccent,
              onChanged: (v) => setState(() => _autoplay = v),
            ),
          ),
          _settingsTile(
            icon: Icons.wifi,
            title: 'Downloads on Wi-Fi only',
            subtitle: 'Save mobile data',
            trailing: Switch(
              value: _wifiOnly,
              activeThumbColor: kAccent,
              onChanged: (v) => setState(() => _wifiOnly = v),
            ),
          ),
          _settingsTile(
            icon: Icons.block,
            title: 'Ads',
            subtitle: 'Removed — CineBox has no ads, ever',
            trailing: const Icon(Icons.check_circle, color: Color(0xFF2ECC71)),
          ),
          _settingsTile(
            icon: Icons.info_outline,
            title: 'About CineBox',
            subtitle: 'Version 1.0.0 • Demo catalogue build',
            trailing: const Icon(Icons.chevron_right, color: kMuted),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'CineBox',
              applicationVersion: '1.0.0',
              applicationIcon: const CineBoxLogo(size: 52),
              children: const [
                Text(
                  'CineBox is an ad-free demo OTT app. All titles shown are '
                  'fictional placeholders; no streaming or download source '
                  'is connected.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: kSurface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: kAccent, size: 22),
            const SizedBox(height: 7),
            Text(
              value,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
            ),
            Text(label, style: const TextStyle(color: kMuted, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: kSurface2,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: kMuted, fontSize: 12.5),
        ),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Detail
// ---------------------------------------------------------------------------

class DetailPage extends StatefulWidget {
  const DetailPage({
    super.key,
    required this.item,
    required this.isWishlisted,
    required this.isDownloaded,
    required this.onToggleWishlist,
    required this.onToggleDownload,
    required this.onOpenDetail,
  });

  final TitleItem item;
  final bool Function() isWishlisted;
  final bool Function() isDownloaded;
  final VoidCallback onToggleWishlist;
  final VoidCallback onToggleDownload;
  final void Function(TitleItem) onOpenDetail;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final more = catalog
        .where((t) => t.category == item.category && t.id != item.id)
        .toList();
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 340,
            pinned: true,
            backgroundColor: kBg,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  PosterArt(item: item, showTitle: false),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.25),
                          Colors.transparent,
                          kBg,
                        ],
                        stops: const [0, 0.45, 1],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 22,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: kAccent,
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Text(
                            item.category.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.8,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.05,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        size: 17,
                        color: Color(0xFFFFC107),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item.rating.toStringAsFixed(1),
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${item.year}',
                        style: const TextStyle(color: kMuted),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        item.duration,
                        style: const TextStyle(color: kMuted),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: kMuted),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Text(
                          'HD',
                          style: TextStyle(fontSize: 11, color: kMuted),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.genre,
                    style: const TextStyle(color: kCyan, fontSize: 13.5),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: kAccent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => PlayerPage(item: item),
                            ),
                          ),
                          icon: const Icon(Icons.play_arrow_rounded, size: 26),
                          label: const Text(
                            'Play',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      _roundAction(
                        icon: widget.isWishlisted()
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: widget.isWishlisted() ? kAccent : Colors.white,
                        label: 'Wishlist',
                        onTap: () => setState(widget.onToggleWishlist),
                      ),
                      const SizedBox(width: 12),
                      _roundAction(
                        icon: widget.isDownloaded()
                            ? Icons.download_done
                            : Icons.download_outlined,
                        color: widget.isDownloaded()
                            ? const Color(0xFF2ECC71)
                            : Colors.white,
                        label: 'Download',
                        onTap: () {
                          setState(widget.onToggleDownload);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                widget.isDownloaded()
                                    ? 'Saved to Downloads (demo)'
                                    : 'Removed from Downloads',
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    item.synopsis,
                    style: const TextStyle(
                      fontSize: 14.5,
                      height: 1.55,
                      color: Color(0xFFD5DAEA),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (item.episodes > 0) SliverToBoxAdapter(child: _episodes(item)),
          if (more.isNotEmpty)
            SliverToBoxAdapter(
              child: SectionRow(
                title: 'More Like This',
                items: more,
                onOpenDetail: widget.onOpenDetail,
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }

  Widget _roundAction({
    required IconData icon,
    required Color color,
    required String label,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(13),
            decoration: const BoxDecoration(
              color: kSurface2,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 23),
          ),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 11, color: kMuted)),
      ],
    );
  }

  Widget _episodes(TitleItem item) {
    final count = item.episodes > 8 ? 8 : item.episodes;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(18, 26, 18, 12),
          child: Text(
            'Episodes',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
        ),
        for (var i = 1; i <= count; i++)
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 4,
            ),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                width: 96,
                height: 56,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PosterArt(item: item, showTitle: false),
                    const Center(
                      child: Icon(
                        Icons.play_circle_fill,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            title: Text(
              'Episode $i',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14.5,
              ),
            ),
            subtitle: Text(
              '${38 + i * 3} min • Demo episode',
              style: const TextStyle(color: kMuted, fontSize: 12.5),
            ),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => PlayerPage(item: item, episode: i),
              ),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Demo player (placeholder playback UI only — no stream source)
// ---------------------------------------------------------------------------

class PlayerPage extends StatefulWidget {
  const PlayerPage({super.key, required this.item, this.episode});

  final TitleItem item;
  final int? episode;

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  static const _totalSeconds = 5400; // 1h 30m demo timeline
  double _position = 0;
  bool _playing = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_playing || !mounted) return;
      setState(() {
        _position = (_position + 1).clamp(0, _totalSeconds.toDouble());
        if (_position >= _totalSeconds) _playing = false;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _fmt(double seconds) {
    final s = seconds.round();
    final h = s ~/ 3600;
    final m = (s % 3600) ~/ 60;
    final sec = s % 60;
    final mm = m.toString().padLeft(2, '0');
    final ss = sec.toString().padLeft(2, '0');
    return h > 0 ? '$h:$mm:$ss' : '$mm:$ss';
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          widget.episode != null
                              ? 'Episode ${widget.episode} • Demo playback'
                              : 'Demo playback',
                          style: const TextStyle(color: kMuted, fontSize: 12.5),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: kSurface2,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: const Text(
                      '1080p',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: item.colors.first.withValues(alpha: 0.5),
                      blurRadius: 34,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      PosterArt(item: item, showTitle: false),
                      Container(color: Colors.black.withValues(alpha: 0.35)),
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              onTap: () => setState(() => _playing = !_playing),
                              child: Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: kAccent.withValues(alpha: 0.92),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: kAccent.withValues(alpha: 0.65),
                                      blurRadius: 36,
                                      spreadRadius: 4,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  _playing
                                      ? Icons.pause_rounded
                                      : Icons.play_arrow_rounded,
                                  color: Colors.white,
                                  size: 46,
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              item.title,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Demo player — no streaming source connected.\nAd-free, always.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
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
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
              child: Column(
                children: [
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: kAccent,
                      inactiveTrackColor: Colors.white24,
                      thumbColor: kAccent,
                      overlayColor: kAccent.withValues(alpha: 0.2),
                      trackHeight: 4,
                    ),
                    child: Slider(
                      value: _position,
                      max: _totalSeconds.toDouble(),
                      onChanged: (v) => setState(() => _position = v),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _fmt(_position),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12.5,
                        ),
                      ),
                      Text(
                        '-${_fmt(_totalSeconds - _position)}',
                        style: const TextStyle(color: kMuted, fontSize: 12.5),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.replay_10,
                          color: Colors.white,
                          size: 30,
                        ),
                        onPressed: () => setState(
                          () => _position = (_position - 10).clamp(
                            0,
                            _totalSeconds.toDouble(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 22),
                      IconButton(
                        icon: Icon(
                          _playing
                              ? Icons.pause_circle_filled
                              : Icons.play_circle_fill,
                          color: Colors.white,
                          size: 54,
                        ),
                        onPressed: () => setState(() => _playing = !_playing),
                      ),
                      const SizedBox(width: 22),
                      IconButton(
                        icon: const Icon(
                          Icons.forward_10,
                          color: Colors.white,
                          size: 30,
                        ),
                        onPressed: () => setState(
                          () => _position = (_position + 10).clamp(
                            0,
                            _totalSeconds.toDouble(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
