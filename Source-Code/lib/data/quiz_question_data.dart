import '../models/heritage_category.dart';
import '../models/quiz_question.dart';
import 'heritage_topics_data.dart';

const HeritageCategory _cAncient = HeritageCategory.ancientWonders;
const HeritageCategory _cIndian = HeritageCategory.indianHeritage;
const HeritageCategory _cWorld = HeritageCategory.worldMonuments;
const HeritageCategory _cArt = HeritageCategory.artArchitecture;
const HeritageCategory _cTraditions = HeritageCategory.culturalTraditions;
final HeritageCategory _cMaritime = heritageCategoriesData[5];
final HeritageCategory _cSacred = heritageCategoriesData[6];
final HeritageCategory _cForts = heritageCategoriesData[7];
final HeritageCategory _cArch = heritageCategoriesData[8];
final HeritageCategory _cCrafts = heritageCategoriesData[9];

/// 100 curated offline MCQ and True/False questions across all 10 heritage categories
/// and Easy/Medium/Hard difficulty levels.
final List<QuizQuestion> quizQuestionsData = List<QuizQuestion>.unmodifiable(
  <QuizQuestion>[
    // =========================================================================
    // 1. Ancient Wonders (10 questions: 7 MCQ, 3 T/F | 4 Easy, 4 Medium, 2 Hard)
    // =========================================================================
    QuizQuestion.multipleChoice(
      id: 'qq_001',
      topicId: 'topic_01_giza',
      category: _cAncient,
      difficulty: QuizDifficulty.easy,
      prompt: 'Which Egyptian pharaoh commissioned the Great Pyramid of Giza?',
      options: <String>['Khufu', 'Tutankhamun', 'Ramesses II', 'Akhenaten'],
      correctIndex: 0,
      explanation:
          'Pharaoh Khufu built the Great Pyramid around 2560 BCE during Egypt\'s Fourth Dynasty.',
      region: 'North Africa',
      era: 'c. 2560 BCE',
      tags: <String>['giza', 'egypt', 'khufu'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_002',
      topicId: 'topic_01_giza',
      category: _cAncient,
      difficulty: QuizDifficulty.medium,
      prompt:
          'What gleaming stone originally formed the outer casing of the Great Pyramid?',
      options: <String>[
        'White Tura limestone',
        'Black basalt',
        'Red porphyry',
        'Green serpentine',
      ],
      correctIndex: 0,
      explanation:
          'Polished white Tura limestone slabs originally covered the pyramid, reflecting sunlight brightly.',
      region: 'North Africa',
      era: 'c. 2560 BCE',
      tags: <String>['giza', 'limestone'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_003',
      topicId: 'topic_01_giza',
      category: _cAncient,
      difficulty: QuizDifficulty.hard,
      prompt:
          'From which distant quarry were the heavy granite ceiling beams of the King\'s Chamber hauled?',
      options: <String>['Aswan', 'Thebes', 'Alexandria', 'Memphis'],
      correctIndex: 0,
      explanation:
          'Massive granite slabs were quarried at Aswan and barged over 800 km north along the Nile.',
      region: 'North Africa',
      era: 'c. 2560 BCE',
      tags: <String>['aswan', 'granite'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_004',
      topicId: 'topic_02_petra',
      category: _cAncient,
      difficulty: QuizDifficulty.easy,
      prompt: 'Which ancient Arabian kingdom built the rock-cut city of Petra?',
      options: <String>['Nabataeans', 'Phoenicians', 'Assyrians', 'Minoans'],
      correctIndex: 0,
      explanation:
          'The Nabataeans established Petra as their caravan capital in southern Jordan.',
      region: 'Middle East',
      era: '4th Century BCE',
      tags: <String>['petra', 'nabataean'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_005',
      topicId: 'topic_02_petra',
      category: _cAncient,
      difficulty: QuizDifficulty.medium,
      prompt:
          'How did Nabataean sculptors carve monumental cliff facades like Al-Khazneh?',
      options: <String>[
        'Top-down using rock-cut ledges',
        'Bottom-up on iron towers',
        'Pre-carved blocks lifted by cranes',
        'Cast in desert lime concrete',
      ],
      correctIndex: 0,
      explanation:
          'Unfinished tombs show horizontal ledges cut at the cliff top so masons could carve downward.',
      region: 'Middle East',
      era: '1st Century CE',
      tags: <String>['petra', 'carving'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_006',
      topicId: 'topic_03_parthenon',
      category: _cAncient,
      difficulty: QuizDifficulty.medium,
      prompt:
          'What subtle architectural swelling was given to Parthenon columns to counter optical illusion?',
      options: <String>['Entasis', 'Oculus', 'Voussoir', 'Spandrel'],
      correctIndex: 0,
      explanation:
          'Entasis—a slight convex curve along each marble shaft—prevents columns from looking concave against bright sky.',
      region: 'Southern Europe',
      era: '5th Century BCE',
      tags: <String>['parthenon', 'entasis'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_007',
      topicId: 'topic_04_colosseum',
      category: _cAncient,
      difficulty: QuizDifficulty.hard,
      prompt:
          'What name was given to the two-level subterranean stage corridors beneath the Roman Colosseum?',
      options: <String>['Hypogeum', 'Peristyle', 'Narthex', 'Clerestory'],
      correctIndex: 0,
      explanation:
          'Added under Emperor Domitian, the hypogeum housed lifts, cages, and stage machinery beneath the wooden sand floor.',
      region: 'Southern Europe',
      era: 'Late 1st Century CE',
      tags: <String>['colosseum', 'hypogeum'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_008',
      topicId: 'topic_01_giza',
      category: _cAncient,
      difficulty: QuizDifficulty.easy,
      prompt:
          'The Great Pyramid of Giza is the only surviving monument of the original Seven Wonders of the Ancient World.',
      answer: true,
      explanation:
          'All six other classical wonders were destroyed by earthquakes, fire, or collapse, leaving Giza standing.',
      region: 'North Africa',
      era: 'Antiquity',
      tags: <String>['giza', 'wonders'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_009',
      topicId: 'topic_03_parthenon',
      category: _cAncient,
      difficulty: QuizDifficulty.medium,
      prompt:
          'The sculptures of the Parthenon were originally left completely unpainted bare white marble.',
      answer: false,
      explanation:
          'Multispectral studies confirm Greek marble reliefs were richly painted in reds, Egyptian blues, and gold leaf.',
      region: 'Southern Europe',
      era: '5th Century BCE',
      tags: <String>['parthenon', 'polychrome'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_010',
      topicId: 'topic_04_colosseum',
      category: _cAncient,
      difficulty: QuizDifficulty.easy,
      prompt:
          'The Roman Colosseum used numbered entrance arches to guide tens of thousands of spectators.',
      answer: true,
      explanation:
          'Seventy-six numbered outer arches and radial corridors allowed crowds to enter and exit efficiently.',
      region: 'Southern Europe',
      era: '80 CE',
      tags: <String>['colosseum', 'rome'],
    ),

    // =========================================================================
    // 2. Indian Heritage (10 questions: 7 MCQ, 3 T/F | 4 Easy, 4 Medium, 2 Hard)
    // =========================================================================
    QuizQuestion.multipleChoice(
      id: 'qq_011',
      topicId: 'topic_05_brihadisvara',
      category: _cIndian,
      difficulty: QuizDifficulty.easy,
      prompt: 'In which Tamil Nadu city does the Brihadisvara Temple stand?',
      options: <String>['Thanjavur', 'Madurai', 'Kanchipuram', 'Chidambaram'],
      correctIndex: 0,
      explanation:
          'Completed in 1010 CE by Rajaraja Chola I, the Brihadisvara Temple anchors Thanjavur.',
      region: 'South Asia',
      era: '1010 CE',
      tags: <String>['chola', 'thanjavur'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_012',
      topicId: 'topic_05_brihadisvara',
      category: _cIndian,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Which feature distinguishes the masonry of the Brihadisvara Temple vimana?',
      options: <String>[
        'Interlocking granite blocks without mortar',
        'Timber-framed brick arches',
        'Cast iron tension rings',
        'Soft coral lime blocks',
      ],
      correctIndex: 0,
      explanation:
          'Chola builders hauled granite into the Kaveri delta and interlocked blocks using precision joints without mortar.',
      region: 'South Asia',
      era: '11th Century CE',
      tags: <String>['granite', 'masonry'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_013',
      topicId: 'topic_06_ajanta_ellora',
      category: _cIndian,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Which three religious traditions are represented side by side in the Ellora Caves?',
      options: <String>[
        'Buddhist, Hindu, and Jain',
        'Zoroastrian, Greek, and Sikh',
        'Vedic, Roman, and Tibetan',
        'Shinto, Jain, and Sufi',
      ],
      correctIndex: 0,
      explanation:
          'Ellora preserves 34 rock-cut caves spanning Buddhist, Hindu, and Jain sanctuaries carved in shared harmony.',
      region: 'South Asia',
      era: '6th – 10th Century CE',
      tags: <String>['ellora', 'caves'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_014',
      topicId: 'topic_06_ajanta_ellora',
      category: _cIndian,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Which dynasty patronized the monolithic Kailasa Temple (Cave 16) at Ellora?',
      options: <String>['Rashtrakuta', 'Maurya', 'Pala', 'Kushan'],
      correctIndex: 0,
      explanation:
          'Rashtrakuta King Krishna I commissioned Cave 16 in the 8th century CE, carved top-down from a single basalt cliff.',
      region: 'South Asia',
      era: '8th Century CE',
      tags: <String>['kailasa', 'rashtrakuta'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_015',
      topicId: 'topic_07_rani_ki_vav',
      category: _cIndian,
      difficulty: QuizDifficulty.medium,
      prompt:
          'What architectural philosophy guided the design of Rani ki Vav in Patan, Gujarat?',
      options: <String>[
        'An inverted temple honoring the sanctity of water',
        'A fortified gunpowder magazine',
        'A dry astronomical sundial',
        'An open-air river wharf',
      ],
      correctIndex: 0,
      explanation:
          'Built by Queen Udayamati, Rani ki Vav descends seven sculpted pavilion levels like an inverted subterranean shrine.',
      region: 'South Asia',
      era: '11th Century CE',
      tags: <String>['stepwell', 'gujarat'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_016',
      topicId: 'topic_08_hampi',
      category: _cIndian,
      difficulty: QuizDifficulty.medium,
      prompt:
          'What acoustic marvel is found inside the Maha Mandapa of Hampi\'s Vittala Temple?',
      options: <String>[
        'Monolithic granite pillars that resonate with musical notes',
        'A copper dome whispering across two hills',
        'Bronze pipes powered by river tides',
        'Obsidian gongs hung from teak beams',
      ],
      correctIndex: 0,
      explanation:
          'Slender clustered granite colonnettes in the Vittala Temple produce distinct percussive tones when tapped gently.',
      region: 'South Asia',
      era: '16th Century CE',
      tags: <String>['hampi', 'musical-pillars'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_017',
      topicId: 'topic_07_rani_ki_vav',
      category: _cIndian,
      difficulty: QuizDifficulty.hard,
      prompt:
          'What natural process helped preserve Rani ki Vav\'s delicate sandstone carvings for centuries?',
      options: <String>[
        'Silting from Saraswati River floods buried and shielded them',
        'Continuous lime whitewashing by guilds',
        'Volcanic ash from Mount Abu',
        'Dense coastal salt crusts',
      ],
      correctIndex: 0,
      explanation:
          'River silt filled the deep stepwell for centuries, protecting sculptures until excavation in the 1980s.',
      region: 'South Asia',
      era: 'Medieval to 1980s',
      tags: <String>['rani-ki-vav', 'conservation'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_018',
      topicId: 'topic_06_ajanta_ellora',
      category: _cIndian,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Ajanta Caves are famous for ancient Buddhist murals painted with natural mineral pigments.',
      answer: true,
      explanation:
          'Ajanta\'s caves preserve 5th-century tempera murals illustrating Jataka stories on mud-plastered basalt.',
      region: 'South Asia',
      era: '5th Century CE',
      tags: <String>['ajanta', 'murals'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_019',
      topicId: 'topic_05_brihadisvara',
      category: _cIndian,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Brihadisvara Temple\'s plinth inscriptions record names of over 400 dancers and musicians.',
      answer: true,
      explanation:
          'Chola Tamil epigraphy along the temple base provides detailed staffing, salary, and endowment records.',
      region: 'South Asia',
      era: '11th Century CE',
      tags: <String>['inscriptions', 'chola'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_020',
      topicId: 'topic_08_hampi',
      category: _cIndian,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Hampi served as the capital of the Vijayanagara Empire beside the Tungabhadra River.',
      answer: true,
      explanation:
          'Hampi\'s boulder landscape housed the imperial capital of Vijayanagara from the 14th to 16th centuries.',
      region: 'South Asia',
      era: '14th – 16th Century CE',
      tags: <String>['hampi', 'vijayanagara'],
    ),

    // =========================================================================
    // 3. World Monuments (10 questions: 7 MCQ, 3 T/F | 4 Easy, 4 Medium, 2 Hard)
    // =========================================================================
    QuizQuestion.multipleChoice(
      id: 'qq_021',
      topicId: 'topic_09_machu_picchu',
      category: _cWorld,
      difficulty: QuizDifficulty.easy,
      prompt: 'Which civilization constructed the mountain citadel of Machu Picchu?',
      options: <String>['Inca', 'Maya', 'Aztec', 'Olmec'],
      correctIndex: 0,
      explanation:
          'Built around 1450 CE under Emperor Pachacuti, Machu Picchu is an iconic Inca royal estate in Peru.',
      region: 'South America',
      era: 'c. 1450 CE',
      tags: <String>['machu-picchu', 'inca'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_022',
      topicId: 'topic_09_machu_picchu',
      category: _cWorld,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Why do Inca trapezoidal doorways and mortarless ashlar walls survive Andean earthquakes?',
      options: <String>[
        'Interlocking stones vibrate slightly and resettle without snapping mortar',
        'Hollow lead pipes flex inside the granite',
        'Bronze rivets bolt every stone course',
        'Deep clay cushions isolate the hill peak',
      ],
      correctIndex: 0,
      explanation:
          'Dry-stone polygonal joints shift briefly during tremors and drop back securely into place.',
      region: 'South America',
      era: '15th Century CE',
      tags: <String>['seismic', 'ashlar'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_023',
      topicId: 'topic_10_angkor_wat',
      category: _cWorld,
      difficulty: QuizDifficulty.medium,
      prompt:
          'What vital structural role does Angkor Wat\'s 190-meter-wide moat perform?',
      options: <String>[
        'Stabilizes groundwater under the sandy temple foundation',
        'Generates hydroelectric current for lanterns',
        'Supplies drinking water exclusively to Phnom Penh',
        'Cools molten bronze foundries inside the towers',
      ],
      correctIndex: 0,
      explanation:
          'Consistent moat water prevents wet-dry seasonal soil shrinkage under Angkor Wat\'s massive sandstone towers.',
      region: 'Southeast Asia',
      era: '12th Century CE',
      tags: <String>['angkor-wat', 'moat'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_024',
      topicId: 'topic_11_taj_mahal',
      category: _cWorld,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Which famous white marble was used to clad the Taj Mahal in Agra?',
      options: <String>[
        'Makrana marble',
        'Carrara marble',
        'Pentelic marble',
        'Parian marble',
      ],
      correctIndex: 0,
      explanation:
          'Translucent white Makrana marble from Rajasthan gives the Taj Mahal its luminous color shifts across the day.',
      region: 'South Asia',
      era: '17th Century CE',
      tags: <String>['taj-mahal', 'makrana'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_025',
      topicId: 'topic_11_taj_mahal',
      category: _cWorld,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Why do the Taj Mahal\'s four corner minarets lean slightly outward from the main tomb?',
      options: <String>[
        'So a collapsing minaret would fall away from the central mausoleum',
        'To counterbalance wind from the Yamuna River',
        'Due to uneven settling of marble quarries',
        'To match Persian sundial shadows at noon',
      ],
      correctIndex: 0,
      explanation:
          'Mughal architects tilted the minarets slightly outward as a deliberate earthquake safety measure.',
      region: 'South Asia',
      era: '1632 – 1648 CE',
      tags: <String>['minarets', 'mughal'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_026',
      topicId: 'topic_12_great_wall',
      category: _cWorld,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Which surprising organic ingredient strengthened Ming-era mortar on the Great Wall?',
      options: <String>[
        'Glutinous (sticky) rice porridge',
        'Crushed bamboo leaves',
        'Fermented tea resin',
        'Silk cocoon fibers',
      ],
      correctIndex: 0,
      explanation:
          'Amylopectin in sticky rice soup reacted with slaked lime to produce tough, water-resistant mortar.',
      region: 'East Asia',
      era: 'Ming Dynasty',
      tags: <String>['great-wall', 'mortar'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_027',
      topicId: 'topic_10_angkor_wat',
      category: _cWorld,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Which Khmer king commissioned Angkor Wat in the early 12th century CE?',
      options: <String>[
        'Suryavarman II',
        'Jayavarman VII',
        'Indravarman I',
        'Yasovarman I',
      ],
      correctIndex: 0,
      explanation:
          'Suryavarman II built Angkor Wat both as state temple and royal monument modeled on Mount Meru.',
      region: 'Southeast Asia',
      era: 'Early 12th Century CE',
      tags: <String>['khmer', 'suryavarman'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_028',
      topicId: 'topic_09_machu_picchu',
      category: _cWorld,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Over half of Machu Picchu\'s total construction effort lies hidden underground as drainage and retaining walls.',
      answer: true,
      explanation:
          'Deep stone foundations and layered gravel terraces prevent heavy mountain rains from washing out the slopes.',
      region: 'South America',
      era: '15th Century CE',
      tags: <String>['machu-picchu', 'terraces'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_029',
      topicId: 'topic_12_great_wall',
      category: _cWorld,
      difficulty: QuizDifficulty.easy,
      prompt:
          'The Great Wall of China is a single unbroken wall built during just one emperor\'s lifetime.',
      answer: false,
      explanation:
          'It is a multi-dynastic network of walls, trenches, and beacon towers built and rebuilt over more than two millennia.',
      region: 'East Asia',
      era: '7th Century BCE – 17th Century CE',
      tags: <String>['great-wall', 'china'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_030',
      topicId: 'topic_11_taj_mahal',
      category: _cWorld,
      difficulty: QuizDifficulty.easy,
      prompt:
          'The Taj Mahal\'s floral patterns are painted onto marble surfaces rather than inlaid with stones.',
      answer: false,
      explanation:
          'Artisans used parchin kari—inlaying cut jasper, jade, and carnelian flush into carved marble recesses.',
      region: 'South Asia',
      era: '17th Century CE',
      tags: <String>['taj-mahal', 'parchin-kari'],
    ),

    // =========================================================================
    // 4. Art & Architecture (10 questions: 7 MCQ, 3 T/F | 4 Easy, 4 Medium, 2 Hard)
    // =========================================================================
    QuizQuestion.multipleChoice(
      id: 'qq_031',
      topicId: 'topic_13_hagia_sophia',
      category: _cArt,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Which structural element allowed Hagia Sophia\'s circular dome to sit atop a square hall?',
      options: <String>[
        'Four curved triangular pendentives',
        'Wooden flying buttresses',
        'Pre-stressed steel cables',
        'Flat corbeled lintels',
      ],
      correctIndex: 0,
      explanation:
          'Pendentives smoothly channel the circular dome\'s weight down onto four massive square piers.',
      region: 'Transcontinental',
      era: '537 CE',
      tags: <String>['hagia-sophia', 'pendentives'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_032',
      topicId: 'topic_13_hagia_sophia',
      category: _cArt,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Who were the two Greek mathematician-architects appointed by Emperor Justinian I to design Hagia Sophia?',
      options: <String>[
        'Anthemius of Tralles and Isidore of Miletus',
        'Iktinos and Kallikrates',
        'Vitruvius and Apollodorus',
        'Brunelleschi and Alberti',
      ],
      correctIndex: 0,
      explanation:
          'Anthemius and Isidore applied advanced geometry to raise the soaring dome in less than six years.',
      region: 'Transcontinental',
      era: '532 – 537 CE',
      tags: <String>['byzantine', 'architects'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_033',
      topicId: 'topic_14_alhambra',
      category: _cArt,
      difficulty: QuizDifficulty.easy,
      prompt:
          'In which Spanish city is the Moorish Alhambra palace complex located?',
      options: <String>['Granada', 'Seville', 'Toledo', 'Valencia'],
      correctIndex: 0,
      explanation:
          'Overlooking Granada against the Sierra Nevada, the Alhambra was the palace-fortress of the Nasrid dynasty.',
      region: 'Southern Europe',
      era: '13th – 14th Century CE',
      tags: <String>['alhambra', 'spain'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_034',
      topicId: 'topic_14_alhambra',
      category: _cArt,
      difficulty: QuizDifficulty.medium,
      prompt:
          'What are the honeycomb-like sculpted plaster vaults in the Alhambra\'s Hall of the Two Sisters called?',
      options: <String>['Muqarnas', 'Metopes', 'Frescoes', 'Gargoyles'],
      correctIndex: 0,
      explanation:
          'Over 5,000 interlocking muqarnas stucco prisms diffuse daylight across the starry vault.',
      region: 'Southern Europe',
      era: '14th Century CE',
      tags: <String>['muqarnas', 'nasrid'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_035',
      topicId: 'topic_15_sistine',
      category: _cArt,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Which technique did Michelangelo use to paint the Sistine Chapel ceiling?',
      options: <String>[
        'Buon fresco on fresh wet lime plaster',
        'Oil paint on stretched linen',
        'Encaustic beeswax on cedar panels',
        'Egg tempera on dry marble',
      ],
      correctIndex: 0,
      explanation:
          'In buon fresco, mineral pigments bond chemically into fresh lime plaster as it dries.',
      region: 'Southern Europe',
      era: '1508 – 1512 CE',
      tags: <String>['sistine', 'fresco'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_036',
      topicId: 'topic_16_chola_bronzes',
      category: _cArt,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Which casting method gives every Chola bronze sculpture a unique, non-repeatable mold?',
      options: <String>[
        'Lost-wax casting (madhuchista vidhana)',
        'Two-part sand casting',
        'Hammered sheet repoussé',
        'Cold die stamping',
      ],
      correctIndex: 0,
      explanation:
          'Because the Kaveri clay outer mold is broken open after pouring molten bronze, no two icons are identical.',
      region: 'South Asia',
      era: '9th – 13th Century CE',
      tags: <String>['chola-bronze', 'lost-wax'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_037',
      topicId: 'topic_16_chola_bronzes',
      category: _cArt,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Which Tamil Nadu town remains renowned for hereditary artisans continuing Chola lost-wax bronze casting?',
      options: <String>['Swamimalai', 'Nagercoil', 'Ooty', 'Tirunelveli'],
      correctIndex: 0,
      explanation:
          'Swamimalai stapatis along the Kaveri delta still sculpt beeswax models and cast icons using alluvial clay.',
      region: 'South Asia',
      era: 'Chola Era to Present',
      tags: <String>['swamimalai', 'bronze'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_038',
      topicId: 'topic_14_alhambra',
      category: _cArt,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Alhambra\'s glazed geometric zellij tilework demonstrates advanced mathematical plane symmetries.',
      answer: true,
      explanation:
          'Mathematicians have long studied the Alhambra\'s tilings for showcasing intricate geometric symmetry groups.',
      region: 'Southern Europe',
      era: '14th Century CE',
      tags: <String>['alhambra', 'symmetry'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_039',
      topicId: 'topic_15_sistine',
      category: _cArt,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Conservation of the Sistine Chapel in the 1980s–1990s revealed bright, vivid colors beneath centuries of soot.',
      answer: true,
      explanation:
          'Removing candle smoke and dark varnishes restored Michelangelo\'s bright greens, oranges, and violets.',
      region: 'Southern Europe',
      era: '1980 – 1994 CE',
      tags: <String>['sistine', 'restoration'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_040',
      topicId: 'topic_16_chola_bronzes',
      category: _cArt,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Chola bronzes are hollow sheet-copper shells soldered around wooden cores.',
      answer: false,
      explanation:
          'Chola festival bronzes were solid-cast in panchaloha alloy via the lost-wax technique.',
      region: 'South Asia',
      era: '10th – 12th Century CE',
      tags: <String>['bronze', 'chola'],
    ),

    // =========================================================================
    // 5. Cultural Traditions (10 questions: 7 MCQ, 3 T/F | 4 Easy, 4 Medium, 2 Hard)
    // =========================================================================
    QuizQuestion.multipleChoice(
      id: 'qq_041',
      topicId: 'topic_17_bharatanatyam',
      category: _cTraditions,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Which ancient Sanskrit treatise is the foundational text for Indian classical dance and drama?',
      options: <String>[
        'Natya Shastra',
        'Arthashastra',
        'Sushruta Samhita',
        'Brihat Samhita',
      ],
      correctIndex: 0,
      explanation:
          'Attributed to Bharata Muni, the Natya Shastra codifies posture, mudras, rasa, and stagecraft.',
      region: 'South Asia',
      era: '2nd Century BCE – 2nd Century CE',
      tags: <String>['bharatanatyam', 'natya-shastra'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_042',
      topicId: 'topic_17_bharatanatyam',
      category: _cTraditions,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Who standardized the modern Bharatanatyam concert repertoire (margam) in the 19th century?',
      options: <String>[
        'The Tanjore Quartet',
        'The Pandya Chroniclers',
        'The Nalanda Guild',
        'The Hampi Musicians',
      ],
      correctIndex: 0,
      explanation:
          'Four brothers—Chinnayya, Ponnayya, Sivanandam, and Vadivelu—structured the Alarippu-to-Tillana concert sequence.',
      region: 'South Asia',
      era: '19th Century CE',
      tags: <String>['tanjore-quartet', 'margam'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_043',
      topicId: 'topic_18_noh_kabuki',
      category: _cTraditions,
      difficulty: QuizDifficulty.medium,
      prompt:
          'How does a Noh actor express shifting emotions while wearing a single carved cypress mask?',
      options: <String>[
        'By tilting the mask slightly upward or downward under stage light',
        'By swapping painted paper inserts mid-dialogue',
        'By pulling hidden silk cords inside the wig',
        'By projecting shadows from behind a screen',
      ],
      correctIndex: 0,
      explanation:
          'Subtle upward (terasu) or downward (kumorasu) head angles change shadows on the carved face to convey joy or sorrow.',
      region: 'East Asia',
      era: '14th Century CE',
      tags: <String>['noh', 'masks'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_044',
      topicId: 'topic_18_noh_kabuki',
      category: _cTraditions,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Which theatrical innovation was pioneered by Japanese Kabuki stagehands in the 18th century?',
      options: <String>[
        'The revolving turntable stage (mawari-butai)',
        'Electric carbon-arc spotlights',
        'Proscenium velvet curtains',
        'Hydraulic steel fly-towers',
      ],
      correctIndex: 0,
      explanation:
          'Kabuki theaters invented the revolving wooden stage to transition whole scenes seamlessly in front of audiences.',
      region: 'East Asia',
      era: '18th Century CE',
      tags: <String>['kabuki', 'stagecraft'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_045',
      topicId: 'topic_19_griot',
      category: _cTraditions,
      difficulty: QuizDifficulty.easy,
      prompt:
          'What 21-string calabash harp-lute commonly accompanies West African griots?',
      options: <String>['Kora', 'Sitar', 'Oud', 'Shamisen'],
      correctIndex: 0,
      explanation:
          'Griots play the 21-string kora while reciting genealogies and epics such as the Epic of Sundiata.',
      region: 'West Africa',
      era: '13th Century CE – Present',
      tags: <String>['griot', 'kora'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_046',
      topicId: 'topic_20_quipu',
      category: _cTraditions,
      difficulty: QuizDifficulty.medium,
      prompt:
          'How did Inca record-keepers (khipukamayuq) store census and tribute numbers?',
      options: <String>[
        'Using base-10 knots tied along dyed cotton or camelid cords (quipu)',
        'By firing cuneiform wedges onto clay bricks',
        'By carving notches onto slate sundials',
        'By painting bark codices with cochineal ink',
      ],
      correctIndex: 0,
      explanation:
          'Quipu cords encoded base-10 totals through knot types, vertical positions, and thread color codes.',
      region: 'South America',
      era: '15th – 16th Century CE',
      tags: <String>['quipu', 'inca'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_047',
      topicId: 'topic_20_quipu',
      category: _cTraditions,
      difficulty: QuizDifficulty.hard,
      prompt:
          'What are the dense woven square emblems signaling social rank and lineage in fine Inca textiles called?',
      options: <String>['Tocapu', 'Ikats', 'Kartouches', 'Mandalas'],
      correctIndex: 0,
      explanation:
          'Tocapu motifs woven into fine qompi garments communicated status and regional identity across the Andes.',
      region: 'South America',
      era: '15th Century CE',
      tags: <String>['tocapu', 'textiles'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_048',
      topicId: 'topic_19_griot',
      category: _cTraditions,
      difficulty: QuizDifficulty.easy,
      prompt:
          'West African griots serve as living oral historians, genealogists, and community mediators.',
      answer: true,
      explanation:
          'Hereditary griot (jali) families preserve centuries of regional history, diplomacy, and praise poetry.',
      region: 'West Africa',
      era: 'Medieval to Present',
      tags: <String>['griot', 'oral-history'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_049',
      topicId: 'topic_17_bharatanatyam',
      category: _cTraditions,
      difficulty: QuizDifficulty.easy,
      prompt:
          'In Bharatanatyam, hand gestures called hastas or mudras are used solely for decorative balance without meaning.',
      answer: false,
      explanation:
          'Single- and double-hand mudras form a structured visual vocabulary expressing objects, deities, and emotions.',
      region: 'South Asia',
      era: 'Classical to Present',
      tags: <String>['mudras', 'bharatanatyam'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_050',
      topicId: 'topic_18_noh_kabuki',
      category: _cTraditions,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Noh theater was formalized in the 14th century by father-and-son playwrights Kan\'ami and Zeami.',
      answer: true,
      explanation:
          'Kan\'ami and Zeami refined Noh drama under Ashikaga shogunate patronage, making it one of the oldest living stage arts.',
      region: 'East Asia',
      era: '14th Century CE',
      tags: <String>['noh', 'zeami'],
    ),

    // =========================================================================
    // 6. Maritime & Silk Routes (10 questions: 7 MCQ, 3 T/F | 4 Easy, 4 Medium, 2 Hard)
    // =========================================================================
    QuizQuestion.multipleChoice(
      id: 'qq_051',
      topicId: 'topic_21_samarkand',
      category: _cMaritime,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Which turquoise-tiled public square forms the heart of Silk Road Samarkand?',
      options: <String>['The Registan', 'The Hippodrome', 'The Agora', 'The Zocalo'],
      correctIndex: 0,
      explanation:
          'Samarkand\'s Registan ("sandy place") is framed by three grand madrasas adorned in cobalt and turquoise tilework.',
      region: 'Central Asia',
      era: '15th – 17th Century CE',
      tags: <String>['samarkand', 'registan'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_052',
      topicId: 'topic_21_samarkand',
      category: _cMaritime,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Which 15th-century Timurid ruler built Samarkand\'s giant marble astronomical sextant?',
      options: <String>['Ulugh Beg', 'Genghis Khan', 'Babur', 'Kublai Khan'],
      correctIndex: 0,
      explanation:
          'Ulugh Beg built a 40-meter subterranean sextant and compiled the remarkably accurate Zij-i Sultani star catalog.',
      region: 'Central Asia',
      era: '1420s CE',
      tags: <String>['ulugh-beg', 'astronomy'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_053',
      topicId: 'topic_22_muziris',
      category: _cMaritime,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Which prized Malabar spice drew Roman Red Sea merchant ships to ancient Muziris in Kerala?',
      options: <String>['Black pepper', 'Saffron', 'Vanilla', 'Allspice'],
      correctIndex: 0,
      explanation:
          'Known as "black gold," Malabar black pepper was traded in vast quantities for Roman gold and amphora goods.',
      region: 'South Asia',
      era: '1st Century CE',
      tags: <String>['muziris', 'pepper'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_054',
      topicId: 'topic_22_muziris',
      category: _cMaritime,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Which archaeological site in Kerala has yielded Roman amphorae and Mediterranean glass linked to ancient Muziris?',
      options: <String>['Pattanam', 'Arikamedu', 'Lothal', 'Rakhigarhi'],
      correctIndex: 0,
      explanation:
          'Excavations at Pattanam near Kodungallur uncovered Roman amphora shards, beads, and maritime wharf remnants.',
      region: 'South Asia',
      era: '1st Century BCE – 4th Century CE',
      tags: <String>['pattanam', 'muziris'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_055',
      topicId: 'topic_23_mahabalipuram',
      category: _cMaritime,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Which dynasty carved Mahabalipuram\'s coastal Shore Temple and monolithic Pancha Rathas?',
      options: <String>['Pallava', 'Chera', 'Satavahana', 'Gupta'],
      correctIndex: 0,
      explanation:
          'Pallava kings Narasimhavarman I and II developed Mahabalipuram as a premier Coromandel port and stone-carving workshop.',
      region: 'South Asia',
      era: '7th – 8th Century CE',
      tags: <String>['mahabalipuram', 'pallava'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_056',
      topicId: 'topic_24_kilwa',
      category: _cMaritime,
      difficulty: QuizDifficulty.medium,
      prompt:
          'What natural marine building material was carved fresh from reefs to construct Kilwa Kisiwani\'s Great Mosque?',
      options: <String>[
        'Porites coral stone',
        'Mangrove driftwood',
        'Oyster shell plaster only',
        'Sunken Roman bricks',
      ],
      correctIndex: 0,
      explanation:
          'Swahili masons cut damp Porites coral blocks underwater, carved arches easily, and let them harden in sea air.',
      region: 'East Africa',
      era: '11th – 14th Century CE',
      tags: <String>['kilwa', 'coral'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_057',
      topicId: 'topic_24_kilwa',
      category: _cMaritime,
      difficulty: QuizDifficulty.hard,
      prompt:
          'How did medieval Kilwa elites often display prized Chinese porcelain bowls inside mosques and palaces?',
      options: <String>[
        'Inlaid directly into vaulted stone dome ceilings',
        'Ground into pigment for exterior paint',
        'Used as ballast inside anchor stones',
        'Melted into window glass panes',
      ],
      correctIndex: 0,
      explanation:
          'Chinese celadon and blue-and-white bowls were mortared into vaulted ceilings as shimmering emblems of maritime trade.',
      region: 'East Africa',
      era: '14th – 15th Century CE',
      tags: <String>['kilwa', 'porcelain'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_058',
      topicId: 'topic_22_muziris',
      category: _cMaritime,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Ancient sailors used predictable seasonal monsoon winds to cross the Arabian Sea between Egypt and Kerala.',
      answer: true,
      explanation:
          'Southwest summer monsoons carried fleets eastward to Malabar in roughly 40 days, with northeast winds aiding winter return.',
      region: 'Indian Ocean',
      era: '1st – 3rd Century CE',
      tags: <String>['monsoon', 'navigation'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_059',
      topicId: 'topic_23_mahabalipuram',
      category: _cMaritime,
      difficulty: QuizDifficulty.medium,
      prompt:
          'The Pancha Rathas at Mahabalipuram were built by stacking imported sandstone bricks.',
      answer: false,
      explanation:
          'Each of the five rathas was carved top-down from a single natural granite outcrop.',
      region: 'South Asia',
      era: '7th Century CE',
      tags: <String>['pancha-rathas', 'granite'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_060',
      topicId: 'topic_24_kilwa',
      category: _cMaritime,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Kilwa Kisiwani minted its own coins and traded gold along East African Indian Ocean routes.',
      answer: true,
      explanation:
          'Kilwa minted Arabic-inscribed copper and silver coins while linking Great Zimbabwe gold to Asian markets.',
      region: 'East Africa',
      era: '13th – 15th Century CE',
      tags: <String>['kilwa', 'coinage'],
    ),

    // =========================================================================
    // 7. Sacred & Pilgrimage Sites (10 questions: 7 MCQ, 3 T/F | 4 Easy, 4 Medium, 2 Hard)
    // =========================================================================
    QuizQuestion.multipleChoice(
      id: 'qq_061',
      topicId: 'topic_25_borobudur',
      category: _cSacred,
      difficulty: QuizDifficulty.easy,
      prompt:
          'On which Indonesian island is the massive 9th-century Buddhist monument of Borobudur located?',
      options: <String>['Java', 'Bali', 'Sumatra', 'Sulawesi'],
      correctIndex: 0,
      explanation:
          'Borobudur rises on Central Java\'s Kedu Plain surrounded by volcanic peaks.',
      region: 'Southeast Asia',
      era: '9th Century CE',
      tags: <String>['borobudur', 'java'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_062',
      topicId: 'topic_25_borobudur',
      category: _cSacred,
      difficulty: QuizDifficulty.medium,
      prompt:
          'How many perforated bell-shaped stupas encircle Borobudur\'s upper circular terraces?',
      options: <String>['72', '12', '36', '108'],
      correctIndex: 0,
      explanation:
          'Seventy-two lattice stupas shelter meditating Buddha statues across three concentric upper rings.',
      region: 'Southeast Asia',
      era: 'c. 800 CE',
      tags: <String>['borobudur', 'stupas'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_063',
      topicId: 'topic_26_sanchi',
      category: _cSacred,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Which Mauryan emperor commissioned the original brick core and polished pillar at Sanchi Great Stupa?',
      options: <String>[
        'Emperor Ashoka',
        'Chandragupta II',
        'Harshavardhana',
        'Kanishka',
      ],
      correctIndex: 0,
      explanation:
          'Ashoka erected the original brick stupa and inscribed Chunar sandstone pillar at Sanchi in the 3rd century BCE.',
      region: 'South Asia',
      era: '3rd Century BCE',
      tags: <String>['sanchi', 'ashoka'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_064',
      topicId: 'topic_26_sanchi',
      category: _cSacred,
      difficulty: QuizDifficulty.medium,
      prompt:
          'How is the Buddha represented on the 1st-century BCE sculpted torana gateways of Sanchi?',
      options: <String>[
        'Through sacred symbols like footprints, the Dharma Wheel, and Bodhi tree',
        'Exclusively as towering gilt-bronze statues',
        'Only through painted palm-leaf scrolls',
        'In marble Roman-toga portraits',
      ],
      correctIndex: 0,
      explanation:
          'Early Buddhist art at Sanchi used aniconic symbols—empty thrones, wheels, and trees—to evoke the Buddha\'s presence.',
      region: 'South Asia',
      era: '1st Century BCE',
      tags: <String>['torana', 'aniconic'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_065',
      topicId: 'topic_27_lalibela',
      category: _cSacred,
      difficulty: QuizDifficulty.medium,
      prompt:
          'How was the cruciform Church of St. George (Bete Giyorgis) at Lalibela created?',
      options: <String>[
        'Excavated straight downward from solid red volcanic bedrock',
        'Assembled from cedar beams imported from Lebanon',
        'Built atop a wooden island in Lake Tana',
        'Cast from river mud bricks',
      ],
      correctIndex: 0,
      explanation:
          'Builders dug deep trenches into volcanic tuff and carved the entire cross-shaped church out of the remaining central rock block.',
      region: 'East Africa',
      era: '13th Century CE',
      tags: <String>['lalibela', 'bete-giyorgis'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_066',
      topicId: 'topic_25_borobudur',
      category: _cSacred,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Which stone spouts drain tropical monsoon rain cleanly off Borobudur\'s carved galleries?',
      options: <String>[
        'Over a hundred gargoyle-like makara stone waterspouts',
        'Copper gutter pipes lined with teak',
        'Subterranean Roman lead siphons',
        'Bamboo aqueducts suspended from stupas',
      ],
      correctIndex: 0,
      explanation:
          'Carved makara spouts channel heavy Java downpours off each terrace before water can pool against relief walls.',
      region: 'Southeast Asia',
      era: '9th Century CE',
      tags: <String>['makara', 'drainage'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_067',
      topicId: 'topic_26_sanchi',
      category: _cSacred,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Craftspeople of which nearby trade guild helped carve Sanchi\'s delicate sandstone torana reliefs?',
      options: <String>[
        'Ivory-carvers of Vidisha',
        'Pearl-divers of Korkai',
        'Glassblowers of Murano',
        'Armourers of Taxila',
      ],
      correctIndex: 0,
      explanation:
          'A surviving inscription on Sanchi\'s southern gateway credits the ivory-carvers of nearby Vidisha.',
      region: 'South Asia',
      era: '1st Century BCE',
      tags: <String>['vidisha', 'sanchi'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_068',
      topicId: 'topic_27_lalibela',
      category: _cSacred,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Lalibela\'s eleven medieval rock-cut churches remain an active Ethiopian pilgrimage site today.',
      answer: true,
      explanation:
          'Continuous worship and major festivals like Timkat keep Lalibela a living sacred complex.',
      region: 'East Africa',
      era: '12th Century CE – Present',
      tags: <String>['lalibela', 'pilgrimage'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_069',
      topicId: 'topic_25_borobudur',
      category: _cSacred,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Borobudur\'s builders joined roughly two million volcanic andesite stones using thick Portland cement.',
      answer: false,
      explanation:
          'Borobudur was built without mortar using interlocking mortise-and-tenon volcanic stone joints.',
      region: 'Southeast Asia',
      era: '9th Century CE',
      tags: <String>['borobudur', 'andesite'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_070',
      topicId: 'topic_26_sanchi',
      category: _cSacred,
      difficulty: QuizDifficulty.medium,
      prompt:
          'The four-lion capital from Emperor Ashoka\'s pillars inspired India\'s national emblem.',
      answer: true,
      explanation:
          'Ashokan polished Chunar sandstone lion capitals became the model for the State Emblem of India.',
      region: 'South Asia',
      era: '3rd Century BCE',
      tags: <String>['ashoka', 'emblem'],
    ),

    // =========================================================================
    // 8. Forts & Royal Palaces (10 questions: 7 MCQ, 3 T/F | 4 Easy, 4 Medium, 2 Hard)
    // =========================================================================
    QuizQuestion.multipleChoice(
      id: 'qq_071',
      topicId: 'topic_28_chittorgarh',
      category: _cForts,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Why did Chittorgarh Fort\'s main approach wind through seven zigzagging pol gates?',
      options: <String>[
        'To slow charging war elephants and battering rams',
        'To collect toll taxes from passing ships',
        'To house royal botanical greenhouses',
        'To align cannon barrels with polar stars',
      ],
      correctIndex: 0,
      explanation:
          'Sharp hairpin turns and spiked wooden gates prevented straight-line momentum against fort doors.',
      region: 'South Asia',
      era: '15th Century CE',
      tags: <String>['chittorgarh', 'gates'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_072',
      topicId: 'topic_28_chittorgarh',
      category: _cForts,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Which Mewar ruler built the nine-story Vijay Stambha (Victory Tower) at Chittorgarh in 1448 CE?',
      options: <String>['Rana Kumbha', 'Rana Sanga', 'Prithviraj Chauhan', 'Raja Man Singh'],
      correctIndex: 0,
      explanation:
          'Rana Kumbha erected the richly sculpted nine-story tower to commemorate victory over Mahmud Khilji.',
      region: 'South Asia',
      era: '1448 CE',
      tags: <String>['vijay-stambha', 'kumbha'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_073',
      topicId: 'topic_29_forbidden_city',
      category: _cForts,
      difficulty: QuizDifficulty.easy,
      prompt:
          'What interlocking Chinese wooden bracket system lets Forbidden City halls flex during earthquakes without nails?',
      options: <String>['Dougong', 'Voussoir', 'Shikhara', 'Buttress'],
      correctIndex: 0,
      explanation:
          'Dougong wooden brackets distribute heavy tiled roof loads across columns while absorbing seismic vibration.',
      region: 'East Asia',
      era: '15th Century CE',
      tags: <String>['forbidden-city', 'dougong'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_074',
      topicId: 'topic_29_forbidden_city',
      category: _cForts,
      difficulty: QuizDifficulty.hard,
      prompt:
          'How did Ming builders transport the 200-tonne carved marble slab to the Forbidden City?',
      options: <String>[
        'By sliding sledges over winter roads coated with frozen well water',
        'By floating it inside copper-clad galleons up the Yangtze',
        'By cutting it into 2,000 tiny marble bricks',
        'By rolling it atop bronze ball bearings',
      ],
      correctIndex: 0,
      explanation:
          'Workers poured water from spaced roadside wells in freezing winter weather to create an ice track for sledges.',
      region: 'East Asia',
      era: '15th – 16th Century CE',
      tags: <String>['forbidden-city', 'logistics'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_075',
      topicId: 'topic_30_golconda',
      category: _cForts,
      difficulty: QuizDifficulty.easy,
      prompt:
          'What famous acoustic phenomenon can be tested beneath Golconda Fort\'s Fateh Darwaza entrance dome?',
      options: <String>[
        'A sharp handclap echoes clearly up to the hilltop Bala Hisar pavilion',
        'Whispering into a well plays pipe organ notes',
        'Cannons silent at the gate boom inside markets',
        'Wind blows bronze flutes inside flagpoles',
      ],
      correctIndex: 0,
      explanation:
          'The diamond-faceted arch focuses sound waves over a kilometer up the granite hill as an early guard signal.',
      region: 'South Asia',
      era: '16th Century CE',
      tags: <String>['golconda', 'acoustics'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_076',
      topicId: 'topic_30_golconda',
      category: _cForts,
      difficulty: QuizDifficulty.medium,
      prompt:
          'How did Golconda Fort\'s engineers deliver running water to upper hilltop royal baths?',
      options: <String>[
        'Using Persian wheels feeding concealed pressurized terracotta pipes',
        'Carrying leather skins exclusively by camel trains',
        'Pumping groundwater with steam engines',
        'Melting mountain snowpack along the ramparts',
      ],
      correctIndex: 0,
      explanation:
          'Concealed ceramic conduits and stone inspection vents raised water to upper gardens and hamams.',
      region: 'South Asia',
      era: '16th – 17th Century CE',
      tags: <String>['golconda', 'hydraulics'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_077',
      topicId: 'topic_28_chittorgarh',
      category: _cForts,
      difficulty: QuizDifficulty.hard,
      prompt:
          'How did hilltop fortresses like Chittorgarh survive prolonged dry-season sieges without nearby rivers?',
      options: <String>[
        'By storing monsoon runoff across dozens of plateau tanks and kunds',
        'By drilling 900-meter coastal desalination wells',
        'By importing ice blocks from Ladakh',
        'By capturing morning sea fog on brass nets',
      ],
      correctIndex: 0,
      explanation:
          'Chittorgarh featured over 80 reservoirs, stepwells, and tanks capturing seasonal rainwater across its mesa.',
      region: 'South Asia',
      era: 'Medieval Era',
      tags: <String>['chittorgarh', 'water'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_078',
      topicId: 'topic_29_forbidden_city',
      category: _cForts,
      difficulty: QuizDifficulty.easy,
      prompt:
          'The Forbidden City in Beijing is the world\'s largest surviving imperial timber palace complex.',
      answer: true,
      explanation:
          'Built between 1406 and 1420 CE, its ~980 buildings showcase monumental Ming-Qing wooden architecture.',
      region: 'East Asia',
      era: '1406 – 1420 CE',
      tags: <String>['forbidden-city', 'beijing'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_079',
      topicId: 'topic_30_golconda',
      category: _cForts,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Golconda Fort was built on a flat coastal marshland delta with no granite hills nearby.',
      answer: false,
      explanation:
          'Golconda rises atop a steep granite hill citadel near Hyderabad in Telangana.',
      region: 'South Asia',
      era: '16th Century CE',
      tags: <String>['golconda', 'hyderabad'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_080',
      topicId: 'topic_28_chittorgarh',
      category: _cForts,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Chittorgarh is part of the UNESCO World Heritage grouping known as the Hill Forts of Rajasthan.',
      answer: true,
      explanation:
          'It shares the UNESCO serial listing alongside Kumbhalgarh, Ranthambore, Gagron, Amber, and Jaisalmer.',
      region: 'South Asia',
      era: '7th – 16th Century CE',
      tags: <String>['rajasthan', 'unesco'],
    ),

    // =========================================================================
    // 9. Archaeological Parks & Ruins (10 questions: 7 MCQ, 3 T/F | 4 Easy, 4 Medium, 2 Hard)
    // =========================================================================
    QuizQuestion.multipleChoice(
      id: 'qq_081',
      topicId: 'topic_31_dholavira',
      category: _cArch,
      difficulty: QuizDifficulty.easy,
      prompt:
          'To which Bronze Age civilization does the planned city of Dholavira in Gujarat belong?',
      options: <String>[
        'Indus Valley (Harappan) Civilization',
        'Vedic Iron Age',
        'Mesopotamian Neo-Assyrian',
        'Mycenaean Greece',
      ],
      correctIndex: 0,
      explanation:
          'Located on Khadir Bet in the Rann of Kutch, Dholavira is a premier Harappan urban center.',
      region: 'South Asia',
      era: 'c. 2650 – 1450 BCE',
      tags: <String>['dholavira', 'harappan'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_082',
      topicId: 'topic_31_dholavira',
      category: _cArch,
      difficulty: QuizDifficulty.medium,
      prompt:
          'How did Harappan planners at arid Dholavira guarantee year-round water without a perennial river?',
      options: <String>[
        'By building 16 cascading rock-cut rainwater reservoirs around the city',
        'By piping snowmelt from the Himalayas',
        'By towing freshwater barges from Oman',
        'By using wind-driven desalination stills',
      ],
      correctIndex: 0,
      explanation:
          'Check-dams diverted flash seasonal streams into 16 stone-lined reservoirs ringing the citadel and lower towns.',
      region: 'South Asia',
      era: '3rd Millennium BCE',
      tags: <String>['reservoirs', 'dholavira'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_083',
      topicId: 'topic_31_dholavira',
      category: _cArch,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Of what bright mineral were the ten giant Indus script characters on the Dholavira signboard crafted?',
      options: <String>[
        'White gypsum inlay set into wood',
        'Hammered gold foil',
        'Blue lapis lazuli',
        'Fired glazed faience tiles',
      ],
      correctIndex: 0,
      explanation:
          'Measuring ~37 cm tall each, the ten gypsum-inlaid Indus glyphs formed an early monumental public sign.',
      region: 'South Asia',
      era: 'c. 2200 BCE',
      tags: <String>['indus-script', 'signboard'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_084',
      topicId: 'topic_32_pompeii',
      category: _cArch,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Which volcano\'s 79 CE eruption buried the Roman cities of Pompeii and Herculaneum?',
      options: <String>[
        'Mount Vesuvius',
        'Mount Etna',
        'Stromboli',
        'Mount Olympus',
      ],
      correctIndex: 0,
      explanation:
          'Mount Vesuvius buried Pompeii in meters of pumice and ash, freezing streets and homes in time.',
      region: 'Southern Europe',
      era: '79 CE',
      tags: <String>['pompeii', 'vesuvius'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_085',
      topicId: 'topic_32_pompeii',
      category: _cArch,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Why do Pompeii\'s paved streets feature spaced raised stone blocks across intersections?',
      options: <String>[
        'So pedestrians could cross dry while wagon wheels passed between them',
        'To anchor wooden parade grandstands',
        'To mark boundary lines between rival bakeries',
        'To hold bronze oil lamps at night',
      ],
      correctIndex: 0,
      explanation:
          'Raised basalt stepping stones kept walkers above rainwater runoff while matching standard Roman cart axle widths.',
      region: 'Southern Europe',
      era: '1st Century CE',
      tags: <String>['pompeii', 'streets'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_086',
      topicId: 'topic_33_teotihuacan',
      category: _cArch,
      difficulty: QuizDifficulty.medium,
      prompt:
          'What is the signature Mesoamerican architectural profile of sloped base plus framed panel popularized at Teotihuacan?',
      options: <String>[
        'Talud-tablero',
        'Corbelled gopuram',
        'Flying buttress',
        'Doric triglyph',
      ],
      correctIndex: 0,
      explanation:
          'Teotihuacan\'s talud-tablero temple facades influenced cities across Mesoamerica for centuries.',
      region: 'North America',
      era: '3rd Century CE',
      tags: <String>['teotihuacan', 'talud-tablero'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_087',
      topicId: 'topic_33_teotihuacan',
      category: _cArch,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Roughly how many degrees east of true north is Teotihuacan\'s Avenue of the Dead tilted?',
      options: <String>['15.5 degrees', '0 degrees', '45 degrees', '90 degrees'],
      correctIndex: 0,
      explanation:
          'The 15.5-degree tilt aligns Teotihuacan\'s monumental grid with astronomical horizon sunset dates.',
      region: 'North America',
      era: '1st – 4th Century CE',
      tags: <String>['teotihuacan', 'astronomy'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_088',
      topicId: 'topic_32_pompeii',
      category: _cArch,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Archaeologist Giuseppe Fiorelli developed plaster casts by filling hollow voids left in Pompeii\'s hardened ash.',
      answer: true,
      explanation:
          'Liquid plaster poured into compacted ash cavities preserved cloth folds, wooden doors, and garden root shapes.',
      region: 'Southern Europe',
      era: '1863 CE',
      tags: <String>['pompeii', 'fiorelli'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_089',
      topicId: 'topic_31_dholavira',
      category: _cArch,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Dholavira is built primarily of baked red brick with zero stone architecture.',
      answer: false,
      explanation:
          'Unlike brick-heavy Mohenjo-daro, Dholavira stands out for dressed sandstone walls, pillars, and rock-cut reservoirs.',
      region: 'South Asia',
      era: '3rd Millennium BCE',
      tags: <String>['dholavira', 'stone'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_090',
      topicId: 'topic_33_teotihuacan',
      category: _cArch,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Most Teotihuacan residents lived inside organized multi-family stuccoed apartment compounds.',
      answer: true,
      explanation:
          'Teotihuacan was uniquely planned around walled residential apartment compounds aligned to its central street grid.',
      region: 'North America',
      era: '3rd – 6th Century CE',
      tags: <String>['teotihuacan', 'urbanism'],
    ),

    // =========================================================================
    // 10. Living Crafts & Oral Epics (10 questions: 7 MCQ, 3 T/F | 4 Easy, 4 Medium, 2 Hard)
    // =========================================================================
    QuizQuestion.multipleChoice(
      id: 'qq_091',
      topicId: 'topic_34_patola',
      category: _cCrafts,
      difficulty: QuizDifficulty.easy,
      prompt:
          'What weaving technique makes Patan Patola silk saris reversible and extraordinarily labor-intensive?',
      options: <String>[
        'Double-ikat resist-dyeing of both warp and weft threads',
        'Digital Jacquard loom printing',
        'Gold wire embroidery applied after weaving',
        'Block-stamped wax batik',
      ],
      correctIndex: 0,
      explanation:
          'Both warp and weft yarns are resist-dyed prior to weaving so patterns align identically on both faces.',
      region: 'South Asia',
      era: '12th Century CE – Present',
      tags: <String>['patola', 'double-ikat'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_092',
      topicId: 'topic_34_patola',
      category: _cCrafts,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Approximately how long can it take master weavers to complete a single intricate Patan Patola sari?',
      options: <String>[
        'Four to six months',
        'Two afternoons',
        'One week',
        'Ten years',
      ],
      correctIndex: 0,
      explanation:
          'Measuring, tying, botanical dyeing, and millimeter-accurate hand weaving require several months per sari.',
      region: 'South Asia',
      era: 'Traditional Craft',
      tags: <String>['patola', 'salvi'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_093',
      topicId: 'topic_35_koodiyattam',
      category: _cCrafts,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Which resonant copper pot drum anchors the accompaniment in Kerala\'s Koodiyattam Sanskrit theater?',
      options: <String>['Mizhavu', 'Tabla', 'Djembe', 'Taiko'],
      correctIndex: 0,
      explanation:
          'Played by Nambiar percussionists inside temple koothambalams, the copper mizhavu gives Koodiyattam its deep cadence.',
      region: 'South Asia',
      era: '10th Century CE – Present',
      tags: <String>['koodiyattam', 'mizhavu'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_094',
      topicId: 'topic_35_koodiyattam',
      category: _cCrafts,
      difficulty: QuizDifficulty.medium,
      prompt:
          'What is the traditional custom-built wooden temple theater where Koodiyattam is staged called?',
      options: <String>[
        'Koothambalam',
        'Amphitheater',
        'Chaitya hall',
        'Baradari',
      ],
      correctIndex: 0,
      explanation:
          'Koothambalams feature sloped tiled roofs and carved wooden pillars tuned for intimate oil-lamp drama.',
      region: 'South Asia',
      era: 'Medieval to Present',
      tags: <String>['koothambalam', 'kerala'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_095',
      topicId: 'topic_36_murano',
      category: _cCrafts,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Why did Venice order all glassmaking furnaces relocated to Murano Island in 1291 CE?',
      options: <String>[
        'To prevent devastating fires in timber buildings and protect glass recipes',
        'Because Murano sat atop volcanic lava',
        'To ship glass exclusively to Antarctica',
        'Because river water froze in central Venice',
      ],
      correctIndex: 0,
      explanation:
          'Moving hot furnaces offshore protected wooden Venice from fire while keeping guild trade secrets closely guarded.',
      region: 'Southern Europe',
      era: '1291 CE',
      tags: <String>['murano', 'venice'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_096',
      topicId: 'topic_36_murano',
      category: _cCrafts,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Which colorful Murano technique fuses cross-sections of layered glass canes to create "thousand flowers" patterns?',
      options: <String>['Millefiori', 'Sgraffito', 'Champlevé', 'Niello'],
      correctIndex: 0,
      explanation:
          'Millefiori ("thousand flowers") arranges tiny star- and flower-patterned glass slices inside molten vessels.',
      region: 'Southern Europe',
      era: '15th Century CE – Present',
      tags: <String>['millefiori', 'glass'],
    ),
    QuizQuestion.multipleChoice(
      id: 'qq_097',
      topicId: 'topic_36_murano',
      category: _cCrafts,
      difficulty: QuizDifficulty.hard,
      prompt:
          'Which 15th-century Murano master pioneered remarkably pure, clear glass known as cristallo?',
      options: <String>[
        'Angelo Barovier',
        'Andrea Palladio',
        'Donato Bramante',
        'Benvenuto Cellini',
      ],
      correctIndex: 0,
      explanation:
          'Around 1450 CE, Angelo Barovier purified plant-ash soda to create crystal-clear cristallo prized across Europe.',
      region: 'Southern Europe',
      era: '15th Century CE',
      tags: <String>['cristallo', 'barovier'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_098',
      topicId: 'topic_35_koodiyattam',
      category: _cCrafts,
      difficulty: QuizDifficulty.easy,
      prompt:
          'Koodiyattam is recognized by UNESCO as an Intangible Cultural Heritage Sanskrit theater tradition.',
      answer: true,
      explanation:
          'Proclaimed in 2001, Koodiyattam is India\'s oldest living continuous Sanskrit performance art.',
      region: 'South Asia',
      era: '10th Century CE – Present',
      tags: <String>['koodiyattam', 'unesco'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_099',
      topicId: 'topic_34_patola',
      category: _cCrafts,
      difficulty: QuizDifficulty.medium,
      prompt:
          'Traditional Patan Patola weavers rely exclusively on synthetic petrochemical dyes.',
      answer: false,
      explanation:
          'Master Salvi weavers use natural botanical dyes like madder root, marigold, indigo, and pomegranate rind.',
      region: 'South Asia',
      era: 'Medieval to Present',
      tags: <String>['patola', 'botanical-dyes'],
    ),
    QuizQuestion.trueFalse(
      id: 'qq_100',
      topicId: 'topic_35_koodiyattam',
      category: _cCrafts,
      difficulty: QuizDifficulty.hard,
      prompt:
          'In Koodiyattam performances, actors elaborate entire verses solely through eye movement (netrabhinaya) under an oil lamp.',
      answer: true,
      explanation:
          'Illuminated by a tall bronze nilavilakku lamp, Koodiyattam actors use highly disciplined eye and facial gestures.',
      region: 'South Asia',
      era: 'Medieval to Present',
      tags: <String>['koodiyattam', 'netrabhinaya'],
    ),
  ],
);

/// Returns all questions belonging to [categoryId].
List<QuizQuestion> questionsForCategory(String categoryId) {
  return quizQuestionsData
      .where((q) => q.category.id == categoryId)
      .toList(growable: false);
}

/// Returns all questions matching [difficulty].
List<QuizQuestion> questionsForDifficulty(QuizDifficulty difficulty) {
  return quizQuestionsData
      .where((q) => q.difficulty == difficulty)
      .toList(growable: false);
}

/// Returns all questions matching [type].
List<QuizQuestion> questionsForType(QuizQuestionType type) {
  return quizQuestionsData
      .where((q) => q.type == type)
      .toList(growable: false);
}
