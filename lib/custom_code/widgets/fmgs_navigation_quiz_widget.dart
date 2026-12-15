// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';

class FmgsNavigationQuizWidget extends StatefulWidget {
  const FmgsNavigationQuizWidget({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  final double? width;
  final double? height;

  @override
  _FmgsNavigationQuizWidgetState createState() =>
      _FmgsNavigationQuizWidgetState();
}

class _FmgsNavQuestion {
  final String qText;
  final List<String> options;
  final int correctIndex;

  _FmgsNavQuestion(this.qText, this.options, this.correctIndex);
}

class _FmgsNavigationQuizWidgetState extends State<FmgsNavigationQuizWidget>
    with TickerProviderStateMixin {
  // --- 71 FMGS & Navigation Questions Data (Exact Original Questions, Options & Answers) ---
  final List<_FmgsNavQuestion> allQuestions = [
    _FmgsNavQuestion(
        "1) What are the different types of flight guidance?",
        [
          "a) Slaved and managed.",
          "b) Automatic and manual.",
          "c) Managed and selected.",
          "d) Managed and manual."
        ],
        2),
    _FmgsNavQuestion(
        "2) One A/P can be engaged on the ground if the engines are not running.",
        [
          "a) This A/P will disengage when both engines are started.",
          "b) This A/P will disengage when one engine is started.",
          "c) This A/P will disengage when speed is sensed at > 10 kts."
        ],
        1),
    _FmgsNavQuestion(
        "3) When the thrust levers are moved to the takeoff position, the FMGS updates its position at takeoff using:",
        [
          "a) IRS/DME/DME positioning.",
          "b) IRS/ILS/DME positioning.",
          "c) The navigation database and the takeoff runway entered into the MCDU by the pilot.",
          "d) The VOR/DME currently tuned."
        ],
        2),
    _FmgsNavQuestion(
        "4) The takeoff bias is:",
        [
          "a) Replaced when a fix is computed based on radio position.",
          "b) Retained for the remainder of the flight.",
          "c) Blended out over the next 30 minutes."
        ],
        0),
    _FmgsNavQuestion(
        "5) With the DATA selector set to HDG, the time remaining until the completed IRS alignment is displayed on the control display. How long does it take normally?",
        [
          "a) Approximately 1 minute",
          "b) Approximately 3 minutes",
          "c) Approximately 7 minutes",
          "d) Approximately 10 minutes"
        ],
        3),
    _FmgsNavQuestion(
        "6) How does the FMGS derive Vapp?",
        [
          "a) Vapp=Vls+5+1/3 surface headwind component.",
          "b) Vapp=Vls+10+1/3 surface headwind component.",
          "c) Vapp=Vls+5+1/2 surface headwind component.",
          "d) Vapp=Vls+10+1/2 surface headwind component."
        ],
        0),
    _FmgsNavQuestion(
        "7) When flying at cruise altitude, the aircraft navigates using radio navaids only.",
        ["a) True.", "b) False."],
        1),
    _FmgsNavQuestion(
        "8) The IR alignment count down stops one minute prior to accomplishment and the ALIGN lights are flashing. Why does it happen?",
        [
          "a) It is an indication that there is a disagreement between the IRs and the alignment must be restarted.",
          "b) It is an indication that the alignment is complete but must be acknowledged",
          "c) It is an indication that alignment has stopped as the present position data has not been entered from the FMGS."
        ],
        2),
    _FmgsNavQuestion(
        "9) What is managed climb speed below 10,000 feet?",
        [
          "a) Green dot.",
          "b) 210 knots.",
          "c) 250 knots.",
          "d) Best rate of climb speed."
        ],
        2),
    _FmgsNavQuestion(
        "10) The selected database date has expired. When must the active data base be changed?",
        [
          "a) Prior to entering the preflight data.",
          "b) Anytime prior to takeoff.",
          "c) The following calendar day."
        ],
        0),
    _FmgsNavQuestion(
        "11) Which of the following navaids can be autotuned?",
        [
          "a) ILS and ADF (for NDB data base approaches).",
          "b) VOR and DME.",
          "c) Both are correct."
        ],
        2),
    _FmgsNavQuestion(
        "12) Cost Index = 0 (zero) corresponds to:",
        [
          "a) Minimum fuel consumption (max range)",
          "b) Minimum time.",
          "c) Best ratio between the flight time cost and the fuel cost.",
          "d) LRC (Long Range Cruise)."
        ],
        0),
    _FmgsNavQuestion(
        "13) While taxiing on the ground, the FMGS displays the position of the aircraft using:",
        [
          "a) IRS and DME/DME.",
          "b) IRS only.",
          "c) IRS and VOR/DME.",
          "d) DME/DME and VOR/DME."
        ],
        1),
    _FmgsNavQuestion(
        "14) With the autopilot engaged, either sidestick can be moved freely.",
        [
          "a) True.",
          "b) False, moving either sidestick will cause the autopilot(s) to disengage.",
          "c) False, only the PNF's sidestick will freely move."
        ],
        1),
    _FmgsNavQuestion(
        "15) When the aircraft is in the Managed Guidance mode, it is:",
        [
          "a) Guided by the pilot selecting the specific flight modes and parameter target values on the FCU.",
          "b) Responding to pilot inputs of speed, altitude, and heading selected on the FCU.",
          "c) Following lateral, vertical and speed profiles as determined by the IRS's.",
          "d) Following lateral, vertical and speed profiles as determined by the FMGS."
        ],
        3),
    _FmgsNavQuestion(
        "16) What is managed climb speed above 10,000 feet?",
        [
          "a) Green dot.",
          "b) 250 knots.",
          "c) 280 knots.",
          "d) Econ climb speed."
        ],
        3),
    _FmgsNavQuestion(
        "17) An amber box on the MCDU screen indicates:",
        [
          "a) An optional data entry.",
          "b) A mandatory data entry.",
          "c) A compulsory reporting point.",
          "d) The waypoint indicated will be flown over."
        ],
        1),
    _FmgsNavQuestion(
        "18) When can managed vertical navigation be engaged?",
        [
          "a) Only after managed speed has been engaged.",
          "b) At anytime regardless of the engagement status of lateral navigation or speed.",
          "c) Only after managed lateral navigation and managed speed have been engaged.",
          "d) Only after managed lateral navigation has been engaged."
        ],
        0),
    _FmgsNavQuestion(
        "19) Managed guidance is engaged by:",
        [
          "a) Pulling on the desired FCU selector knob.",
          "b) Pushing on the desired FCU selector knob.",
          "c) Rotating 90° the desired FCU selector knob."
        ],
        1),
    _FmgsNavQuestion(
        "20) What speed will the FMGS use in an Expedite climb?",
        [
          "a) Green dot speed.",
          "b) ECON climb speed.",
          "c) 250 knots below 10,000 feet.",
          "d) Amber dot speed."
        ],
        0),
    _FmgsNavQuestion(
        "21) The weather radar image can be displayed on which modes of the ND?",
        [
          "a) Rose NAV or VOR.",
          "b) Rose VOR or Rose ILS.",
          "c) Rose NAV or ARC.",
          "d) All modes except Plan."
        ],
        3),
    _FmgsNavQuestion(
        "22) How does the FMGC compute radio position?",
        [
          "a) IRS only.",
          "b) IRS and VOR/DME.",
          "c) IRS, DME/DME.",
          "d) VOR/DME and DME/DME."
        ],
        2),
    _FmgsNavQuestion(
        "23) You have been cleared to intercept the localizer. You have pushed the LOC push button on the FCU. If all necessary data has been entered in the MCDU, can you now engage both autopilots?",
        [
          "a) No, the LOC must capture before both autopilots will engage.",
          "b) Yes.",
          "c) No, the APPR pushbutton must be pushed."
        ],
        2),
    _FmgsNavQuestion(
        "24) What does pushing the APPR push button do?",
        [
          "a) Arms managed navigation.",
          "b) Arms the Flight Guidance system to capture a localizer and glide slope if the information has been entered into the MCDU.",
          "c) Allows the aircraft to slow to green dot speed.",
          "d) Arms managed vertical navigation."
        ],
        3),
    _FmgsNavQuestion(
        "25) What does pushing the APPR push button do?",
        [
          "a) Arms the Flight Guidance system to capture a localizer and glide slope if the information has been entered into the MCDU.",
          "b) Allows the aircraft to slow to green dot speed.",
          "c) Arms managed navigation.",
          "d) Arms managed vertical navigation."
        ],
        0),
    _FmgsNavQuestion(
        "26) During a turnaround, you notice that ther is a residual ground speed on both NDs. How do you correct this?",
        [
          "a) As the engines have been shut down, it is necessary to carry out a full re-alignment.",
          "b) There is no corrective action possible until the aircharft is completely electrically shut down.",
          "c) It is possible to carry out a rapid alignment by turning off all 3 ADIRS momentarily."
        ],
        2),
    _FmgsNavQuestion(
        "27) SRS will command: ( DSC-22_30-80-20 P 2/4 )",
        [
          "a) V2 + 10 with both engines operating.",
          "b) V2 or current aircraft speed (whichever is higher) in the case of an engine failure.",
          "c) Best rate of climb taking into account actual wind component."
        ],
        0),
    _FmgsNavQuestion(
        "28) In flight, either the AP/FD pitch control, or autothrust may acquire and hold a target speed or Mach number, depending on the engaged modes. Speed control is \"Managed\" when the target comes from the SPD/MACH FCU window.",
        ["a) True.", "b) False."],
        1),
    _FmgsNavQuestion(
        "29) The FMGS data base contains:",
        [
          "a) Performance information, such as engine fuel flow, engine thrust, green dot data (L/D data), etc.",
          "b) Navigation information, such as navaids, waypoints, airways, airports, runways, etc.",
          "c) Both are correct."
        ],
        2),
    _FmgsNavQuestion(
        "30) If one GPS receiver fails, the three ADIRUs automatically select the only operative GPS receiver.",
        ["a) True.", "b) False."],
        0),
    _FmgsNavQuestion(
        "31) FMGC 1 is not working. To enter data into the FMGC, which MCDU would you use?",
        [
          "a) MCDU 1 on the Captain's side.",
          "b) MCDU 2 on the First Officer's side.",
          "c) Either MCDU 1 or MCDU 2."
        ],
        2),
    _FmgsNavQuestion(
        "32) The pilot interfaces with the FMGS using the:",
        ["a) FCU.", "b) Thrust Levers.", "c) MCDU.", "d) All of the above."],
        3),
    _FmgsNavQuestion(
        "33) When is the SRS active?",
        [
          "a) During a Go Around (after the thrust levers are placed in the TOGA position) up to the acceleration altitude.",
          "b) At T/O, when TOGA or FLX power is set, SRS is displayed on the FMA and provides guidance up to the acceleration altitude.",
          "c) Both are correct."
        ],
        2),
    _FmgsNavQuestion(
        "34) The energy circle is a green arc, centered on the aircraft's position and oriented towards the current track line. It is displayed on the NDs during descent, when HDG or TRK mode is selected.",
        ["a) True.", "b) False."],
        0),
    _FmgsNavQuestion(
        "35) Can the crew depress the RMP ON NAV pushbutton and use the RMP for navigation simultaneously with FMGC autotuning?",
        [
          "a) Yes, because the opposite FMGC will continue to autotune navaids.",
          "b) No, RMP backup tuning supersedes the autotuning function of both FMGC's."
        ],
        1),
    _FmgsNavQuestion(
        "36) The Captain's FMA indicates -FD2 in column five, line two. What does this mean?",
        [
          "a) FMGC #1 has \"timed out\" and flight guidance is lost.",
          "b) The First Officer has pushed the priority takeover pushbutton.",
          "c) FMGC #1 has \"timed out\" and FMGC #2 is now providing flight guidance for both pilots.",
          "d) The Captain's FD pushbutton, on the FCU has not been selected \"ON\" and FD2 has automatically crossed over."
        ],
        2),
    _FmgsNavQuestion(
        "37) What do the white round lights on the FCU display mean?",
        [
          "a) Selected guidance has been engaged.",
          "b) Automatic guidance has been engaged.",
          "c) Managed guidance has been armed or engaged."
        ],
        2),
    _FmgsNavQuestion(
        "38) During descent, if you push the Expedite (EXPED) push button, what speed will the aircraft try to maintain?",
        [
          "a) Green dot.",
          "b) 340 knots.",
          "c) 3,000 fpm vertical speed.",
          "d) standard 3.0 degrees angle of descent."
        ],
        1),
    _FmgsNavQuestion("39) OPEN CLIMB (OP CLB) is a Managed mode.",
        ["a) True.", "b) False."], 1),
    _FmgsNavQuestion(
        "40) If you have depressed the EXPED push button and want to cancel this function, how could this be accomplished?",
        [
          "a) Push the EXPED push button again.",
          "b) Pull the altitude, vertical speed, or speed knob.",
          "c) Retard the thrust levers to IDLE.",
          "d) A red \"WIND SHR\" light; an aural \"WINDSHEAR, WINDSHEAR, WINDSHEAR\"."
        ],
        1),
    _FmgsNavQuestion(
        "41) The LOC mode disengages when:",
        [
          "a) Another lateral mode is engaged.",
          "b) The pilot presses the LOC pushbutton again (engaging the HDG/TRK mode on the current HDG/TRK).",
          "c) Both are correct."
        ],
        2),
    _FmgsNavQuestion(
        "42) Will the aircraft capture and navigate via the ILS signals if the ILS push button on the FCU is not pushed?",
        ["a) Yes.", "b) No."],
        0),
    _FmgsNavQuestion(
        "43) The Electronic Flight Instrument System (EFIS) consists of ______ identical display units.",
        ["a) 4", "b) 5", "c) 6", "d) 8"],
        2),
    _FmgsNavQuestion(
        "44) The three Display Management Computers (DMCS) acquire and process all input from airplane sensors and computers to generate the display images.",
        ["a) True.", "b) False."],
        0),
    _FmgsNavQuestion(
        "45) The aircraft has ______ Air Data Inertial Reference Units (ADIRU's).",
        ["a) 2", "b) 3", "c) 4"],
        1),
    _FmgsNavQuestion("46) GPWS aural and visual warnings can not be inhibited.",
        ["a) True.", "b) False."], 1),
    _FmgsNavQuestion(
        "47) Selection of the correct takeoff runway on the FMGC prior to each flight is necessary because:",
        [
          "a) The FADEC needs it to know how much to reduce the thrust for takeoff.",
          "b) Selection of the correct runway insures proper pressurization.",
          "c) Selection of the correct runway permits the FMGC to update its position at takeoff."
        ],
        2),
    _FmgsNavQuestion(
        "48) The two basic modes of flight guidance are:",
        [
          "a) Slaved and coupled.",
          "b) Managed and selected.",
          "c) Manual and coupled."
        ],
        1),
    _FmgsNavQuestion(
        "49) Both autopilots can be engaged and active in any phase of flight.",
        ["a) True.", "b) False."],
        1),
    _FmgsNavQuestion("50) All navaids are normally autotuned by:",
        ["a) The FMGC", "b) MCDU", "c) ADIRU"], 0),
    _FmgsNavQuestion(
        "51) VOR data can be displayed on:",
        ["a) Both NDs", "b) The DDRMI", "c) First two statements are correct"],
        2),
    _FmgsNavQuestion(
        "52) What is the preferred method of radio position updating for the FMGS?",
        ["a) VOR/DME", "b) ILS/DME", "c) DME/DME"],
        2),
    _FmgsNavQuestion(
        "53) The windshear function of the FAC's is independent of the flight director on/off switch.",
        ["a) True.", "b) False."],
        0),
    _FmgsNavQuestion(
        "54) All PFD displays except attitude; speed; heading; altitude; and vertical speed are removed when pitch attitude exceeds 25 degrees nose up or 13 degrees nose down.",
        ["a) True.", "b) False."],
        0),
    _FmgsNavQuestion(
        "55) Sidestick position and max. sidestick deflection are displayed on the ground on the PFD:",
        [
          "a) Continuously after aircraft power is applied.",
          "b) After the first engine start.",
          "c) On takeoff roll when power is applied."
        ],
        1),
    _FmgsNavQuestion("56) The airspeed indication on the PFD starts at:",
        ["a) 100 kts.", "b) 80 kts.", "c) 50 kts.", "d) 30 kts."], 3),
    _FmgsNavQuestion(
        "57) The speed trend arrow on the PFD airspeed scale indicates the speed value that will be attained in ______ seconds if the acceleration remains constant.",
        ["a) 5", "b) 8", "c) 10", "d) 15"],
        2),
    _FmgsNavQuestion(
        "58) Radio Height is displayed on the PFD:",
        [
          "a) Below 2500 feet.",
          "b) When the LOC or APPR p/b is pressed.",
          "c) When a Decision Height is selected."
        ],
        0),
    _FmgsNavQuestion(
        "59) The Armed Vertical Modes are displayed on the Flight Mode Annunciator on the second line in:",
        ["a) Blue or magenta.", "b) Blue or green.", "c) White."],
        0),
    _FmgsNavQuestion(
        "60) The Engaged Vertical Modes are displayed on the Flight Mode Annunciator on the first line in:",
        ["a) Green or Blue", "b) Green or Magenta", "c) Blue"],
        0),
    _FmgsNavQuestion(
        "61) ILS 1 information is displayed on ______ when operating in the rose ILS mode:",
        ["a) PFD 2 & ND 1", "b) PFD 1 & ND 1", "c) PFD 1 & ND 2"],
        2),
    _FmgsNavQuestion(
        "62) The ON BAT light on the ADIRS CDU illuminates:",
        [
          "a) Only when all IRU's are on battery power.",
          "b) When an IRU fault is detected.",
          "c) When one or more ADIRU's are supplied by airplane battery only."
        ],
        2),
    _FmgsNavQuestion(
        "63) In the event of failure of the AIR DATA function of ADIRU 1 or 2; the affected displays can be manually selected over to ADR 3 by the:",
        [
          "a) ECAM/ND transfer selector.",
          "b) AIR DATA selector.",
          "c) ATT HDG selector."
        ],
        1),
    _FmgsNavQuestion(
        "64) When a double entry is needed on the MCDU (e.g. wind direction/speed: 270/110) the separating slash must be used. The trailing entry of a pair must be preceded by a slash if it is entered alone.",
        ["a) True.", "b) False."],
        0),
    _FmgsNavQuestion(
        "65) Box prompts on the MCDU indicate data:",
        [
          "a) Entry is optional for FMGS operation.",
          "b) Entry is required for minimum FMGS operation.",
          "c) will be filled in by the FMGS."
        ],
        1),
    _FmgsNavQuestion(
        "66) An FMGS message which requires immediate attention is displayed in:",
        ["a) Red", "b) Amber", "c) Magenta"],
        1),
    _FmgsNavQuestion(
        "67) If the FLEX TEMP is not entered on the Takeoff Page of the MCDU:",
        [
          "a) A FLX takeoff is still available; set power with the thrust levers.",
          "b) The FMGS will enter it for you based on TAT.",
          "c) A FLX takeoff is not available."
        ],
        2),
    _FmgsNavQuestion("68) Zero Fuel Weight is entered on:",
        ["a) Init B page.", "b) Prog page.", "c) Perf page."], 0),
    _FmgsNavQuestion(
        "69) If the SPD/MACH knob on the FCU is not pulled within a predetermined time to engage selected speed:",
        [
          "a) The selection can be made at any time.",
          "b) The selection is lost and dashes are re-displayed.",
          "c) The selection is lost and the display goes blank."
        ],
        1),
    _FmgsNavQuestion(
        "70) When the altitude knob on the FCU is pulled:",
        [
          "a) The altitude is armed.",
          "b) The current altitude is canceled.",
          "c) OPEN CLIMB or DESCENT engages."
        ],
        2),
    _FmgsNavQuestion(
        "71) The Standby Attitude indication will remain available for ______ minutes after total electrical failure.",
        ["a) 5", "b) 7", "c) 10", "d) 22"],
        0),
  ];

  // --- State Variables ---
  String mode = "MENU"; // MENU, STUDY, EXAM, RESULTS, REVIEW_WRONG
  int currentIndex = 0;

  Map<int, int> examSelectedAnswers = {};
  Map<int, Set<int>> studySelectedAnswers = {};
  Set<int> markedForReview = {};

  // Exam Mode Specific (71 questions * 1.5 minutes = 106.5 minutes = 6390 seconds)
  int examDurationSeconds = 6390;
  int timeLeft = 6390;
  Timer? _timer;

  List<_FmgsNavQuestion> activeQuestions = [];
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
    List<_FmgsNavQuestion> wrongQuestions = [];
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
          title: 'FMGS & Navigation',
          subtitle: 'AIRBUS A320 • ATA 34',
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
                                Icons.explore_rounded,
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
                          'FMGS & Navigation',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Flight Management & Guidance System, MCDU pages, ADIRS alignment, managed/selected modes, FMA & ILS/VOR navigation.',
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
                              '106.5 Min Exam',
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
                        badge: 'TIMED ASSESSMENT • 106.5 MIN',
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
          subtitle: 'AIRBUS A320 • FMGS & NAV',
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
                            ? 'Great command of A320 FMGS & Navigation'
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
                        'Back to FMGS & Nav Menu',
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
    _FmgsNavQuestion currentQ = activeQuestions[currentIndex];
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
          subtitle: 'AIRBUS A320 • FMGS & NAV',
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
