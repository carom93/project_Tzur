import 'package:flutter/material.dart';

import '../domain/berea_service.dart';
import '../domain/study_response.dart';

class StudyPage extends StatefulWidget {
  const StudyPage({required this.service, super.key});

  final BereaService service;

  @override
  State<StudyPage> createState() => _StudyPageState();
}

class _StudyPageState extends State<StudyPage> {
  final _controller = TextEditingController();
  StudyResponse? _response;
  String? _error;
  bool _loading = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final response = await widget.service.ask(_controller.text);
      if (!mounted) return;
      setState(() => _response = response);
    } on FormatException catch (error) {
      if (!mounted) return;
      setState(() => _error = error.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _error = 'No pudimos procesar la pregunta. Inténtalo de nuevo.');
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SelectionArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 40),
            children: [
              const _Header(),
              const SizedBox(height: 30),
              TextField(
                controller: _controller,
                minLines: 2,
                maxLines: 5,
                textInputAction: TextInputAction.newline,
                decoration: const InputDecoration(
                  hintText: '¿Qué deseas estudiar hoy?',
                  prefixIcon: Icon(Icons.menu_book_rounded),
                ),
                onSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _loading ? null : _submit,
                icon: _loading
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.arrow_forward_rounded),
                label: Text(_loading ? 'Investigando…' : 'Preguntar'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(54),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 14),
                _ErrorCard(message: _error!),
              ],
              if (_response != null) ...[
                const SizedBox(height: 26),
                _ResponseView(response: _response!),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Icon(
            Icons.auto_stories_rounded,
            color: Colors.white,
            size: 36,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'TZUR',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 5,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          'Cristo en el centro. La Escritura con claridad.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }
}

class _ResponseView extends StatelessWidget {
  const _ResponseView({required this.response});

  final StudyResponse response;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          response.title,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 14),
        _SectionCard(
          icon: Icons.lightbulb_outline_rounded,
          title: 'Respuesta',
          child: Text(response.answer),
        ),
        _SectionCard(
          icon: Icons.menu_book_rounded,
          title: 'Base bíblica',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final item in response.evidence)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('• $item'),
                ),
            ],
          ),
        ),
        _SectionCard(
          icon: Icons.public_rounded,
          title: 'Contexto',
          child: Text(response.context),
        ),
        _SectionCard(
          icon: Icons.anchor_rounded,
          title: 'Declaración en Cristo',
          child: Text(
            response.declaration,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        _SectionCard(
          icon: Icons.verified_outlined,
          title: 'Nivel de confianza',
          child: Text(response.confidence.label),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.child,
  });

  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DefaultTextStyle.merge(
              style: const TextStyle(height: 1.5, fontSize: 16),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(
              Icons.error_outline,
              color: Theme.of(context).colorScheme.onErrorContainer,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }
}
