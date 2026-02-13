import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../database/database.dart' as db;
import '../models/models.dart';
import '../providers/database_provider.dart';
import 'match_engine_screen.dart';

class MatchSetupScreen extends StatefulWidget {
  final String? initialHomeTeamId;
  final String? initialAwayTeamId;

  const MatchSetupScreen({
    super.key,
    this.initialHomeTeamId,
    this.initialAwayTeamId,
  });

  @override
  State<MatchSetupScreen> createState() => _MatchSetupScreenState();
}

class _MatchSetupScreenState extends State<MatchSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Team Names
  final _homeTeamController = TextEditingController(text: 'HSG Heim');
  final _awayTeamController = TextEditingController(text: 'TV Gast');

  // Players
  final List<Player> _homePlayers = [];
  final List<Player> _awayPlayers = [];
  
  // IDs (null if manually entered/new)
  String? _homeTeamId;
  String? _awayTeamId;

  // Currently adding player
  bool _addingHomePlayer = true;
  final _nameController = TextEditingController();
  final _numberController = TextEditingController();
  String _selectedPosition = 'RM'; // Default position

  static const _positions = [
    ('TW', 'Torwart'),
    ('LA', 'Linksaußen'),
    ('RL', 'Rückraum Links'),
    ('RM', 'Rückraum Mitte'),
    ('RR', 'Rückraum Rechts'),
    ('RA', 'Rechtsaußen'),
    ('KM', 'Kreisläufer'),
  ];

  @override
  void initState() {
    super.initState();
    if (widget.initialHomeTeamId != null) {
      _loadTeamById(widget.initialHomeTeamId!, true);
    }
    if (widget.initialAwayTeamId != null) {
      _loadTeamById(widget.initialAwayTeamId!, false);
    }
  }

  Future<void> _loadTeamById(String teamId, bool isHome) async {
    // Wait for frame to ensure context is available for provider
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final database = DatabaseProvider.of(context);
      final team = await database.teamDao.getTeamById(teamId);
      if (team == null) return;
      
      final dbPlayers = await database.playerDao.getPlayersByTeam(teamId);
      final modelPlayers = dbPlayers.map((p) => Player(
        id: p.id,
        teamId: isHome ? 'home' : 'away',
        lastName: p.lastName,
        firstName: p.firstName,
        jerseyNo: p.jerseyNo,
        position: p.position ?? 'KM',
        createdAt: p.createdAt,
        updatedAt: p.updatedAt,
      )).toList();

      setState(() {
        if (isHome) {
          _homeTeamController.text = team.name;
          _homeTeamId = team.id;
          _homePlayers.clear();
          _homePlayers.addAll(modelPlayers);
        } else {
          _awayTeamController.text = team.name;
          _awayTeamId = team.id;
          _awayPlayers.clear();
          _awayPlayers.addAll(modelPlayers);
        }
      });
    });
  }

  @override
  void dispose() {
    _homeTeamController.dispose();
    _awayTeamController.dispose();
    _nameController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  void _addPlayer() {
    final numberText = _numberController.text.trim();
    final nameText = _nameController.text.trim();

    // Must have at least a number
    if (numberText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bitte eine Trikotnummer eingeben.')),
      );
      return;
    }

    final jerseyNo = int.tryParse(numberText);
    if (jerseyNo == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ungültige Nummer.')),
      );
      return;
    }

    // Check for duplicate number in target team
    final targetList = _addingHomePlayer ? _homePlayers : _awayPlayers;
    if (targetList.any((p) => p.jerseyNo == jerseyNo)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Nr. $jerseyNo ist bereits vergeben!')),
      );
      return;
    }

    // If no name, use jersey number as display name
    final displayName = nameText.isNotEmpty ? nameText : '#$jerseyNo';

    // Map position code for model
    final positionCode = _selectedPosition == 'TW' ? 'GK' : _selectedPosition;

    final player = Player(
      id: const Uuid().v4(),
      teamId: _addingHomePlayer ? 'home' : 'away',
      firstName: '',
      lastName: displayName,
      jerseyNo: jerseyNo,
      position: positionCode,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    setState(() {
      targetList.add(player);
      _nameController.clear();
      _numberController.clear();
    });
  }

  void _removePlayer(bool isHome, int index) {
    setState(() {
      if (isHome) {
        _homePlayers.removeAt(index);
      } else {
        _awayPlayers.removeAt(index);
      }
    });
  }

  void _startMatch() {
    if (_homePlayers.isEmpty || _awayPlayers.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Jedes Team benötigt mindestens einen Spieler.')),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => MatchEngineScreen(
          matchId: const Uuid().v4(),
          homeTeamName: _homeTeamController.text,
          awayTeamName: _awayTeamController.text,
          homeTeamId: _homeTeamId,
          awayTeamId: _awayTeamId,
          homePlayers: _homePlayers,
          awayPlayers: _awayPlayers,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Neues Spiel'),
      ),
      body: Row(
        children: [
          // Left: Config
          Expanded(
            flex: 2,
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _buildTeamSection(
                    label: 'Heimmannschaft',
                    controller: _homeTeamController,
                    color: const Color(0xFF00E5FF),
                    isHome: true,
                  ),
                  const SizedBox(height: 24),
                  _buildTeamSection(
                    label: 'Gastmannschaft',
                    controller: _awayTeamController,
                    color: const Color(0xFFF59E0B),
                    isHome: false,
                  ),
                ],
              ),
            ),
          ),
          
          // Right: Player Entry
          Container(
            width: 350,
            decoration: BoxDecoration(
              color: const Color(0xFF161B22),
              border: Border(
                left: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Spieler hinzufügen',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                // Toggle
                Row(
                  children: [
                    Expanded(
                      child: _TeamToggleBtn(
                        label: 'Heim',
                        isSelected: _addingHomePlayer,
                        color: const Color(0xFF00E5FF),
                        onTap: () => setState(() => _addingHomePlayer = true),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _TeamToggleBtn(
                        label: 'Gast',
                        isSelected: !_addingHomePlayer,
                        color: const Color(0xFFF59E0B),
                        onTap: () => setState(() => _addingHomePlayer = false),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _numberController,
                  decoration: const InputDecoration(
                    labelText: 'Trikotnummer *',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  onSubmitted: (_) => _addPlayer(),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Name (optional)',
                    hintText: 'Leer = Nummer wird zum Kürzel',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _addPlayer(),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _selectedPosition,
                  decoration: const InputDecoration(
                    labelText: 'Position',
                    border: OutlineInputBorder(),
                  ),
                  items: _positions.map((pos) {
                    return DropdownMenuItem(
                      value: pos.$1,
                      child: Text('${pos.$1} – ${pos.$2}'),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedPosition = val);
                  },
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _addPlayer,
                  icon: const Icon(Icons.add),
                  label: const Text('Hinzufügen'),
                ),
                const Spacer(),
                const Divider(),
                const SizedBox(height: 16),
                SizedBox(
                  height: 50,
                  child: FilledButton(
                    onPressed: _startMatch,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.black,
                    ),
                    child: const Text('SPIEL STARTEN', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamSection({
    required String label,
    required TextEditingController controller,
    required Color color,
    required bool isHome,
  }) {
    final players = isHome ? _homePlayers : _awayPlayers;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: controller,
                decoration: InputDecoration(
                  labelText: label,
                  prefixIcon: Icon(Icons.shield, color: color),
                  border: const OutlineInputBorder(),
                ),
                style: TextStyle(color: color, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: () => _loadTeamFromDb(isHome, controller),
              icon: const Icon(Icons.download_rounded, size: 16),
              label: const Text('Laden', style: TextStyle(fontSize: 12)),
              style: OutlinedButton.styleFrom(
                foregroundColor: color,
                side: BorderSide(color: color.withValues(alpha: 0.3)),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          '${players.length} Spieler',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 12),
        ),
        const SizedBox(height: 8),
        Container(
          height: 200,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            borderRadius: BorderRadius.circular(8),
            color: Colors.white.withValues(alpha: 0.02),
          ),
          child: players.isEmpty 
            ? const Center(child: Text('Keine Spieler'))
            : ListView.builder(
                itemCount: players.length,
                itemBuilder: (context, index) {
                  final p = players[index];
                  return ListTile(
                    dense: true,
                    leading: CircleAvatar(
                      backgroundColor: color.withValues(alpha: 0.2),
                      foregroundColor: color,
                      radius: 12,
                      child: Text('${p.jerseyNo ?? '-'}', style: const TextStyle(fontSize: 10)),
                    ),
                    title: Text(p.lastName),
                    subtitle: Text(
                      p.position ?? '–',
                      style: TextStyle(fontSize: 10, color: Colors.white.withValues(alpha: 0.4)),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.remove_circle_outline, size: 16),
                      onPressed: () => _removePlayer(isHome, index),
                    ),
                  );
                },
              ),
        ),
      ],
    );
  }

  /// Pick a saved team from the database and load its roster.
  Future<void> _loadTeamFromDb(bool isHome, TextEditingController nameCtrl) async {
    final database = DatabaseProvider.of(context);
    final teams = await database.teamDao.getAllTeams();

    if (teams.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Keine gespeicherten Teams vorhanden')),
        );
      }
      return;
    }

    if (!mounted) return;
    final picked = await showDialog<db.Team>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('Team laden'),
        children: teams.map((t) => SimpleDialogOption(
          onPressed: () => Navigator.pop(ctx, t),
          child: Text(t.name),
        )).toList(),
      ),
    );

    if (picked == null) return;

    // Load players
    final dbPlayers = await database.playerDao.getPlayersByTeam(picked.id);
    final modelPlayers = dbPlayers.map((p) => Player(
      id: p.id,
      teamId: picked.id,
      lastName: p.lastName,
      firstName: p.firstName,
      jerseyNo: p.jerseyNo,
      position: p.position,
      createdAt: p.createdAt,
      updatedAt: p.updatedAt,
    )).toList();

    setState(() {
      nameCtrl.text = picked.name;
      if (isHome) {
        _homeTeamId = picked.id;
        _homePlayers.clear();
        _homePlayers.addAll(modelPlayers);
      } else {
        _awayTeamId = picked.id;
        _awayPlayers.clear();
        _awayPlayers.addAll(modelPlayers);
      }
    });
  }
}

class _TeamToggleBtn extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _TeamToggleBtn({
    required this.label,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.2) : Colors.transparent,
          border: Border.all(
            color: isSelected ? color : Colors.white.withValues(alpha: 0.1),
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? color : Colors.white.withValues(alpha: 0.5),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
