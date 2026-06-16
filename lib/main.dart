import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Desculpa ray',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB23A48),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF7F5),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: Color(0xFF4A1F2A),
          ),
          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF4A1F2A),
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            height: 1.5,
            color: Color(0xFF6C3B46),
          ),
        ),
      ),
      home: const ApologyScreen(),
    );
  }
}

class ApologyScreen extends StatelessWidget {
  const ApologyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFF1EF), Color(0xFFFFFBFA), Color(0xFFFDE9EB)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -40,
              right: -20,
              child: _GlowBlob(color: colorScheme.primary.withValues(alpha: 0.12), size: 180),
            ),
            Positioned(
              bottom: -50,
              left: -30,
              child: _GlowBlob(color: colorScheme.secondary.withValues(alpha: 0.12), size: 220),
            ),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 240,
                        child: Image.asset(
                          'assets/images/lovenotepng.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Desculpa, Ray',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Eu era pra ter falado com vc e não ter deixado pra ultima hora, peço desculpas. bora sair nessa semana??',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 28),
                      Card(
                        elevation: 0,
                        color: Colors.white.withValues(alpha: 0.82),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                          side: BorderSide(color: colorScheme.primary.withValues(alpha: 0.12)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 27, vertical: 24),
                          child: Column(
                            children: [
                              Text(
                                'termos de compromisso de adriano:',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 14),


                              const _PromiseRow(text: 'avisar antes quando for sair com os amigos'),
                              const _PromiseRow(text: 'levar flores e chocolate'),
                              const _PromiseRow(text: 'E não sumir quando a gente marcar de sair'),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          FilledButton.tonalIcon(
                            onPressed: () {
                              showDialog<void>(
                                context: context,
                                builder: (dialogContext) {
                                  return Dialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(30),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.favorite,
                                            size: 60,
                                            color: Color(0xFFB23A48),
                                          ),
                                          const SizedBox(height: 16),
                                          Text(
                                            'Pedido Especial',
                                            style: Theme.of(dialogContext).textTheme.titleLarge,
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            'Você aceita sair comigo?',
                                            textAlign: TextAlign.center,
                                            style: Theme.of(dialogContext).textTheme.bodyLarge,
                                          ),
                                          const SizedBox(height: 20),
                                          FilledButton(
                                            onPressed: () {
                                              Navigator.of(dialogContext).pop();
                                              _showYesFollowUpPopup(context);
                                            },
                                            child: const Text('Sim ❤️'),
                                          ),
                                          const SizedBox(height: 12),
                                          TextButton(
                                            onPressed: () {
                                              Navigator.of(dialogContext).pop();
                                            },
                                            child: const Text('Fechar'),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            icon: const Icon(Icons.favorite_rounded),
                            label: const Text('Abrir pedido especial'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () {
                              _showNoPopup(context);
                            },
                            icon: const Icon(Icons.close_rounded),
                            label: const Text('Não'),
                          ),
                        ],
                      ),
                    ],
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

class _PromiseRow extends StatelessWidget {
  const _PromiseRow({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(Icons.check_circle_rounded, color: Theme.of(context).colorScheme.primary, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: const Color(0xFF5E2F3B),
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  const _GlowBlob({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

Future<void> _showNoPopup(BuildContext context) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Fechar popup lateral',
    barrierColor: Colors.black.withValues(alpha: 0.25),
    transitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (dialogContext, animation, secondaryAnimation) {
      return Align(
        alignment: Alignment.centerRight,
        child: Material(
          color: Colors.transparent,
          child: SafeArea(
            child: Container(
              width: MediaQuery.of(dialogContext).size.width * 0.78,
              margin: const EdgeInsets.only(right: 12, top: 12, bottom: 12),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(28)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 30,
                    offset: const Offset(-6, 12),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.sms_failed_rounded, color: Color(0xFFB23A48)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Tudo bem',
                          style: Theme.of(dialogContext).textTheme.titleLarge,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Se você tá puta ainda e não quiser, eu vou respeitar. mas deixa eu tentar explicar.',
                    style: Theme.of(dialogContext).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 20),
                  FilledButton.tonal(
                    onPressed: () => Navigator.of(dialogContext).pop(),
                    child: const Text('Fechar'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (dialogContext, animation, secondaryAnimation, child) {
      final offsetAnimation = Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));

      return SlideTransition(
        position: offsetAnimation,
        child: child,
      );
    },
  );
}

Future<void> _showYesFollowUpPopup(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                size: 58,
                color: Color(0xFFB23A48),
              ),
              const SizedBox(height: 16),
              Text(
                'Agora sim',
                style: Theme.of(dialogContext).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              Text(
                'Eu sabia que você não ia resistir a esse carinho.',
                textAlign: TextAlign.center,
                style: Theme.of(dialogContext).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () async {
                  final whatsappUri = Uri.parse(
                    'https://api.whatsapp.com/send/?phone=5581984848645&text=Oi+Ray%2C+aceito+sair+com+voc%C3%AA+%EF%BF%BD&type=phone_number&app_absent=0',
                  );

                  try {
                    await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
                    return;
                  } catch (_) {
                    if (dialogContext.mounted) {
                      Navigator.of(dialogContext).pop();
                    }
                  }
                },
                child: const Text('Ir para WhatsApp'),
              ),
            ],
          ),
        ),
      );
    },
  );
}

Future<void> openWhatsApp() async {
  final Uri url = Uri.parse(
    'https://wa.me/5581984848645?text=aceito%20sair%20com%20voc%C3%AA%20%F0%9F%92%95',
  );

  if (!await launchUrl(
    url,
    mode: LaunchMode.externalApplication,
  )) {
    throw Exception('Não foi possível abrir o WhatsApp');
  }
}
