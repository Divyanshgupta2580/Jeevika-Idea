import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:jeevika_client/jeevika_client.dart";

import "../../../../client.dart";
import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/widgets/app_scaffold_shell.dart";
import "../../../auth/presentation/providers/auth_provider.dart";

class TriageSentinelScreen extends ConsumerStatefulWidget {
  const TriageSentinelScreen({super.key});

  @override
  ConsumerState<TriageSentinelScreen> createState() =>
      _TriageSentinelScreenState();
}

class _TriageSentinelScreenState extends ConsumerState<TriageSentinelScreen> {
  final TextEditingController _symptomController = TextEditingController();
  final List<_ChatBubble> _messages = [
    const _ChatBubble(
      isUser: false,
      text:
          "Namaste! Describe your main symptoms in English or Hindi (e.g. fever, knee pain, or chest discomfort). Triage Sentinel will screen for red flags and issue your Care Queue Token.",
    ),
  ];

  String _systemType = "COMBINED";
  int _stepIndex = 0;
  bool _isBusy = false;
  bool _redFlagTriggered = false;
  String _latestTier = "P3 GREEN";
  List<String> _suggestedOptions = const [
    "Knee joint stiffness & morning pain",
    "Mild fever for 2 days",
    "Chest discomfort & shortness of breath",
  ];
  List<TriageEncounter> _encounters = const [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  @override
  void dispose() {
    _symptomController.dispose();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    final token = ref.read(authProvider).session?.token;
    if (token == null || token.isEmpty) return;
    try {
      final list = await client.triage.getEncounters(token);
      if (mounted) {
        setState(() => _encounters = list);
      }
    } catch (_) {}
  }

  Future<void> _sendSymptom(String text) async {
    final trimmed = text.trim();
    final token = ref.read(authProvider).session?.token;
    if (trimmed.isEmpty || token == null || token.isEmpty || _isBusy) return;

    setState(() {
      _messages.add(_ChatBubble(isUser: true, text: trimmed));
      _symptomController.clear();
      _isBusy = true;
    });

    try {
      final reply = await client.triage.evaluateChat(
        token,
        trimmed,
        _systemType,
        _stepIndex,
      );
      if (!mounted) return;
      setState(() {
        _messages.add(_ChatBubble(isUser: false, text: reply.replyText));
        _suggestedOptions = reply.suggestedOptions;
        _redFlagTriggered = reply.redFlagTriggered;
        _latestTier = reply.triageTier;
        _stepIndex++;
        _isBusy = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _messages.add(_ChatBubble(
          isUser: false,
          text: "Could not evaluate right now: $e",
        ));
        _isBusy = false;
      });
    }
  }

  Future<void> _submitEncounter() async {
    final token = ref.read(authProvider).session?.token;
    if (token == null || token.isEmpty || _isBusy) return;
    final userEntries =
        _messages.where((m) => m.isUser).map((m) => m.text).toList();
    final complaint = userEntries.isNotEmpty
        ? userEntries.join(" · ")
        : "General preventive check-in";

    setState(() => _isBusy = true);
    try {
      final encounter = await client.triage.submitEncounter(
        token,
        complaint,
        _systemType,
      );
      if (!mounted) return;
      setState(() {
        _encounters = [encounter, ..._encounters];
        _isBusy = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: encounter.redFlagTriggered
              ? const Color(0xFFDC2626)
              : AppColors.medicalTeal,
          content: Text(
            "Care Token ${encounter.tokenNumber} issued (${encounter.triageTier})",
          ),
        ),
      );
    } catch (e) {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffoldShell(
      title: AppStrings.triageSentinel,
      subtitle: "Deterministic Red-Flag Screen & Queue Token",
      child: Column(
        children: [
          if (_redFlagTriggered)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: const Color(0xFFDC2626),
              child: const Row(
                children: [
                  Icon(Icons.warning_rounded, color: Colors.white, size: 22),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "P1 RED FLAG TRIGGERED: Seek urgent clinical assessment immediately.",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
            child: Row(
              children: [
                const Text(
                  "Pathway:",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: Color(0xFF334155),
                  ),
                ),
                const SizedBox(width: 8),
                for (final type in const ["COMBINED", "ALLOPATHY", "AYURVEDA"])
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(
                        type,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: _systemType == type
                              ? Colors.white
                              : const Color(0xFF334155),
                        ),
                      ),
                      selected: _systemType == type,
                      selectedColor: AppColors.medicalTeal,
                      onSelected: (_) => setState(() => _systemType = type),
                    ),
                  ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _redFlagTriggered
                        ? const Color(0xFFFEE2E2)
                        : const Color(0xFFE6F7F2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _latestTier,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: _redFlagTriggered
                          ? const Color(0xFFDC2626)
                          : AppColors.medicalTeal,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: [
                for (final msg in _messages)
                  Align(
                    alignment: msg.isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      constraints: const BoxConstraints(maxWidth: 420),
                      decoration: BoxDecoration(
                        color: msg.isUser
                            ? AppColors.medicalTeal
                            : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: msg.isUser
                            ? null
                            : Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Text(
                        msg.text,
                        style: TextStyle(
                          fontSize: 13.5,
                          color: msg.isUser
                              ? Colors.white
                              : const Color(0xFF0F172A),
                          height: 1.35,
                        ),
                      ),
                    ),
                  ),
                if (_suggestedOptions.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final opt in _suggestedOptions)
                        ActionChip(
                          label: Text(
                            opt,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onPressed: () {
                            if (opt.toLowerCase().contains("token")) {
                              _submitEncounter();
                            } else {
                              _sendSymptom(opt);
                            }
                          },
                        ),
                    ],
                  ),
                ],
                if (_encounters.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  const Text(
                    "Issued Care Tokens",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (final enc in _encounters.take(5))
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: enc.redFlagTriggered
                                  ? const Color(0xFFFEE2E2)
                                  : const Color(0xFFE6F7F2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              enc.tokenNumber,
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: enc.redFlagTriggered
                                    ? const Color(0xFFDC2626)
                                    : AppColors.medicalTeal,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  enc.chiefComplaint,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12.5,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                                Text(
                                  "${enc.triageTier} · ${enc.systemType} · ${enc.status}",
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _symptomController,
                    decoration: InputDecoration(
                      hintText: "Describe symptoms...",
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onSubmitted: _sendSymptom,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.medicalTeal,
                  ),
                  onPressed:
                      _isBusy ? null : () => _sendSymptom(_symptomController.text),
                  icon: const Icon(Icons.send_rounded, color: Colors.white),
                ),
                const SizedBox(width: 6),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: _isBusy ? null : _submitEncounter,
                  child: const Text(
                    "Get Token",
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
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

class _ChatBubble {
  final bool isUser;
  final String text;
  const _ChatBubble({required this.isUser, required this.text});
}
