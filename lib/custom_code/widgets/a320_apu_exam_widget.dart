// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';

class A320ApuExamWidget extends StatefulWidget {
  const A320ApuExamWidget({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  final double? width;
  final double? height;

  @override
  _A320ApuExamWidgetState createState() => _A320ApuExamWidgetState();
}

class Question {
  final String qText;
  final List<String> options;
  final int correctIndex;

  Question(this.qText, this.options, this.correctIndex);
}

class _A320ApuExamWidgetState extends State<A320ApuExamWidget>
    with TickerProviderStateMixin {
  // --- 39 APU Questions Data (Exact Original Questions, Options & Answers) ---
  final List<Question> allQuestions = [
    Question(
        "1) To start the APU the:",
        [
          "BAT 1 and 2 push buttons must be selected to ON.",
          "BAT 1 and 2 push buttons do not need to be selected ON if external power is available.",
          "Both are correct."
        ],
        2),
    Question(
        "2) The Electronic Control Box (ECB) is primarily a full authority digital electronic controller that performs the APU system logic for all modes of APU operation such as:",
        [
          "Sequence and monitoring of start.",
          "Speed and temperature monitoring.",
          "Monitoring of bleed air and shut down.",
          "All of the above."
        ],
        3),
    Question(
        "3) When the APU Master Switch is released, a normal APU shutdown occurs:",
        [
          "Without delay in all cases.",
          "Without a delay, in all cases.",
          "With a delay if the bleed air was in use."
        ],
        2),
    Question(
        "4) When selected on, the APU START push button, will:",
        [
          "Connect the APU generator to the aircraft electrical system.",
          "Start the APU if the APU MASTER SW was previously selected ON.",
          "Open the air intake flap and supply fuel pressure."
        ],
        1),
    Question(
        "5) The APU has an integral independent lubrication system for lubrication and cooling.",
        ["True.", "False."],
        0),
    Question("6) The ECB (Electronic Control Box) controls the fuel flow.",
        ["True.", "False."], 0),
    Question(
        "7) When the APU MASTER SW is selected ON:",
        [
          "The APU computer automatically completes a self-test, opens the air intake flap and supplies fuel pressure.",
          "The APU computer automatically starts the APU.",
          "Connects the APU generator to the aircraft electrical system.",
          "The APU door opens."
        ],
        0),
    Question(
        "8) The APU MASTER SW FAULT light will illuminate:",
        [
          "When APU low oil pressure is detected.",
          "When an automatic shutdown of the APU occurs.",
          "For an APU overheat or APU fire.",
          "If the batteries are selected OFF while the APU is operating."
        ],
        1),
    Question(
        "9) The APU may be started up to what altitude?",
        [
          "The APU can be started at any altitude using normal aircraft electrical power.",
          "The APU can be started up to 35,000 feet using only the aircraft batteries.",
          "The APU can be started up to 30,000 feet using only the aircraft batteries.",
          "The APU can be started up to 25,000 feet using only the aircraft batteries."
        ],
        0),
    Question(
        "10) The APU system page will appear on the ECAM:",
        [
          "When selected by the crew.",
          "Automatically whenever the APU is started and AC power is available.",
          "Both are correct."
        ],
        2),
    Question(
        "11) If APU bleed was used, after a manual shut down sequence, the APU:",
        [
          "Stops immediately",
          "Keeps running for 4 minutes",
          "Keeps running for 2 minutes",
          "Keeps running for 60 seconds"
        ],
        3),
    Question(
        "12) With the engines off, if the AVAIL light is illuminated on both the APU START push button and the EXT PWR push button, what is the source of electrical power for the aircraft busses?",
        [
          "It is not possible to determine without checking the ECAM.",
          "The aircraft batteries",
          "The APU.",
          "External power."
        ],
        2),
    Question(
        "13) BAT 1 and 2 push buttons do not need to be selected ON if external power is available.",
        [
          "It is normally left in the lights out position.",
          "When selected OFF, the APU generator is de-energized.",
          "Both are correct."
        ],
        2),
    Question(
        "14) What is the maximum altitude at which the APU may be started using the batteries only?",
        ["15, 000 ft", "20, 000 ft", "25, 000 ft", "39, 000 ft"],
        2),
    Question(
        "15) When the APU is running, the APU fuel pump:",
        [
          "Runs when tank pumps pressure is not sufficient.",
          "Runs all time",
          "Runs only in flight.",
          "Runs when the APU fuel pump is selected on."
        ],
        0),
    Question(
        "16) The APU BLEED valve is automatically closed above _____ feet descending by the ECB.",
        ["25,000 feet", "26,000 feet.", "28,000 feet", "29,000 feet."],
        0),
    Question(
        "17) With nobody in the cockpit, if you have an APU FIRE, which statement is correct?",
        [
          "On the ground, an APU EMER shut down will occur and the APU fire bottle will be discharged automatically.",
          "On the ground, you have to perform the ECAM actions to shut down the APU and extinguish the fire from the cockpit.",
          "On the ground an APU AUTO shut down will occur but you have to discharge the APU fire bottle manually.",
          "In the air, an APU EMER shut down will occur and the APU fire bottle will be discharged automatically."
        ],
        0),
    Question(
        "18) The basic element of the APU is a single shaft gas turbine which delivers _____ power for driving the accessory gearbox (electrical generator) and produces bleed air (engine starting and pneumatic supply).",
        [
          "2nd stage compressor",
          "3rd stage turbine",
          "2nd stage turbine.",
          "Mechanical shaft"
        ],
        3),
    Question(
        "19) Fire on ground or in flight will cause the APU MASTER SW pushbutton FAULT light to come on.",
        ["True.", "False."],
        1),
    Question(
        "20) With battery power, what would an APU fire test look like?",
        [
          "APU FIRE pushbutton illuminated.",
          "SQUIB and DISCH lights illuminated",
          "Both are correct."
        ],
        2),
    Question(
        "21) The starter engages if the air intake is closed and the MASTER SW and the START pushbuttons are ON.",
        ["True.", "False."],
        1),
    Question(
        "22) A FLAP OPEN indication is displayed in amber when the APU air inlet flaps is fully open",
        ["True", "False"],
        1),
    Question(
        "23) The APU may obtain power for starting from:",
        [
          "Ground services.",
          "Normal aircraft supply.",
          "The aircraft's batteries or in combination with the external power.",
          "All of the above."
        ],
        3),
    Question("24) The APU cannot be shut down from outside the aircraft.",
        ["True.", "False."], 1),
    Question(
        "25) What are some of the causes for an APU automatic shutdown?",
        [
          "Fire (on ground only), EGT overtemperature, No acceleration, low oil pressure.",
          "Fire (on ground only), EGT overtemperature, Underspeed, Overspeed, low oil pressure, high oil pressure",
          "Fire (on ground only), EGT overtemperature, Reverse flow, Overspeed, low oil pressure, high oil pressure",
          "Fire (on ground only), underspeed, overspeed, EGT overtemperature, Reverse flow, Low oil pressure, DC power loss."
        ],
        3),
    Question("26) Maximum altitude for APU bleed operation is:",
        ["15, 000 ft", "18, 000 ft", "20, 000 ft", "22, 000 ft"], 2),
    Question("27) Can the APU FIRE test be performed with the APU running?",
        ["Yes", "No"], 0),
    Question(
        "28) The APU is supplied from the:",
        [
          "Left fuel feed line.",
          "Right fuel feed line.",
          "Left or right fuel line"
        ],
        0),
    Question(
        "29) On ground, the No Break Power Transfer function is inhibited in case of APU shutdown generated by which of the following conditions?",
        [
          "Automatic APU shut down triggered by the ECB.",
          "APU shut down from the REFUEL/DEFUEL panel or from the APU FIRE pushbutton.",
          "APU shut down from emergency control provided on the external power panel.",
          "All of the above."
        ],
        3),
    Question(
        "30) Can the APU be used with wing anti-ice on?",
        [
          "No.",
          "Yes, but only for electrical power. The APU bleed valve should not be opened while using wing anti-ice.",
          "Yes, except during approach and go-around.",
          "Yes, but the altitude of utilization is limited to 15, 000 ft."
        ],
        1),
    Question(
        "31) On ground, can you start the APU using the aircraft batteries only?",
        ["Yes", "No"],
        0),
    Question(
        "32) When starting the APU, the FUEL LO PR indication appears amber when an APU fuel low pressure is detected.",
        ["True", "False"],
        1),
    Question(
        "33) The LOW OIL LEVEL advisory pulses in _____ if the APU oil quantity approaches its minimum value.",
        ["Amber", "White", "Red", "Green"],
        3),
    Question(
        "34) If an APU start is initiated on battery power only, is fire protection available?",
        ["Yes", "No"],
        0),
    Question(
        "35) A319/320/321. With the APU supplying bleed air what will be the pack flow if the PACK FLOW selector is LOW?",
        [
          "A319/320 – HIGH and A321 - NORMAL",
          "A319/320 – NORMAL and A321 - HIGH",
          "NORMAL in all cases",
          "HIGH in all cases."
        ],
        0),
    Question("36) What is the maximum operating altitude of the APU?",
        ["25,000 feet", "30,000 feet", "35,000 feet", "39,000 feet"], 3),
    Question("37) How many APU fire extinguisher bottles are installed?",
        ["One", "Two", "One AC operated and one DC operated"], 0),
    Question(
        "38) Will the APU bleed valve close automatically during climb? Will it reopen during descent?",
        ["Yes", "No"],
        1),
    Question(
        "39) With battery power only, what would an APU fire test look like?",
        [
          "APU FIRE pb illuminated and SQUIB + DISCH lights illuminated",
          "APU FIRE pb illuminated",
          "SQUIB + DISCH lights illuminated"
        ],
        0)
  ];

  // --- State Variables ---
  String mode = "MENU"; // MENU, STUDY, EXAM, RESULTS, REVIEW_WRONG
  int currentIndex = 0;

  Map<int, int> examSelectedAnswers = {};
  Map<int, Set<int>> studySelectedAnswers = {};
  Set<int> markedForReview = {};

  int examDurationSeconds = 60 * 60; // 60 minutes
  int timeLeft = 60 * 60;
  Timer? _timer;

  List<Question> activeQuestions = [];
  List<int> originalQuestionIndices = [];

  late final AnimationController _entranceController;
  late final AnimationController _pulseController;

  // --- Unified Airbus Glass Cockpit Palette ---
  static const Color _bgTop = Color(0xFF050A14);
  static const Color _bgMid = Color(0xFF0A1426);
  static const Color _bgBottom = Color(0xFF050912);
  static const Color _accentCyan = Color(0xFF38BDF8);
  static const Color _accentBlue = Color(0xFF2563EB);
  static const Color _cardSurface = Color(0xFF0C172B);
  static const Color _successEmerald = Color(0xFF10B981);
  static const Color _dangerCrimson = Color(0xFFEF4444);

  @override
  void initState() {
    super.initState();
    activeQuestions = List.from(allQuestions);
    originalQuestionIndices = List.generate(allQuestions.length, (i) => i);

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _entranceController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _replayEntrance() {
    _entranceController.reset();
    _entranceController.forward();
  }

  void startStudyMode() {
    _timer?.cancel();
    setState(() {
      mode = "STUDY";
      currentIndex = 0;
      studySelectedAnswers.clear();
      activeQuestions = List.from(allQuestions);
      originalQuestionIndices = List.generate(allQuestions.length, (i) => i);
    });
    _replayEntrance();
  }

  void startExamMode() {
    _timer?.cancel();
    setState(() {
      mode = "EXAM";
      currentIndex = 0;
      examSelectedAnswers.clear();
      markedForReview.clear();
      timeLeft = examDurationSeconds;
      activeQuestions = List.from(allQuestions);
      originalQuestionIndices = List.generate(allQuestions.length, (i) => i);
    });
    _replayEntrance();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        if (timeLeft > 0) {
          timeLeft--;
        } else {
          finishExam();
        }
      });
    });
  }

  void startReviewWrongMode() {
    List<Question> wrongQuestions = [];
    List<int> wrongIndices = [];
    for (int i = 0; i < allQuestions.length; i++) {
      if (examSelectedAnswers[i] != allQuestions[i].correctIndex) {
        wrongQuestions.add(allQuestions[i]);
        wrongIndices.add(i);
      }
    }

    if (wrongQuestions.isEmpty) return;

    setState(() {
      mode = "REVIEW_WRONG";
      activeQuestions = wrongQuestions;
      originalQuestionIndices = wrongIndices;
      currentIndex = 0;
      studySelectedAnswers.clear();
    });
    _replayEntrance();
  }

  void finishExam() {
    _timer?.cancel();
    setState(() {
      mode = "RESULTS";
    });
    _replayEntrance();
  }

  Future<void> _handleBackNavigation() async {
    if (mode == "MENU") {
      await Navigator.of(context).maybePop();
      return;
    }

    if (mode == "EXAM" && examSelectedAnswers.isNotEmpty) {
      final bool? shouldExit = await showDialog<bool>(
        context: context,
        builder: (ctx) {
          return Dialog(
            backgroundColor: const Color(0xFF0C172B),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
              side: BorderSide(
                color: _accentCyan.withOpacity(0.3),
                width: 1.2,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(22.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _dangerCrimson.withOpacity(0.14),
                      border: Border.all(
                        color: _dangerCrimson.withOpacity(0.4),
                      ),
                    ),
                    child: const Icon(
                      Icons.warning_amber_rounded,
                      color: _dangerCrimson,
                      size: 26,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Exit Exam Mode?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your current exam timer and selected answers will be reset.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.72),
                      fontSize: 13.5,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.of(ctx).pop(false),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(13),
                              color: Colors.white.withOpacity(0.07),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.14),
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                'Continue',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.of(ctx).pop(true),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(13),
                              color: _dangerCrimson.withOpacity(0.85),
                            ),
                            child: const Center(
                              child: Text(
                                'Exit',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );

      if (shouldExit != true) return;
    }

    _timer?.cancel();
    setState(() {
      mode = "MENU";
    });
    _replayEntrance();
  }

  String get timerText {
    int minutes = timeLeft ~/ 60;
    int seconds = timeLeft % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // --- Shared Top Glass Banner (Present Across Every View) ---
  Widget _buildTopBanner({
    required String title,
    required String subtitle,
    Widget? trailing,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16.0, 10.0, 16.0, 12.0),
      decoration: BoxDecoration(
        color: const Color(0xFF060C18).withOpacity(0.86),
        border: Border(
          bottom: BorderSide(
            color: _accentCyan.withOpacity(0.15),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _CockpitBackButton(onTap: _handleBackNavigation),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _accentCyan.withOpacity(0.88),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.15,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 10),
            trailing,
          ],
        ],
      ),
    );
  }

  // --- 1. MENU VIEW (Study Mode vs Exam Mode) ---
  Widget buildMenu() {
    final Animation<double> headerFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOutCubic),
    );
    final Animation<double> cardsFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.18, 0.9, curve: Curves.easeOutCubic),
    );

    return Column(
      children: [
        _buildTopBanner(
          title: 'APU System',
          subtitle: 'AIRBUS A320 • ATA 49',
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: _accentCyan.withOpacity(0.10),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _accentCyan.withOpacity(0.28),
                width: 1,
              ),
            ),
            child: Text(
              '${allQuestions.length} Qs',
              style: const TextStyle(
                color: _accentCyan,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Hero System Overview Card
                FadeTransition(
                  opacity: headerFade,
                  child: AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      final double glow =
                          0.14 + (_pulseController.value * 0.12);
                      return Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF0F2344),
                              Color(0xFF0A1730),
                              Color(0xFF071022),
                            ],
                          ),
                          border: Border.all(
                            color: _accentCyan.withOpacity(0.32),
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: _accentBlue.withOpacity(glow),
                              blurRadius: 22,
                              offset: const Offset(0, 8),
                            ),
                            BoxShadow(
                              color: Colors.black.withOpacity(0.45),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: child,
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 54,
                              height: 54,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [_accentCyan, _accentBlue],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: _accentCyan.withOpacity(0.35),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.settings_power_rounded,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.06),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.12),
                                ),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.flight_takeoff_rounded,
                                    color: _accentCyan,
                                    size: 14,
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    'AIRBUS A320',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Auxiliary Power Unit',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'ECB logic, start sequence, bleed air, fire protection & operational limitations.',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.72),
                            fontSize: 14,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            _buildMiniMetricPill(
                              Icons.quiz_outlined,
                              '${allQuestions.length} Questions',
                            ),
                            const SizedBox(width: 10),
                            _buildMiniMetricPill(
                              Icons.timer_outlined,
                              '60 Min Exam',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 26),

                Padding(
                  padding: const EdgeInsets.only(left: 4.0, bottom: 12.0),
                  child: Row(
                    children: [
                      Container(
                        width: 4,
                        height: 14,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2),
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [_accentCyan, _accentBlue],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'SELECT TRAINING MODE',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.65),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                FadeTransition(
                  opacity: cardsFade,
                  child: Column(
                    children: [
                      // Study Mode Card (Sleek Cyan Glass)
                      _CockpitModeCard(
                        title: 'Study Mode',
                        badge: 'INTERACTIVE PRACTICE',
                        description:
                            'Instant answer verification with unlimited attempts per question to master every system detail.',
                        icon: Icons.menu_book_rounded,
                        accentColor: _accentCyan,
                        secondaryColor: const Color(0xFF0284C7),
                        onTap: startStudyMode,
                      ),

                      const SizedBox(height: 14),

                      // Exam Mode Card (Sleek Deep Cobalt / Emerald-Teal Accent)
                      _CockpitModeCard(
                        title: 'Exam Mode',
                        badge: 'TIMED ASSESSMENT • 60 MIN',
                        description:
                            'Simulate real checkride conditions with countdown timer, question flagging & full score analytics.',
                        icon: Icons.assignment_turned_in_rounded,
                        accentColor: const Color(0xFF60A5FA),
                        secondaryColor: _accentBlue,
                        onTap: startExamMode,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMiniMetricPill(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: _accentCyan.withOpacity(0.09),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: _accentCyan.withOpacity(0.22),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: _accentCyan, size: 15),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // --- 2. RESULTS VIEW ---
  Widget buildResults() {
    int correct = 0;
    int wrong = 0;
    int skipped = 0;

    for (int i = 0; i < allQuestions.length; i++) {
      if (!examSelectedAnswers.containsKey(i)) {
        skipped++;
      } else if (examSelectedAnswers[i] == allQuestions[i].correctIndex) {
        correct++;
      } else {
        wrong++;
      }
    }

    double percentage = (correct / allQuestions.length) * 100;
    bool isPassed = percentage >= 75;
    Color scoreColor = isPassed
        ? _successEmerald
        : (percentage >= 50 ? _accentCyan : _dangerCrimson);

    return Column(
      children: [
        _buildTopBanner(
          title: 'Exam Results',
          subtitle: 'AIRBUS A320 • APU',
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: scoreColor.withOpacity(0.14),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: scoreColor.withOpacity(0.45)),
            ),
            child: Text(
              isPassed ? 'PASS' : 'REVIEW',
              style: TextStyle(
                color: scoreColor,
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                // Score Gauge Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 28,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: _cardSurface.withOpacity(0.92),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: scoreColor.withOpacity(0.35),
                      width: 1.3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: scoreColor.withOpacity(0.14),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        isPassed ? 'Assessment Passed' : 'Assessment Completed',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isPassed
                            ? 'Great command of the A320 APU systems'
                            : '75% or higher is recommended for checkride readiness',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.68),
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 26),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 158,
                            height: 158,
                            child: CircularProgressIndicator(
                              value: correct / allQuestions.length,
                              strokeWidth: 14,
                              strokeCap: StrokeCap.round,
                              backgroundColor: Colors.white.withOpacity(0.08),
                              color: scoreColor,
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${percentage.toStringAsFixed(1)}%',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 31,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '$correct / ${allQuestions.length}',
                                style: TextStyle(
                                  color: scoreColor,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Stats Breakdown Row
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        'Correct',
                        correct,
                        _successEmerald,
                        Icons.check_circle_outline_rounded,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildStatCard(
                        'Wrong',
                        wrong,
                        _dangerCrimson,
                        Icons.cancel_outlined,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildStatCard(
                        'Skipped',
                        skipped,
                        Colors.white70,
                        Icons.remove_circle_outline_rounded,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                if (wrong > 0 || skipped > 0) ...[
                  GestureDetector(
                    onTap: startReviewWrongMode,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [_accentCyan, _accentBlue],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _accentBlue.withOpacity(0.35),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.replay_rounded,
                              color: Colors.white, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Review Wrong & Skipped',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                GestureDetector(
                  onTap: () {
                    setState(() => mode = "MENU");
                    _replayEntrance();
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.white.withOpacity(0.06),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.14),
                        width: 1.1,
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        'Back to APU Menu',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String label, int value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      decoration: BoxDecoration(
        color: _cardSurface.withOpacity(0.88),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: color.withOpacity(0.25),
          width: 1.1,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(
            value.toString(),
            style: TextStyle(
              color: color,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.68),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // --- Overview Grid Bottom Sheet (Exam Mode) ---
  void showOverviewGrid() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0A1426),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: _accentCyan.withOpacity(0.25), width: 1.2),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          child: Column(
            children: [
              Container(
                width: 44,
                height: 4.5,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Question Navigator',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '${examSelectedAnswers.length}/${activeQuestions.length} Answered',
                    style: const TextStyle(
                      color: _accentCyan,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // Legend
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildLegendDot(_successEmerald, 'Answered'),
                  _buildLegendDot(_accentCyan, 'Flagged'),
                  _buildLegendDot(const Color(0xFF152542), 'Unanswered'),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 6,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: activeQuestions.length,
                  itemBuilder: (context, index) {
                    int originalIndex = originalQuestionIndices[index];
                    bool isAnswered =
                        examSelectedAnswers.containsKey(originalIndex);
                    bool isMarked = markedForReview.contains(originalIndex);
                    bool isCurrent = currentIndex == index;

                    Color bgColor = const Color(0xFF11203B);
                    if (isAnswered) bgColor = _successEmerald.withOpacity(0.85);
                    if (isMarked) bgColor = _accentCyan.withOpacity(0.85);

                    return GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        setState(() {
                          currentIndex = index;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isCurrent
                                ? Colors.white
                                : Colors.white.withOpacity(0.1),
                            width: isCurrent ? 2 : 1,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLegendDot(Color color, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(
            color: Colors.white.withOpacity(0.75),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // --- 3. QUESTION AREA VIEW (STUDY, EXAM, REVIEW_WRONG) ---
  Widget buildQuestionArea() {
    Question currentQ = activeQuestions[currentIndex];
    int realIndex = originalQuestionIndices[currentIndex];
    bool isStudy = mode == "STUDY" || mode == "REVIEW_WRONG";
    bool canGoNextInStudy = isStudy &&
        (studySelectedAnswers[realIndex]?.contains(currentQ.correctIndex) ??
            false);
    double progressValue = (currentIndex + 1) / activeQuestions.length;

    String bannerTitle = mode == "EXAM"
        ? 'Exam Mode'
        : (mode == "REVIEW_WRONG" ? 'Review Wrong' : 'Study Mode');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // --- Top Glass Banner with Back Button ---
        _buildTopBanner(
          title: bannerTitle,
          subtitle: 'AIRBUS A320 • APU',
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (mode == "EXAM") ...[
                // Countdown Timer Pill
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: timeLeft < 300
                        ? _dangerCrimson.withOpacity(0.20)
                        : _accentCyan.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: timeLeft < 300
                          ? _dangerCrimson.withOpacity(0.6)
                          : _accentCyan.withOpacity(0.32),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.timer_outlined,
                        size: 14,
                        color: timeLeft < 300 ? _dangerCrimson : _accentCyan,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        timerText,
                        style: TextStyle(
                          color: timeLeft < 300 ? _dangerCrimson : Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // Flag Question Button
                GestureDetector(
                  onTap: () {
                    setState(() {
                      if (markedForReview.contains(realIndex)) {
                        markedForReview.remove(realIndex);
                      } else {
                        markedForReview.add(realIndex);
                      }
                    });
                  },
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: markedForReview.contains(realIndex)
                          ? _accentCyan.withOpacity(0.2)
                          : Colors.white.withOpacity(0.06),
                      border: Border.all(
                        color: markedForReview.contains(realIndex)
                            ? _accentCyan
                            : Colors.white.withOpacity(0.14),
                      ),
                    ),
                    child: Icon(
                      markedForReview.contains(realIndex)
                          ? Icons.flag_rounded
                          : Icons.outlined_flag_rounded,
                      color: markedForReview.contains(realIndex)
                          ? _accentCyan
                          : Colors.white70,
                      size: 19,
                    ),
                  ),
                ),
              ] else ...[
                // Question Counter Pill in Study / Review Mode
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  decoration: BoxDecoration(
                    color: _accentCyan.withOpacity(0.11),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: _accentCyan.withOpacity(0.28),
                    ),
                  ),
                  child: Text(
                    '${currentIndex + 1} / ${activeQuestions.length}',
                    style: const TextStyle(
                      color: _accentCyan,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),

        // --- Smooth Progress Bar ---
        Container(
          height: 3.5,
          width: double.infinity,
          color: Colors.white.withOpacity(0.06),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progressValue.clamp(0.0, 1.0),
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [_accentCyan, _accentBlue],
                ),
              ),
            ),
          ),
        ),

        // --- Question & Options Scroll Area ---
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Question Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _cardSurface.withOpacity(0.92),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: _accentCyan.withOpacity(0.22),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.35),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _accentCyan.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'QUESTION ${currentIndex + 1} OF ${activeQuestions.length}',
                              style: const TextStyle(
                                color: _accentCyan,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.0,
                              ),
                            ),
                          ),
                          if (markedForReview.contains(realIndex) &&
                              mode == "EXAM")
                            const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.flag_rounded,
                                    color: _accentCyan, size: 14),
                                SizedBox(width: 4),
                                Text(
                                  'FLAGGED',
                                  style: TextStyle(
                                    color: _accentCyan,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        currentQ.qText,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18.5,
                          height: 1.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Options List (Exact Same Study & Exam Logic)
                ...List.generate(currentQ.options.length, (optIndex) {
                  bool isCorrectOpt = currentQ.correctIndex == optIndex;

                  bool isSelectedInExam = mode == "EXAM" &&
                      examSelectedAnswers[realIndex] == optIndex;

                  bool isClickedInStudy = isStudy &&
                      (studySelectedAnswers[realIndex]?.contains(optIndex) ??
                          false);

                  Color tileColor = _cardSurface.withOpacity(0.84);
                  Color borderColor = Colors.white.withOpacity(0.09);
                  Color textColor = Colors.white.withOpacity(0.92);
                  Color badgeBg = Colors.white.withOpacity(0.07);
                  Color badgeText = _accentCyan;
                  IconData? trailingIcon;
                  Color trailingColor = Colors.transparent;

                  final String letter =
                      String.fromCharCode(65 + optIndex); // A, B, C, D

                  if (mode == "EXAM") {
                    if (isSelectedInExam) {
                      tileColor = _accentBlue.withOpacity(0.22);
                      borderColor = _accentCyan;
                      textColor = Colors.white;
                      badgeBg = _accentCyan;
                      badgeText = const Color(0xFF040914);
                      trailingIcon = Icons.check_circle_rounded;
                      trailingColor = _accentCyan;
                    }
                  } else if (isStudy) {
                    if (isClickedInStudy) {
                      if (isCorrectOpt) {
                        tileColor = _successEmerald.withOpacity(0.18);
                        borderColor = _successEmerald;
                        textColor = Colors.white;
                        badgeBg = _successEmerald;
                        badgeText = Colors.white;
                        trailingIcon = Icons.check_circle_rounded;
                        trailingColor = _successEmerald;
                      } else {
                        tileColor = _dangerCrimson.withOpacity(0.18);
                        borderColor = _dangerCrimson;
                        textColor = Colors.white;
                        badgeBg = _dangerCrimson;
                        badgeText = Colors.white;
                        trailingIcon = Icons.cancel_rounded;
                        trailingColor = _dangerCrimson;
                      }
                    } else {
                      if (studySelectedAnswers[realIndex]
                              ?.contains(currentQ.correctIndex) ??
                          false) {
                        textColor = Colors.white.withOpacity(0.42);
                        badgeText = Colors.white.withOpacity(0.38);
                      }
                    }
                  }

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (mode == "EXAM") {
                          examSelectedAnswers[realIndex] = optIndex;
                        } else if (isStudy) {
                          studySelectedAnswers[realIndex] ??= {};
                          if (!studySelectedAnswers[realIndex]!
                              .contains(currentQ.correctIndex)) {
                            studySelectedAnswers[realIndex]!.add(optIndex);
                          }
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                      margin: const EdgeInsets.only(bottom: 13),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: tileColor,
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: borderColor, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: badgeBg,
                              borderRadius: BorderRadius.circular(9),
                            ),
                            child: Center(
                              child: Text(
                                letter,
                                style: TextStyle(
                                  color: badgeText,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              currentQ.options[optIndex],
                              style: TextStyle(
                                color: textColor,
                                fontSize: 15.5,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          if (trailingIcon != null) ...[
                            const SizedBox(width: 10),
                            Icon(trailingIcon, color: trailingColor, size: 22),
                          ],
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),

        // --- Bottom Navigation Bar ---
        Container(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
          decoration: BoxDecoration(
            color: const Color(0xFF060C18).withOpacity(0.95),
            border: Border(
              top: BorderSide(
                color: _accentCyan.withOpacity(0.14),
                width: 1,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.45),
                blurRadius: 14,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Previous Button
              Expanded(
                child: Opacity(
                  opacity: currentIndex > 0 ? 1.0 : 0.35,
                  child: GestureDetector(
                    onTap: currentIndex > 0
                        ? () => setState(() => currentIndex--)
                        : null,
                    child: Container(
                      height: 46,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Colors.white.withOpacity(0.06),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.12),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white, size: 15),
                          SizedBox(width: 6),
                          Text(
                            'Previous',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Overview Grid Button (Exam Mode)
              if (mode == "EXAM") ...[
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: showOverviewGrid,
                  child: Container(
                    height: 46,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: _accentCyan.withOpacity(0.12),
                      border: Border.all(
                        color: _accentCyan.withOpacity(0.35),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.grid_view_rounded,
                            color: _accentCyan, size: 18),
                        SizedBox(width: 6),
                        Text(
                          'Grid',
                          style: TextStyle(
                            color: _accentCyan,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],

              const SizedBox(width: 10),

              // Next or Submit/Finish Button
              Expanded(
                child: currentIndex < activeQuestions.length - 1
                    ? Opacity(
                        opacity:
                            (mode == "EXAM" || canGoNextInStudy) ? 1.0 : 0.35,
                        child: GestureDetector(
                          onTap: (mode == "EXAM" || canGoNextInStudy)
                              ? () => setState(() => currentIndex++)
                              : null,
                          child: Container(
                            height: 46,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              gradient: const LinearGradient(
                                colors: [_accentCyan, _accentBlue],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: _accentBlue.withOpacity(0.32),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Next',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(width: 6),
                                Icon(Icons.arrow_forward_ios_rounded,
                                    color: Colors.white, size: 15),
                              ],
                            ),
                          ),
                        ),
                      )
                    : Opacity(
                        opacity:
                            (mode == "EXAM" || canGoNextInStudy) ? 1.0 : 0.35,
                        child: GestureDetector(
                          onTap: (mode == "EXAM" || canGoNextInStudy)
                              ? () {
                                  if (mode == "EXAM") {
                                    finishExam();
                                  } else {
                                    setState(() => mode = "MENU");
                                    _replayEntrance();
                                  }
                                }
                              : null,
                          child: Container(
                            height: 46,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              gradient: const LinearGradient(
                                colors: [_successEmerald, Color(0xFF059669)],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: _successEmerald.withOpacity(0.32),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.check_rounded,
                                    color: Colors.white, size: 18),
                                const SizedBox(width: 6),
                                Text(
                                  mode == "EXAM" ? 'Submit' : 'Finish',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w800,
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
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_bgTop, _bgMid, _bgBottom],
          stops: [0.0, 0.52, 1.0],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -100,
            right: -60,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    _accentBlue.withOpacity(0.18),
                    _accentCyan.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _CockpitGridPainter(),
              ),
            ),
          ),
          SafeArea(
            top: true,
            bottom: true,
            child: _buildCurrentScreen(),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentScreen() {
    switch (mode) {
      case "MENU":
        return buildMenu();
      case "RESULTS":
        return buildResults();
      case "STUDY":
      case "EXAM":
      case "REVIEW_WRONG":
        return buildQuestionArea();
      default:
        return const Center(
          child: Text(
            'Error loading screen',
            style: TextStyle(color: Colors.redAccent),
          ),
        );
    }
  }
}

class _CockpitBackButton extends StatefulWidget {
  final Future<void> Function() onTap;

  const _CockpitBackButton({required this.onTap});

  @override
  State<_CockpitBackButton> createState() => _CockpitBackButtonState();
}

class _CockpitBackButtonState extends State<_CockpitBackButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: () async => await widget.onTap(),
      child: AnimatedScale(
        scale: _isPressed ? 0.92 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13),
            color: _isPressed
                ? const Color(0xFF38BDF8).withOpacity(0.18)
                : Colors.white.withOpacity(0.06),
            border: Border.all(
              color: _isPressed
                  ? const Color(0xFF38BDF8).withOpacity(0.65)
                  : Colors.white.withOpacity(0.14),
              width: 1.1,
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
        ),
      ),
    );
  }
}

class _CockpitModeCard extends StatefulWidget {
  final String title;
  final String badge;
  final String description;
  final IconData icon;
  final Color accentColor;
  final Color secondaryColor;
  final VoidCallback onTap;

  const _CockpitModeCard({
    required this.title,
    required this.badge,
    required this.description,
    required this.icon,
    required this.accentColor,
    required this.secondaryColor,
    required this.onTap,
  });

  @override
  State<_CockpitModeCard> createState() => _CockpitModeCardState();
}

class _CockpitModeCardState extends State<_CockpitModeCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.975 : 1.0,
        duration: const Duration(milliseconds: 130),
        curve: Curves.easeOutQuad,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: _isPressed
                ? const Color(0xFF122340)
                : const Color(0xFF0C172B).withOpacity(0.92),
            border: Border.all(
              color: _isPressed
                  ? widget.accentColor.withOpacity(0.75)
                  : widget.accentColor.withOpacity(0.30),
              width: 1.3,
            ),
            boxShadow: [
              BoxShadow(
                color:
                    widget.secondaryColor.withOpacity(_isPressed ? 0.25 : 0.14),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.35),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [widget.accentColor, widget.secondaryColor],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: widget.accentColor.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  widget.icon,
                  color: Colors.white,
                  size: 25,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: widget.accentColor.withOpacity(0.13),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        widget.badge,
                        style: TextStyle(
                          color: widget.accentColor,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.9,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.description,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.68),
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.06),
                  border: Border.all(
                    color: widget.accentColor.withOpacity(0.35),
                  ),
                ),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: widget.accentColor,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CockpitGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint linePaint = Paint()
      ..color = const Color(0xFF38BDF8).withOpacity(0.03)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    const double step = 44.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
