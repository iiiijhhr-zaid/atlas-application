import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  List<int> selectedAnswers = [];
  bool isFinished = false;

  // ===== كل الأسئلة =====
  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Inspection is used to assess:',
      'options': ['Skin color', 'Skin temperature', 'Bowel movement', 'Internal organ size'],
      'answer': 0,
    },
    {
      'question': 'The safest solution to be administered with blood is:',
      'options': ['Normal saline', 'Glucose water', 'Sterile water', 'Hydrogen peroxide'],
      'answer': 0,
    },
    {
      'question': 'The core body temperature is:',
      'options': [
        'The temperature of deep tissues',
        'The temperature of the skin',
        'The temperature of the body surface',
        'It is affected by the environment'
      ],
      'answer': 0,
    },
    {
      'question': 'One of the following is NOT a safety measure during sleep for hospitalized patients:',
      'options': [
        'Using night lights',
        'Placing beds in high position',
        'Keeping side rails elevated',
        'Keeping call lights within reach'
      ],
      'answer': 1,
    },
    {
      'question': 'The type of bed making mostly performed for ICU patients:',
      'options': ['Occupied bed', 'Surgical bed', 'Unoccupied bed', 'Closed unoccupied bed'],
      'answer': 0,
    },
    {
      'question': 'A stethoscope is used during which physical examination technique:',
      'options': ['Inspection', 'Percussion', 'Auscultation', 'Palpation'],
      'answer': 2,
    },
    {
      'question': 'Best time to collect urine for routine urinalysis and C&S:',
      'options': ['Early morning', 'Midnight', 'Late afternoon', 'Before breakfast'],
      'answer': 0,
    },
    {
      'question': 'The systematic problem-solving approach in nursing care is:',
      'options': ['Nursing care plan', 'Nursing process', 'Nurse practice act', 'Nursing method'],
      'answer': 1,
    },
    {
      'question': 'The nurse must inform the patient about vital signs EXCEPT:',
      'options': ['Temperature', 'Respiration', 'Blood pressure', 'Pulse'],
      'answer': 1,
    },
    {
      'question': 'NOT an appropriate nursing intervention for pressure ulcer:',
      'options': [
        'Clean ulcer daily',
        'Change position every 2 hours',
        'Maximize pressure on ulcer',
        'Use pressure-relieving device'
      ],
      'answer': 2,
    },
    {
      'question': 'The most non-invasive and safest method to measure body temperature:',
      'options': ['Rectal', 'Oral', 'Axillary', 'Tympanic'],
      'answer': 2,
    },
    {
      'question': 'Incorrect statement about chief complaint:',
      'options': [
        'History of present illness',
        'Reason for admission',
        'Patient’s own words',
        'Includes time of symptom onset'
      ],
      'answer': 0,
    },
    {
      'question': 'Subjective data example:',
      'options': ['High temperature', 'Low blood pressure', 'Feeling uncomfortable', 'Skin rash'],
      'answer': 2,
    },
    {
      'question': 'Bluish discoloration of skin is:',
      'options': ['Jaundice', 'Cyanosis', 'Erythema', 'Edema'],
      'answer': 1,
    },
    {
      'question': 'Systematic and rational method of nursing care:',
      'options': ['Critical thinking', 'Nursing process', 'Assessment', 'Planning'],
      'answer': 1,
    },
    {
      'question': 'Earliest sign of postoperative bleeding:',
      'options': ['Fever', 'Hypertension', 'Tachycardia', 'Bradycardia'],
      'answer': 2,
    },
    {
      'question': 'First nursing action during drug reaction:',
      'options': ['Stop medication', 'Give antihistamine', 'Give corticosteroids', 'Call physician'],
      'answer': 0,
    },
    {
      'question': 'Medication stopped 2 weeks before surgery:',
      'options': ['Antidysrhythmic', 'Antifungal', 'Antidiabetic', 'Antiplatelet'],
      'answer': 3,
    },
    {
      'question': 'Best pulse site for infant under 1 year:',
      'options': ['Carotid', 'Popliteal', 'Brachial', 'Radial'],
      'answer': 2,
    },
    {
      'question': 'Best pulse site during CPR in 5-year-old:',
      'options': ['Radial', 'Carotid', 'Femoral', 'Brachial'],
      'answer': 1,
    },
    {
    'question': 'CPR compressions per minute for adult:',
    'options': ['50', '60', '80', '100'],
    'answer': 3,
  },
    {
    'question': 'Normal respiratory rate for adult is:',
    'options': ['8–10', '12–20', '22–30', '30–40'],
    'answer': 1,
  },
  {
    'question': 'Normal pulse rate for adult is:',
    'options': ['40–60', '60–100', '100–120', '120–140'],
    'answer': 1,
  },
  {
    'question': 'Which position is best for a patient with dyspnea?',
    'options': [
      'Supine',
      'Prone',
      'Semi-Fowler',
      'Trendelenburg'
    ],
    'answer': 2,
  },
  {
    'question': 'The best site to measure temperature in unconscious patient:',
    'options': ['Oral', 'Axillary', 'Rectal', 'Tympanic'],
    'answer': 2,
  },
  {
    'question': 'First step of nursing process:',
    'options': ['Diagnosis', 'Assessment', 'Planning', 'Implementation'],
    'answer': 1,
  },
  {
    'question': 'Which is an objective data?',
    'options': [
      'Pain',
      'Nausea',
      'Blood pressure 140/90',
      'Dizziness'
    ],
    'answer': 2,
  },
  {
    'question': 'Proper angle for IM injection in adults:',
    'options': ['15°', '30°', '45°', '90°'],
    'answer': 3,
  },
  {
    'question': 'The largest muscle used for IM injection:',
    'options': ['Deltoid', 'Gluteus maximus', 'Vastus lateralis', 'Biceps'],
    'answer': 1,
  },
  {
    'question': 'To prevent aspiration during feeding, the nurse should:',
    'options': [
      'Place patient flat',
      'Feed rapidly',
      'Elevate head of bed',
      'Give large bolus'
    ],
    'answer': 2,
  },
  {
    'question': 'Normal urine output per hour in adult:',
    'options': ['10 ml', '20 ml', '30 ml', '50 ml'],
    'answer': 2,
  },
  {
    'question': 'Which vital sign is most affected by fever?',
    'options': [
      'Blood pressure',
      'Pulse',
      'Respiratory rate',
      'Temperature'
    ],
    'answer': 1,
  },
  {
    'question': 'A patient complaint of pain is considered:',
    'options': [
      'Objective data',
      'Subjective data',
      'Diagnostic data',
      'Evaluative data'
    ],
    'answer': 1,
  },
  {
    'question': 'Which of the following prevents pressure ulcer?',
    'options': [
      'Frequent repositioning',
      'Massage reddened areas',
      'Tight linens',
      'Limited mobility'
    ],
    'answer': 0,
  },
  {
    'question': 'Best site for subcutaneous injection:',
    'options': ['Deltoid', 'Abdomen', 'Gluteus', 'Dorsogluteal'],
    'answer': 1,
  },
  {
    'question': 'Angle of subcutaneous injection:',
    'options': ['15°', '30°', '45°', '90°'],
    'answer': 2,
  },
  {
    'question': 'Which PPE is used first?',
    'options': ['Gloves', 'Gown', 'Mask', 'Goggles'],
    'answer': 1,
  },
  {
    'question': 'Which action breaks chain of infection?',
    'options': [
      'Wearing jewelry',
      'Hand washing',
      'Long nails',
      'Reusing gloves'
    ],
    'answer': 1,
  },
  {
    'question': 'Normal blood pH:',
    'options': ['6.8', '7.0', '7.35–7.45', '7.6'],
    'answer': 2,
  },
  {
    'question': 'Best indicator of adequate oxygenation:',
    'options': [
      'Respiratory rate',
      'Skin color',
      'Oxygen saturation',
      'Pulse'
    ],
    'answer': 2,
  },
  {
    'question': 'Position used for rectal examination:',
    'options': [
      'Supine',
      'Prone',
      'Sims position',
      'Lithotomy'
    ],
    'answer': 2,
  },
  {
    'question': 'Normal hemoglobin level for adult male:',
    'options': ['8–10 g/dl', '10–12 g/dl', '13–18 g/dl', '18–22 g/dl'],
    'answer': 2,
  },
  {
    'question': 'Normal hemoglobin level for adult female:',
    'options': ['8–10 g/dl', '10–12 g/dl', '12–16 g/dl', '16–20 g/dl'],
    'answer': 2,
  },
  {
    'question': 'The universal blood donor is:',
    'options': ['AB+', 'AB-', 'O+', 'O-'],
    'answer': 3,
  },
  {
    'question': 'The universal blood recipient is:',
    'options': ['O-', 'O+', 'AB-', 'AB+'],
    'answer': 3,
  },
  {
    'question': 'Normal fasting blood glucose:',
    'options': ['50–70 mg/dl', '70–110 mg/dl', '120–150 mg/dl', '150–200 mg/dl'],
    'answer': 1,
  },
  {
    'question': 'Sign of hypoglycemia:',
    'options': [
      'Dry skin',
      'Polyuria',
      'Cold sweating',
      'Weight gain'
    ],
    'answer': 2,
  },
  {
    'question': 'Which electrolyte is mainly responsible for nerve impulse?',
    'options': ['Potassium', 'Calcium', 'Sodium', 'Magnesium'],
    'answer': 2,
  },
  {
    'question': 'Which electrolyte imbalance causes muscle weakness?',
    'options': [
      'Hypernatremia',
      'Hypokalemia',
      'Hypercalcemia',
      'Hypermagnesemia'
    ],
    'answer': 1,
  },
  {
    'question': 'Normal potassium level:',
    'options': ['2–3 mEq/L', '3.5–5.0 mEq/L', '5.5–6.5 mEq/L', '6–7 mEq/L'],
    'answer': 1,
  },
  {
    'question': 'Normal sodium level:',
    'options': ['120–130 mEq/L', '130–140 mEq/L', '135–145 mEq/L', '145–155 mEq/L'],
    'answer': 2,
  },
  {
    'question': 'Which IV fluid is isotonic?',
    'options': [
      '0.9% Normal saline',
      '0.45% Normal saline',
      '3% Normal saline',
      'D5W after metabolism'
    ],
    'answer': 0,
  },
  {
    'question': 'Sign of fluid volume overload:',
    'options': [
      'Dry mucous membranes',
      'Hypotension',
      'Crackles in lungs',
      'Decreased urine output'
    ],
    'answer': 2,
  },
  {
    'question': 'Best indicator of dehydration:',
    'options': [
      'Skin color',
      'Urine specific gravity',
      'Blood pressure',
      'Heart rate'
    ],
    'answer': 1,
  },
  {
    'question': 'Which is a complication of immobility?',
    'options': [
      'Pressure ulcer',
      'Increased appetite',
      'Improved circulation',
      'Weight gain'
    ],
    'answer': 0,
  },
  {
    'question': 'Best way to prevent DVT in bedridden patient:',
    'options': [
      'Leg massage',
      'Early ambulation',
      'Restrict fluids',
      'Elevate head only'
    ],
    'answer': 1,
  },
  {
    'question': 'A sign of infection is:',
    'options': [
      'Bradycardia',
      'Hypothermia',
      'Leukocytosis',
      'Hypotension only'
    ],
    'answer': 2,
  },
  {
    'question': 'Which precaution is used for tuberculosis?',
    'options': [
      'Contact',
      'Droplet',
      'Airborne',
      'Standard only'
    ],
    'answer': 2,
  },
  {
    'question': 'Best mask for airborne isolation:',
    'options': ['Surgical mask', 'N95 respirator', 'Cloth mask', 'Face shield'],
    'answer': 1,
  },
  {
    'question': 'Proper disposal of used needles:',
    'options': [
      'Recap then discard',
      'Break needle',
      'Sharps container',
      'Plastic bag'
    ],
    'answer': 2,
  },
  {
    'question': 'Before giving medication, nurse should first:',
    'options': [
      'Check physician order',
      'Ask patient to swallow',
      'Prepare equipment',
      'Document administration'
    ],
    'answer': 0,
  },
  {
    'question': 'The six rights of medication administration include all EXCEPT:',
    'options': [
      'Right patient',
      'Right drug',
      'Right time',
      'Right diagnosis'
    ],
    'answer': 3,
  },
  {
    'question': 'Most common route for medication administration:',
    'options': [
      'Intravenous',
      'Intramuscular',
      'Oral',
      'Subcutaneous'
    ],
    'answer': 2,
  },
  {
    'question': 'Which needle gauge is smallest?',
    'options': ['18G', '20G', '22G', '25G'],
    'answer': 3,
  },
  {
    'question': 'Best site for IV cannulation in adults:',
    'options': [
      'Femoral vein',
      'Dorsal hand vein',
      'Jugular vein',
      'Subclavian vein'
    ],
    'answer': 1,
  },
  {
    'question': 'Sign of IV infiltration:',
    'options': [
      'Warmth',
      'Redness',
      'Swelling',
      'Burning pain'
    ],
    'answer': 2,
  },
  {
    'question': 'Best position for giving enema:',
    'options': [
      'Supine',
      'Prone',
      'Left lateral (Sims)',
      'High Fowler'
    ],
    'answer': 2,
  },
  {
    'question': 'Normal bowel sounds per minute:',
    'options': ['1–2', '5–30', '40–60', '60–80'],
    'answer': 1,
  },
  {
    'question': 'Which stool color indicates GI bleeding?',
    'options': [
      'Yellow',
      'Clay-colored',
      'Black tarry',
      'Green'
    ],
    'answer': 2,
  },
  {
    'question': 'Purpose of incentive spirometer:',
    'options': [
      'Decrease BP',
      'Improve lung expansion',
      'Increase heart rate',
      'Prevent aspiration'
    ],
    'answer': 1,
  },
  {
    'question': 'Best indicator of pain intensity:',
    'options': [
      'Vital signs',
      'Facial expression',
      'Patient self-report',
      'Behavior changes'
    ],
    'answer': 2,
  },
  {
    'question': 'Which is a non-pharmacological pain management?',
    'options': [
      'Analgesics',
      'Sedatives',
      'Relaxation techniques',
      'Opioids'
    ],
    'answer': 2,
  },
  {
    'question': 'Priority nursing diagnosis:',
    'options': [
      'Actual diagnosis',
      'Risk diagnosis',
      'Wellness diagnosis',
      'Possible diagnosis'
    ],
    'answer': 0,
  },
  {
    'question': 'First priority in emergency care:',
    'options': [
      'Disability',
      'Exposure',
      'Airway',
      'Circulation'
    ],
    'answer': 2,
  },
  {
    'question': 'Which condition requires isolation?',
    'options': [
      'Hypertension',
      'Diabetes mellitus',
      'Measles',
      'Anemia'
    ],
    'answer': 2,
  },
  {
    'question': 'Best way to prevent falls in hospitalized patients:',
    'options': [
      'Raise bed height',
      'Use restraints',
      'Keep bed low',
      'Dim lights'
    ],
    'answer': 2,
  },
  {
    'question': 'Which scale is used to assess pain?',
    'options': [
      'Glasgow scale',
      'Braden scale',
      'Numeric rating scale',
      'Apgar score'
    ],
    'answer': 2,
  },
  {
    'question': 'Purpose of Braden scale:',
    'options': [
      'Assess pain',
      'Assess fall risk',
      'Assess pressure ulcer risk',
      'Assess consciousness'
    ],
    'answer': 2,
  },
  {
    'question': 'Best indicator of effective pain relief:',
    'options': [
      'Stable vital signs',
      'Relaxed posture',
      'Patient reports less pain',
      'Improved sleep'
    ],
    'answer': 2,
  },
  {
    'question': 'Normal capillary refill time:',
    'options': ['<1 second', '<2 seconds', '<3 seconds', '<4 seconds'],
    'answer': 1,
  },
  {
    'question': 'Which action promotes patient safety?',
    'options': [
      'Ignoring call bell',
      'Leaving bed rails down',
      'Using identification band',
      'Poor lighting'
    ],
    'answer': 2,
  },
  {
    'question': 'Which vital sign is checked first in emergency?',
    'options': [
      'Temperature',
      'Pulse',
      'Respiratory rate',
      'Blood pressure'
    ],
    'answer': 2,
  },
  {
    'question': 'Normal oxygen saturation in healthy adult:',
    'options': ['85–89%', '90–94%', '95–100%', '100–105%'],
    'answer': 2,
  },
  {
    'question': 'Best position for patient in shock:',
    'options': [
      'High Fowler',
      'Supine with legs elevated',
      'Prone',
      'Sitting'
    ],
    'answer': 1,
  },
  {
    'question': 'Early sign of hypoxia:',
    'options': [
      'Cyanosis',
      'Restlessness',
      'Bradycardia',
      'Hypotension'
    ],
    'answer': 1,
  },
  {
    'question': 'Which artery is used to check blood pressure?',
    'options': [
      'Radial',
      'Femoral',
      'Brachial',
      'Carotid'
    ],
    'answer': 2,
  },
  {
    'question': 'Normal systolic blood pressure for adult:',
    'options': ['80–90 mmHg', '90–100 mmHg', '110–120 mmHg', '140–160 mmHg'],
    'answer': 2,
  },
  {
    'question': 'Normal diastolic blood pressure for adult:',
    'options': ['40–50 mmHg', '60–80 mmHg', '90–100 mmHg', '100–110 mmHg'],
    'answer': 1,
  },
  {
    'question': 'Sign of hypotension:',
    'options': [
      'Headache',
      'Dizziness',
      'Flushed skin',
      'Bounding pulse'
    ],
    'answer': 1,
  },
  {
    'question': 'Best indicator of tissue perfusion:',
    'options': [
      'Blood pressure',
      'Capillary refill',
      'Heart rate',
      'Respiratory rate'
    ],
    'answer': 1,
  },
  {
    'question': 'Priority care for patient with chest pain:',
    'options': [
      'Give food',
      'Apply oxygen',
      'Encourage ambulation',
      'Delay assessment'
    ],
    'answer': 1,
  },
  {
    'question': 'Which medication reduces pain and fever?',
    'options': [
      'Antibiotic',
      'Antipyretic',
      'Analgesic',
      'Anticoagulant'
    ],
    'answer': 2,
  },
  {
    'question': 'Common side effect of opioids:',
    'options': [
      'Diarrhea',
      'Constipation',
      'Hypertension',
      'Insomnia'
    ],
    'answer': 1,
  },
  {
    'question': 'Nursing action to prevent constipation:',
    'options': [
      'Limit fluids',
      'Increase fiber intake',
      'Bed rest',
      'Low-residue diet'
    ],
    'answer': 1,
  },
  {
    'question': 'Best time to assess pain after analgesic:',
    'options': [
      'Immediately',
      '5 minutes',
      '30–60 minutes',
      'After 4 hours'
    ],
    'answer': 2,
  },
  {
    'question': 'Which sign indicates effective oxygen therapy?',
    'options': [
      'Decreased SpO2',
      'Pink skin color',
      'Increased anxiety',
      'Rapid breathing'
    ],
    'answer': 1,
  },
  {
    'question': 'Which diet is recommended for hypertensive patient?',
    'options': [
      'High sodium',
      'Low sodium',
      'High fat',
      'High cholesterol'
    ],
    'answer': 1,
  },
  {
    'question': 'Normal BMI range:',
    'options': [
      '15–18.5',
      '18.5–24.9',
      '25–29.9',
      '30–35'
    ],
    'answer': 1,
  },
  {
    'question': 'Which finding indicates fluid deficit?',
    'options': [
      'Edema',
      'Weight gain',
      'Dry mucous membranes',
      'Crackles in lungs'
    ],
    'answer': 2,
  },
  {
    'question': 'Best indicator of kidney function:',
    'options': [
      'Blood pressure',
      'Urine output',
      'Heart rate',
      'Respiratory rate'
    ],
    'answer': 1,
  },
  {
    'question': 'Which intervention prevents aspiration?',
    'options': [
      'Flat position',
      'Side-lying position',
      'Rapid feeding',
      'Large bites'
    ],
    'answer': 1,
  },
  {
    'question': 'Which lab test reflects long-term blood glucose control?',
    'options': [
      'Fasting blood sugar',
      'Random blood sugar',
      'HbA1c',
      'Oral glucose tolerance test'
    ],
    'answer': 2,
  },
  {
    'question': 'Early sign of infection at IV site:',
    'options': [
      'Coolness',
      'Pallor',
      'Redness',
      'Numbness'
    ],
    'answer': 2,
  },
  {
    'question': 'Best nursing action to reduce fever:',
    'options': [
      'Warm blankets',
      'Encourage fluids',
      'Restrict fluids',
      'Increase room temperature'
    ],
    'answer': 1,
  },
  {
    'question': 'Which vitamin is necessary for blood clotting?',
    'options': [
      'Vitamin A',
      'Vitamin B12',
      'Vitamin C',
      'Vitamin K'
    ],
    'answer': 3,
  },
  {
    'question': 'Sign of hyperkalemia:',
    'options': [
      'Muscle weakness',
      'Cardiac arrhythmia',
      'Polyuria',
      'Dry skin'
    ],
    'answer': 1,
  },
  {
    'question': 'Which position is used for lumbar puncture?',
    'options': [
      'Supine',
      'Prone',
      'Side-lying with knees flexed',
      'High Fowler'
    ],
    'answer': 2,
  },
  {
    'question': 'Best method to confirm NG tube placement:',
    'options': [
      'Air insufflation',
      'pH testing of aspirate',
      'Observation of bubbles',
      'Patient speaking ability'
    ],
    'answer': 1,
  },
  {
    'question': 'Which finding indicates urinary tract infection?',
    'options': [
      'Clear urine',
      'Burning on urination',
      'Increased urine output',
      'Low specific gravity'
    ],
    'answer': 1,
  },
  {
    'question': 'Primary purpose of turning bedridden patients:',
    'options': [
      'Improve appetite',
      'Prevent pressure ulcers',
      'Reduce fever',
      'Increase BP'
    ],
    'answer': 1,
  },
  {
    'question': 'Normal platelet count:',
    'options': [
      '50,000–100,000',
      '100,000–150,000',
      '150,000–400,000',
      '400,000–600,000'
    ],
    'answer': 2,
  },
  {
    'question': 'Which sign indicates anemia?',
    'options': [
      'Flushed skin',
      'Pallor',
      'Hypertension',
      'Bounding pulse'
    ],
    'answer': 1,
  },
  {
    'question': 'Best indicator of effective antibiotic therapy:',
    'options': [
      'Decreased WBC count',
      'Increased pain',
      'Fever spike',
      'Poor appetite'
    ],
    'answer': 0,
  },
  {
    'question': 'Which nursing action prevents medication error?',
    'options': [
      'Preparing meds for all patients at once',
      'Following the six rights',
      'Skipping patient identification',
      'Relying on memory'
    ],
    'answer': 1,
  },
  {
    'question': 'Normal respiratory depth is described as:',
    'options': [
      'Shallow',
      'Deep',
      'Regular and effortless',
      'Labored'
    ],
    'answer': 2,
  },
  {
    'question': 'Which condition increases risk of pressure ulcers?',
    'options': [
      'Good nutrition',
      'Frequent movement',
      'Immobility',
      'Adequate hydration'
    ],
    'answer': 2,
  },
  {
    'question': 'Best nursing intervention for nausea:',
    'options': [
      'Offer large meals',
      'Strong odors',
      'Provide antiemetic',
      'Flat position'
    ],
    'answer': 2,
  },
  {
    'question': 'Which assessment finding is most concerning?',
    'options': [
      'Pain score 4/10',
      'Respiratory rate 10/min',
      'Blood pressure 120/80',
      'Temperature 37°C'
    ],
    'answer': 1,
  },
  {
    'question': 'Purpose of advance directives:',
    'options': [
      'Financial planning',
      'End-of-life care decisions',
      'Medication scheduling',
      'Daily care routine'
    ],
    'answer': 1,
  },
  {
    'question': 'Which patient is at highest risk for falls?',
    'options': [
      'Young adult',
      'Ambulatory patient',
      'Elderly with confusion',
      'Patient with glasses'
    ],
    'answer': 2,
  },
  {
    'question': 'Most effective way to evaluate teaching effectiveness:',
    'options': [
      'Patient nods head',
      'Family agrees',
      'Return demonstration',
      'Written materials given'
    ],
    'answer': 2,
  },
  {
    'question': 'Which patient requires immediate CPR?',
    'options': [
      'Patient with weak pulse',
      'Patient unresponsive with no pulse',
      'Patient breathing fast',
      'Patient with mild chest pain'
    ],
    'answer': 1,
  },
  {
    'question': 'Proper hand hygiene is important to:',
    'options': [
      'Prevent infection spread',
      'Reduce appetite',
      'Lower BP',
      'Increase mobility'
    ],
    'answer': 0,
  },
  {
    'question': 'Best position for vomiting unconscious patient:',
    'options': [
      'Side-lying',
      'Supine',
      'Prone',
      'High Fowler'
    ],
    'answer': 0,
  },
  {
    'question': 'Which nursing action prevents upper respiratory infection transmission?',
    'options': [
      'Hand hygiene',
      'Encourage cough',
      'Give antibiotics',
      'Limit fluids'
    ],
    'answer': 0,
  },
  {
    'question': 'Most common site to check pulse in infant <1 year:',
    'options': [
      'Radial',
      'Carotid',
      'Brachial',
      'Femoral'
    ],
    'answer': 2,
  },
  {
    'question': 'Which type of pressure ulcer has visible muscle?',
    'options': [
      'Stage I',
      'Stage II',
      'Stage III',
      'Stage IV'
    ],
    'answer': 3,
  },
  {
    'question': 'Which pulse site is most appropriate for 5-year-old during CPR?',
    'options': [
      'Radial',
      'Carotid',
      'Femoral',
      'Brachial'
    ],
    'answer': 1,
  },
  {
    'question': 'Which action should nurse take for suspected chest trauma?',
    'options': [
      'Ensure airway patency and provide oxygen',
      'Give pain meds only',
      'Apply chest bandage',
      'Monitor BP only'
    ],
    'answer': 0,
  },
  {
    'question': 'Patient reports chest pain persists after nitroglycerin. Nurse should:',
    'options': [
      'Reassure patient',
      'Give another dose after 5 min, max 3 doses',
      'Delay interventions',
      'Withhold meds and notify physician'
    ],
    'answer': 1,
  },
  {
    'question': 'Correct action for open chest wound in trauma patient:',
    'options': [
      'Sterile dressing taped on three sides',
      'Leave open for inspection',
      'Flat position',
      'Give oral pain med'
    ],
    'answer': 0,
  },
  {
    'question': 'Most common respiratory disease treated by penicillin:',
    'options': [
      'Viral infection',
      'Influenza',
      'Common cold',
      'Bacterial pharyngitis'
    ],
    'answer': 3,
  },
  {
    'question': 'Where should chest drainage system be placed?',
    'options': [
      'Above head',
      'At shoulders',
      'At chest level',
      'Below chest level'
    ],
    'answer': 3,
  },
  {
    'question': 'Which test diagnoses tuberculosis?',
    'options': [
      'AIDS',
      'Malaria',
      'PPD',
      'Gonorrhea'
    ],
    'answer': 2,
  },
  {
    'question': 'Patient with hypothermia, best nursing intervention:',
    'options': [
      'Apply cold blanket',
      'Apply wet pads',
      'Warm IV fluids',
      'Keep limbs away'
    ],
    'answer': 2,
  },
  {
    'question': 'Nursing action to increase calcium absorption:',
    'options': [
      'Vitamin C',
      'Vitamin B12',
      'Vitamin D',
      'Iron'
    ],
    'answer': 2,
  },
  {
    'question': 'Priority action for patient with full-thickness burns to face/neck:',
    'options': [
      'Prevent hypothermia',
      'Check BP',
      'Prevent infection',
      'Assess airway'
    ],
    'answer': 3,
  },
  {
    'question': 'Patient with chronic kidney disease at risk of:',
    'options': [
      'Hyperkalemia',
      'Hypercalcemia',
      'Blood clot',
      'Anemia'
    ],
    'answer': 3,
  },
  {
    'question': 'Most effective way to prevent wound infection:',
    'options': [
      'Using sterile dressing supplies',
      'Suggesting vitamins',
      'Applying antibiotics',
      'Applying cold compress'
    ],
    'answer': 0,
  },
  {
    'question': 'Action for IV infiltration:',
    'options': [
      'Leave as is',
      'Discontinue infusion',
      'Apply moist compress',
      'Flush tube'
    ],
    'answer': 1,
  },
  {
    'question': 'Priority nursing intervention for varicose veins:',
    'options': [
      'Keep legs aligned with heart',
      'Clean skin hourly',
      'Position patient on side each shift',
      'Elevate legs above heart'
    ],
    'answer': 3,
  },
  {
    'question': 'Anti-embolism stockings are used to:',
    'options': [
      'Provide warmth',
      'Promote circulation',
      'Prevent edema',
      'Hold foot dressing'
    ],
    'answer': 1,
  },
  {
    'question': 'Non-pharmacological measure for acute appendicitis:',
    'options': [
      'Playing cards',
      'Hot compress',
      'Right lateral with slight hip flexion',
      'TENS'
    ],
    'answer': 2,
  },
{
  'question': 'The nurse notes that the client is able to breathe more easily in the upright position. This condition is called:',
  'options': ['Orthostatic hypotension', 'Orthopnea', 'Bradycardia', 'Tachycardia'],
  'answer': 1,
},
{
  'question': ' In which phase of the nursing process does the nurse decide whether her actions have been successful in treating the client?',
  'options': ['Assessment', 'Diagnosis', 'Planning', 'Evaluation'],
  'answer': 3,
},
{
  'question': ' Which assessment finding would most likely indicate perforation of the peptic ulcer?',
  'options': ['Bradycardia', 'Nausea and vomiting', 'Mild edema', 'Rigid abdomen'],
  'answer': 3,
},
{
  'question': ' Nurse would anticipate the following assessment finding providing care to a client diagnosed with Cushing’s syndrome:',
  'options': ['Moon face', 'Weight loss', 'Hypotension', 'Hypoglycemia'],
  'answer': 0,
},
{
  'question': ' Butterfly-shaped rash across the bridge of nose and cheeks is clinical manifestation of:',
  'options': ['Osteoarthritis', 'Rheumatoid arthritis', 'SLE', 'Gout'],
  'answer': 2,
},
{
  'question': ' Nursing care management for post-operative tonsillectomy includes all of the following, EXCEPT:',
  'options': ['Putting the patient on a right-lying position', 'Encourage coughing, cleaning the throat or nose blowing', 'Provide an ice collar or analgesics for discomfort', 'Provide clear, cool, non-carbonated diet'],
  'answer': 1,
},
{
  'question': ' Type 1 (IDDM) diabetes mellitus is characterized by:',
  'options': ['Its onset at age 40 years and over', 'Insulin resistant', 'Destruction of pancreatic beta cells', 'Treated by oral hypoglycemic agents'],
  'answer': 2,
},
{
  'question': 'Difficult or painful voiding is called:',
  'options': ['Urgency', 'Nocturia', 'Dysuria', 'Enuresis'],
  'answer': 2,
},
{
  'question': ' High-risk child group for hepatitis B and C are:',
  'options': ['Infants born to diabetic mother', 'Kindergarten’s children', 'Children with multiple blood transfusion', 'School age children'],
  'answer': 2,
},
{
  'question': 'The nursing care of foreign body aspiration is:',
  'options': ['Recognize signs of choking', 'Hygiene', 'Restore hydration', 'Parent assurance'],
  'answer': 0,
},
{
  'question': ' Deficiency of iodine leads to all of the following Except:',
  'options': ['Goiter', 'Cretinism', 'Exophthalmic (Graves’ disease)', 'Myxedema'],
  'answer': 2,
},
{
  'question': ' How should the nurse position the patient undergoing thoracentesis?',
  'options': ['Lithotomy position', 'Supine position', 'Prone position', 'Sitting position'],
  'answer': 3,
},
{
  'question': 'To increase calcium absorption, encourage patient to take it with:',
  'options': ['Vitamin C', 'Vitamin B12', 'Vitamin D', 'Iron'],
  'answer': 2,
},
{
  'question': ' A patient has experienced full-thickness burns to the face and neck. As the nurse, it is priority to:',
  'options': ['Prevent hypothermia', 'Assess the blood pressure', 'Prevent infection', 'Assess the airway'],
  'answer': 3,
},
{
  'question': ' The health problem that the glomerulus is excessively permeable to plasma protein causing proteinuria that lead edema:',
  'options': ['Urolithiasis', 'Nephrotic syndrome', 'Cystitis', 'Glomerulonephritis'],
  'answer': 1,
},
{
  'question': ' The patient develops a small pressure ulcer on the sacral area. The nurse should plan to deal with:',
  'options': ['Keeping the client on the prone position', 'Providing a low-calorie diet', 'Applying moist dressing', 'Keeping the area dry'],
  'answer': 2,
},
{
  'question': ' A patient with Chronic Kidney Disease has a low erythropoietin (EPO) level. The patient is at risk for:',
  'options': ['Hyperkalemia', 'Hypercalcemia', 'Blood clot', 'Anemia'],
  'answer': 3,
},
{
  'question': ' A client is scheduled for a cardiac catheterization using a radiopaque dye. Which of the following assessments is most critical?',
  'options': ['Allergy to iodine or shellfish', 'Height and weight', 'Baseline peripheral pulse rates', 'Intake and output'],
  'answer': 0,
},
{
  'question': ' To reduce the systemic absorption of eye drops, the nurse should:',
  'options': ['Use finger pressure to close the eyelid tightly', 'Apply slight finger pressure over the lacrimal duct', 'Request the patient tilt the head slightly', 'Instruct the patient to widen the eyes'],
  'answer': 1,
},
{
  'question': ' Which action is believed to be of most use in preventing wound infection?',
  'options': ['Using sterile dressing supplies', 'Suggesting vitamin supplements', 'Applying antibiotic ointment', 'Applying cold compresses'],
  'answer': 0,
},
{
  'question': ' Which of the following nursing intervention is appropriate when an IV infusion infiltration occurs?',
  'options': ['No action to be done', 'Discontinue the infusion', 'Apply moist compress', 'Attempt to flush the tube'],
  'answer': 1,
},
{
  'question': ' Which is a priority nursing intervention for a client with varicose veins?',
  'options': ['Keep the legs aligned with the heart', 'Clean the skin with alcohol every hour', 'Position the client onto the side every shift', 'Elevate the legs higher than the heart'],
  'answer': 3,
},
{
  'question': ' A female patient is diagnosed with deep-vein thrombosis. Which nursing diagnosis should receive highest priority?',
  'options': ['Impaired gas exchange related to increased blood flow', 'Fluid volume excess related to peripheral vascular disease', 'Altered peripheral tissue perfusion related to venous congestion', 'Risk for injury related to edema'],
  'answer': 2,
},
{
  'question': ' The nurse considers antiembolism stockings are used primarily to:',
  'options': ['Provide external warmth', 'Promote venous circulation', 'Prevent dependent edema', 'Hold foot dressings'],
  'answer': 1,
},
{
  'question': ' Which non-pharmacological measure is particularly useful for a client with acute appendicitis?',
  'options': ['Playing cards or board games', 'Hot compress on abdomen', 'Right lateral position with slight hip flexion', 'Transcutaneous electrical nerve stimulation (TENS)'],
  'answer': 2,
},
{
  'question': ' The patient develops a small pressure ulcer on the sacral area. The nurse should plan to deal with:',
  'options': ['Keeping the client on the prone position', 'Providing a low-calorie diet', 'Applying moist dressing', 'Keeping the area dry'],
  'answer': 2,
},
{
  'question': ' A nurse is evaluating a client with left-sided heart failure. Which of the following findings should the nurse expect to assess?',
  'options': ['Dyspnea', 'Ascites', 'Hepatomegaly', 'Jugular vein distention'],
  'answer': 0,
},

];
  

  void selectAnswer(int index) {
    selectedAnswers.add(index);

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
      });
    } else {
      setState(() {
        isFinished = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isFinished) {
      int correct = 0;
      for (int i = 0; i < questions.length; i++) {
        if (selectedAnswers[i] == questions[i]['answer']) {
          correct++;
        }
      }
      double percent = (correct / questions.length) * 100;

      return Scaffold(
        appBar: AppBar(
          title: const Text('نتيجة الاختبار'),
          backgroundColor: const Color.fromARGB(255, 120, 131, 171),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'عدد الأسئلة: ${questions.length}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'عدد الإجابات الصحيحة: $correct',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'نسبة النجاح: ${percent.toStringAsFixed(2)}%',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              const Text(
                'تفاصيل الإجابات:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: questions.length,
                  itemBuilder: (context, index) {
                    return Card(
                      color: selectedAnswers[index] == questions[index]['answer']
                          ? Colors.green[200]
                          : Colors.red[200],
                      child: ListTile(
                        title: Text(
                          questions[index]['question'],
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'إجابتك: ${questions[index]['options'][selectedAnswers[index]]}',
                              style: const TextStyle(fontSize: 14),
                            ),
                            Text(
                              'الإجابة الصحيحة: ${questions[index]['options'][questions[index]['answer']]}',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    }

    // ===== صفحة السؤال الحالي =====
    var question = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: Text('سؤال ${currentQuestion + 1} من ${questions.length}'),
        backgroundColor: const Color.fromARGB(255, 254, 254, 255),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              question['question'],
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ...List.generate(question['options'].length, (index) {
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(80, 20, 8, 67),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: () => selectAnswer(index),
                  child: Text(
                    question['options'][index],
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}