// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';

class A320ExamWidget extends StatefulWidget {
  const A320ExamWidget({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  final double? width;
  final double? height;

  @override
  _A320ExamWidgetState createState() => _A320ExamWidgetState();
}

class _FullExamQuestion {
  final String qText;
  final List<String> options;
  final int correctIndex;

  _FullExamQuestion(this.qText, this.options, this.correctIndex);
}

class _A320ExamWidgetState extends State<A320ExamWidget>
    with TickerProviderStateMixin {
  // --- 111 Questions Data (Exact Original Questions, Options & Answers) ---
  final List<_FullExamQuestion> allQuestions = [
    _FullExamQuestion(
        "1) Conditioned air is distributed to:",
        [
          "Cockpit, cargo bays and cabin",
          "Cockpit, fwd and aft cabins",
          "Cockpit, avionics bay and cabin",
          "Cockpit, cabin and holds 1 and 2 only"
        ],
        1),
    _FullExamQuestion(
        "2) Hot air fault light illuminates on the air conditioning panel:",
        [
          "The hot air press. reg. valve opens and the trim air valves close.",
          "The hot air press. reg. valve closes and the trim air valves open.",
          "The hot air press. reg. valve closes and the trim air valves close.",
          "The hot air press. reg. valve opens and the trim air valves open."
        ],
        2),
    _FullExamQuestion(
        "3) Does the trim air provide the warm air or the cold air to the air conditioning system?",
        ["Cold air", "Warm air"],
        1),
    _FullExamQuestion(
        "4) In case of zone controller primary and secondary channel failure, what temperatures are maintained by pack one and pack two?",
        [
          "15 deg.C both",
          "25 deg.C both",
          "20 deg.C for pack one and 10 deg.C for pack two",
          "24 deg.C for pack one and 15 deg.C for pack two"
        ],
        2),
    _FullExamQuestion(
        "5) In normal flight in closed circuit configuration, the avionics ventilation system controls the temperature of the cooling air by:",
        [
          "Adding air conditioned air to the flow",
          "Extracting air overboard",
          "Adding avionics bay air",
          "Passing air through a skin heat exchanger."
        ],
        3),
    _FullExamQuestion(
        "6) To enable Ram air to the mixer unit, The Ram air switch should be used:",
        [
          "At any time",
          "Only when differential pressure is less than 1 psi.",
          "When pressure is greater than 1 psi diff.",
          "Only after outflow valve is fully opened."
        ],
        1),
    _FullExamQuestion(
        "7) Pack controller, primary channel failure.",
        [
          "The secondary computer operates as a backup mode and regulation is not optimized",
          "The secondary computer takes over (all functions as normal)",
          "Pack is lost",
          "Pack outlet temperature is controlled at 15 deg.C"
        ],
        0),
    _FullExamQuestion(
        "8) Pack controller, secondary channel failure",
        [
          "No effect on pack regulation backup mode is lost",
          "Pack is lost",
          "No effect (all modes still available)",
          "Pack outlet temperature is controlled at 15 deg.C"
        ],
        0),
    _FullExamQuestion(
        "9) Pack controller, primary and secondary channel failure",
        [
          "Pack outlet temperature is controlled to between 5 and 30 deg C by the anti-ice valve",
          "The pack is closed",
          "The packs deliver a fixed temperature of 20 deg.C"
        ],
        0),
    _FullExamQuestion(
        "10) Hot air press. reg. valve failed open:",
        [
          "Optimized regulation is lost",
          "The temperature stays at the value selected",
          "No effect",
          "Cabin temperature will be controlled at the upper limit 30 deg.C"
        ],
        2),
    _FullExamQuestion(
        "11) Bleed air supplied from the APU (APU bleed valve open), the pack flow is automatically selected:",
        ["High", "Normal", "Low", "Econ. Flow"],
        0),
    _FullExamQuestion(
        "12) Trim air valve, each one optimizes the temperature by:",
        [
          "Adding hot air",
          "Adding fresh air",
          "Modulating of pack flow",
          "Adding recirculated air"
        ],
        0),
    _FullExamQuestion(
        "13) Hot air pressure regulating valve:",
        [
          "Regulates the pressure of hot air tapped upstream of the packs",
          "Is spring loaded open in the absence of air",
          "Opens automatically in case of duct overheat",
          "Opens automatically if the cabin trim air valve fails"
        ],
        0),
    _FullExamQuestion(
        "14) Pack flow control valve:",
        [
          "Is pneumatically operated and electrically controlled",
          "Electrically operated and pneumatically controlled",
          "Opens automatically during engine starting",
          "Is spring loaded to open."
        ],
        0),
    _FullExamQuestion(
        "15) Engine flow demand, when the heating or cooling demand in one zone cannot be satisfied:",
        [
          "The minimum idle must be increased manually",
          "The minimum idle is increased automatically",
          "In any case, flight idle is sufficient",
          "The APU must be used to supply additional air."
        ],
        1),
    _FullExamQuestion("16) What is the Norm.Max. cabin altitude?",
        ["8,000 ft", "9,550 ft +/- 350 ft", "14,000 ft", "800 ft"], 0),
    _FullExamQuestion(
        "17) What is the Max. negative Diff. pressure for the cabin?",
        ["0 psi.", "1 psi.", "2 psi.", "8.6 psi."],
        1),
    _FullExamQuestion(
        "18) It is permissible to use simultaneously packs and Lp ground unit during long stops in a hot airfield",
        [
          "Yes",
          "No",
          "Yes, if external temperature is greater than 50 deg.C",
          "Yes, provided the airflow supplied by the ground cart is less than 1.2 kg/s"
        ],
        1),
    _FullExamQuestion(
        "19) What are the different sources of air for air conditioning and pressurization?",
        [
          "Engine bleed air and recirculated air (only on ground)",
          "Engine bleed air and recirculated air.",
          "Engine bleed air and recirculated air, or if selected, APU bleed air and recirculated air.",
          "Engine bleed air only."
        ],
        2),
    _FullExamQuestion(
        "20) During the exterior preflight on a warm day, in what position would you expect to find the avionics ventilation system INLET and EXTRACT valves to be in?",
        [
          "Closed.",
          "Open.",
          "Closed or open regarding of the APU bleed valve.",
          "Closed or open"
        ],
        1),
    _FullExamQuestion(
        "21) What happens to the pack flow control valves during engine start?",
        [
          "They must be selected off.",
          "They must be selected off on cold days only.",
          "They must be selected off on hot days only.",
          "They automatically close."
        ],
        3),
    _FullExamQuestion(
        "22) The temperature of each aircraft zone is optimized by means of:",
        [
          "A HOT AIR valve.",
          "A ZONE control valve.",
          "A PACK FLOW VALVE.",
          "A TRIM AIR valve."
        ],
        3),
    _FullExamQuestion(
        "23) When does normal pressurization occur?",
        [
          "After second engine start.",
          "Pressurization occurs during taxi",
          "Pressurization occurs during the takeoff roll.",
          "After rotation."
        ],
        2),
    _FullExamQuestion(
        "24) When does normal depressurization occur?",
        [
          "100 feet AGL above touchdown.",
          "It is complete 1 minute after touchdown.",
          "After flap retraction.",
          "On landing touchdown"
        ],
        1),
    _FullExamQuestion(
        "25) Under what conditions should the pack flow controller be set to LO?",
        [
          "With a low passenger load to reduce bleed air demand and improve fuel efficiency.",
          "With a low passenger load to increase cabin temperature",
          "With a high passenger load to reduce cabin temperature",
          "In cold conditions to achieve a higher cabin temperature range."
        ],
        0),
    _FullExamQuestion(
        "26) Which statement is correct regarding illumination of the amber AFT ISOL VALVE fault light?",
        [
          "Automatically closes the aft cargo compartment isolation valves.",
          "Means that either the inlet or outlet isolation valve(s) disagrees with the switch position.",
          "Indicates that the extract fan has stopped.",
          "All of the above."
        ],
        1),
    _FullExamQuestion(
        "27) Pressurization controllers receive inputs from:",
        [
          "LGCIU, ADIRU, FMGS, and EIU.",
          "LGCIU's and the MCDU.",
          "LGCIU's and pitot static sources.",
          "MCDU and LGCIU's."
        ],
        0),
    _FullExamQuestion(
        "28) What computers control the cabin and cockpit conditioned air?",
        [
          "Two zone controllers that pass information and requests to two pack controllers.",
          "Two pack controllers that pass information and requests to three zone controllers.",
          "Three zone controllers that pass information and instructions to two pack controllers for three zones.",
          "One zone controller that passes information and instructions to two pack controllers for three zones."
        ],
        3),
    _FullExamQuestion(
        "29) When would you select RAM AIR ON?",
        [
          "If additional cooling is required on the ground.",
          "Dual pack failure or smoke removal.",
          "When pack temperatures are too high.",
          "When there is smoke in the cabin."
        ],
        1),
    _FullExamQuestion(
        "30) What happens when a temperature selector rotary knob is adjusted?",
        [
          "A signal is sent to the zone controller requesting a different temperature.",
          "Nothing as there is no relationship between a temperature selector knob and the trim air valve.",
          "The associated trim air valve immediately moves to a different position."
        ],
        0),
    _FullExamQuestion(
        "31) With APU BLEED ON and engine BLEED switches ON with engines running, what is the position of the engine bleed valves?",
        ["Closed", "Open", "Depends on the crossbleed selector"],
        0),
    _FullExamQuestion(
        "32) Pressurization is normally automatic. Can you interfere with it?",
        [
          "Yes, CABIN PRESS MODE SEL to OVERRIDE and MAN V/S CTL toggle switch.",
          "Yes, manually set landing elevation using the LND ELEV AUTO selector.",
          "Both are correct."
        ],
        0),
    _FullExamQuestion(
        "33) Under what conditions should the pack flow controller be set to HI?",
        [
          "In cold conditions to achieve a higher cabin temperature range.",
          "With a low passenger load to increase cabin air flow.",
          "With a high passenger load in hot conditions in order to help reduce the cabin temperature."
        ],
        2),
    _FullExamQuestion(
        "34) What is the function of the ram air valve?",
        [
          "Ventilation while on the ground.",
          "Emergency smoke removal and ventilation in the event of dual pack failure.",
          "Avionics cooling.",
          "Cargo ventilation & avionics cooling."
        ],
        1),
    _FullExamQuestion(
        "35) Placing the EXTRACT push button to override:",
        [
          "De-energizes the extract fan",
          "Places the avionics ventilation system in the closed configuration.",
          "Insures the extract fan will continue to be energized.",
          "Places the avionics ventilation system in the open configuration."
        ],
        2),
    _FullExamQuestion(
        "36) The Ram Air valve:",
        [
          "Should be opened for increased ventilation while on the ground.",
          "Will open automatically after engine start.",
          "Should be opened for increased ventilation while in flight.",
          "Must be manually activated."
        ],
        3),
    _FullExamQuestion(
        "37) What limitation is associated with the ram air valve?",
        [
          "Do not open if cabin pressure is greater than 1 psi.",
          "Only open while on the ground.",
          "Will not open if the DITCHING switch is off.",
          "Operation is automatic."
        ],
        0),
    _FullExamQuestion(
        "38) With the pressurization system in the automatic mode, which valves are closed when the ditching push button is selected on?",
        [
          "All valves below the water line.",
          "APU inlet.",
          "The engine bleed valves.",
          "Only the avionics cooling valves."
        ],
        0),
    _FullExamQuestion(
        "39) What is the maximum negative differential pressure for the cabin?",
        ["0 psi.", "1 psi.", "2 psi.", "3 psi."],
        1),
    _FullExamQuestion(
        "40) The HOT AIR valve push button controls:",
        [
          "The trim air valve.",
          "The hot air manifold.",
          "The engine bleed valves.",
          "The pack flow control valves."
        ],
        0),
    _FullExamQuestion(
        "41) Both pressurization auto controllers are set by the active flight plan loaded in the MCDU. The QNH entry on the MCDU Approach Performance page refines the depressurization schedule for the landing.",
        ["True.", "False."],
        0),
    _FullExamQuestion(
        "42) Aft cargo indications may be found on which ECAM page(s)?",
        [
          "Only the ECAM cruise page.",
          "Only the BLEED page.",
          "Only the CAB PRESS page.",
          "The ECAM cruise page and the COND page."
        ],
        3),
    _FullExamQuestion(
        "43) Avionics ventilation system indications may be found on which ECAM page(s)?",
        [
          "Only the BLEED page.",
          "Only the CAB PRESS page.",
          "The in-flight ECAM cruise page.",
          "The in-flight ECAM cruise page and the CAB PRESS pages."
        ],
        1),
    _FullExamQuestion(
        "44) When APU is supplying the packs, the pack controller sends a demand signal to increase airflow when a zone temperature cannot be satisfied. This signal is sent to the:",
        [
          "Ram Air Inlet Flap.",
          "APU ECB.",
          "Pack Outflow Control Valve.",
          "Engine interface units EIU's"
        ],
        1),
    _FullExamQuestion(
        "45) In case of zone controller primary and secondary channel failure, what temperatures are maintained by Packs 1 and 2?",
        [
          "15 deg.C for both.",
          "25 deg.C both.",
          "20 deg.C for Pack one and 10 deg C for Pack two",
          "24 deg.C for Pack one and 15 deg.C for Pack two."
        ],
        2),
    _FullExamQuestion(
        "46) The PACK FLOW controller is set to NORM and yet the ECAM display shows PACK FLOW to be high. How is this possible?",
        [
          "As the engines are not running the PACK FLOW indicators are at the position they were selected to at the last shut down.",
          "As no bleed air is flowing the PACK FLOW valves are spring loaded to the fully open position.",
          "HI flow is automatically selected regardless of PACK FLOW selector position because air is only being supplied by the APU.",
          "With cold outside air conditions the PACK FLOW is automatically increased to help increase the cabin temperature."
        ],
        2),
    _FullExamQuestion(
        "47) When would you select PACK FLOW to HI?",
        [
          "Smoke removal or hot/humid conditions.",
          "When passengers are complaining it is too cold.",
          "Above FL 350.",
          "Above FL 250"
        ],
        0),
    _FullExamQuestion(
        "48) Which of the following statements is correct concerning conditioned air?",
        [
          "Conditioned air and trim air are mixed then distributed to each zone.",
          "Recirculated air, conditioned air and hot trim air are mixed then distributed to each zone.",
          "Hot trim air is added to the mixing unit before distribution to each zone.",
          "Recirculating fans draw cabin air to a mixing unit where conditioned air is added."
        ],
        3),
    _FullExamQuestion(
        "49) How many temperature selectors are there on the A320? How many temperature zones are there?",
        [
          "Three rotary temperature selectors and one zone.",
          "Three rotary temperature selectors, one each for the cockpit zone, the forward cabin zone, and the aft cabin zone.",
          "Two rotary temperature selectors, one for the cockpit and first class zone and one for the aft cabin zone.",
          "Four rotary temperature selectors and four zones."
        ],
        1),
    _FullExamQuestion("50) The temperature selectors are located in:",
        ["The cockpit", "The cabin", "Both", "Only on the CIDS panel"], 0),
    _FullExamQuestion(
        "51) During normal flight, the avionics ventilation system controls the temperature of the cooling air by:",
        [
          "Adding air conditioned air to the flow.",
          "Extracting air over board.",
          "Adding an avionics bay air.",
          "Passing air through a skin heat exchanger."
        ],
        3),
    _FullExamQuestion(
        "52) Placing the avionics ventilation system in the smoke configuration:",
        [
          "Opens the #1 GLC.",
          "Opens the cargo under-floor valve.",
          "Opens the #2 GLC.",
          "De-energizes the blower fan, extract fan runs, and opens the air conditioning extract valves."
        ],
        3),
    _FullExamQuestion(
        "53) How can you change controllers during flight?",
        [
          "Cycle the LDG ELEV AUTO knob out of the AUTO position then back to AUTO.",
          "Cycle the CABIN PRESS MODE SEL pushbutton to the MAN position then back to AUTO.",
          "Cycle the cabin pressurization MAN V/S CTL switch"
        ],
        1),
    _FullExamQuestion(
        "54) Hot air \"FAULT\" light illuminates on the air conditioning panel.",
        [
          "The hot air press reg. valve opens and the trim air valves close.",
          "The hot air press reg. valve closes and the trim air valves open.",
          "The hot air press reg. valve closes and the trim air valves close."
        ],
        2),
    _FullExamQuestion(
        "55) How many trim air valves are there?",
        [
          "One trim air valve.",
          "Three: one each for the cockpit zone, the forward cabin zone, and the aft cabin zone.",
          "Two: one for the cockpit and first class zone, and one for the cabin zone.",
          "Four: one each for the cockpit zone, the first class zone, and two for the aft zone."
        ],
        1),
    _FullExamQuestion(
        "56) What position do the pack valves go to in the event of a loss of the bleed system pressure?",
        [
          "They remain in their last position.",
          "Full open.",
          "Mid position.",
          "Closed."
        ],
        3),
    _FullExamQuestion(
        "57) The RAM AIR switch should be used:",
        [
          "At any time.",
          "Only when differential pressure is less than 1 psi.",
          "When differential pressure is more than 1 psi.",
          "Only after outflow valve is fully opened."
        ],
        1),
    _FullExamQuestion(
        "58) What is the function of the Pack Flow selector?",
        [
          "Allows the pilot to increase pack flow but will not allow a manual decrease in flow if needed by the aircraft demands.",
          "Always allows high flow regardless of switch position when the APU is used for air conditioning.",
          "Both are correct."
        ],
        2),
    _FullExamQuestion(
        "59) Which configuration is the avionics ventilation system in while airborne with no abnormals present?",
        ["Open.", "Smoke.", "Fire.", "Closed."],
        3),
    _FullExamQuestion(
        "60) What is the maximum altitude associated with the pressurization system?",
        ["39,100 feet", "39,500 feet", "41,000 feet", "41,100 feet"],
        0),
    _FullExamQuestion(
        "61) Trim air valves are controlled by:",
        [
          "The zone controller.",
          "Anti-ice valve.",
          "Hot air pressure regulating valve.",
          "The pack controller"
        ],
        0),
    _FullExamQuestion(
        "62) Which statement is TRUE concerning the cargo compartment ventilation?",
        [
          "Both cargo compartments are pressurized and heated using both cabin air and hot trim air.",
          "Recirculated air, conditioned air, and hot trim air are mixed then distributed to each cargo compartment.",
          "Only the aft cargo compartment is heated and ventilated. Cabin ambient air is mixed with hot trim air and drawn through isolation valves by extraction fans."
        ],
        2),
    _FullExamQuestion(
        "63) The APU BLEED FAULT indicates that the main APU controller is in fault.",
        ["True.", "False."],
        1),
    _FullExamQuestion(
        "64) Aft cargo ventilation is controlled by:",
        [
          "The aft cargo rotary selector knob.",
          "The cargo ventilation controller.",
          "The zone controller and the SDCU.",
          "The cargo ventilation controller and the aft cargo rotary selector knob."
        ],
        1),
    _FullExamQuestion(
        "65) The vent fan runs any time there is a normal ships power and the isolation valves are open.",
        ["True.", "False."],
        0),
    _FullExamQuestion(
        "66) The cabin zone temperature sensors are ventilated by the air extracted by the lavatory and galley fans.",
        ["True.", "False."],
        0),
    _FullExamQuestion(
        "67) Placing the BLOWER push button to override:",
        [
          "Insures the blower fan will continue to run.",
          "Places the avionics ventilation system in the open configuration",
          "De-energizes the blower fan.",
          "Places the avionics ventilation system in the closed configuration."
        ],
        2),
    _FullExamQuestion(
        "68) Pressurization indications are found on which ECAM page(s)?",
        [
          "BLEED page.",
          "Only on the CAB PRESS page.",
          "The in-flight ECAM cruise page and the CAB PRESS page.",
          "On the CAB PRESS & BLEED pages."
        ],
        2),
    _FullExamQuestion(
        "69) How many outflow valves are there?",
        [
          "One valve with one door",
          "One valve with two doors.",
          "Two valves with only one door visible.",
          "Two valves (one main + one back-up) with only two doors visible."
        ],
        1),
    _FullExamQuestion("70) At what cabin altitude do you get an ECAM warning?",
        ["8,800 feet.", "9,000 feet", "9,550 feet", "14,000 feet."], 2),
    _FullExamQuestion(
        "71) When the pack flow control knob is positioned to HI, air flow is:",
        [
          "80% of normal rate.",
          "100% of normal rate.",
          "120% of normal rate.",
          "150% of normal rate."
        ],
        2),
    _FullExamQuestion(
        "72) If you select a position other than the AUTO detent on the LDG ELEV AUTO selector, how can you see the actual landing elevation value?",
        [
          "On the ECAM CRUISE",
          "On the PRESS page",
          "On the ECAM CRUISE or the PRESS page."
        ],
        2),
    _FullExamQuestion(
        "73) What will cause the ENG BLEED fault light to come on?",
        [
          "Overpressure (downstream of bleed valve)",
          "Bleed overheat",
          "Wing or engine leak on associated side.",
          "All of above."
        ],
        3),
    _FullExamQuestion(
        "74) What does the CARGO HEAT HOT AIR FAULT light indicate?",
        [
          "A duct overheat is detected.",
          "The Aft Cargo Pressure Regulating valve closes.",
          "The system will reset if the ISOL VALVE switch is ON.",
          "All of above."
        ],
        3),
    _FullExamQuestion(
        "75) During Ground function operation, the outflow valve is:",
        [
          "Fully open.",
          "Fully closed.",
          "Positioned according to FMGS demands."
        ],
        0),
    _FullExamQuestion(
        "76) The outflow valve is powered by:",
        [
          "One of two electric motors.",
          "One of three electric motors.",
          "Three mechanically linked electric motors."
        ],
        1),
    _FullExamQuestion(
        "77) The purpose of the safety valve is to avoid:",
        [
          "Excessive positive pressure differential.",
          "Excessive negative differential.",
          "Both are correct."
        ],
        2),
    _FullExamQuestion(
        "78) When landing elevation is set to AUTO, the landing elevation is sent to the controller from:",
        ["FMGS.", "FCU.", "ADIRS.", "Captain baro ref."],
        0),
    _FullExamQuestion(
        "79) The mixing unit is connected to:",
        [
          "Packs, cabin air, emergency ram air inlet and Lp ground connector",
          "Packs, emergency ram air inlet and Lp ground connector",
          "Packs and cabin air",
          "Pack 1 and pack 2 only."
        ],
        0),
    _FullExamQuestion(
        "80) Once set to \"ON\" the air conditioning packs operate:",
        [
          "Automatically and independently of each other",
          "Normally, but the output of one affects the other",
          "Automatically, pack one as a master, pack two as a slave",
          "Automatically, pack two as a master, pack one as a slave."
        ],
        0),
    _FullExamQuestion(
        "81) Emergency ram air inlet. When set to \"ON\" the ram air valve will open and supply airflow:",
        [
          "In any case",
          "Diff. press < 1 psi, and ditching not selected",
          "Provided ditching is not selected",
          "Provided ditching is selected."
        ],
        1),
    _FullExamQuestion(
        "82) Cond. Zone regulator fault (primary channel failed):",
        [
          "Cabin zone is at fixed temperature",
          "Packs are at fixed temperature",
          "Secondary channel operates as back up and operation is as normal",
          "The packs deliver a fixed temperature. 20 deg.C for pack one and 10 deg.C for pack two"
        ],
        0),
    _FullExamQuestion(
        "83) Temperature control is automatic and is regulated by:",
        [
          "Zone controllers",
          "Pack 1 and 2 controllers",
          "Zone controllers, pack 1 and 2 controllers",
          "The pack flow control valves only."
        ],
        2),
    _FullExamQuestion(
        "84) If a pack controller fails (primary and secondary channel failure), the pack outlet air temperature is controlled by:",
        [
          "Ram Air Valve",
          "Hot air pressure regulating valve",
          "Anti-ice valve",
          "Trim air valve."
        ],
        2),
    _FullExamQuestion(
        "85) The zone controller optimizes temperature by action on:",
        [
          "Pack anti-ice valve",
          "Trim air valve",
          "Pack flow control valve",
          "Hot air pressure regulating valve"
        ],
        1),
    _FullExamQuestion(
        "86) When using APU bleed to supply the packs, with the pack flow selector at LO, the pack airflow is:",
        ["80% of normal", "Normal", "120% of normal", "110% of normal"],
        2),
    _FullExamQuestion(
        "87) The pack flow control valve closed automatically in case of:",
        [
          "Pack overheat, engine starting, or operation of the fire or ditching push button",
          "Bleed valve failure, pack outlet pressure increase",
          "Trim air valve failure",
          "All of the above."
        ],
        3),
    _FullExamQuestion(
        "88) In case of trim air system fault (zone controller primary channel failure), the secondary channel of the zone controller regulated the zone temperature at:",
        ["14 deg.C", "24 deg.C", "15 deg.C", "10 deg.C"],
        1),
    _FullExamQuestion(
        "89) In case of total zone controller failure:",
        [
          "Hot air and trim air valves open and packs deliver air at a fixed temperature (15 deg.C pack 1 and 10 deg.pack2)",
          "Hot air and trim air valves close and packs deliver air at a fixed temperature (15 deg.C pack 1 and 10 deg.pack2)",
          "Hot air and trim air valves close and packs deliver air at a fixed temperature (20 deg.C pack 1 and 10 deg.pack2)",
          "Hot air and trim air valves open and packs deliver air at a fixed temperature (20 deg.C pack 1 and 10 deg.pack2)"
        ],
        2),
    _FullExamQuestion(
        "90) During landing run, Ram Air Inlet flaps open when speed is less than:",
        [
          "77 kts (after 30 seconds delay)",
          "70 kts (after 1 minute delay)",
          "70 kts (after 20 seconds delay)",
          "85 kts (after 20 seconds delay)"
        ],
        2),
    _FullExamQuestion(
        "91) The ditching switch when selected sends a closure signal to:",
        [
          "Outflow valve",
          "Ram air inlet and ventilation extract valves",
          "The pack flow control valves",
          "All of the above"
        ],
        3),
    _FullExamQuestion(
        "92) In flight with pressure controller 1 in use, if it fails:",
        [
          "You have to use the manual control",
          "Transfers automatically to controller 2",
          "You have to select manually controller 2",
          "You have to set the landing elevation."
        ],
        1),
    _FullExamQuestion(
        "93) In normal operation, pressurization is:",
        [
          "Fully automatic",
          "Manually controlled",
          "Automatic, but landing elevation must be manually set",
          "remaining automatic only with CPC 1 is in use."
        ],
        0),
    _FullExamQuestion(
        "94) During ground function operation, the outflow valve is:",
        [
          "Fully open",
          "Fully closed",
          "Positioned accordingly to FMGS demands",
          "Operating in abort mode"
        ],
        0),
    _FullExamQuestion(
        "95) To see the operation of the outflow valve, it is necessary to call ECAM:",
        ["Cond page", "Bleed page", "Press page", "Vent page"],
        2),
    _FullExamQuestion(
        "96) Two identical, independent, automatic digital pressurization controllers are used for system control:",
        [
          "One controller active, one in standby",
          "Both controllers monitored by FMGC",
          "No controller for climb phase and No.2 controller in cruise and descent",
          "No.1 controller for climb and No.2 for descent"
        ],
        0),
    _FullExamQuestion(
        "97) Which controller generates excess cabin altitude and pressure signals for ECAM indication in manual mode:",
        ["Both", "No.1", "No2", "Neither"],
        1),
    _FullExamQuestion("98) The safety valves are operated:",
        ["Electrically", "Hydraulically", "Pneumatically", "By the FMGC"], 2),
    _FullExamQuestion(
        "99) The purpose of the safety valves is to avoid:",
        [
          "Excessive positive differential pressure",
          "Excessive positive differential pressure",
          "All of the above"
        ],
        2),
    _FullExamQuestion(
        "100) When mode selector is selected to manual, the outflow valve is controlled by signals sent via controller 1 or 2",
        ["True", "False"],
        0),
    _FullExamQuestion(
        "101) On ECAM Cab. press page, the outflow valve indicator changes to amber if:",
        [
          "It is fully closed",
          "It is fully open on the ground",
          "It is fully open in flight",
          "It is not fully open on the ground"
        ],
        2),
    _FullExamQuestion(
        "102) On ECAM Cab. press page, the safety valve indication changes to amber if:",
        [
          "Both safety valves are fully open",
          "Both safety valves do not open",
          "Both safety valves are fully closed",
          "One safety valve is open"
        ],
        3),
    _FullExamQuestion(
        "103) On ECAM Cab. press page, the cabin altitude indication changes to red when cabin altitude is:",
        ["> 14,000 ft", "> 12,500 ft", "> 10,000 ft", "> 9,550 ft"],
        3),
    _FullExamQuestion(
        "104) Following a system 1 fault:",
        [
          "Master caution is activated and ECAM actions must be taken by the crew",
          "The crew manually operates the system",
          "System 2 must be selected by the crew",
          "System 2 takes over automatically without any crew action"
        ],
        3),
    _FullExamQuestion("105) The pressure safety valve opens at:",
        ["8.06 psi", "8.6 psi", "9.0 psi", "7.0 psi"], 1),
    _FullExamQuestion(
        "106) After the engine start, the Pack Flow Control Valves automatically open, however on the ground, reopening of the valves is delayed for ____ after the first engine start.",
        ["30 seconds", "45 seconds", "50 seconds", "60 seconds"],
        0),
    _FullExamQuestion(
        "107) The Ram Air Inlet Flaps remain open during takeoff and landing to allow extra airflow during high power situations.",
        ["True", "False"],
        1),
    _FullExamQuestion(
        "108) The temperature of the air that exits the compressor section is displayed above the Pack Flow. It normally displays green, but displays amber for temperatures over:",
        ["180 deg.C", "200 deg.C", "230 deg.C", "250 deg.C"],
        2),
    _FullExamQuestion(
        "109) The trim air valves are _____ controlled by the zone controller",
        [
          "Electrically",
          "Pneumatically",
          "Hydraulically",
          "None of the above!"
        ],
        0),
    _FullExamQuestion(
        "110) The avionics ventilation system is not capable of using external air to provide cooling airflow",
        ["True", "False"],
        1),
    _FullExamQuestion(
        "111) During flight below _____, the Ram Air Valve can provide an emergency source of conditioned air during non-pressurized flight.",
        ["5,000 feet", "8,000 feet", "10,000 feet", "12,500 feet"],
        2),
  ];

  // --- State Variables ---
  String mode = "MENU"; // MENU, STUDY, EXAM, RESULTS, REVIEW_WRONG
  int currentIndex = 0;

  Map<int, int> examSelectedAnswers = {};
  Map<int, Set<int>> studySelectedAnswers = {};
  Set<int> markedForReview = {};

  // Exam Mode Specific (111 questions * 1.5 minutes = 166.5 minutes = 9990 seconds)
  int examDurationSeconds = 9990;
  int timeLeft = 9990;
  Timer? _timer;

  List<_FullExamQuestion> activeQuestions = [];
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
    List<_FullExamQuestion> wrongQuestions = [];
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
          title: 'A320 Full Exam',
          subtitle: 'AIR COND / PRESS / VENT • ATA 21',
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
                                Icons.workspace_premium_rounded,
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
                          'Air Cond / Press / Vent',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Air conditioning packs, zone & trim air controllers, avionics ventilation, cabin pressurization & outflow valves.',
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
                              '166.5 Min Exam',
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
                        badge: 'TIMED ASSESSMENT • 166.5 MIN',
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
          subtitle: 'AIRBUS A320 • FULL EXAM',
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
                            ? 'Great command of A320 Air Cond / Press / Vent'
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
                        'Back to Exam Menu',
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
    _FullExamQuestion currentQ = activeQuestions[currentIndex];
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
          subtitle: 'AIRBUS A320 • FULL EXAM',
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
