// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';

class A320EnginesExamWidget extends StatefulWidget {
  const A320EnginesExamWidget({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  final double? width;
  final double? height;

  @override
  _A320EnginesExamWidgetState createState() => _A320EnginesExamWidgetState();
}

class _EnginesQuestion {
  final String qText;
  final List<String> options;
  final int correctIndex;

  _EnginesQuestion(this.qText, this.options, this.correctIndex);
}

class _A320EnginesExamWidgetState extends State<A320EnginesExamWidget>
    with TickerProviderStateMixin {
  // --- 65 Engines Questions Data (Exact Original Questions, Options & Answers) ---
  final List<_EnginesQuestion> allQuestions = [
    _EnginesQuestion(
        "1) The Full Authority Digital Engine Control (FADEC) controls which of the following functions:",
        [
          "Fuel metering",
          "Engine limits",
          "Automatic and manual starting.",
          "All of the above."
        ],
        3),
    _EnginesQuestion(
        "2) The FADEC is normally powered by:",
        [
          "The RAT",
          "Its own magnetic alternator",
          "The normal aircraft electrical system"
        ],
        1),
    _EnginesQuestion(
        "3) During an automatic start sequence; selecting the ENG MASTER switch to on:",
        [
          "Closes the pack valves.",
          "Initiates the start sequence.",
          "Displays the ECAM engine page.",
          "First two statements are correct"
        ],
        3),
    _EnginesQuestion(
        "4) The FADEC has control during a manual engine start sequence except for:",
        [
          "The high pressure fuel valve.",
          "The start valve.",
          "An automatic abort."
        ],
        2),
    _EnginesQuestion(
        "5) Continuous ignition is automatically provided during the following:",
        [
          "Flex or TO/GA thrust is selected on the ground.",
          "ENG ANTICE switch is ON",
          "Engine surge on stall occurs in flight.",
          "Any of the above."
        ],
        3),
    _EnginesQuestion(
        "6) The A/THR is armed on the ground provided at least one FD is on by:",
        [
          "Setting the throttles to TO/GA.",
          "Automatically at engine start.",
          "With engines running; pressing the A/THR p/b manually."
        ],
        0),
    _EnginesQuestion(
        "7) If a throttle is set between two detents; the FADEC selects the rating limit:",
        [
          "Determined by the throttle position.",
          "Corresponding to the higher mode.",
          "Corresponding to the lower mode."
        ],
        1),
    _EnginesQuestion(
        "8) When the A/THR system is in use:",
        [
          "The throttles move automatically according to FADEC commands.",
          "The throttles can only be moved manually.",
          "The throttles will move when the A/THR p/b is used."
        ],
        1),
    _EnginesQuestion(
        "9) A/THR engagement is confirmed when \"A/THR\" is displayed in _____ in the right column of the FMA.",
        ["Green", "Blue", "White"],
        2),
    _EnginesQuestion(
        "10) If an A/THR disconnect switch is pushed and held for more than _____ seconds; the A/THR system is disconnected for the remainder of the flight; including the _____.",
        [
          "10 Seconds - Alpha floor Protection",
          "12 Seconds - Alpha floor Protection",
          "15 Seconds - Alpha floor Protection",
          "18 Seconds - Alpha floor Protection"
        ],
        2),
    _EnginesQuestion(
        "11) Takeoff can be performed using which power settings?",
        [
          "Any manual setting.",
          "FLEX and MCT.",
          "CLIMB and TO/GA",
          "FLEX/MCT and TO/GA."
        ],
        3),
    _EnginesQuestion(
        "12) When is T.O. INHIBIT and LDG INHIBIT active?",
        [
          "TO 750 feet AGL, LND below 1500 feet AGL.",
          "TO 1000 feet AGL, LND below 1000 feet AGL.",
          "TO 1500 feet AGL, LND below 750 feet AGL.",
          "TO 1500 feet AGL, LND below 1000 feet AGL."
        ],
        2),
    _EnginesQuestion(
        "13) How many thrust lever positions are there, and how are they labeled?",
        [
          "There are 6 thrust levers positions: TO/GA, MCT, FLEX, CL, IDLE and REV IDLE.",
          "There are 6 thrust levers positions: TO/GA, FLX/MCT, CL, IDLE, REV IDLE and MREV.",
          "There are 4 thrust levers positions: TO/GA, FLX/MCT, CL, IDLE.",
          "There are 5 thrust levers positions: TO/GA, FLX/MCT, CL, IDLE and REV IDLE."
        ],
        1),
    _EnginesQuestion(
        "14) You are just about to take off. You have not inserted a FLEX temperature. Can you still takeoff?",
        [
          "Yes, by setting the thrust levers to the CLIMB detent.",
          "Yes, by setting the thrust levers to the FLEX/MCT detent.",
          "Yes, but only using the TO/GA detent.",
          "Not until a FLEX temperature is inserted."
        ],
        2),
    _EnginesQuestion(
        "15) During an engine start sequence, the gray background on N2 disappears at about 57%. What does this indicate?",
        [
          "That the igniters are no longer being powered.",
          "That the start sequence has finished and all engine parameters have stabilized.",
          "That the start valve air pressure has dropped.",
          "That there is a start fault and a dry crank is in progress."
        ],
        1),
    _EnginesQuestion(
        "16) What does the FLEX represent in the FLX/MCT detent?",
        [
          "This is a reduced thrust setting used for takeoff.",
          "This is the maximum continuous thrust setting for single-engine operations.",
          "This is the thrust setting that should be chosen in the case of a single-engine go-around.",
          "This is a derated thrust according the ground temperature of the day."
        ],
        0),
    _EnginesQuestion(
        "17) How many FADEC's are installed in the aircraft?",
        [
          "Two, one per engine.",
          "One, with two Engine Control Units (ECU).",
          "Two per engine.",
          "Two, one is the active FADEC and the other is a standby."
        ],
        0),
    _EnginesQuestion(
        "18) What is required for the FADEC to compute a reduced thrust setting?",
        [
          "A FLEX temperature must be entered on the INIT page of the MCDU.",
          "Nothing, it is an automatic function of the FADEC.",
          "A FLEX temperature must be entered on the TAKE OFF PERF page of the MCDU."
        ],
        2),
    _EnginesQuestion(
        "19) Using manual thrust, the thrust lever position will determine the thrust setting for the engine.",
        [
          "True. They will operate like conventional throttles.",
          "True, but care must be taken not to overspeed the engines.",
          "False, the next higher detent will be the thrust limit."
        ],
        0),
    _EnginesQuestion(
        "20) What is considered to be the active range of the A/THR system?",
        [
          "During single engine operations from just above the IDLE stop to the FLX/MCT detent.",
          "During two engine operations from just above the IDLE stop to the CL detent.",
          "Both are correct."
        ],
        2),
    _EnginesQuestion(
        "21) If the thrust levers are set in the idle detent, is Alpha floor protection still available?",
        [
          "Yes Thrust lever position is disregarded.",
          "Yes, as long as \"A/THR\" appears in Column five.",
          "No, because the IDLE detent is out of the A/THR active range."
        ],
        0),
    _EnginesQuestion(
        "22) Is there any mechanical linkage between the thrust levers and the engines?",
        [
          "There is a fiber optic backup.",
          "There is a mechanical linkage in case the ECU fails.",
          "No, it is electrically powered and hydraulically actuated.",
          "No, it is totally electrical."
        ],
        3),
    _EnginesQuestion(
        "23) What is Alpha floor protection?",
        [
          "It helps prevent the aircraft from stalling and protects against windshear encounters during takeoff and approach.",
          "It is a function of the flight control laws to prevent the aircraft from stalling.",
          "It helps prevent the aircraft from stalling by limiting the angle of bank at low airspeeds.",
          "It helps prevent the aircraft from stalling by limiting the angle of climb at high airspeeds."
        ],
        0),
    _EnginesQuestion(
        "24) Alpha floor protection is available:",
        [
          "From lift off and down to 100 feet radio altitude in the landing configuration.",
          "From lift off and down to 50 feet radio altitude in the landing configuration.",
          "From lift off and down to 500 feet radio altitude in the landing configuration.",
          "From lift off and down to 750 feet radio altitude in the landing configuration."
        ],
        0),
    _EnginesQuestion(
        "25) How do you arm the A/THR in flight?",
        [
          "A/THR switch ON when throttles are in the engagement mode.",
          "A/THR switch ON when throttles are not in the engagement mode."
        ],
        1),
    _EnginesQuestion(
        "26) What is the difference between variable thrust and the speed mode?",
        [
          "In the fixed thrust mode, thrust is fixed and the elevator controls the speed.",
          "In the variable thrust mode, thrust is fixed and speed is controlled by the elevator.",
          "In the fixed thrust mode, thrust is variable and speed is controlled by the elevator."
        ],
        0),
    _EnginesQuestion(
        "27) The left column, first line of the FMA is used to indicate:",
        [
          "If A/THR is off, armed, or active.",
          "The mode of the A/THR in use when A/THR is armed or active.",
          "Amber caution messages.",
          "The thrust indication."
        ],
        1),
    _EnginesQuestion(
        "28) What are the two basic modes of the A/THR system?",
        [
          "Thrust and Mach.",
          "Thrust and speed.",
          "Variable thrust and fixed speed.",
          "Mach and speed."
        ],
        2),
    _EnginesQuestion(
        "29) Is any thrust lever action required if an engine failed at rotation while using FLEX takeoff power?",
        ["Yes.", "No."],
        0),
    _EnginesQuestion(
        "30) Can the engines be overboosted in the TOGA position?",
        [
          "Yes, if the autothrust function is not active.",
          "No, because the ECU provides engine protection limit by monitoring N1, N2, and HMU fuel flow adjustments.",
          "No, because the EIU is responsible for monitoring N1 and N2."
        ],
        1),
    _EnginesQuestion(
        "31) How can A/THR be ARMED automatically?",
        [
          "Whenever a takeoff or go-around is initiated with at least one flight director ON.",
          "When Alpha floor protection is activated.",
          "Both are correct."
        ],
        2),
    _EnginesQuestion(
        "32) During a manual start, how is the start valve opened?",
        [
          "It is automatic once the ENG MASTER is placed to the ON position.",
          "By depressing the ENG MAN START pushbutton's on the overhead panel.",
          "By depressing the ENG MAN START pushbutton's on the overhead panel while the ENG MODE selector is out of the NORM position."
        ],
        2),
    _EnginesQuestion(
        "33) When does oil quantity indication begin to pulse?",
        [
          "Decreasing below 5 qts.",
          "During engine start.",
          "Oil quantity detector or pressure fault."
        ],
        0),
    _EnginesQuestion(
        "34) Does the FADEC provide EGT limit protection constantly?",
        [
          "Yes, in all phases of flight.",
          "No, EGT limit protection is only available during ground auto starts.",
          "No, EGT limit protection is only available during ground auto starts and single-engine operations."
        ],
        1),
    _EnginesQuestion(
        "35) Auto Thrust System: When are the throttles in the engagement range?",
        [
          "Both throttles are above idle but not above the CLB detent when both engines are running.",
          "A single throttle of an operating engine is above idle but not above the MCT detent when one engine is running.",
          "All of the above."
        ],
        2),
    _EnginesQuestion(
        "36) The idle setting on the aircraft is capable of modulating due to certain conditions. During descent, what might cause the IDLE N1 setting to increase?",
        [
          "The slats are extended.",
          "For a higher than normal bleed air demand or warmer than normal engine oil temp in flight.",
          "Both are correct."
        ],
        2),
    _EnginesQuestion(
        "37) Verification that Autothrust (A/THR) is active can be made by:",
        [
          "Watching the automatic movement of the thrust levers.",
          "Only when the thrust levers are set at TOGA.",
          "Only by looking at column five of the FMA."
        ],
        2),
    _EnginesQuestion(
        "38) When Alpha floor is activated, what power setting is automatically commanded and what FMA annunciation would appear in Column one?",
        ["TOGA / A. FLOOR", "CLB / CLB", "MCT / THR LK", "THR / LK"],
        0),
    _EnginesQuestion(
        "39) Holding the instinctive disconnect push button's for more than fifteen seconds will:",
        [
          "Disengage the A/THR (including Alpha Floor) until below 1000 feet AGL for the remainder of the flight.",
          "Disengage the A/THR (including Alpha Floor) until below 500 feet AGL for the remainder of the flight.",
          "Disengage the A/THR (excluding Alpha Floor) for the remainder of the flight.",
          "Disengage the A/THR (including Alpha Floor) for the remainder of the flight."
        ],
        3),
    _EnginesQuestion(
        "40) During the automatic start sequence of ENG 2, you notice that only igniter B is powered. Is it normal?",
        [
          "Yes, igniter A is only used for engine anti-ice.",
          "No, normally both igniters are used for all engine starts.",
          "Yes, igniter B is always used for ENG 2 start.",
          "Yes, igniters are used alternately for engine start."
        ],
        3),
    _EnginesQuestion(
        "41) As far as FMA annunciations are concerned, what would indicate that the A/THR system is active?",
        [
          "\"SPEED\" appears in green in column one, line one.",
          "\"A/THR\" changes from blue to white as shown in column five, line three.",
          "\"A/THR\" changes from white to blue in column five, line one.",
          "\"SPEED\" appears in amber in column one, line one."
        ],
        1),
    _EnginesQuestion(
        "42) If a thrust lever is set between two detents, the FADEC selects the rating limit corresponding to the higher limit.",
        [
          "True. This limit is displayed on the upper ECAM.",
          "False. For safety reasons, it always selects the rating limit corresponding to the lower limit."
        ],
        0),
    _EnginesQuestion(
        "43) What would happen during the takeoff roll if the thrust levers were set to the FLX/MCT detent without FLEX temperature being entered?",
        [
          "Nothing, the thrust setting would be at FLEX since FADEC automatically calculates a reduced thrust setting.",
          "The thrust setting would be MCT and there would be no corresponding warnings.",
          "A LEVEL TWO warning would sound along with the appearance of an ECAM message."
        ],
        2),
    _EnginesQuestion(
        "44) What abnormals would cause the FADEC to automatically abort a start?",
        [
          "A hot start, an overtemp, a stalled start or no lightoff.",
          "An engine overspeed.",
          "A hot start, a stalled start, an overtemp or APU underspeed.",
          "A hot start, an overtemp or an engine overspeed."
        ],
        0),
    _EnginesQuestion(
        "45) During an in-flight start or a manual start, will the FADEC auto abort for an abnormal?",
        [
          "Yes. It will for an in-flight start (but not for a manual start).",
          "Yes",
          "No."
        ],
        2),
    _EnginesQuestion(
        "46) For reverser actuation, the left engine uses _____ hydraulic system pressure and the right engine uses _____ hydraulic system pressure.",
        [
          "Green - Yellow.",
          "Yellow - Blue.",
          "Yellow - Green.",
          "Blue - Green."
        ],
        0),
    _EnginesQuestion(
        "47) While flying the airplane with A/THR active, the speed knob is pulled and turned to a selected speed that happens to be slower than Alpha prot. What speed will the airplane slow to?",
        ["Vls.", "Green Dot + 5 kts.", "Green dot.", "Green dot + 10 kts"],
        0),
    _EnginesQuestion(
        "48) Where is the thrust reduction altitude found and is the number always the same?",
        [
          "Column four, row three of the FMA. It will always be 1500 ft. AGL.",
          "TAKE OFF PERF page of the MCDU (it can be modified).",
          "PROG page of the MCDU. It can be modified in order to meet constraints.",
          "TAKE OFF PERF page of the MCDU. It cannot be modified."
        ],
        1),
    _EnginesQuestion(
        "49) During a manual start, what function does the FADEC perform?",
        [
          "Passive monitoring of the start sequence, to close the start valve and cut off the ignition on the ground.",
          "To control the start sequence and take corrective action in case of a failure or malfunction.",
          "The FADEC does not perform any function during a manual start and all actions have to be carried out by the pilots."
        ],
        0),
    _EnginesQuestion(
        "50) During normal operation, in what detent are the thrust levers positioned once the thrust reduction altitude has been reached?",
        ["CL", "MCT", "FLX", "CRZ"],
        0),
    _EnginesQuestion(
        "51) After take off the A/THR will not become active until:",
        [
          "The thrust levers are placed in the CLIMB position.",
          "The thrust levers are moved out of the TO/GA or FLEX/MCT detents.",
          "The autopilot is engaged.",
          "The A/THR pushbutton is manually selected ON."
        ],
        0),
    _EnginesQuestion(
        "52) Continuous ignition is provided automatically when:",
        [
          "ENG ANTI ICE is selected ON and/or engine flameout is detected in flight",
          "ENG ANTI ICE is selected ON.",
          "ENG ANTI ICE is selected ON and/or engine flameout is detected in flight and/or the EIU fails."
        ],
        2),
    _EnginesQuestion(
        "53) Is it possible to disconnect Alpha floor?",
        [
          "No, Alpha floor protection is always available.",
          "Yes, by placing the thrust levers to IDLE.",
          "Yes, by depressing the autothrottle push button on the FCU."
        ],
        2),
    _EnginesQuestion(
        "54) The FADEC will automatically abort an abnormal start thereby providing engine limit protection, but will the FADEC also automatically dry crank the engine?",
        [
          "No, that is why there is a CRANK selection on the ENG MODE selector.",
          "Yes, even if the crew interrupts the start by placing the ENG MASTER switch to OFF.",
          "Yes, as long as the ENG MASTER switch remains in the ON position."
        ],
        2),
    _EnginesQuestion(
        "55) What would happen in flight if the FADEC's alternator failed?",
        [
          "Automatic control of the engine would be lost.",
          "The standby channel of the ECU would take over.",
          "The FADEC would now be powered using ship's power.",
          "The FADEC would now be powered using ship's battery power."
        ],
        2),
    _EnginesQuestion(
        "56) You are in the middle of a manual engine start. What are you looking for when you select ENG MASTER 2 ON?",
        [
          "The fuel used is reset, fuel flow is indicated and IGNITION message on the E/WD.",
          "The fuel flow is reset, an igniter is powered and fuel used is indicated.",
          "The fuel used is reset, both igniters are powered and fuel flow is indicated.",
          "The fuel used is reset, both igniters are powered and N2 is increasing."
        ],
        2),
    _EnginesQuestion(
        "57) Each FADEC is a dual channel (A&B) computer providing full engine management.",
        ["True.", "False."],
        0),
    _EnginesQuestion(
        "58) In addition to when the engine is operating, when else will the FADEC be powered?",
        [
          "When the FADEC GND PWR pb on the maintenance panel is depressed, or the ENG MASTER switch is placed to ON.",
          "When the FADEC control switch is placed to the IGN/START position.",
          "For five minutes after electrical power is applied to the aircraft, when the FADEC GND PWR pb on the maintenance panel is depressed, or when the ENG MODE control switch is placed to IGN/START position.",
          "As long as electrical power is established on the aircraft, the FADEC is powered."
        ],
        2),
    _EnginesQuestion(
        "59) During an automatic start, the FADEC controls:",
        [
          "The start valves, igniters and fuel flow.",
          "The start valves, igniters, HP and LP fuel valves.",
          "The igniters and fuel flow.",
          "The start valves, igniters, HP and LP fuel valves, and fuel flow."
        ],
        3),
    _EnginesQuestion(
        "60) How is manual arming of the A/THR system accomplished?",
        [
          "By pressing the A/THR pb on the FCU confirm the pushbutton illuminates green or confirm an A/THR annunciation is displayed in column 5 of the FMA.",
          "By placing the thrust levers into the active range.",
          "Advance at least one thrust lever to the TOGA or FLX/MCT detent with at least one Flight Director (FD) on."
        ],
        0),
    _EnginesQuestion(
        "61) You are at the start of a descent and a blue N1 arc is displayed showing the new thrust demand. When does this happen?",
        [
          "Whenever the thrust levers are moved out of the CLIMB position.",
          "Whenever there is a power change in manual thrust.",
          "Whenever there is a power change with the autopilot engaged.",
          "Whenever there is power change with auto thrust engaged."
        ],
        3),
    _EnginesQuestion(
        "62) A few seconds after selecting reverse, the amber REV indication changes to green. What does this mean?",
        [
          "The reversers have been re-stowed.",
          "The reversers are now fully deployed.",
          "The reverse thrust selection has been acknowledged",
          "The reversers are unlocked."
        ],
        1),
    _EnginesQuestion(
        "63) During engine start the amber FAULT light on the ENG MASTER panel illuminates. This indicates:",
        [
          "A failure in the automatic start sequence.",
          "A failure of the ENG MODE SELECTOR.",
          "A failure in the engine fire extinguishing system."
        ],
        0),
    _EnginesQuestion(
        "64) Which steps of a manual start are being taken care of by the FADEC?",
        [
          "Starter valve closure and ignition cut off.",
          "Starter valve opening and ignition start.",
          "Starter valve closure and ignition start.",
          "Starter valve opening and ignition cut off."
        ],
        0),
    _EnginesQuestion(
        "65) Can Alpha-floor be disengaged while in Alpha Protection?",
        [
          "Yes, by manually disengaging the auto throttles.",
          "No, the system is designed to avoid such a disengagement.",
          "Yes, by reducing at idle one of the throttles (for more than 5 seconds)"
        ],
        0)
  ];

  // --- State Variables ---
  String mode = "MENU"; // MENU, STUDY, EXAM, RESULTS, REVIEW_WRONG
  int currentIndex = 0;

  Map<int, int> examSelectedAnswers = {};
  Map<int, Set<int>> studySelectedAnswers = {};
  Set<int> markedForReview = {};

  // Exam Mode Specific (98 minutes for 65 questions)
  int examDurationSeconds = 98 * 60;
  int timeLeft = 98 * 60;
  Timer? _timer;

  List<_EnginesQuestion> activeQuestions = [];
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
    List<_EnginesQuestion> wrongQuestions = [];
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
          title: 'Engines',
          subtitle: 'AIRBUS A320 • ATA 70',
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
                                Icons.settings_suggest_rounded,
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
                          'Engines',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'FADEC, auto & manual start sequences, thrust lever detents, A/THR modes, Alpha floor & thrust reversers.',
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
                              '98 Min Exam',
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
                        badge: 'TIMED ASSESSMENT • 98 MIN',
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
          subtitle: 'AIRBUS A320 • ENGINES',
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
                            ? 'Great command of A320 Engine systems'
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
                        'Back to Engines Menu',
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
    _EnginesQuestion currentQ = activeQuestions[currentIndex];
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
          subtitle: 'AIRBUS A320 • ENGINES',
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
