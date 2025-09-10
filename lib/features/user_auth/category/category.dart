//category.dart

import 'package:doseup/config/theme.dart';
import 'package:flutter/material.dart';
import 'package:doseup/features/user_auth/home/home.dart';
import 'package:doseup/features/user_auth/cart/cart.dart';
import 'package:doseup/features/user_auth/wishlist/wishlist.dart';
import 'package:doseup/features/user_auth/profile/profile.dart';
import 'package:doseup/features/user_auth/medicine_detail/medicine_detail.dart';

class CategoryPage extends StatefulWidget {
  final String? initialCategory;

  const CategoryPage({Key? key, this.initialCategory}) : super(key: key);

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  int _selectedIndex = 1;
  String _selectedCategory = 'Categories';
  final TextEditingController _searchController = TextEditingController();

  // Categories
  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.water_drop_outlined, 'name': 'Anti Diarheals'},
    {'icon': Icons.healing_outlined, 'name': 'Analgesic'},
    {'icon': Icons.roundabout_right, 'name': 'Gastro'},
    {'icon': Icons.favorite_border, 'name': 'Blood Pressure'},
    {'icon': Icons.medication_outlined, 'name': 'Vitamin & Supplements'},
    {'icon': Icons.science_outlined, 'name': 'Anti Biotics'},
  ];

  // Sample medicines for each category
  final Map<String, List<Map<String, dynamic>>> _medicinesByCategory = {
  "Anti Diarheals": [
  {
  "name": "Immodium",
  "manufacturer": "By Emcure",
  "image": "assets/Immodium.png",
  "category": "Anti Diarheals",
  "description": "Reduces diarrhea by slowing gut movement.",
  "dosage": "1 tablet after loose stool,\nthen 1 after each.",
  "timing": "As needed, max 8 tablets/day.",
  "price": "₹250",
  "originalPrice": "₹300"
  },
  {
  "name": "Loperamide",
  "manufacturer": "By MedZone",
  "image": "assets/Loperamide.png",
  "category": "Anti Diarheals",
  "description": "Slows gut movement to control diarrhea.",
  "dosage": "2 mg after first stool,\nthen 1 mg after each.",
  "timing": "Max 8 mg/day.",
  "price": "₹180",
  "originalPrice": "₹210"
  },
  {
  "name": "Diaro",
  "manufacturer": "By PharmaCo",
  "image": "assets/Diaro.png",
  "category": "Anti Diarheals",
  "description": "Controls frequent loose stools.",
  "dosage": "1-2 tablets after stool,\nthen 1 after each.",
  "timing": "Max 8 tablets/day.",
  "price": "₹120",
  "originalPrice": "₹150"
  },
  {
  "name": "Petti Bismol",
  "manufacturer": "By HealthCorp",
  "image": "assets/PettiBismol.png",
  "category": "Anti Diarheals",
  "description": "Reduces nausea, upset stomach, and diarrhea.",
  "dosage": "1-2 tablets every\n1/2 hour as needed.",
  "timing": "As needed, max 8 tablets/day.",
  "price": "₹180",
  "originalPrice": "₹220"
  },
  {
  "name": "Fortol",
  "manufacturer": "By MedLife",
  "image": "assets/Fortol.png",
  "category": "Anti Diarheals",
  "description": "Used for the treatment of diarrhea.",
  "dosage": "1-2 tablets after\neach loose stool.",
  "timing": "Max 6 tablets/day.",
  "price": "₹110",
  "originalPrice": "₹130"
  },
  {
  "name": "Imodim AD",
  "manufacturer": "By McNeil",
  "image": "assets/ImodimAD.png",
  "category": "Anti Diarheals",
  "description": "Relieves diarrhea and controls symptoms.",
  "dosage": "2 mg after loose stool,\nthen 1 mg after each.",
  "timing": "Max 8 mg/day.",
  "price": "₹220",
  "originalPrice": "₹250"
  },
  {
  "name": "Enteroqube",
  "manufacturer": "By BioMed",
  "image": "assets/Enteroqube.png",
  "category": "Anti Diarheals",
  "description": "Restores gut flora balance and prevents diarrhea.",
  "dosage": "1 capsule after\neach loose stool.",
  "timing": "Max 6 capsules/day.",
  "price": "₹140",
  "originalPrice": "₹170"
  },
  {
  "name": "Diasec",
  "manufacturer": "By MediCo",
  "image": "assets/Diasec.png",
  "category": "Anti Diarheals",
  "description": "Slows down bowel movement and reduces stool frequency.",
  "dosage": "1 tablet after loose stool.",
  "timing": "Max 4 tablets/day.",
  "price": "₹130",
  "originalPrice": "₹160"
  },
  {
  "name": "Ardonia",
  "manufacturer": "By PharmTech",
  "image": "assets/Ardonia.png",
  "category": "Anti Diarheals",
  "description": "Reduces the frequency of loose stools.",
  "dosage": "2 tablets after the\nfirst loose stool.",
  "timing": "Max 6 tablets/day.",
  "price": "₹160",
  "originalPrice": "₹200"
  },
  {
  "name": "Diazex",
  "manufacturer": "By HealthFirst",
  "image": "assets/Diazex.png",
  "category": "Anti Diarheals",
  "description": "Controls diarrhea by reducing fluid loss in stools.",
  "dosage": "1 tablet after\neach loose stool.",
  "timing": "Max 8 tablets/day.",
  "price": "₹130",
  "originalPrice": "₹150"
  }
  ],
  "Analgesic": [
  {
  "name": "Dolo 650",
  "manufacturer": "By HealMe",
  "image": "assets/medicine1.png",
  "category": "Analgesic",
  "description": "Relieves pain and fever.",
  "dosage": "500 mg every 4-6 hours,\nmax 1500 g/day.",
  "timing": "As needed.",
  "price": "₹40",
  "originalPrice": "₹50"
  },
  {
  "name": "Inbuefen",
  "manufacturer": "By MedLife",
  "image": "assets/Inbuefen.png",
  "category": "Analgesic",
  "description": "Relieves pain, inflammation, and fever.",
  "dosage": "200-400 mg every\n6 hours, max 1200 mg/day.",
  "timing": "With food.",
  "price": "₹80",
  "originalPrice": "₹100"
  },
  {
  "name": "Aspirin",
  "manufacturer": "By HealthCorp",
  "image": "assets/Aspirin.png",
  "category": "Analgesic",
  "description": "Pain reliever and anti-inflammatory.",
  "dosage": "2 tablets every 4-6 hours,\nmax 4 g/day.",
  "timing": "With food.",
  "price": "₹50",
  "originalPrice": "₹60"
  },
  {
  "name": "Paracemol",
  "manufacturer": "By PharmaCare",
  "image": "assets/Paracemol.png",
  "category": "Analgesic",
  "description": "Pain reliever and fever reducer.",
  "dosage": "500 mg every 4-6 hours,\nmax 3000 mg/day.",
  "timing": "As needed.",
  "price": "₹30",
  "originalPrice": "₹40"
  },
  {
  "name": "Ibuiffen",
  "manufacturer": "By BioLife",
  "image": "assets/Ibuiffen.png",
  "category": "Analgesic",
  "description": "Reduces pain, fever, and inflammation.",
  "dosage": "200-400 mg every 4 hrs,\nmax 1200 mg/day.",
  "timing": "With food.",
  "price": "₹50",
  "originalPrice": "₹60"
  },
  {
  "name": "Dilloffemac",
  "manufacturer": "By WellCare",
  "image": "assets/Dilloffemac.png",
  "category": "Analgesic",
  "description": "Anti-inflammatory drug to reduce pain and swelling.",
  "dosage": "50 mg twice daily.",
  "timing": "After meals.",
  "price": "₹60",
  "originalPrice": "₹75"
  },
  {
  "name": "Naproxen",
  "manufacturer": "By Medzone",
  "image": "assets/Naproxen.png",
  "category": "Analgesic",
  "description": "Relieves pain and inflammation.",
  "dosage": "250-500 mg every\n8-12 hrs.",
  "timing": "With food.",
  "price": "₹90",
  "originalPrice": "₹110"
  },
  {
  "name": "Tramadol",
  "manufacturer": "By PharmaZone",
  "image": "assets/Tramadol.png",
  "category": "Analgesic",
  "description": "Relieves moderate to severe pain.",
  "dosage": "50-100 mg every 4-6 hrs.",
  "timing": "As needed.",
  "price": "₹120",
  "originalPrice": "₹150"
  },
  {
  "name": "Morphine",
  "manufacturer": "By MedMax",
  "image": "assets/Morphine.png",
  "category": "Analgesic",
  "description": "Pain reliever for severe pain.",
  "dosage": "2-10 mg every 4 hours,\nmax 60 mg/day.",
  "timing": "As prescribed by the doctor.",
  "price": "₹350",
  "originalPrice": "₹400"
  },
  {
  "name": "Codeine",
  "manufacturer": "By HealWell",
  "image": "assets/Codeine.png",
  "category": "Analgesic",
  "description": "Relieves pain and cough.",
  "dosage": "15-60 mg every 4-6 hrs.",
  "timing": "With or without food.",
  "price": "₹80",
  "originalPrice": "₹100"
  }
  ],
  "Gastro": [
  {
  "name": "Omeprazole",
  "manufacturer": "By Pharmatech",
  "image": "assets/Omeprazole.png",
  "category": "Gastro",
  "description": "Reduces stomach acid for ulcers and reflux.",
  "dosage": "20-40 mg before meals.",
  "timing": "Morning before breakfast.",
  "price": "₹120",
  "originalPrice": "₹150"
  },
  {
  "name": "Pantoprazole",
  "manufacturer": "By HealthMed",
  "image": "assets/Pantoprazole.png",
  "category": "Gastro",
  "description": "Reduces stomach acid and is used to treat acid reflux and ulcers.",
  "dosage": "1-2 tablets before meals.",
  "timing": "Morning before breakfast.",
  "price": "₹150",
  "originalPrice": "₹180"
  },
  {
  "name": "Ranittdine",
  "manufacturer": "By Medzone",
  "image": "assets/Ranittdine.png",
  "category": "Gastro",
  "description": "Decreases stomach acid for reflux and ulcers.",
  "dosage": "150 mg twice daily.",
  "timing": "Before meals or bedtime.",
  "price": "₹60",
  "originalPrice": "₹80"
  },
  {
  "name": "Esomeprazole",
  "manufacturer": "By GlobalMed",
  "image": "assets/Esomeprazole.png",
  "category": "Gastro",
  "description": "Reduces stomach acid for reflux, ulcers, and gastritis.",
  "dosage": "20-40 mg daily.",
  "timing": "Morning before breakfast.",
  "price": "₹180",
  "originalPrice": "₹220"
  },
  {
  "name": "Lansoprazole",
  "manufacturer": "By PharmaPlus",
  "image": "assets/Lansoprazole.png",
  "category": "Gastro",
  "description": "Prevents acid reflux and heals ulcers.",
  "dosage": "15-30 mg daily.",
  "timing": "Morning, before meals.",
  "price": "₹100",
  "originalPrice": "₹130"
  },
  {
  "name": "Cinetoine",
  "manufacturer": "By MedSupplies",
  "image": "assets/Cinetoine.png",
  "category": "Gastro",
  "description": "Reduces acid in the stomach.",
  "dosage": "200-400 mg twice daily.",
  "timing": "Before meals or bedtime.",
  "price": "₹50",
  "originalPrice": "₹70"
  },
  {
  "name": "Ranitidine",
  "manufacturer": "By PharmaWorld",
  "image": "assets/Ranitidine.png",
  "category": "Gastro",
  "description": "Reduces acid and helps treat ulcers.",
  "dosage": "150 mg twice a day.",
  "timing": "Before meals or at bedtime.",
  "price": "₹55",
  "originalPrice": "₹75"
  },
  {
  "name": "Bismute",
  "manufacturer": "By MediCare",
  "image": "assets/BismuteSubailllyate.png",
  "category": "Gastro",
  "description": "Helps reduce diarrhea and stomach discomfort.",
  "dosage": "1-2 teaspoons every\n2-4 hrs.",
  "timing": "As needed.",
  "price": "₹90",
  "originalPrice": "₹120"
  },
  {
  "name": "Metronidazole",
  "manufacturer": "By MedSol",
  "image": "assets/Metronidazole.png",
  "category": "Gastro",
  "description": "Treats bacterial infections and certain stomach conditions.",
  "dosage": "500 mg twice daily.",
  "timing": "With or without food.",
  "price": "₹100",
  "originalPrice": "₹130"
  },
  {
  "name": "Hydocoirtisone",
  "manufacturer": "By CarePharma",
  "image": "assets/Hydocoirtisone.png",
  "category": "Gastro",
  "description": "Anti-inflammatory used to treat colitis and other GI issues.",
  "dosage": "5-15 mg/day.",
  "timing": "As prescribed by the doctor.",
  "price": "₹180",
  "originalPrice": "₹220"
  }
  ],
    'Blood Pressure': [
      {
        'name': 'Amlodipime',
        'manufacturer': 'By Cardiotech',
        'image': 'assets/Amlodipime.png',
        'category': 'Blood Pressure',
        'description': 'Lowers blood pressure and prevents angina.',
        'dosage': '5-10 mg daily.',
        'timing': 'Once a day, same time.',
        'price': '₹200',
        'originalPrice': '₹250'
      },
      {
        'name': 'Losartan',
        'manufacturer': 'By MedPharma',
        'image': 'assets/Losartan.png',
        'category': 'Blood Pressure',
        'description': 'Treats high BP and protects kidneys.',
        'dosage': '50-100 mg daily.',
        'timing': 'Once a day, same time.',
        'price': '₹220',
        'originalPrice': '₹270'
      },
      {
        'name': 'Metoprolol',
        'manufacturer': 'By HealMed',
        'image': 'assets/Metoprolol.png',
        'category': 'Blood Pressure',
        'description': 'A beta-blocker that helps lower blood pressure and treat heart-related conditions.',
        'dosage': '25-100 mg daily.',
        'timing': 'Morning, with or without food.',
        'price': '₹100',
        'originalPrice': '₹130'
      },
      {
        'name': 'Enalapril',
        'manufacturer': 'By PharmaCo',
        'image': 'assets/Enalapril.png',
        'category': 'Blood Pressure',
        'description': 'ACE inhibitor used to treat high blood pressure.',
        'dosage': '5-40 mg daily.',
        'timing': 'Once a day or divided doses.',
        'price': '₹90',
        'originalPrice': '₹120'
      },
      {
        'name': 'Ramipril',
        'manufacturer': 'By LifeMed',
        'image': 'assets/Ramipril.png',
        'category': 'Blood Pressure',
        'description': 'Treats high blood pressure and reduces the risk of heart failure.',
        'dosage': '2.5-10 mg daily.',
        'timing': 'Once a day.',
        'price': '₹150',
        'originalPrice': '₹200'
      },
      {
        'name': 'Hydrroclorohizide',
        'manufacturer': 'By WellCare',
        'image': 'assets/Hydrroclorohizide.png',
        'category': 'Blood Pressure',
        'description': 'A diuretic used for high blood pressure and fluid retention.',
        'dosage': '12.5-50 mg daily.',
        'timing': 'Morning with food.',
        'price': '₹60',
        'originalPrice': '₹90'
      },
      {
        'name': 'Clondine',
        'manufacturer': 'By CardiMed',
        'image': 'assets/Clondine.png',
        'category': 'Blood Pressure',
        'description': 'Reduces high blood pressure by affecting the brain.',
        'dosage': '0.1-0.3 mg daily.',
        'timing': 'Once a day or divided doses.',
        'price': '₹100',
        'originalPrice': '₹130'
      },
      {
        'name': 'Doxxasin',
        'manufacturer': 'By HealthPharm',
        'image': 'assets/Doxxasin.png',
        'category': 'Blood Pressure',
        'description': 'Alpha-blocker used to treat high blood pressure and urinary issues.',
        'dosage': '1-8 mg daily.',
        'timing': 'Once a day.',
        'price': '₹140',
        'originalPrice': '₹180'
      },
      {
        'name': 'Lisinoprill',
        'manufacturer': 'By MediCare',
        'image': 'assets/Lisinoprill.png',
        'category': 'Blood Pressure',
        'description': 'ACE inhibitor for high blood pressure and heart failure.',
        'dosage': '10-40 mg daily.',
        'timing': 'Once a day.',
        'price': '₹130',
        'originalPrice': '₹160'
      },
      {
        'name': 'Verapamil',
        'manufacturer': 'By CardioPlus',
        'image': 'assets/Verapamil.png',
        'category': 'Blood Pressure',
        'description': 'Calcium channel blocker for controlling blood pressure.',
        'dosage': '80-320 mg daily.',
        'timing': 'Once or divided doses.',
        'price': '₹180',
        'originalPrice': '₹220'
      }
    ],
    'Vitamin & Supplements': [
      {
        'name': 'Surbex Z',
        'manufacturer': 'By NutriCare',
        'image': 'assets/SurbexZ.png',
        'category': 'Vitamin & Supplements',
        'description': 'Boosts immune system and skin health.',
        'dosage': '500 mg daily.',
        'timing': 'With food.',
        'price': '₹150',
        'originalPrice': '₹180'
      },
      {
        'name': 'Vitamin D3',
        'manufacturer': 'By WellLife',
        'image': 'assets/VitaminD3.png',
        'category': 'Vitamin & Supplements',
        'description': 'Supports bone health and immunity.',
        'dosage': '1000 IU daily.',
        'timing': 'With a meal.',
        'price': '₹180',
        'originalPrice': '₹220'
      },
      {
        'name': 'Vitamin B12',
        'manufacturer': 'By Emcure',
        'image': 'assets/VitaminB12.png',
        'category': 'Vitamin & Supplements',
        'description': 'A combination of B vitamins, including Vitamin B12, to treat or prevent vitamin deficiency, improve nerve function, and boost energy levels.',
        'dosage': '1 mg intramuscularly\nonce a week or as prescribed.',
        'timing': 'As prescribed by a healthcare professional.',
        'price': '₹150',
        'originalPrice': '₹250'
      },
      {
        'name': 'Vitamin C',
        'manufacturer': 'By NutraLife',
        'image': 'assets/VitaminC.png',
        'category': 'Vitamin & Supplements',
        'description': 'Supports immune health and acts as an antioxidant.',
        'dosage': '500-1000 mg daily.',
        'timing': 'With food.',
        'price': '₹100',
        'originalPrice': '₹130'
      },
      {
        'name': 'Omega-3',
        'manufacturer': 'By HealthBoost',
        'image': 'assets/Omega3.png',
        'category': 'Vitamin & Supplements',
        'description': 'Promotes heart and brain health.',
        'dosage': '1000 mg daily.',
        'timing': 'With meals.',
        'price': '₹250',
        'originalPrice': '₹300'
      },
      {
        'name': 'Biotin',
        'manufacturer': 'By BioFit',
        'image': 'assets/Biotin.png',
        'category': 'Vitamin & Supplements',
        'description': 'Helps promote healthy hair and nails.',
        'dosage': '5-10 mg daily.',
        'timing': 'With food.',
        'price': '₹120',
        'originalPrice': '₹150'
      },
      {
        'name': 'Iron Supplements',
        'manufacturer': 'By MedPlus',
        'image': 'assets/IronSupplements.png',
        'category': 'Vitamin & Supplements',
        'description': 'Used to treat iron deficiency.',
        'dosage': '20-100 mg daily.',
        'timing': 'With food.',
        'price': '₹80',
        'originalPrice': '₹100'
      },
      {
        'name': 'Calcium',
        'manufacturer': 'By NutraPlus',
        'image': 'assets/Calcium.png',
        'category': 'Vitamin & Supplements',
        'description': 'Essential for bone health and strength.',
        'dosage': '500-1000 mg daily.',
        'timing': 'With food.',
        'price': '₹150',
        'originalPrice': '₹180'
      },
      {
        'name': 'Magnesium',
        'manufacturer': 'By PureVitamins',
        'image': 'assets/Magnesium.png',
        'category': 'Vitamin & Supplements',
        'description': 'Supports muscle function and reduces fatigue.',
        'dosage': '200-400 mg daily.',
        'timing': 'With meals.',
        'price': '₹130',
        'originalPrice': '₹160'
      },
      {
        'name': 'Zinc',
        'manufacturer': 'By HealthMax',
        'image': 'assets/Zinc.png',
        'category': 'Vitamin & Supplements',
        'description': 'Supports immune system function.',
        'dosage': '10-20 mg daily.',
        'timing': 'With food.',
        'price': '₹60',
        'originalPrice': '₹80'
      }
    ],
    'Anti Biotics': [
      {
        'name': 'Amoxillin',
        'manufacturer': 'By MediPharma',
        'image': 'assets/Amoxillin.png',
        'category': 'Anti Biotics',
        'description': 'Treats bacterial infections.',
        'dosage': '250-500 mg every 8 hrs.',
        'timing': 'With or without food.',
        'price': '₹100',
        'originalPrice': '₹150'
      },
      {
        'name': 'Ciprofloxacin',
        'manufacturer': 'By HealthMeds',
        'image': 'assets/Ciprofloxacin.png',
        'category': 'Anti Biotics',
        'description': 'Treats bacterial infections.',
        'dosage': '300 mg every 12 hours.',
        'timing': 'With or without food.',
        'price': '₹180',
        'originalPrice': '₹220'
      },
      {
        'name': 'Doxycylline',
        'manufacturer': 'By MediPharma',
        'image': 'assets/Doxycylline.png',
        'category': 'Anti Biotics',
        'description': 'A tetracycline antibiotic used to treat bacterial infections like acne, respiratory infections, and malaria.',
        'dosage': '100 mg twice a day.',
        'timing': 'With food to avoid stomach upset.',
        'price': '₹80',
        'originalPrice': '₹100'
      },
      {
        'name': 'Azithromyciin',
        'manufacturer': 'By MedCare',
        'image': 'assets/Azithromyciin.png',
        'category': 'Anti Biotics',
        'description': 'Treats bacterial infections like pneumonia and bronchitis.',
        'dosage': '500 mg once a day.',
        'timing': 'With or without food.',
        'price': '₹120',
        'originalPrice': '₹150'
      },
      {
        'name': 'Clarithromycin',
        'manufacturer': 'By HealthyPharma',
        'image': 'assets/Clarithromycin.png',
        'category': 'Anti Biotics',
        'description': 'Treats bacterial infections such as bronchitis, pneumonia, and skin infections.',
        'dosage': '250-500 mg twice a day.',
        'timing': 'With or without food.',
        'price': '₹130',
        'originalPrice': '₹160'
      },
      {
        'name': 'Metronidazole',
        'manufacturer': 'By MediCare',
        'image': 'assets/Metronidazole1.png',
        'category': 'Anti Biotics',
        'description': 'Used for treating infections caused by bacteria and parasites.',
        'dosage': '500 mg twice a day.',
        'timing': 'With or without food.',
        'price': '₹110',
        'originalPrice': '₹140'
      },
      {
        'name': 'Cephalexin',
        'manufacturer': 'By WellMeds',
        'image': 'assets/Cephalexin.png',
        'category': 'Anti Biotics',
        'description': 'Treats bacterial infections like ear infections, urinary tract infections, and skin infections.',
        'dosage': '500 mg every 6-12 hours.',
        'timing': 'With or without food.',
        'price': '₹140',
        'originalPrice': '₹180'
      },
      {
        'name': 'Levofloxacicn',
        'manufacturer': 'By PharmaBest',
        'image': 'assets/Levofloxacicn.png',
        'category': 'Anti Biotics',
        'description': 'Used for treating pneumonia, bronchitis, and urinary tract infections.',
        'dosage': '250-750 mg once a day.',
        'timing': 'With or without food.',
        'price': '₹220',
        'originalPrice': '₹250'
      },
      {
        'name': 'Trimethoprim',
        'manufacturer': 'By MediCo',
        'image': 'assets/Trimethoprim.png',
        'category': 'Anti Biotics',
        'description': 'Used to treat urinary tract infections.',
        'dosage': '100-200 mg twice a day.',
        'timing': 'With or without food.',
        'price': '₹80',
        'originalPrice': '₹100'
      },
      {
        'name': 'Tetracyine',
        'manufacturer': 'By BioPharma',
        'image': 'assets/Tetracyine.png',
        'category': 'Anti Biotics',
        'description': 'Treats various bacterial infections.',
        'dosage': '250-500 mg every 6 hrs.',
        'timing': 'With or without food.',
        'price': '₹90',
        'originalPrice': '₹120'
      }
    ]
  };

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;

    Widget page;
    switch (index) {
      case 0:
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => HomePage()), (route) => false);
        break;
      case 1:
        return;
      case 2:
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => WishlistPage()), (route) => false);
        break;
      case 3:
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => CartPage()), (route) => false);
        break;
      case 4:
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => ProfilePage()), (route) => false);
        break;
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialCategory != null) {
      _selectedCategory = widget.initialCategory!;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _navigateToMedicineDetail(Map<String, dynamic> medicine) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MedicineDetailPage(medicine: medicine)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryBlue = const Color(0xFF005587);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          _selectedCategory,
          style: theme.textTheme.titleLarge,
        ),
      ),
      body: Column(
        children: [
          // Category selection
          Container(
            height: 100,
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category['name'] == _selectedCategory;
                return _buildCategoryItem(
                  category['icon'],
                  category['name'],
                  isSelected,
                  primaryBlue,
                      () {
                    setState(() {
                      _selectedCategory = category['name'];
                    });
                  },
                );
              },
            ),
          ),

          if (_selectedCategory == 'Categories')
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.category_outlined,
                      size: 64,
                      color: AppTheme.neutralGray,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Please select a category',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: AppTheme.neutralGray,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Show medicines when category is selected
          if (_selectedCategory != 'Categories')
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: _medicinesByCategory[_selectedCategory]?.length ?? 0,
                itemBuilder: (context, index) {
                  final medicine = _medicinesByCategory[_selectedCategory]![index];
                  return GestureDetector(
                    onTap: () => _navigateToMedicineDetail(medicine),
                    child: _buildMedicineCard(medicine, theme, primaryBlue),
                  );
                },
              ),
            ),
        ],
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          bottomNavigationBarTheme: theme.bottomNavigationBarTheme,
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Category'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Wishlist'),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(
      IconData icon,
      String label,
      bool isSelected,
      Color primaryColor,
      VoidCallback onTap,
      ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        margin: EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? primaryColor : AppTheme.neutralGray.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? primaryColor : AppTheme.neutralGray,
              size: 24,
            ),
            SizedBox(height: 8),
            Text(
              label.replaceAll('\n', ' '),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isSelected ? primaryColor : AppTheme.neutralGray,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ).copyWith(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? primaryColor : AppTheme.neutralGray,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicineCard(
      Map<String, dynamic> medicine,
      ThemeData theme,
      Color primaryColor,
      ) {
    return GestureDetector(
      onTap: () => _navigateToMedicineDetail(medicine),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  medicine['image'],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 120,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                medicine['name'],
                style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
              child: Text(
                medicine['manufacturer'],
                style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}