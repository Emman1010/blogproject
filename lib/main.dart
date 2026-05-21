import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// ══════════════════════════════════════════════════════
// ENTRY POINT
// ══════════════════════════════════════════════════════

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  runApp(const MyApp());
}

class FirestoreService {
  static Future<void> createTestPost() async {
    await FirebaseFirestore.instance.collection('posts').add({
      'title': 'Hello Firebase',
      'description': 'Test post only',
      'body': 'This is working!',
      'author': 'Emmanuel',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kang Tutor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        useMaterial3: true,
        fontFamily: 'Georgia',
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(),
        '/write': (context) => const WritingPage(),
      },
    );
  }
}

// ══════════════════════════════════════════════════════
// SHARED AUTH WIDGETS
// ══════════════════════════════════════════════════════

class RoundedTextField extends StatelessWidget {
  final String hint;
  final bool obscure;
  final TextEditingController? controller;

  const RoundedTextField({
    super.key,
    required this.hint,
    this.obscure = false,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(fontSize: 15, color: Colors.black87),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black38, fontSize: 15),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.black26, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.black54, width: 1.5),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}

class ArrowButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const ArrowButton({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black)),
          const SizedBox(width: 10),
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
            child: const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// SIGN UP SCREEN
// ══════════════════════════════════════════════════════

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 110,
              height: 110,
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(110)),
              ),
            ),
          ),
          Column(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
                child: Stack(
                  children: [
                    Container(
                      height: 220,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF0D2B1E), Color(0xFF1A4A2E)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                    Positioned.fill(child: CustomPaint(painter: _LeafPatternPainter())),
                    Positioned(
                      bottom: 30,
                      left: 24,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Create',
                              style: TextStyle(fontSize: 38, fontWeight: FontWeight.w900, color: Colors.white, height: 1.1)),
                          Text('Account',
                              style: TextStyle(fontSize: 38, fontWeight: FontWeight.w900, color: Colors.white, height: 1.1)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    children: [
                      const RoundedTextField(hint: 'Name'),
                      const SizedBox(height: 14),
                      const RoundedTextField(hint: 'Email'),
                      const SizedBox(height: 14),
                      const RoundedTextField(hint: 'Password', obscure: true),
                      const SizedBox(height: 14),
                      const RoundedTextField(hint: 'Confirm Password', obscure: true),
                      const SizedBox(height: 36),
                      ArrowButton(
                        label: 'Sign Up',
                        onTap: () => Navigator.pushNamed(context, '/login'),
                      ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}



// ══════════════════════════════════════════════════════
// LOGIN SCREEN
// ══════════════════════════════════════════════════════

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: CustomPaint(painter: _ArcPainter(), size: const Size(90, 160)),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 110,
              height: 110,
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(110)),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 30),
                SizedBox(
                  height: 160,
                  child: Center(child: CustomPaint(painter: _PlantPainter(), size: const Size(120, 160))),
                ),
                const SizedBox(height: 10),
                const Text('Log In',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.black)),
                const SizedBox(height: 30),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [
                        const RoundedTextField(hint: 'Name'),
                        const SizedBox(height: 14),
                        const RoundedTextField(hint: 'Email'),
                        const SizedBox(height: 14),
                        const RoundedTextField(hint: 'Password', obscure: true),
                        const SizedBox(height: 36),

                        ArrowButton(

                          label: 'Log in',
                          // Navigate to home after login
                          onTap: () async {

                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              '/home',
                                  (_) => false,
                            );
                          },
                        ),
                        const SizedBox(height: 18),
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(context, '/signup'),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: const TextSpan(
                              style: TextStyle(fontSize: 13, color: Colors.black54),
                              children: [
                                TextSpan(text: "Don't Have Account?\n"),
                                TextSpan(
                                  text: 'Sign Up',
                                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 80),
                      ],
                    ),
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



// ══════════════════════════════════════════════════════
// BLOG DATA MODEL
// ══════════════════════════════════════════════════════

class Article {
  final String label;
  final String title;
  final String author;
  final String date;
  final String excerpt;
  final Color imageColor;

  const Article({
    required this.label,
    required this.title,
    required this.author,
    required this.date,
    required this.excerpt,
    required this.imageColor,
  });
}

const _kArticles = [

];

const _kDetailSections = [
  _DetailSection('What is HTML?',
      'If you have ever built a website, you are probably already familiar with something called HTML. But what exactly is HTML? Why do we use it to build websites?'),
  _DetailSection('Definition',
      'HTML stands for Hyper Text Markup Language. It is the standard markup language used to display documents in web browsers such as Google Chrome and Edge. HTML is commonly used alongside other technologies like CSS and Javascript. The structure of HTML consists of a series of elements that tell the web browser how to display content.'),
  _DetailSection('Brief History',
      'HTML was first proposed in 1980 by Tim Berners-Lee while working at CERN. He suggested building a system called ENQUIRE to help manage company documents. In 1990, his team began seeking funding for the project, but progress was slow and did not go as planned.'),
  _DetailSection('Closing',
      'HTML was first proposed in 1980 by Tim Berners-Lee while he was working at CERN (European Organization for Nuclear Research). He suggested building a system called ENQUIRE to help manage company documents.'),
];

class _DetailSection {
  final String heading;
  final String body;
  const _DetailSection(this.heading, this.body);
}

// ══════════════════════════════════════════════════════
// BLOG THEME
// ══════════════════════════════════════════════════════

const _kTeal = Color(0xFF2A7C76);
const _kLabelColor = Color(0xFF2A7C76);

// ══════════════════════════════════════════════════════
// BLOG APP BAR
// ══════════════════════════════════════════════════════

class KangTutorAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onMenuTap;
  const KangTutorAppBar({super.key, this.onMenuTap});

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: _kTeal,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: const Text('Simple Blog',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22, letterSpacing: 0.5)),
      actions: [
        Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.edit_outlined, color: Colors.white),
            onPressed: () => Navigator.pushNamed(ctx, '/write'),
          ),
        ),
        Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.white),
            onPressed: () => Navigator.pushNamed(ctx, '/profile'),
          ),
        ),
        Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () async {
              final RenderBox button = ctx.findRenderObject() as RenderBox;
              final RenderBox overlay = Overlay.of(ctx).context.findRenderObject() as RenderBox;
              final RelativeRect position = RelativeRect.fromRect(
                Rect.fromPoints(
                  button.localToGlobal(Offset.zero, ancestor: overlay),
                  button.localToGlobal(button.size.bottomRight(Offset.zero), ancestor: overlay),
                ),
                Offset.zero & overlay.size,
              );
              final result = await showMenu<String>(
                context: ctx,
                position: position,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                items: [
                  PopupMenuItem<String>(
                    value: 'home',
                    child: Row(children: const [
                      Icon(Icons.home_outlined, size: 18, color: Colors.black54),
                      SizedBox(width: 10),
                      Text('Home'),
                    ]),
                  ),
                  PopupMenuItem<String>(
                    value: 'profile',
                    child: Row(children: const [
                      Icon(Icons.person_outline, size: 18, color: Colors.black54),
                      SizedBox(width: 10),
                      Text('Profile'),
                    ]),
                  ),
                  PopupMenuItem<String>(
                    value: 'write',
                    child: Row(children: const [
                      Icon(Icons.edit_outlined, size: 18, color: Colors.black54),
                      SizedBox(width: 10),
                      Text('Write'),
                    ]),
                  ),
                  const PopupMenuDivider(),
                  PopupMenuItem<String>(
                    value: 'signout',
                    child: Row(children: const [
                      Icon(Icons.logout, size: 18, color: Colors.redAccent),
                      SizedBox(width: 10),
                      Text('Sign Out', style: TextStyle(color: Colors.redAccent)),
                    ]),
                  ),
                ],
              );
              if (result == null) return;
              if (result == 'signout') {
                final confirm = await showDialog<bool>(
                  context: ctx,
                  builder: (_) => AlertDialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    title: const Text('Sign Out', style: TextStyle(fontWeight: FontWeight.w800)),
                    content: const Text('Are you sure you want to sign out?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: const Text('Cancel', style: TextStyle(color: Colors.black54)),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () => Navigator.pop(ctx, true),
                        child: const Text('Sign Out', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                );
                if (confirm == true) {
                  Navigator.pushNamedAndRemoveUntil(ctx, '/login', (_) => false);
                }
              } else if (result == 'home') {
                Navigator.pushNamedAndRemoveUntil(ctx, '/home', (_) => false);
              } else if (result == 'profile') {
                Navigator.pushNamed(ctx, '/profile');
              } else if (result == 'write') {
                Navigator.pushNamed(ctx, '/write');
              }
              if (onMenuTap != null) onMenuTap!();
            },
          ),
        ),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════
// ARTICLE CARD
// ══════════════════════════════════════════════════════

class ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback? onTap;

  const ArticleCard({super.key, required this.article, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 160, width: double.infinity, color: article.imageColor),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(article.label, style: const TextStyle(fontSize: 12, color: _kLabelColor)),
                  const SizedBox(height: 4),
                  Text(article.title,
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Colors.black87)),
                  const SizedBox(height: 2),
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                      children: [
                        const TextSpan(text: 'By '),
                        TextSpan(text: article.author, style: const TextStyle(color: _kLabelColor)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(article.excerpt,
                      style: const TextStyle(fontSize: 13, color: Colors.black54, height: 1.4),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Text(article.date, style: const TextStyle(fontSize: 12, color: Colors.black38)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// HOME PAGE (FEED)
// ══════════════════════════════════════════════════════

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: KangTutorAppBar(
        onMenuTap: () => Scaffold.of(context).openDrawer(),
      ),
      drawer: const _SideDrawer(),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('posts')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final posts = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: posts.length,
            itemBuilder: (context, i) {

              final data = posts[i];

              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: ArticleCard(
                  article: Article(
                    label: 'Post',
                    title: data['title'] ?? '',
                    author: data['author'] ?? '',
                    date: '',
                    excerpt: data['description'] ?? '',
                    imageColor: const Color(0xFFB0BEC5),
                  ),
                  onTap: () {},
                ),
              );
            },
          );
        },

      ),
      bottomNavigationBar: Container(
        height: 48,
        color: _kTeal,
        alignment: Alignment.center,
        child: const Text('Simple Blog',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1)),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// SIDE DRAWER
// ══════════════════════════════════════════════════════

class _SideDrawer extends StatelessWidget {
  const _SideDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // HEADER
          Container(
            color: _kTeal,
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Kang Tutor',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, color: Colors.white),
                ),
              ],
            ),
          ),

          // TITLE
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Latest Posts',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ),

          // FIRESTORE POSTS LIST
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('posts')
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final posts = snapshot.data!.docs;

                if (posts.isEmpty) {
                  return const Center(
                    child: Text(
                      'No posts yet',
                      style: TextStyle(color: Colors.black45),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: posts.length,
                  itemBuilder: (_, i) {
                    final data =
                    posts[i].data() as Map<String, dynamic>;

                    return GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ArticleDetailPage(data: data),
                          ),
                        );
                      },
                      child: Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                          (data['title'] ?? 'No Title').toString(),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                data['description'] ?? 'No Description',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                data['author'] ?? 'Unknown',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.black38,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // FOOTER
          Container(
            height: 48,
            color: _kTeal,
            alignment: Alignment.center,
            child: const Text(
              'Simple Blog',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// ARTICLE DETAIL PAGE
// ══════════════════════════════════════════════════════

class ArticleDetailPage extends StatelessWidget {
  final Map<String, dynamic> data;

  const ArticleDetailPage({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: _kTeal,
        title: Text(
          (data['title'] ?? 'Post').toString(),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // TITLE
          Text(
            (data['title'] ?? '').toString(),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 10),

          // AUTHOR + DATE
          Text(
            "By ${data['author'] ?? 'Unknown'}",
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            data['createdAt'] != null
                ? (data['createdAt'] as Timestamp)
                .toDate()
                .toString()
                : '',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black38,
            ),
          ),

          const SizedBox(height: 20),

          // DESCRIPTION
          Text(
            (data['description'] ?? '').toString(),
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 20),

          const Divider(),

          const SizedBox(height: 10),

          // BODY
          Text(
            (data['body'] ?? '').toString(),
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black87,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}


// ══════════════════════════════════════════════════════
// PROFILE PAGE
// ══════════════════════════════════════════════════════

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  static const _followers = [
    'Raj Malhotra', 'Sharat Chandran', 'Shiv Prakash',
    'Vikram Singh', 'Ram Dutt Gupta', 'Rajeev',
    'Nahar Singh', 'Maansingh Aswal', 'Raj Malhotra',
    'Sharat Chandran', 'Shiv Prakash', 'Vikram Singh',
  ];

  static const _following = [
    'Priya Sharma', 'Anil Kumar', 'Sunita Rao',
    'Deepak Verma', 'Kavita Nair', 'Suresh Patel',
  ];

  static const _posts = [
    _ProfilePost(
      title: 'Which Is The Best Programming Language',
      excerpt: 'There Are Multiple Programming Languages in Market. Which one is Better? How to choose?',
      views: '1.8k', likes: '523', comments: '56',
    ),
    _ProfilePost(
      title: 'Getting Started with Flutter',
      excerpt: 'Flutter is Google\'s UI toolkit for building natively compiled applications for mobile, web, and desktop.',
      views: '3.2k', likes: '812', comments: '104',
    ),
    _ProfilePost(
      title: 'Understanding HTML & CSS',
      excerpt: 'HTML and CSS are the building blocks of the web. Learn how to structure and style your pages.',
      views: '2.1k', likes: '340', comments: '78',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: _kTeal,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Simple Blog',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none, color: Colors.white), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert, color: Colors.white), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // ── Profile header ──
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Avatar
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFB0BEC5),
                        border: Border.all(color: _kTeal, width: 2.5),
                      ),
                      child: const Icon(Icons.person, size: 44, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Tom Holland',
                                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.black87),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.more_vert, color: Colors.black54),
                                onPressed: () {},
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '"With a Great Power Comes With Great Responsibility"',
                            style: TextStyle(fontSize: 12, color: Colors.black54, fontStyle: FontStyle.italic),
                          ),
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: () {},
                            child: Row(
                              children: const [
                                Icon(Icons.edit_outlined, size: 14, color: _kTeal),
                                SizedBox(width: 4),
                                Text('Edit profile', style: TextStyle(fontSize: 13, color: _kTeal, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Stats row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _StatChip(label: 'Posts', value: '12'),
                    _StatChip(label: 'Followers', value: '4.2k'),
                    _StatChip(label: 'Following', value: '180'),
                  ],
                ),
                const SizedBox(height: 4),

                // Tab bar
                TabBar(
                  controller: _tabController,
                  labelColor: _kTeal,
                  unselectedLabelColor: Colors.black45,
                  indicatorColor: _kTeal,
                  indicatorWeight: 2.5,
                  labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                  tabs: const [Tab(text: 'Followers'), Tab(text: 'Following')],
                ),
              ],
            ),
          ),

          // ── Tabs + Posts ──
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Followers tab
                _FollowersList(people: _followers),
                // Following tab
                _FollowersList(people: _following),
              ],
            ),
          ),
        ],
      ),
      // Posts section as bottom sheet trigger
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: _kTeal,
        onPressed: () => _showPosts(context),
        icon: const Icon(Icons.article_outlined, color: Colors.white),
        label: const Text('My Posts', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      bottomNavigationBar: Container(
        height: 48,
        color: _kTeal,
        alignment: Alignment.center,
        child: const Text('Simple Blog',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1)),
      ),
    );
  }

  void _showPosts(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        builder: (_, controller) => Container(
          decoration: const BoxDecoration(
            color: Color(0xFFF3F4F6),
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                width: 40, height: 4,
                decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(2)),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(children: const [
                      Text('Post', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down, size: 20),
                    ]),
                    Row(children: const [
                      Icon(Icons.tune, size: 18, color: Colors.black54),
                      SizedBox(width: 4),
                      Text('Filter', style: TextStyle(fontSize: 14, color: Colors.black54)),
                    ]),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView.separated(
                  controller: controller,
                  padding: const EdgeInsets.all(16),
                  itemCount: _posts.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (_, i) => _PostCard(post: _posts[i]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.black87)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.black45)),
      ],
    );
  }
}

class _FollowersList extends StatelessWidget {
  final List<String> people;
  const _FollowersList({required this.people});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: people.length + 1,
      itemBuilder: (_, i) {
        if (i == 0) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              '${people.length * 354 + 1} Individuals Are Following You',
              style: const TextStyle(fontSize: 13, color: Colors.black45),
              textAlign: TextAlign.center,
            ),
          );
        }
        final name = people[i - 1];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
          leading: CircleAvatar(
            backgroundColor: Color(0xFF607D8B + (i * 0x101010) & 0xFFFFFFFF),
            child: Text(name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          title: Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          trailing: IconButton(
            icon: const Icon(Icons.more_vert, size: 18, color: Colors.black38),
            onPressed: () {},
          ),
        );
      },
    );
  }
}

class _ProfilePost {
  final String title;
  final String excerpt;
  final String views;
  final String likes;
  final String comments;
  const _ProfilePost({
    required this.title, required this.excerpt,
    required this.views, required this.likes, required this.comments,
  });
}

class _PostCard extends StatelessWidget {
  final _ProfilePost post;
  const _PostCard({required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(post.title,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Colors.black87)),
                    ),
                    IconButton(
                      icon: const Icon(Icons.more_vert, size: 18, color: Colors.black38),
                      onPressed: () {},
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(post.excerpt,
                    style: const TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.remove_red_eye_outlined, size: 14, color: Colors.black38),
                    const SizedBox(width: 3),
                    Text(post.views, style: const TextStyle(fontSize: 12, color: Colors.black38)),
                    const SizedBox(width: 12),
                    const Icon(Icons.thumb_up_outlined, size: 14, color: Colors.black38),
                    const SizedBox(width: 3),
                    Text(post.likes, style: const TextStyle(fontSize: 12, color: Colors.black38)),
                    const SizedBox(width: 12),
                    const Icon(Icons.comment_outlined, size: 14, color: Colors.black38),
                    const SizedBox(width: 3),
                    Text(post.comments, style: const TextStyle(fontSize: 12, color: Colors.black38)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(width: 90, height: 80, color: const Color(0xFF78909C)),
          ),
        ],
      ),
    );
  }
}


// ══════════════════════════════════════════════════════
// WRITING PAGE
// ══════════════════════════════════════════════════════

class WritingPage extends StatefulWidget {
  const WritingPage({super.key});

  @override
  State<WritingPage> createState() => _WritingPageState();
}

class _WritingPageState extends State<WritingPage> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _bodyCtrl = TextEditingController();
  bool _followerOnly = false;
  bool _isDraft = true;

  // Formatting state
  bool _bold = false;
  bool _italic = false;
  bool _underline = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _bodyCtrl.dispose();
    super.dispose();
  }

  void _toggleFormat(String type) {
    setState(() {
      if (type == 'bold') _bold = !_bold;
      if (type == 'italic') _italic = !_italic;
      if (type == 'underline') _underline = !_underline;
    });
  }

  void _showPublishDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Publish Article', style: TextStyle(fontWeight: FontWeight.w800)),
        content: const Text('Are you sure you want to publish this article?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _kTeal),
            onPressed: () async {
              Navigator.pop(context);

              await FirebaseFirestore.instance.collection('posts').add({
                'title': _titleCtrl.text,
                'description': _descCtrl.text,
                'body': _bodyCtrl.text,
                'author': 'Emmanuel', // later we replace with FirebaseAuth
                'createdAt': FieldValue.serverTimestamp(),
              });

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Article published successfully!'),
                  backgroundColor: _kTeal,
                ),
              );

              Navigator.pop(context); // go back after posting
            },
            child: const Text('Publish', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black54),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Simple Blog',
          style: TextStyle(
            color: _kTeal,
            fontWeight: FontWeight.w900,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black45),
            onPressed: () {},
          ),
          Builder(
            builder: (ctx) => GestureDetector(
              onTap: () => Navigator.pushNamed(ctx, '/profile'),
              child: Container(
                margin: const EdgeInsets.only(right: 12),
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFB0BEC5),
                  border: Border.all(color: _kTeal, width: 1.5),
                ),
                child: const Icon(Icons.person, size: 20, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const Divider(height: 1, color: Color(0xFFE0E0E0)),

          // ── Draft / Follower Only bar ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Draft toggle
                GestureDetector(
                  onTap: () => setState(() => _isDraft = !_isDraft),
                  child: Row(
                    children: [
                      Icon(
                        _isDraft ? Icons.drafts_outlined : Icons.public_outlined,
                        size: 16,
                        color: Colors.black38,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _isDraft ? 'Added in Draft' : 'Published',
                        style: const TextStyle(fontSize: 13, color: Colors.black45),
                      ),
                    ],
                  ),
                ),
                // Follower Only toggle
                GestureDetector(
                  onTap: () => setState(() => _followerOnly = !_followerOnly),
                  child: Row(
                    children: [
                      Icon(
                        _followerOnly ? Icons.lock_outline : Icons.lock_open_outlined,
                        size: 16,
                        color: _followerOnly ? _kTeal : Colors.black38,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Follower Only',
                        style: TextStyle(
                          fontSize: 13,
                          color: _followerOnly ? _kTeal : Colors.black45,
                          fontWeight: _followerOnly ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Writing area ──
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Left accent bar
                    Container(
                      width: 3,
                      margin: const EdgeInsets.only(right: 14),
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    // Fields
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title field
                          TextField(
                            controller: _titleCtrl,
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                              color: Colors.black54,
                              fontStyle: _italic ? FontStyle.italic : FontStyle.normal,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Title',
                              hintStyle: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                                color: Colors.black26,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 6),
                            ),
                            maxLines: null,
                          ),

                          // Description field
                          TextField(
                            controller: _descCtrl,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.black45,
                              fontStyle: _italic ? FontStyle.italic : FontStyle.normal,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Description',
                              hintStyle: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Colors.black26,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 6),
                            ),
                            maxLines: null,
                          ),
                          const SizedBox(height: 16),

                          // Body field
                          TextField(
                            controller: _bodyCtrl,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: _bold ? FontWeight.bold : FontWeight.w500,
                              color: Colors.black45,
                              fontStyle: _italic ? FontStyle.italic : FontStyle.normal,
                              decoration: _underline ? TextDecoration.underline : TextDecoration.none,
                              height: 1.6,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Convey those emotions and thoughts.',
                              hintStyle: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black26,
                                height: 1.6,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 6),
                            ),
                            maxLines: null,
                            minLines: 10,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Formatting toolbar ──
          Container(
            margin: const EdgeInsets.fromLTRB(12, 0, 12, 16),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE0E0E0), width: 1.2),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2)),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _FormatBtn(
                  label: 'B',
                  bold: true,
                  active: _bold,
                  onTap: () => _toggleFormat('bold'),
                ),
                _FormatBtn(
                  label: 'I',
                  italic: true,
                  active: _italic,
                  onTap: () => _toggleFormat('italic'),
                ),
                _FormatBtn(
                  label: 'U',
                  underline: true,
                  active: _underline,
                  onTap: () => _toggleFormat('underline'),
                ),
                _ToolbarIconBtn(icon: Icons.format_quote, onTap: () {}),
                _ToolbarIconBtn(icon: Icons.image_outlined, onTap: () {}),
                _ToolbarIconBtn(icon: Icons.link, onTap: () {}),
                _ToolbarIconBtn(icon: Icons.code, onTap: () {}),
                _ToolbarIconBtn(icon: Icons.mic_none, onTap: () {}),
                _ToolbarIconBtn(
                  icon: Icons.add,
                  onTap: _showPublishDialog,
                  color: _kTeal,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FormatBtn extends StatelessWidget {
  final String label;
  final bool bold;
  final bool italic;
  final bool underline;
  final bool active;
  final VoidCallback onTap;

  const _FormatBtn({
    required this.label,
    this.bold = false,
    this.italic = false,
    this.underline = false,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: active ? _kTeal.withOpacity(0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: bold ? FontWeight.w900 : FontWeight.w400,
            fontStyle: italic ? FontStyle.italic : FontStyle.normal,
            decoration: underline ? TextDecoration.underline : TextDecoration.none,
            color: active ? _kTeal : Colors.black54,
          ),
        ),
      ),
    );
  }
}

class _ToolbarIconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;

  const _ToolbarIconBtn({
    required this.icon,
    required this.onTap,
    this.color = Colors.black54,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 32,
        height: 32,
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// CUSTOM PAINTERS (Auth screens)
// ══════════════════════════════════════════════════════

class _LeafPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0A2016).withOpacity(0.6)
      ..style = PaintingStyle.fill;

    final leaves = [
      Rect.fromCenter(center: Offset(size.width * 0.7, size.height * 0.3), width: 120, height: 60),
      Rect.fromCenter(center: Offset(size.width * 0.85, size.height * 0.6), width: 100, height: 50),
      Rect.fromCenter(center: Offset(size.width * 0.55, size.height * 0.7), width: 90, height: 45),
      Rect.fromCenter(center: Offset(size.width * 0.9, size.height * 0.2), width: 80, height: 40),
    ];

    for (final rect in leaves) {
      canvas.save();
      canvas.translate(rect.center.dx, rect.center.dy);
      canvas.rotate(0.5);
      canvas.translate(-rect.center.dx, -rect.center.dy);
      canvas.drawOval(rect, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black..style = PaintingStyle.fill;
    canvas.drawArc(Rect.fromLTWH(-60, -60, 200, 200), 0.3, 1.2, true, paint);
    paint.color = const Color(0xFFF5F5F5);
    canvas.drawArc(Rect.fromLTWH(-10, -10, 130, 130), 0.3, 1.2, true, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PlantPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final stemPaint = Paint()
      ..color = const Color(0xFF8AAF8A)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final leafPaint = Paint()..color = const Color(0xFF8EC88E)..style = PaintingStyle.fill;

    final stemPath = Path()
      ..moveTo(size.width * 0.55, size.height)
      ..cubicTo(size.width * 0.55, size.height * 0.7, size.width * 0.45, size.height * 0.4, size.width * 0.6, size.height * 0.05);
    canvas.drawPath(stemPath, stemPaint);

    final leafPositions = [
      Offset(size.width * 0.48, size.height * 0.75),
      Offset(size.width * 0.62, size.height * 0.55),
      Offset(size.width * 0.44, size.height * 0.42),
      Offset(size.width * 0.65, size.height * 0.28),
      Offset(size.width * 0.5, size.height * 0.15),
    ];

    for (int i = 0; i < leafPositions.length; i++) {
      final pos = leafPositions[i];
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(i.isEven ? -0.4 : 0.4);
      canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: 28 - i * 2.0, height: 18 - i * 1.0), leafPaint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
