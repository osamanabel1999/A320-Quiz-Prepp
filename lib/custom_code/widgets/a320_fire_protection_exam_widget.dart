// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';

class A320FireProtectionExamWidget extends StatefulWidget {
  const A320FireProtectionExamWidget({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  final double? width;
  final double? height;

  @override
  _A320FireProtectionExamWidgetState createState() =>
      _A320FireProtectionExamWidgetState();
}

class _FireProtectionQuestion {
  final String qText;
  final List<String> options;
  final int correctIndex;

  _FireProtectionQuestion(this.qText, this.options, this.correctIndex);
}

class _A320FireProtectionExamWidgetState
    extends State<A320FireProtectionExamWidget> with TickerProviderStateMixin {
  // --- 47 Fire Protection Questions Data (Exact Original Questions, Options & Answers) ---
  final List<_FireProtectionQuestion> allQuestions = [
    _FireProtectionQuestion(
        "1) The avionics compartment is the only area where there is no fire extinguishing system installed.",
        ["True.", "False."],
        0),
    _FireProtectionQuestion("2) Engine fire loops are installed in the:",
        ["Pylon nacelle", "Core", "Fan", "All the above"], 3),
    _FireProtectionQuestion(
        "3) If a break in both engine fire loops occurs within _____ seconds of each other a _____ will occur.",
        [
          "8 sec./ a FIRE warning",
          "7 sec./ a FIRE DET FAULT message on ECAM",
          "10 sec./ a FIRE DET FAULT message on ECAM",
          "5 sec./ a FIRE warning"
        ],
        3),
    _FireProtectionQuestion(
        "4) The aircraft has dual fire detector loops to ensure that a fault in one fire loop will not affect fire detection capabilities.",
        ["True", "False"],
        0),
    _FireProtectionQuestion(
        "5) If there is an APU fire in flight the APU:",
        [
          "Will automatically shut down and the fire bottle will discharge.",
          "Must be shut down manually and the agent manually discharged.",
          "Must be shut down manually but the fire bottle will discharge automatically."
        ],
        1),
    _FireProtectionQuestion(
        "6) Fire protection for the cargo compartments includes:",
        [
          "Two fire bottles; one for each compartment.",
          "One single shot fire extinguisher for the aft compartment only.",
          "One single shot fire extinguisher agents which can be discharged to either compartment."
        ],
        2),
    _FireProtectionQuestion(
        "7) The engine extinguishing agent switch is armed when:",
        [
          "The DISCH light is on.",
          "The engine fire switch illuminates.",
          "The engine fire switch is released out."
        ],
        2),
    _FireProtectionQuestion(
        "8) The APU test switch on the APU Auto Exting panel when pushed will:",
        [
          "Test APU fire warning.",
          "Test auto extinguishing.",
          "Test auto shutdown circuit and shut down an operating APU.",
          "All the above."
        ],
        0),
    _FireProtectionQuestion(
        "9) When the APU FIRE SWITCH is released out:",
        [
          "The fire bottle is discharged.",
          "The Fuel HP valve is closed.",
          "The APU bleed and crossbleed valves are closed."
        ],
        2),
    _FireProtectionQuestion(
        "10) DISCH light on either the engine or APU fire agent switches indicates:",
        [
          "The APU or engine FIRE switch has been pushed.",
          "The extinguisher bottle has been discharged.",
          "A fault has occurred in the respective fire bottle."
        ],
        1),
    _FireProtectionQuestion(
        "11) The GEN 1 LINE smoke light indicates:",
        [
          "A fire caused by number 1 generator.",
          "Smoke in the avionics ventilation system.",
          "Smoke in the cargo ventilation system."
        ],
        1),
    _FireProtectionQuestion(
        "12) Can the APU FIRE test be performed using battery power only?",
        ["Yes.", "No."],
        0),
    _FireProtectionQuestion(
        "13) When the aircraft is on the ground and the APU is started on battery power only, is fire protection available?",
        [
          "Yes, the APU will initiate an auto shutdown and discharge the extinguishing agent.",
          "No, but the APU will initiate an auto shutdown.",
          "No, automatic fire protection is only available if AC power is available."
        ],
        0),
    _FireProtectionQuestion(
        "14) How many fire extinguishing bottles are available for fighting an APU fire?",
        [
          "One.",
          "Two.",
          "One cylinder shared with the aft cargo compartment.",
          "Two cylinders shared with the aft cargo compartment."
        ],
        0),
    _FireProtectionQuestion(
        "15) APU fire detection is accomplished by:",
        [
          "A two channel SDCU located in the APU compartment.",
          "Two parallel fire detection loops.",
          "One fire detection loop.",
          "A three channel SDCU located in the APU compartment."
        ],
        1),
    _FireProtectionQuestion(
        "16) Engine heat sensing are located in pylon nacelle, engine core and fan section.",
        ["True.", "False."],
        0),
    _FireProtectionQuestion(
        "17) After an APU fire has been detected how long will the chime continue to sound?",
        [
          "Until the crew pushes the red MASTER WARN push button.",
          "Until the crew pushes and releases the guarded red APU FIRE push button.",
          "Both are correct."
        ],
        2),
    _FireProtectionQuestion(
        "18) STATUS page: INOP SYS indicates \"ENG1 LOOP B\".",
        [
          "One fire detection loop has failed. Fire detection for both engines is not available.",
          "One detection loop for engine 1 has failed. Fire detection for both engines is still available.",
          "One fire detection loop of engine 1 has failed. Fire detection for engine 1 is inoperative.",
          "Both fire detection loops of engine 1 have failed. Fire detection for engine 1 is inoperative."
        ],
        1),
    _FireProtectionQuestion(
        "19) Which of the following have automatic fire extinguishing systems?",
        [
          "APU, and lavatory waste bins.",
          "APU, lavatory waste bins and avionics bay.",
          "APU, aft cargo, forward cargo, lavatory waste bins and avionics bay.",
          "APU, forward and aft cargo, lavatory and waste bins"
        ],
        0),
    _FireProtectionQuestion(
        "20) The aft cargo compartment smoke detection system consists of:",
        [
          "A dual loop smoke detector.",
          "Four smoke detectors and a two channel smoke detection control unit.",
          "One smoke detector, one smoke detection control unit and two automatically discharging fire extinguishers.",
          "Three smoke detectors, one smoke detection control unit and two automatically discharging fire extinguishers."
        ],
        1),
    _FireProtectionQuestion(
        "21) If an engine fire is detected, when will the pedestal mounted red FIRE annunciator light extinguish?",
        [
          "When the crew pushes the red MASTER WARN push button.",
          "Only after the fire warning no longer exists.",
          "Only after the crew selects the adjacent ENG MASTER switch to off."
        ],
        1),
    _FireProtectionQuestion(
        "22) How long will the red APU FIRE pb on the overhead be illuminated?",
        [
          "Until the crew pushes and releases the guarded red APU FIRE push button.",
          "For as long as the fire warning is present.",
          "Until the crew pushes the red MASTER WARN push button."
        ],
        1),
    _FireProtectionQuestion(
        "23) With reference to cargo compartment fire extinguishing, which statement is true?",
        [
          "There are two fire bottles, one for the FWD compartement and one for the AFT.",
          "There is only one fire bottle, pressing either DISCH pushbutton discharges it into both compartements.",
          "There is only one fire bottle, when it is discharged both amber DISCH lights come on.",
          "There are two fire bottles, when the DISCH pushbutton is pressed, they are both discharged into the appropriate compartment."
        ],
        2),
    _FireProtectionQuestion(
        "24) Should you loose both loops or FDU, fire detection is no longer available for the respective engine or the APU",
        ["True", "False."],
        0),
    _FireProtectionQuestion(
        "25) What is indicated by a missing red APU thermal plug during an exterior preflight?",
        [
          "This is normal indication, the red APU thermal plug only appears if the APU halon cylinder is low.",
          "An APU fire agent thermal discharge has occurred.",
          "An external fire discharge has been activated."
        ],
        1),
    _FireProtectionQuestion(
        "26) If an engine fire is detected, when will the guarded red ENG FIRE push button light extinguish?",
        [
          "Only after the fire warning no longer exists.",
          "When the crew pushes and releases the guarded red ENGINE FIRE pushbutton.",
          "When the crew pushes the red MASTER WARN pushbutton.",
          "When the crew pushes the red MASTER WARN pushbutton and then releases the guarded ENGINE FIRE pushbutton"
        ],
        0),
    _FireProtectionQuestion(
        "27) In the event a lavatory smoke detector detects smoke:",
        [
          "Warnings will be generated only in the cockpit.",
          "Warnings will be generated only on the flight deck.",
          "Warnings will be generated in the cockpit and in the cabin."
        ],
        2),
    _FireProtectionQuestion(
        "28) Are there any warnings to alert ground personnel when there is a fire in the APU compartment?",
        [
          "Yes, but only if previously selected to automatic by the ground personnel.",
          "No, APU fire indications are only present in the cockpit.",
          "Yes, the external fire warning horn will sound and the APU red fire light will illuminate."
        ],
        2),
    _FireProtectionQuestion(
        "29) What systems are affected when the guarded red ENGINE FIRE push button is pushed and released?",
        [
          "The Master Warning and the chime will be canceled and the AGENT pb\\'s will be armed.",
          "All fluids, pneumatics and electrics relating to that engine are shut off",
          "Both are correct."
        ],
        2),
    _FireProtectionQuestion(
        "30) The avionics smoke detection system consists of the following:",
        [
          "A smoke detector, smoke detection control unit and one halon cylinder.",
          "A smoke detector, and smoke detection control unit.",
          "A smoke detector, heat detector, smoke detection control unit and one halon cylinder.",
          "A smoke detector, smoke detection control unit and two halon cylinders."
        ],
        1),
    _FireProtectionQuestion(
        "31) Will an APU fire test shut down the APU?", ["Yes.", "No."], 1),
    _FireProtectionQuestion(
        "32) Illumination of the GEN 1 LINE SMOKE light indicates:",
        [
          "A fire has been detected in the avionics compartment.",
          "A satisfactory test of the avionics compartment smoke detection control unit.",
          "Smoke has been detected in the avionics compartment ventilation duct.",
          "A fire has been detected in the electronics compartment."
        ],
        2),
    _FireProtectionQuestion(
        "33) In the event an aft cargo compartment smoke detector detects smoke:",
        [
          "Extinguishing is automatic.",
          "Extinguishing is automatic only while on the ground.",
          "The crew must depress the appropriate DISCH switch."
        ],
        2),
    _FireProtectionQuestion(
        "34) How many halon fire extinguishing cylinders are there per engine?",
        [
          "Each engine has two fire extinguishers.",
          "Each engine has it\\'s own dedicated fire extinguisher and has the capability to share the other engine\\'s cylinder.",
          "Each engine has it\\'s own dedicated fire extinguisher and has the capability to share one centrally located halon cylinder.",
          "Each engine has one fire extinguisher."
        ],
        0),
    _FireProtectionQuestion(
        "35) The APU provides for automatic fire extinguishing:",
        [
          "On the ground only.",
          "On the ground and in flight.",
          "Only when selected to automatic by ground personnel."
        ],
        0),
    _FireProtectionQuestion(
        "36) You have detected avionics smoke. You have selected the GEN 1 LINE push button off and the RAT has been deployed. Generator 2 has been removed from the system. Which of the following is TRUE?",
        [
          "The cargo fire bottle automatically fires.",
          "The avionics fire bottle automatically discharges.",
          "The aircraft will be in the Emergency Electrical Configuration"
        ],
        2),
    _FireProtectionQuestion(
        "37) After depressing the CARGO SMOKE TEST push button once, a satisfactory test of the aft cargo compartment smoke detector consist of:",
        [
          "Two complete cycles with associated warnings.",
          "Not needed as this system self-tests during the first engine start.",
          "One complete cycle with associated warnings.",
          "Three complete cycles with associated warnings."
        ],
        0),
    _FireProtectionQuestion(
        "38) In conjunction with illumination of the GEN 1 LINE SMOKE light and MASTER CAUT light:",
        [
          "The BLOWER and EXTRACT push button FAULT lights will be illuminated.",
          "Only the BLOWER FAULT light will be illuminated.",
          "Only the EXTRACT FAULT light will be illuminated."
        ],
        0),
    _FireProtectionQuestion(
        "39) If you perform the APU FIRE TEST with only DC power available, you get the MASTER WARN on the ECAM.",
        ["True.", "False."],
        1),
    _FireProtectionQuestion(
        "40) In the event an aft cargo compartment smoke detector detects smoke:",
        [
          "Only an ECAM message will be generated.",
          "Only a MASTER WARN and a CRC will be generated.",
          "A MASTER WARN, CRC and an ECAM message will be generated.",
          "A CRC and an ECAM message will be generated."
        ],
        2),
    _FireProtectionQuestion(
        "41) How does the APU fire test on battery power differ from the APU fire test with all busses powered?",
        [
          "There is no difference.",
          "While on battery power, only the red APU FIRE and AGENT/DISC push button will illuminate.",
          "It is not possible to test the APU fire protection while on battery power."
        ],
        1),
    _FireProtectionQuestion(
        "42) During the walk-around, you have to check that the APU Fire extinguisher overpressure indication (green disc) is in place. This is an indication that the fire bottle has not been discharged.",
        ["True.", "False."],
        1),
    _FireProtectionQuestion(
        "43) The AFT SMOKE light closes the aft cargo inlet and outlet isolation valves and shuts off the aft cargo extraction fan.",
        ["True.", "False."],
        0),
    _FireProtectionQuestion(
        "44) Each lavatory is equipped with:",
        [
          "Two smoke detectors and one smoke detection control unit.",
          "One smoke detector and one smoke detection control unit.",
          "One smoke detector, and for lavatory waste bins, an automatically discharging fire extinguisher.",
          "Two smoke detectors and two automatically discharging fire extinguishers."
        ],
        2),
    _FireProtectionQuestion(
        "45) Each engine nacelle and pylon area is equipped with:",
        [
          "Two fire detection loops.",
          "A single fire detection loop.",
          "Two smoke detectors and two fire detection loops.",
          "A single fire detection loop and a single smoke detector."
        ],
        0),
    _FireProtectionQuestion(
        "46) In addition to the CRC and red MASTER WARN light, a good engine fire test will display which of the following (AC power available)?",
        [
          "The CRC and red MASTER WARN light indicate a positive engine fire test.",
          "Lower ECAM engine page, pedestal mounted red FIRE annunciator, red ENG FIRE push button and the AGENT SQUIB/DISC lights illuminate.",
          "E/WD red 1 (2) ENG FIRE warning, lower ECAM engine page, red FIRE annunciator, red ENG FIRE push button, and AGENT SQUIB/DISC."
        ],
        2),
    _FireProtectionQuestion(
        "47) If an APU fire is detected on the ground, the APU shuts down automatically and the agent is discharged ______ after the warning is activated.",
        ["Immediately", "1 second.", "3 seconds.", "6 seconds."],
        2)
  ];

  // --- State Variables ---
  String mode = "MENU"; // MENU, STUDY, EXAM, RESULTS, REVIEW_WRONG
  int currentIndex = 0;

  Map<int, int> examSelectedAnswers = {};
  Map<int, Set<int>> studySelectedAnswers = {};
  Set<int> markedForReview = {};

  // Exam Mode Specific (47 questions * 1.5 minutes = 70.5 minutes = 4230 seconds)
  int examDurationSeconds = 4230;
  int timeLeft = 4230;
  Timer? _timer;

  List<_FireProtectionQuestion> activeQuestions = [];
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
    List<_FireProtectionQuestion> wrongQuestions = [];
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
          title: 'Fire Protection',
          subtitle: 'AIRBUS A320 • ATA 26',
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
                                Icons.local_fire_department_rounded,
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
                          'Fire Protection',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Engine & APU fire loops, extinguishing bottles, cargo & avionics smoke detection, lavatory & fire tests.',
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
                              '70.5 Min Exam',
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
                      // Study Mode Card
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

                      // Exam Mode Card
                      _CockpitModeCard(
                        title: 'Exam Mode',
                        badge: 'TIMED ASSESSMENT • 70.5 MIN',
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
          subtitle: 'AIRBUS A320 • FIRE PROTECTION',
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
                            ? 'Great command of A320 Fire Protection systems'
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
                        'Back to Fire Protection Menu',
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
    _FireProtectionQuestion currentQ = activeQuestions[currentIndex];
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
          subtitle: 'AIRBUS A320 • FIRE PROTECTION',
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
