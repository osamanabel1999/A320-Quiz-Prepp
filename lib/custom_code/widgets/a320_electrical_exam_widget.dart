// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';

class A320ElectricalExamWidget extends StatefulWidget {
  const A320ElectricalExamWidget({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  final double? width;
  final double? height;

  @override
  _A320ElectricalExamWidgetState createState() =>
      _A320ElectricalExamWidgetState();
}

class _ElectricalQuestion {
  final String qText;
  final List<String> options;
  final int correctIndex;

  _ElectricalQuestion(this.qText, this.options, this.correctIndex);
}

class _A320ElectricalExamWidgetState extends State<A320ElectricalExamWidget>
    with TickerProviderStateMixin {
  // --- 76 Electrical Questions Data (Exact Original Questions, Options & Answers) ---
  final List<_ElectricalQuestion> allQuestions = [
    _ElectricalQuestion(
        "1) The engine generators and APU generator are rated at _____ KVA.",
        ["50", "70", "90", "110"],
        2),
    _ElectricalQuestion(
        "2) The number 1 AC bus channel normally supplies power to _____ and to the _____ bus which supplies power to the _____ bus.",
        [
          "TR2 / AC ESS SHED / DC ESS SHED",
          "TR1 / AC ESS SHED / DC ESS",
          "TR1 / AC ESS / AC ESS SHED",
          "TR1 / AC ESS / DC ESS SHED"
        ],
        2),
    _ElectricalQuestion(
        "3) The normal priority for supplying electrical power to the AC busses is:",
        [
          "External power, engine generators then APU",
          "External power, APU, then engine generators",
          "APU, external power then engine generators",
          "Engine generators, external power then APU"
        ],
        3),
    _ElectricalQuestion(
        "4) The BATTERY BUS is normally powered by:",
        [
          "DC BUS 2",
          "DC BUS 1 and DC BUS 2",
          "DC bus 1 through a DC tie control relay.",
          "DC bus 2 through a DC tie control relay."
        ],
        2),
    _ElectricalQuestion(
        "5) The A-320 has _____ batteries in its main electrical system.",
        ["1", "2", "3", "3 (4 when ETOPS capable)"],
        1),
    _ElectricalQuestion(
        "6) When no other power is available in flight, the static inverter converts _____ power to AC power for the _____ bus; and _____ powers the _____ bus.",
        [
          "BAT1 DC / AC ESS bus / BAT2 / DC ESS",
          "BAT1 DC / AC ESS SHED / BAT2 / DC ESS SHED",
          "BAT1 DC / AC ESS bus / BAT2 / DC ESS SHED",
          "BAT1 DC / AC ESS bus / DC ESS"
        ],
        0),
    _ElectricalQuestion(
        "7) An AC ESS FEED switch located on the overhead panel shifts the power source for the AC ESS bus from:",
        [
          "AC bus1 to AC bus 2",
          "AC bus 1 to AC Grnd/Flt bus",
          "AC bus 2 to AC bus 1"
        ],
        0),
    _ElectricalQuestion(
        "8) Which of the following AC busses can be powered by the emergency generator?",
        ["AC bus 1", "AC bus 2", "AC ESS bus / AC ESS SHED bus"],
        2),
    _ElectricalQuestion(
        "9) The RAT is connected directly (mechanically) to the Emergency Generator",
        ["True", "False"],
        1),
    _ElectricalQuestion(
        "10) The emergency generator supplies power as long as:",
        [
          "The landing gear is down.",
          "The RAT is deployed.",
          "The RAT is deployed and the landing gear is down",
          "The landing gear is up."
        ],
        3),
    _ElectricalQuestion(
        "11) After landing, in the emergency electrical configuration: the batteries automatically connect to the DC BAT bus when speed decreases below _____ knots.",
        ["50", "70", "90", "100"],
        0),
    _ElectricalQuestion(
        "12) The BAT FAULT light will illuminate when:",
        [
          "Battery voltage is low",
          "Charging current increases at an abnormal rate",
          "Charging current decreases at an abnormal rate."
        ],
        1),
    _ElectricalQuestion(
        "13) Do not depress the IDG DISCONNECT switch for more than _____ to prevent damage to the disconnect mechanism.",
        ["3 seconds", "7 seconds", "10 seconds", "15 seconds"],
        0),
    _ElectricalQuestion(
        "14) The IDG Fault light indicates:",
        [
          "An IDG oil overheat",
          "IDG low oil pressure.",
          "IDG low oil pressure or IDG oil overheat",
          "IDG has been disconnected"
        ],
        2),
    _ElectricalQuestion(
        "15) If normal electrical power is lost; essential cockpit lighting is maintained for the:",
        [
          "Captain's instrument panel.",
          "Standby compass",
          "Right dome light (provided the dome selector is not off).",
          "All of the above."
        ],
        3),
    _ElectricalQuestion(
        "16) You enter a dark cockpit, what action is necessary before checking the battery voltages?",
        [
          "You have to check that the external power is on.",
          "You have to ensure that at least one battery is on.",
          "You have to ensure that both batteries are on.",
          "You have to verify that both batteries are off."
        ],
        3),
    _ElectricalQuestion(
        "17) Having starting the APU, how can you get the APU generator to power the electrical system?",
        [
          "The APU generator must be switch on.",
          "By pushing the EXT PWR pushbutton thus disconnecting the external power.",
          "By pushing the BUS TIE pushbutton.",
          "You are unable to as the APU power output is outside normal parameters."
        ],
        1),
    _ElectricalQuestion(
        "18) Are there any limitations associated with disconnecting an IDG?",
        [
          "Never disconnect an IDG in flight, or push the IDG disconnect push button for more then 30 seconds.",
          "There is no limitation",
          "Never disconnect an IDG in flight, or push the IDG disconnect push button for more then 5 seconds.",
          "Never disconnect an IDG unless the engine is running, nor push the IDG disconnect push button for more than 3 seconds."
        ],
        3),
    _ElectricalQuestion(
        "19) Which voltage requires recharging or replacing the batteries?",
        [
          "20 volts or less.",
          "24 volts or less.",
          "25.5 volts or less.",
          "26 volts or less."
        ],
        2),
    _ElectricalQuestion(
        "20) The APU is supplying the electrical system. What is the order of priority for the different generators?",
        [
          "Engines, external power, APU.",
          "APU, engines, external power.",
          "External power, engines, APU.",
          "APU, external power, engines."
        ],
        0),
    _ElectricalQuestion(
        "21) What is the significance of the green collared circuit breakers?",
        [
          "Green collared circuit breakers are pulled when flying on battery power only.",
          "Green collared circuit breakers are monitored by the ECAM.",
          "Green collared circuit breakers are not to be reset.",
          "Green collared circuit breakers are AC powered."
        ],
        1),
    _ElectricalQuestion(
        "22) With the EMER EXIT LT selector in the ARM position, which situation will activate the emergency lights and exit signs?",
        [
          "AC SHED bus unpowered",
          "AC bus #1 unpowered",
          "DC ESS SHED bus unpowered",
          "DC bus #2 unpowered"
        ],
        1),
    _ElectricalQuestion(
        "23) If batteries are the only source of power in flight, how long will battery power be available?",
        [
          "Between 22 and 30 minutes depending on equipment in use.",
          "Until the APU is started.",
          "Two hours and 30 minutes dependent on equipment in use.",
          "45 minutes dependent on equipment in use."
        ],
        0),
    _ElectricalQuestion(
        "24) What is the minimum voltage when conducting a BATTERY CHECK?",
        [
          "28 volts.",
          "Less than 60 amps in 10 seconds.",
          "Greater than 25 volts.",
          "Greater than 25.5 volts."
        ],
        3),
    _ElectricalQuestion(
        "25) A battery fault light will illuminate when:",
        [
          "The batteries have auto disconnected due to low voltage.",
          "Battery voltage drops below a predetermined level.",
          "Battery charging current increases at an abnormal rate."
        ],
        2),
    _ElectricalQuestion(
        "26) Which flight control computer will be inoperative with gear extension while in the Emergency Electrical Configuration?",
        ["FAC 1 and ELAC 1.", "SEC 1", "SEC 1 and ELAC 1", "FAC 1"],
        3),
    _ElectricalQuestion(
        "27) If the battery voltages are below the minimum, how do you charge them?",
        [
          "You have to call a mechanic because the batteries can only be charged by maintenance.",
          "I have to check that the BAT pushbuttons are on and switch the external power on.",
          "I have to switch the external power to ON and switch the batteries off.",
          "I have to start the APU as the batteries can only be charged by the APU generator."
        ],
        1),
    _ElectricalQuestion(
        "28) What is the function of APU GEN push button located on the overhead electrical panel?",
        [
          "Push this button to automatically start the APU.",
          "When selected to OFF the APU generator field is de-energized.",
          "Both are correct."
        ],
        1),
    _ElectricalQuestion(
        "29) Is it possible to parallel generators?",
        [
          "Of course yes.",
          "Only with the RAT deployed.",
          "The electrical system will not allow \"paralleling\" of generators.",
          "Only one engine generator may be paralleled with the APU."
        ],
        2),
    _ElectricalQuestion(
        "30) While operating on Emergency Electrical Power with the landing gear lowered which of the following control laws is in effect?",
        ["Backup.", "Direct.", "Alternate.", "Backup or alternate"],
        2),
    _ElectricalQuestion(
        "31) What cockpit lighting is available during an emergency electrical situation?",
        [
          "Emergency path lighting only.",
          "Right side Dome light, main panel flood lights (left two columns only), and the standby compass light.",
          "Located on normal circuit breaker panels.",
          "Right side dome light, main panel flood lights, and the standby compass light."
        ],
        1),
    _ElectricalQuestion(
        "32) What is the function of the GEN 1 LINE push button?",
        [
          "When selected OFF the avionics compartment isolation valves close.",
          "When selected OFF the #1 generator powers all AC busses.",
          "When selected OFF generator # 1 is removed from all busses but continues to power one fuel pump in each wing."
        ],
        2),
    _ElectricalQuestion(
        "33) During a routine flight, which of the following would result after the loss of Gen #2 and the subsequent start of the APU?",
        [
          "The APU would now power both sides of the electrical system.",
          "All systems return to normal and the RAT must be restowed.",
          "Eng gen #1 continues to power AC bus #1 and downstream systems. The APU powers AC bus #2 and downstream systems."
        ],
        2),
    _ElectricalQuestion(
        "34) When does the RAT automatically deploy?",
        [
          "With the loss of two hydraulic systems.",
          "Electrical power to both AC BUS #1 & #2 is lost and the aircraft speed is above 100 knots.",
          "Both are correct."
        ],
        1),
    _ElectricalQuestion(
        "35) During the five seconds it takes for the RAT to extend:",
        [
          "the BATTERIES power both BATT HOT busses, ESS DC SHED, and ESS AC SHED through the STATIC INVERTER.",
          "The BATTERIES power both BATT HOT busses, ESS DC, and ESS AC through the STATIC INVERTER.",
          "The STATIC INVERTER powers both BATT HOT busses, ESS DC, and ESS AC through the ESS AC SHED busses.",
          "The BATTERIES power both BATT HOT busses."
        ],
        1),
    _ElectricalQuestion(
        "36) The purpose of the AUTO BUS TIE is to allow either engine-driven IDG to automatically power both main AC buses in the event of a generator loss until either ground power or the APU generator is activated.",
        ["True.", "False."],
        0),
    _ElectricalQuestion(
        "37) When will the RAT & EMER GEN red FAULT light illuminate?",
        [
          "When the EMER GEN is not supplying electrical power, AC busses #1 & #2 are unpowered and the nose gear is up.",
          "When the RAT is deployed using hydraulic RAT MAN ON push button.",
          "Both are correct."
        ],
        0),
    _ElectricalQuestion(
        "38) What is the significance of the circuit breakers on the overhead panel?",
        [
          "They are not monitored by ECAM.",
          "Cannot be reset.",
          "They may be operational in the Emergency Electrical Configuration.",
          "They are mainly AC powered."
        ],
        2),
    _ElectricalQuestion(
        "39) If both engine generators are powering the system, and one subsequently fails, are any busses unpowered?",
        [
          "Only the AC ESS shed bus.",
          "No, but some loads are shed in both main galleys.",
          "Yes, those associated with the failed generator."
        ],
        1),
    _ElectricalQuestion(
        "40) How many times can you reset a circuit breaker?",
        [
          "Once.",
          "Once, if authorized by the procedures.",
          "Twice.",
          "Twice, if authorized by the procedures."
        ],
        1),
    _ElectricalQuestion(
        "41) On the cockpit overhead panel, there is a three position EMERGENCY EXIT Light switch. What lights are associated with this switch?",
        [
          "Exit signs, emergency lights, and escape path lighting.",
          "Exit signs, emergency lights, main panel flood lights, and escape path lighting.",
          "Exit signs, emergency lights, dome lights, main panel flood lights, and the standby compass light."
        ],
        0),
    _ElectricalQuestion(
        "42) Which flight control computers are operational in the Emergency Electrical Power configuration (gear down and batteries powering the system)?",
        [
          "All are operational.",
          "ELAC 1, SEC 1, and FAC 1.",
          "ELAC 1 and 2, SEC 1 and 2, FAC 1.",
          "ELAC 1 and SEC 1."
        ],
        3),
    _ElectricalQuestion(
        "43) Which radios are inoperative with gear extension while in the emergency electrical configuration?",
        [
          "DME 1 and transponder 1.",
          "DME 1, DDRMI, and transponder 1.",
          "DME, and transponder 1.",
          "ILS 2, DME, and ADF."
        ],
        0),
    _ElectricalQuestion(
        "44) While operating on Emergency Electrical Power with the landing gear lowered which of the following statements is correct?",
        [
          "If the APU is not operating it should be started at this time.",
          "The APU will not start until the aircraft has come to a complete stop and all power has been removed for 15 seconds.",
          "On the ground at 100 knots, the DC BATTERY BUS automatically reconnects to the batteries allowing APU start.",
          "At 70 knots ESS AC is disconnected from the batteries."
        ],
        2),
    _ElectricalQuestion(
        "45) If during a normal flight the BUS TIE push button is depressed to \"OFF\", what effect would this have on power to the busses?",
        [
          "None.",
          "All power would be lost and the aircraft would be powered by the batteries until the RAT was up to speed.",
          "The power transfer would switch to the opposite bus.",
          "This is not possible as the bus tie contactors are locked out during flight."
        ],
        0),
    _ElectricalQuestion(
        "46) While operating on Emergency Electrical Power (EMER GEN powering the system, FAC #1 reset) which of the following control laws are in effect?",
        ["Manual", "Alternate.", "Backup", "Manual and backup"],
        1),
    _ElectricalQuestion(
        "47) Can you reconnect an IDG in flight?",
        [
          "Yes, but only after contacting maintenance control.",
          "Yes, push and hold the IDG pb until the GEN fault light is no longer illuminated.",
          "No, it is not possible."
        ],
        2),
    _ElectricalQuestion(
        "48) Which communication and navigation radios are operational in the Emergency Electrical Configuration with the EMER GEN powering the system?",
        [
          "ACP 1 and 2, VHF 1, HF, RMP 1, VOR 1, and ILS 1.",
          "VHF 1, RMP 1, VOR 1.",
          "RMP #1 & #2, VHF #1, HF (if equipped), ACP #1, VOR #1 and ILS #1.",
          "All radios are lost."
        ],
        0),
    _ElectricalQuestion(
        "49) Which condition will automatically illuminate the escape lights?",
        [
          "AC ESS SHED bus not powered.",
          "Loss of power to the AC bus 1.",
          "DC ESS BUS not powered.",
          "DC ESS SHED bus not powered."
        ],
        2),
    _ElectricalQuestion(
        "50) What is the meaning of the green AVAIL light?",
        [
          "External power is plugged in and parameters are normal. You must push the external power to connect it.",
          "External power is available to the batteries only.",
          "The external power panel door has been opened",
          "External power is supplying the aircraft systems"
        ],
        0),
    _ElectricalQuestion(
        "51) What does the blue EXT PWR ON light mean?",
        [
          "External power is plugged in and parameters are normal",
          "External power is supplying the aircraft's electrical system.",
          "There is a fault with the external power."
        ],
        1),
    _ElectricalQuestion(
        "52) If EXTERNAL power is available and within limits:",
        [
          "It will automatically close the bus tie contactors's when connected by the ground crew.",
          "The green AVAIL light will illuminate on the EXT PWR push button.",
          "The BUS TIE push button illuminates."
        ],
        1),
    _ElectricalQuestion(
        "53) Is it possible to determine the source of power for aircraft busses",
        [
          "It is indicated on the electrical schematic overhead.",
          "No it is not possible.",
          "Yes, press the ECAM ELEC push button and view the electrical schematic on the ECAM.",
          "Only when operating in the Emergency Electrical Configuration."
        ],
        2),
    _ElectricalQuestion(
        "54) Both batteries are charged by the external power unit. Approximately how long does the charging process take?",
        [
          "10 minutes.",
          "20 minutes.",
          "30 minutes.",
          "Between 30 and 45 minutes."
        ],
        1),
    _ElectricalQuestion(
        "55) While operating on Emergency Electrical Power (EMER GEN powering the system) what should the crew accomplish prior to lowering the landing gear?",
        [
          "Check to see that the FMGC has auto tuned the appropriate NAV facility for the approach to be accomplished.",
          "Depress the guarded RMP NAV push button and tune the appropriate NAV facility and course for the approach to be accomplished.",
          "Both are correct."
        ],
        1),
    _ElectricalQuestion(
        "56) The GALLEY FAULT light illuminates when any generator is exceeding 80% of its rated output.",
        ["True.", "False."],
        1),
    _ElectricalQuestion(
        "57) If the source of power for the ESS AC bus is lost, does another source of power automatically power the bus?",
        [
          "Yes, transfer is automatic.",
          "Yes, only if AUTO was selected on the AC ESS FEED push button.",
          "No, this must be done by the crew."
        ],
        2),
    _ElectricalQuestion(
        "58) What would cause the GALLEY fault light to illuminate?",
        [
          "The flight attendants have all the coffee makers and ovens on at once.",
          "The Main Galley has shed.",
          "The load on any generator is above 100% of its rated output.",
          "The Aft Galley has shed."
        ],
        2),
    _ElectricalQuestion(
        "59) While operating on Emergency Electrical Power (EMER GEN powering the system) how is it possible to properly complete the ECAM checklist with only an upper display?",
        [
          "Depress and hold the specific ECAM page push button on the ECAM control panel.",
          "Transfer occurs automatically.",
          "This is not possible. Use the cockpit operating manual."
        ],
        0),
    _ElectricalQuestion(
        "60) After IDG disconnection why do you get a GALLEY SHED indication on the SD?",
        [
          "It is a reminder to push the GALLEY pushbutton to manually shed the main galley.",
          "It is a reminder to get the flight attendants to switch off galley equipment to decrease the load on the remaining generator.",
          "It is a reminder that the main galley has been shed automatically following the loss of one generator."
        ],
        2),
    _ElectricalQuestion(
        "61) Which busses will be powered after the RAT is extended and the EMER GEN begins producing power?",
        [
          "BATT HOT busses, ESS DC, ESS DC SHED, ESS AC and ESS AC SHED.",
          "The STATIC INVERTER would power both HOT BATT busses, ESS DC and ESS AC through the ESS AC SHED busses.",
          "The BATTERIES would power both HOT BATT busses, ESS DC and ESS AC through the STATIC INVERTER.",
          "ESS DC, ESS DC SHED, ESS AC and ESS AC SHED."
        ],
        0),
    _ElectricalQuestion(
        "62) Engine #1 has just been started and the APU is inoperative. The EXT PWR push button blue ON light is illuminated. Which of the statements below is correct?",
        [
          "External power is supplying all electrical needs.",
          "Engine Gen #1 is supplying AC bus #1 and the downstream systems, and AC bus #2 through the bus tie contactors.",
          "Gen #1 supplies AC bus #1 and (generally) the downstream systems; Ext power supplies AC bus #2."
        ],
        2),
    _ElectricalQuestion(
        "63) In cruise, you have suddenly a Master Warning and caution comes on with ELEC EMER CONFIG and APP OFF. You notice a red FAULT light on the RAT & EMER GEN pushbutton. What do you think of this indication?",
        [
          "The EMER GEN is not yet supplying the system.",
          "The RAT has failed. You will have to turn the batteries to OFF.",
          "The FAULT light is always on when are in ELEC EMER CONFIG.",
          "The RAT has failed, you have to try to reconnect both IDG's."
        ],
        0),
    _ElectricalQuestion(
        "64) When are the Essential Shed buses powered by the battery?",
        [
          "Never. The purpose of the shed buses is to reduce the load on the batteries.",
          "In case of double generator failure.",
          "After every IDG connection"
        ],
        0),
    _ElectricalQuestion(
        "65) The AC Essential bus is powered by the battery at speed above 50 kt.",
        ["True.", "False."],
        1),
    _ElectricalQuestion(
        "66) In normal electrical configuration, how is DC ESS bus supplied:",
        [
          "From TR 1 via DC Bus 1 and DC Bat Bus",
          "From ESS TR",
          "From TR 2",
          "From Bat 2"
        ],
        0),
    _ElectricalQuestion(
        "67) What happens in case of total loss of main generators?",
        [
          "The RAT is automatically extended and powers the yellow system which drives the emergency generator",
          "The RAT is automatically extended and powers the blue system which drives the emergency generator",
          "The RAT has to be manually extended",
          "The RAT is extended and mechanically connected to the emergency generator."
        ],
        1),
    _ElectricalQuestion(
        "68) DC Bat Bus can be supplied by:",
        [
          "DC Bus 1 or batteries",
          "DC Bus 1, DC Bus 2 or batteries",
          "DC Bus 2 or batteries",
          "DC Bus 1 only"
        ],
        1),
    _ElectricalQuestion(
        "69) Normal minimum battery voltage before APU start is:",
        ["No minimum", "27.5 Volts", "25.5 Volts", "22.5 Volts"],
        2),
    _ElectricalQuestion(
        "70) When disconnecting the IDG the button should be pressed:",
        [
          "For no more than 5 seconds",
          "Until the fault light goes out",
          "For longer than 3 seconds",
          "For no more than 3 seconds"
        ],
        3),
    _ElectricalQuestion(
        "71) Where can the battery voltage be checked?",
        [
          "On the ECAM elec. Page only",
          "On the elec. overhead panel and ECAM E/WD",
          "On the elec. overhead panel only",
          "On the elec. overhead panel and ECAM elec. Page"
        ],
        3),
    _ElectricalQuestion(
        "72) In flight on batteries only, the AC Ess Shed bus and DC Ess Shed bus are lost.",
        [
          "Yes",
          "No",
          "Only A/C Ess Shed Bus is lost",
          "Only D/C Ess Shed Bus is lost"
        ],
        0),
    _ElectricalQuestion(
        "73) The static inverter works:",
        [
          "Always",
          "When aircraft speed is > 50 kt and on batteries only.",
          "When one main generator fails",
          "Only when generator 2 fails"
        ],
        1),
    _ElectricalQuestion(
        "74) If a TR fails:",
        [
          "The other TR automatically replaces the faulty one and the ESS TR supplies the DC Ess Bus",
          "The static inverter replaces the faulty TR",
          "The DC Bus on the faulty side is lost",
          "The Emergency generator supplies DC power on the faulty side."
        ],
        0),
    _ElectricalQuestion(
        "75) In flight in case of loss of all main generators, emergency generator not running, the DC ESS Bus is supplied by:",
        ["Hot bus 2", "Ess TR", "Hot Bus and Ess TR", "Hot Bus 1"],
        0),
    _ElectricalQuestion("76) If AC Bus 1 fails the AC Ess bus is supplied by:",
        ["Emer Gen.", "The RAT", "Static Inverter", "AC Bus 2"], 3)
  ];

  // --- State Variables ---
  String mode = "MENU"; // MENU, STUDY, EXAM, RESULTS, REVIEW_WRONG
  int currentIndex = 0;

  Map<int, int> examSelectedAnswers = {};
  Map<int, Set<int>> studySelectedAnswers = {};
  Set<int> markedForReview = {};

  // Exam Mode Specific (114 minutes for 76 questions)
  int examDurationSeconds = 114 * 60;
  int timeLeft = 114 * 60;
  Timer? _timer;

  List<_ElectricalQuestion> activeQuestions = [];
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
    List<_ElectricalQuestion> wrongQuestions = [];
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
          title: 'Electrical',
          subtitle: 'AIRBUS A320 • ATA 24',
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
                                Icons.electrical_services_rounded,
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
                          'Electrical',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'IDGs, engine & APU generators, AC/DC busses, TRs, static inverter, batteries & RAT emergency power.',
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
                              '114 Min Exam',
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
                        badge: 'TIMED ASSESSMENT • 114 MIN',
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
          subtitle: 'AIRBUS A320 • ELECTRICAL',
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
                            ? 'Great command of A320 Electrical systems'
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
                        'Back to Electrical Menu',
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
    _ElectricalQuestion currentQ = activeQuestions[currentIndex];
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
          subtitle: 'AIRBUS A320 • ELECTRICAL',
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
