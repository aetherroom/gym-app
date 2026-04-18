import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const GymApp());
}

class GymApp extends StatelessWidget {
  const GymApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF4A7C2F);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Koala Gym',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: const Color(0xFFF8F4EE),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Color(0xFF1A2E0A),
        ),
      ),
      home: const AuthGate(),
    );
  }
}

class AppColors {
  static const cream = Color(0xFFF8F4EE);
  static const green1 = Color(0xFF2D5016);
  static const green2 = Color(0xFF4A7C2F);
  static const green3 = Color(0xFF6BA348);
  static const green4 = Color(0xFF8FBF6A);
  static const green5 = Color(0xFFC5DFA8);
  static const green6 = Color(0xFFEAF3DE);
  static const text1 = Color(0xFF1A2E0A);
  static const text2 = Color(0xFF3D5C22);
  static const text3 = Color(0xFF6B8F4E);
  static const gold = Color(0xFFF5C518);
  static const orange = Color(0xFFFF8C42);
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SplashScreen();
        }

        if (snapshot.hasData) {
          return HomeShell(user: snapshot.data!);
        }

        return const LoginScreen();
      },
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.green1,
              AppColors.green2,
              AppColors.green3,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('🐨', style: TextStyle(fontSize: 72)),
              SizedBox(height: 16),
              Text(
                'KOALA GYM',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 10),
              CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        _errorMessage = e.message ?? 'ログインに失敗しました。';
      });
    } catch (_) {
      setState(() {
        _errorMessage = 'ログインに失敗しました。';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _register() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        _errorMessage = e.message ?? '登録に失敗しました。';
      });
    } catch (_) {
      setState(() {
        _errorMessage = '登録に失敗しました。';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.green1,
              AppColors.green2,
              AppColors.green3,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('🐨', style: TextStyle(fontSize: 64)),
                    const SizedBox(height: 10),
                    const Text(
                      'KOALA GYM',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      '会員専用ポータル',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Card(
                      elevation: 12,
                      shadowColor: Colors.black26,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Text(
                                'ログイン',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.text1,
                                ),
                              ),
                              const SizedBox(height: 20),
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                decoration: InputDecoration(
                                  labelText: 'メールアドレス',
                                  filled: true,
                                  fillColor: AppColors.cream,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'メールアドレスを入力してください。';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                controller: _passwordController,
                                obscureText: true,
                                decoration: InputDecoration(
                                  labelText: 'パスワード',
                                  filled: true,
                                  fillColor: AppColors.cream,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'パスワードを入力してください。';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              if (_errorMessage != null) ...[
                                Text(
                                  _errorMessage!,
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 10),
                              ],
                              SizedBox(
                                height: 52,
                                child: ElevatedButton(
                                  onPressed: _isLoading ? null : _login,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.green2,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  child: _isLoading
                                      ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                      : const Text(
                                          'ログイン',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              TextButton(
                                onPressed: _isLoading ? null : _register,
                                child: const Text('新規登録'),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'IDは店長から受け取ってください',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  final User user;

  const HomeShell({super.key, required this.user});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  int _level = 7;
  int _xp = 680;
  int _nextXp = 1000;

  int _streak = 12;
  int _totalVisits = 48;
  int _couponCount = 3;
  int _notificationCount = 1;

  final String _staffPin = '1234';

  String get _displayName {
    final email = widget.user.email ?? '';
    if (email.contains('@')) {
      return email.split('@').first;
    }
    return 'ラッピー';
  }

  String _stageLabel(int level) {
    if (level <= 3) return 'ベビー期';
    if (level <= 6) return '元気期';
    if (level <= 10) return 'トレーニング期';
    if (level <= 15) return 'マッチョ期';
    return 'マスター期';
  }

  String _accessoryLabel(int level) {
    if (level >= 16) return '✨ 金のアクセサリー';
    if (level >= 11) return '💪 マッスル';
    if (level >= 7) return '🏋️ ヘッドバンド';
    if (level >= 4) return '🎽 スポーティ';
    return '🍼 ベビー';
  }

  void _addXp(int amount) {
    int levelUps = 0;

    setState(() {
      _xp += amount;
      _totalVisits += 1;
      _streak += 1;
      _notificationCount = 1;

      while (_xp >= _nextXp) {
        _xp -= _nextXp;
        _level += 1;
        _nextXp += 250;
        _couponCount += 1;
        levelUps += 1;
      }
    });

    final message = levelUps > 0
        ? '来店チェック！+$amount XP / レベルアップ！🎁'
        : '来店チェック！+$amount XP🔥';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _showPinDialog() async {
    final controller = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('店員確認'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'PINコード',
              hintText: '4桁のPINを入力',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('キャンセル'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, controller.text.trim());
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (result == null) return;

    if (result == _staffPin) {
      if (!mounted) return;
      _addXp(50);
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('PINが違います')),
      );
    }
  }

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      _buildHomePage(context),
      _buildContentTab(
        title: '動画',
        subtitle: '会員限定のトレーニング動画',
        icon: '🎬',
        cards: [
          _ContentCardData('初心者スクワット', '正しいフォームをマスターしよう', '筋トレ', 'NEW'),
          _ContentCardData('朝のストレッチ10分', '体をほぐして一日のスタートを', 'ストレッチ', '人気'),
          _ContentCardData('脂肪燃焼HIIT', '短時間でしっかり追い込む', '有酸素', 'おすすめ'),
          _ContentCardData('筋トレ飯レシピ', 'おいしく続けられる食事例', '食事', 'NEW'),
        ],
      ),
      _buildCouponTab(),
      _buildBlogTab(),
      _buildGalleryTab(),
    ];

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        backgroundColor: Colors.white,
        indicatorColor: AppColors.green6,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'ホーム',
          ),
          NavigationDestination(
            icon: Icon(Icons.play_circle_outline),
            selectedIcon: Icon(Icons.play_circle),
            label: '動画',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_offer_outlined),
            selectedIcon: Icon(Icons.local_offer),
            label: 'クーポン',
          ),
          NavigationDestination(
            icon: Icon(Icons.article_outlined),
            selectedIcon: Icon(Icons.article),
            label: 'ブログ',
          ),
          NavigationDestination(
            icon: Icon(Icons.photo_library_outlined),
            selectedIcon: Icon(Icons.photo_library),
            label: '写真',
          ),
        ],
      ),
    );
  }

  Widget _buildHomePage(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTopBar(),
            _buildHeroSection(),
            _buildStatsRow(),
            _buildCheckInCard(),
            _buildQuestCard(),
            _buildMenuSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'おはよう、',
                style: TextStyle(
                  color: AppColors.text3,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '$_displayNameさん 🌿',
                style: const TextStyle(
                  color: AppColors.text1,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('通知はまだ準備中です')),
                    );
                  },
                  icon: const Text('🔔', style: TextStyle(fontSize: 18)),
                ),
              ),
              if (_notificationCount > 0)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.orange,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    final progress = (_xp / _nextXp).clamp(0.0, 1.0);

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            AppColors.green3,
            AppColors.green2,
            AppColors.green1,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.green1.withOpacity(0.20),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: Text(
                'LEVEL $_level ・ ${_stageLabel(_level)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 176,
                height: 176,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.white.withOpacity(0.20),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Container(
                width: 150,
                height: 150,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white12,
                ),
              ),
              const Text('🐨', style: TextStyle(fontSize: 94)),
              Positioned(
                bottom: -8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    _accessoryLabel(_level),
                    style: const TextStyle(
                      color: AppColors.green1,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              _level >= 16
                  ? 'マスター期まで来た！金のオーラが出てきた✨'
                  : _level >= 11
                      ? 'だんだんムキムキ感が出てきた💪'
                      : _level >= 7
                          ? 'トレーニングが習慣になってきた🔥'
                          : 'まずは続けることがいちばん大事🌱',
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.18),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withOpacity(0.14)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'EXPERIENCE',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.7,
                      ),
                    ),
                    Text(
                      '$_xp / $_nextXp XP',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation(AppColors.gold),
                  ),
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '次のレベルまで ${(_nextXp - _xp).clamp(0, _nextXp)} XP 🎁 クーポンGET',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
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

  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: _statCard(
              icon: '🔥',
              value: '$_streak',
              label: '連続来店',
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _statCard(
              icon: '💪',
              value: '$_totalVisits',
              label: '累計来店',
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _statCard(
              icon: '🎟',
              value: '$_couponCount',
              label: '保有クーポン',
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard({
    required String icon,
    required String value,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(icon, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppColors.green1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppColors.text3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckInCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: InkWell(
        onTap: _showPinDialog,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.green5, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    colors: [AppColors.orange, AppColors.gold],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Text('📍', style: TextStyle(fontSize: 26)),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      '来店チェック',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.text1,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      '店員にPINを入力してもらおう +50XP',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.text3,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.green2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuestCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8E8),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFF5D77A)),
        ),
        child: Row(
          children: [
            const Text('⭐', style: TextStyle(fontSize: 24)),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '今日のクエスト',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF8B6914),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '動画を1本見てトレーニング！',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFFA88A3C),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFF5D77A)),
              ),
              child: const Text(
                '+30 XP',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF8B6914),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '📚 コンテンツ',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.text1,
                ),
              ),
              Text(
                '全部見る',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.green2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 1.05,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            children: [
              _menuCard(
                icon: '🎬',
                title: '動画',
                subtitle: '新着 3本',
                badge: 'NEW',
                background: const Color(0xFFFFF0E3),
                iconColor: const Color(0xFFD4521C),
                onTap: () => setState(() => _index = 1),
              ),
              _menuCard(
                icon: '🎟',
                title: 'クーポン',
                subtitle: '使える 3枚',
                background: const Color(0xFFFFF7DA),
                iconColor: const Color(0xFFB8860B),
                onTap: () => setState(() => _index = 2),
              ),
              _menuCard(
                icon: '📝',
                title: '店長ブログ',
                subtitle: '2日前更新',
                background: const Color(0xFFE9F5DF),
                iconColor: AppColors.green1,
                onTap: () => setState(() => _index = 3),
              ),
              _menuCard(
                icon: '🖼',
                title: 'ギャラリー',
                subtitle: '写真 24枚',
                background: const Color(0xFFE3F2EA),
                iconColor: const Color(0xFF1D6E4A),
                onTap: () => setState(() => _index = 4),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _menuCard({
    required String icon,
    required String title,
    required String subtitle,
    required Color background,
    required Color iconColor,
    VoidCallback? onTap,
    String? badge,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    icon,
                    style: TextStyle(fontSize: 22, color: iconColor),
                  ),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (badge != null)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      badge,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  )
                else
                  const SizedBox(height: 16),
                const SizedBox(height: 30),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppColors.text1,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.text3,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentTab({
    required String title,
    required String subtitle,
    required String icon,
    required List<_ContentCardData> cards,
  }) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _contentHeader(title, subtitle, icon)),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final card = cards[index];
                  return _contentCard(card);
                },
                childCount: cards.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contentHeader(String title, String subtitle, String icon) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.green3, AppColors.green2, AppColors.green1],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.green1.withOpacity(0.18),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 30)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _contentCard(_ContentCardData card) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.green6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: AppColors.green6,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                card.icon,
                style: const TextStyle(fontSize: 24),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  card.subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.text3,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: card.tag == 'NEW'
                        ? const Color(0xFFFFF3CD)
                        : AppColors.green6,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    card.tag,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: card.tag == 'NEW'
                          ? const Color(0xFF856404)
                          : AppColors.green1,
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

  Widget _buildCouponTab() {
    return _buildContentWithCustomCards(
      title: 'クーポン',
      subtitle: '来店時にスタッフに見せて使う',
      icon: '🎟',
      cards: [
        _CouponCardData(
          title: 'プロテインドリンク割引',
          description: 'プロテインドリンク1杯に使えます',
          amountLabel: '¥500 OFF',
          statusLabel: '有効期限：2025年4月30日',
          active: true,
          barcode: 'KOALA-2504-A7X2',
        ),
        _CouponCardData(
          title: '入会紹介割引',
          description: 'ご友人紹介時に適用',
          amountLabel: '¥1,000 OFF',
          statusLabel: '使用済み',
          active: false,
          barcode: null,
        ),
      ],
    );
  }

  Widget _buildBlogTab() {
    final posts = [
      _BlogPostData(
        author: '店長・福嶋',
        date: '2025年4月14日',
        title: '春のトレーニングのすすめ🌸',
        body:
            '暖かくなってきましたね！春は体を動かすのに最高の季節。外でのランニングも気持ちいいですよ。ジムと外トレを組み合わせてみませんか？',
      ),
      _BlogPostData(
        author: '店長・福嶋',
        date: '2025年4月10日',
        title: '筋肉痛との上手な付き合い方💪',
        body:
            '「筋肉痛＝効いてる証拠」は半分正解。適切な休息とプロテインが大事です。無理せず継続することが一番の近道！',
      ),
      _BlogPostData(
        author: '店長・福嶋',
        date: '2025年4月5日',
        title: '新しいマシン入りました！🎉',
        body:
            'ケーブルマシンを新しくしました。前よりも滑らかで使いやすいと思います。ぜひ体験してみてください。使い方わからない方は気軽に声かけてね。',
      ),
    ];

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _contentHeader(
              '店長ブログ',
              '店長の独り言をのぞいてみよう',
              '📝',
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _blogCard(posts[index]),
                childCount: posts.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _blogCard(_BlogPostData post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.green6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: AppColors.green2,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Text('店', style: TextStyle(color: Colors.white)),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.author,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppColors.text2,
                    ),
                  ),
                  Text(
                    post.date,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.text3,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            post.title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w900,
              color: AppColors.text1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            post.body,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.text2,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '続きを読む →',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.green2,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGalleryTab() {
    final items = List.generate(24, (index) => index);

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _contentHeader(
              'ギャラリー',
              'ジムの雰囲気や写真をまとめてチェック',
              '🖼',
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final palette = [
                    AppColors.green3,
                    AppColors.green5,
                    AppColors.green2,
                    AppColors.orange,
                    AppColors.gold,
                    AppColors.green4,
                  ];
                  final color = palette[index % palette.length];
                  final icons = ['🐨', '🏋️', '💪', '🧘', '🌿', '🏃', '🤸', '🥗', '⚡'];
                  return Container(
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        icons[index % icons.length],
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                  );
                },
                childCount: items.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentWithCustomCards({
    required String title,
    required String subtitle,
    required String icon,
    required List<_CouponCardData> cards,
  }) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _contentHeader(title, subtitle, icon)),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _couponCard(cards[index]),
                childCount: cards.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _couponCard(_CouponCardData coupon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: coupon.active ? AppColors.green3 : Colors.grey.shade400,
          width: coupon.active ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            decoration: BoxDecoration(
              color: coupon.active ? AppColors.green2 : Colors.grey.shade500,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                const Text('🎟', style: TextStyle(fontSize: 22)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        coupon.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        coupon.active
                            ? '来店時にスタッフに提示してください'
                            : 'このクーポンは使用済みです',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.85),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  coupon.amountLabel,
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.w900,
                    color: coupon.active ? AppColors.green1 : Colors.grey,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  coupon.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.text2,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  coupon.statusLabel,
                  style: TextStyle(
                    fontSize: 11,
                    color: coupon.active ? Colors.redAccent : Colors.grey,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (coupon.active && coupon.barcode != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.cream,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '🐨 ${coupon.barcode}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.text3,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContentCardData {
  final String icon;
  final String title;
  final String subtitle;
  final String tag;

  _ContentCardData(this.icon, this.title, this.subtitle, this.tag);
}

class _CouponCardData {
  final String title;
  final String description;
  final String amountLabel;
  final String statusLabel;
  final bool active;
  final String? barcode;

  _CouponCardData({
    required this.title,
    required this.description,
    required this.amountLabel,
    required this.statusLabel,
    required this.active,
    required this.barcode,
  });
}

class _BlogPostData {
  final String author;
  final String date;
  final String title;
  final String body;

  _BlogPostData({
    required this.author,
    required this.date,
    required this.title,
    required this.body,
  });
}