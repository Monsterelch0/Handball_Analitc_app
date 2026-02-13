import 'package:flutter/material.dart';
import '../services/roster_import_service.dart';
import '../services/handball_net_scraper.dart';

class RosterImportDialog extends StatefulWidget {
  final Function(List<ScrapedPlayer>) onImport;

  const RosterImportDialog({super.key, required this.onImport});

  @override
  State<RosterImportDialog> createState() => _RosterImportDialogState();
}

class _RosterImportDialogState extends State<RosterImportDialog> {
  final _urlController = TextEditingController();
  final _textController = TextEditingController();
  final _pageController = PageController();
  final _service = RosterImportService();
  
  bool _isLoading = false;
  List<ScrapedPlayer> _scrapedPlayers = [];
  String? _error;

  @override
  void dispose() {
    _urlController.dispose();
    _textController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _fetchUrl() async {
    final url = _urlController.text.trim();
    if (url.isEmpty) return;

    setState(() { 
      _isLoading = true; 
      _error = null;
    });

    try {
      // Use the unified parseImport which handles URLs via scraper
      final players = await _service.parseImport(url);
      
      if (players.isEmpty) {
        setState(() => _error = 'Keine Spieler gefunden. Überprüfen Sie den Link.');
      } else {
        setState(() {
          _scrapedPlayers = players;
          _pageController.animateToPage(1, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
        });
      }
    } catch (e) {
      setState(() => _error = 'Fehler: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _parseText() {
    final text = _textController.text;
    if (text.isEmpty) return;
    
    final players = _service.parseText(text);
    setState(() {
      _scrapedPlayers = players;
      if (players.isNotEmpty) {
        _pageController.animateToPage(1, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      } else {
        _error = 'Keine Spieler im Text erkannt.';
      }
    });
  }

  void _finish() {
    widget.onImport(_scrapedPlayers);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        width: 400,
        height: 500,
        child: Column(
          children: [
            AppBar(
              title: const Text('Kader Import'),
              automaticallyImplyLeading: false,
              actions: [
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildInputStep(),
                  _buildPreviewStep(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputStep() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Methode 1: URL (handball.net Spiel)', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(
            controller: _urlController,
            decoration: const InputDecoration(
              hintText: 'https://...',
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: _isLoading ? null : _fetchUrl,
            child: _isLoading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Von URL laden'),
          ),
          
          const Divider(height: 32),
          
          const Text('Methode 2: Text einfügen', style: TextStyle(fontWeight: FontWeight.bold)),
          const Text('Format: "7 Max Mustermann" (eine Zeile pro Spieler)', style: TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 8),
          Expanded(
            child: TextField(
              controller: _textController,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: const InputDecoration(
                hintText: '7 Müller\n12 Schmidt...',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          const SizedBox(height: 8),
          FilledButton.tonal(
            onPressed: _parseText,
            child: const Text('Text analysieren'),
          ),
          
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(_error!, style: const TextStyle(color: Colors.red)),
            ),
        ],
      ),
    );
  }

  Widget _buildPreviewStep() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => _pageController.animateToPage(0, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut),
              ),
              Expanded(child: Text('${_scrapedPlayers.length} Spieler gefunden', style: const TextStyle(fontWeight: FontWeight.bold))),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: _scrapedPlayers.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final p = _scrapedPlayers[index];
              return ListTile(
                leading: CircleAvatar(child: Text('${p.number ?? "?"}')),
                title: Text(p.name),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () {
                    setState(() {
                      _scrapedPlayers.removeAt(index);
                    });
                  },
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _scrapedPlayers.isEmpty ? null : _finish,
              child: const Text('Importieren'),
            ),
          ),
        ),
      ],
    );
  }
}
