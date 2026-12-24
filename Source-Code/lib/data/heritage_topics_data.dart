import 'package:material_ui/material_ui.dart';

import '../models/heritage_category.dart';
import '../models/heritage_topic.dart';
import '../models/learning_fact.dart';

/// Ten curated heritage categories powering Mindora's learning & quiz catalog.
const List<HeritageCategory> heritageCategoriesData = <HeritageCategory>[
  HeritageCategory.ancientWonders,
  HeritageCategory.indianHeritage,
  HeritageCategory.worldMonuments,
  HeritageCategory.artArchitecture,
  HeritageCategory.culturalTraditions,
  HeritageCategory(
    id: 'maritime_silk_routes',
    title: 'Maritime & Silk Routes',
    region: 'Eurasia & Indian Ocean',
    era: '2nd Century BCE – 16th Century CE',
    summary:
        'Caravan oases, monsoon harbors, and spice ports linking distant civilizations.',
    tags: <String>['trade', 'silk-road', 'maritime'],
    icon: Icons.sailing_outlined,
  ),
  HeritageCategory(
    id: 'sacred_pilgrimage',
    title: 'Sacred & Pilgrimage Sites',
    region: 'Global',
    era: '3rd Century BCE – 15th Century CE',
    summary:
        'Monumental stupas, rock-hewn shrines, and sacred sanctuaries of enduring devotion.',
    tags: <String>['pilgrimage', 'stupas', 'monolithic'],
    icon: Icons.auto_awesome_outlined,
  ),
  HeritageCategory(
    id: 'forts_palaces',
    title: 'Forts & Royal Palaces',
    region: 'South & East Asia',
    era: '12th – 18th Century CE',
    summary:
        'Hilltop citadels, acoustic defense systems, and imperial palace complexes.',
    tags: <String>['forts', 'palaces', 'defense'],
    icon: Icons.fort_outlined,
  ),
  HeritageCategory(
    id: 'archaeological_parks',
    title: 'Archaeological Parks & Ruins',
    region: 'South Asia, Europe & Americas',
    era: '2600 BCE – 600 CE',
    summary:
        'Excavated Bronze Age cities, volcanic ruins, and planned Mesoamerican capitals.',
    tags: <String>['archaeology', 'excavation', 'urbanism'],
    icon: Icons.terrain_outlined,
  ),
  HeritageCategory(
    id: 'living_crafts_epics',
    title: 'Living Crafts & Oral Epics',
    region: 'India & Mediterranean',
    era: 'Ancient Roots to Present',
    summary:
        'Centuries-old textile weaving, classical stagecraft, and artisanal guild traditions.',
    tags: <String>['crafts', 'weaving', 'intangible'],
    icon: Icons.brush_outlined,
  ),
];

/// Thirty-six curated heritage topics paired with 72 structured learning facts.
const List<HeritageTopic> heritageTopicsData = <HeritageTopic>[
  // 1. Ancient Wonders (4 topics, 8 facts)
  HeritageTopic(
    id: 'topic_01_giza',
    title: 'Great Pyramid of Giza',
    categoryId: 'ancient_wonders',
    region: 'North Africa (Egypt)',
    era: 'c. 2560 BCE',
    summary:
        'The oldest and sole surviving monument of the original Seven Wonders of the Ancient World.',
    tags: <String>['egypt', 'old-kingdom', 'pyramid'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_01a',
        topicId: 'topic_01_giza',
        title: 'Original White Limestone Casing',
        region: 'North Africa (Egypt)',
        era: 'c. 2560 BCE',
        summary: 'Polished Tura limestone once gave the pyramid a mirror-like sheen.',
        tags: <String>['limestone', 'engineering', 'khufu'],
        factText:
            'The Great Pyramid was originally clad in smooth, angled white Tura limestone blocks that reflected sunlight across the Nile valley.',
        example:
            'Small patches of intact white casing stones can still be seen near the base of the north face today.',
        historicalContext:
            'Built for Pharaoh Khufu during the Fourth Dynasty, it held the title of tallest human-made structure for over 3,800 years.',
      ),
      LearningFact(
        id: 'fact_01b',
        topicId: 'topic_01_giza',
        title: 'Relieving Chambers Above the King\'s Chamber',
        region: 'North Africa (Egypt)',
        era: 'c. 2560 BCE',
        summary: 'Granite beams stacked above the burial vault prevent roof collapse.',
        tags: <String>['granite', 'mechanics', 'interior'],
        factText:
            'Five stacked granite relieving chambers sit above the King\'s Chamber to redistribute millions of tonnes of limestone pressure outward.',
        example:
            'Each ceiling slab was hauled from Aswan quarries over 800 kilometers upstream along the Nile.',
        historicalContext:
            'Organizing seasonal work crews and Nile barge logistics demonstrated centralized Old Kingdom state planning.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_02_petra',
    title: 'Rock-Cut City of Petra',
    categoryId: 'ancient_wonders',
    region: 'Middle East (Jordan)',
    era: '4th Century BCE – 2nd Century CE',
    summary:
        'Nabataean caravan capital sculpted directly into rose-red desert sandstone canyons.',
    tags: <String>['jordan', 'nabataean', 'water'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_02a',
        topicId: 'topic_02_petra',
        title: 'Flash-Flood Control & Terracotta Conduits',
        region: 'Middle East (Jordan)',
        era: '1st Century BCE',
        summary: 'Nabataean engineers turned desert flash floods into steady city water.',
        tags: <String>['hydraulics', 'pipelines', 'desert'],
        factText:
            'Petra\'s builders carved rock-cut dams, cisterns, and pressurized terracotta pipes along the Siq canyon to capture seasonal rainwater.',
        example:
            'A diversion tunnel near the entrance of the Siq redirected dangerous winter torrents away from Al-Khazneh.',
        historicalContext:
            'Reliable water reserves allowed Petra to sustain tens of thousands of residents and supply frankincense caravans.',
      ),
      LearningFact(
        id: 'fact_02b',
        topicId: 'topic_02_petra',
        title: 'Top-Down Cliff Carving Technique',
        region: 'Middle East (Jordan)',
        era: '1st Century CE',
        summary: 'Monumental facades were chiseled downward from upper ledges.',
        tags: <String>['sculpture', 'facade', 'sandstone'],
        factText:
            'Artisans carved Petra\'s tombs from the top of the cliff downward, using rock-cut footholds instead of tall timber scaffolding.',
        example:
            'Unfinished tombs in Petra clearly reveal horizontal top-level ledges cut flat before lower columns were shaped.',
        historicalContext:
            'Blending Hellenistic columns with local Nabataean motifs reflected Petra\'s cosmopolitan crossroads between Arabia and Rome.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_03_parthenon',
    title: 'Parthenon of Athens',
    categoryId: 'ancient_wonders',
    region: 'Southern Europe (Greece)',
    era: '447 – 432 BCE',
    summary:
        'Classical Doric temple atop the Acropolis celebrated for subtle optical refinements.',
    tags: <String>['greece', 'acropolis', 'doric'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_03a',
        topicId: 'topic_03_parthenon',
        title: 'Optical Illusions in Marble Geometry',
        region: 'Southern Europe (Greece)',
        era: '5th Century BCE',
        summary: 'Subtle curves make the temple appear perfectly straight to the human eye.',
        tags: <String>['entasis', 'geometry', 'marble'],
        factText:
            'Almost no line in the Parthenon is strictly straight; its stylobate floor curves gently upward and columns swell slightly at mid-height.',
        example:
            'Corner columns lean inward by roughly 6 centimeters and are slightly thicker than inner columns to counter bright sky glare.',
        historicalContext:
            'Architects Iktinos and Kallikrates designed it during Pericles\' Golden Age as both treasury and civic symbol of Athens.',
      ),
      LearningFact(
        id: 'fact_03b',
        topicId: 'topic_03_parthenon',
        title: 'Polychrome Painted Sculpture',
        region: 'Southern Europe (Greece)',
        era: '5th Century BCE',
        summary: 'Ancient Greek temples glowed with vivid mineral pigments rather than bare white stone.',
        tags: <String>['pigments', 'frieze', 'sculpture'],
        factText:
            'The Parthenon\'s Pentelic marble metopes and frieze were originally painted in vivid reds, blues, and gold leaf.',
        example:
            'Traces of Egyptian blue pigment remain detectable under multispectral imaging on surviving pediment figures.',
        historicalContext:
            'Vibrant colors helped citizens standing far below on the Acropolis terrace read mythological scenes clearly.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_04_colosseum',
    title: 'Roman Colosseum',
    categoryId: 'ancient_wonders',
    region: 'Southern Europe (Italy)',
    era: '72 – 80 CE',
    summary:
        'The largest ancient amphitheater ever built, pioneering modular vaulting and crowd flow.',
    tags: <String>['rome', 'amphitheater', 'concrete'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_04a',
        topicId: 'topic_04_colosseum',
        title: 'Eighty Numbered Vomitoria Exits',
        region: 'Southern Europe (Italy)',
        era: '80 CE',
        summary: 'Radial corridors let 50,000 spectators enter or exit in minutes.',
        tags: <String>['crowd-flow', 'arches', 'urban-design'],
        factText:
            'The Colosseum used 76 numbered public entrance arches and tiered vaulted corridors called vomitoria to separate seating classes.',
        example:
            'Roman numerals carved above outer travertine arches still show how spectators matched ticket shards to their gate.',
        historicalContext:
            'Commissioned by Emperor Vespasian of the Flavian dynasty, it replaced Nero\'s private palace lake with a public civic arena.',
      ),
      LearningFact(
        id: 'fact_04b',
        topicId: 'topic_04_colosseum',
        title: 'Hypogeum Subterranean Stage',
        region: 'Southern Europe (Italy)',
        era: 'Late 1st Century CE',
        summary: 'Underground tunnels and wooden capstan lifts raised props onto the sand floor.',
        tags: <String>['hypogeum', 'machinery', 'engineering'],
        factText:
            'Beneath the wooden arena floor lay a two-level labyrinth of corridors, trapdoors, and counterweight elevators.',
        example:
            'Teams of stagehands turned wooden winches to lift scenery and animals simultaneously through hinged floor panels.',
        historicalContext:
            'Added under Emperor Domitian, the hypogeum transformed spectacles into tightly choreographed theatrical productions.',
      ),
    ],
  ),

  // 2. Indian Heritage (4 topics, 8 facts)
  HeritageTopic(
    id: 'topic_05_brihadisvara',
    title: 'Brihadisvara Temple of Thanjavur',
    categoryId: 'indian_heritage',
    region: 'South Asia (Tamil Nadu, India)',
    era: '1010 CE',
    summary:
        'Chola granite sanctuary crowned by a 66-meter vimana tower and rich Tamil inscriptions.',
    tags: <String>['chola', 'thanjavur', 'dravidian'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_05a',
        topicId: 'topic_05_brihadisvara',
        title: 'Mortar-Free Interlocking Granite',
        region: 'South Asia (Tamil Nadu, India)',
        era: '1010 CE',
        summary: 'Massive granite blocks lock together using precision grooves and gravity.',
        tags: <String>['granite', 'masonry', 'vimana'],
        factText:
            'Despite Thanjavur lying in an alluvial delta with no nearby granite hills, builders transported and interlocked tens of thousands of tonnes of granite without mortar.',
        example:
            'The hollow pyramidal vimana rises 13 tiers to a single octagonal sikhara capstone atop the sanctuary.',
        historicalContext:
            'Consecrated by Rajaraja Chola I, the temple served as both spiritual anchor and administrative record archive of the Chola empire.',
      ),
      LearningFact(
        id: 'fact_05b',
        topicId: 'topic_05_brihadisvara',
        title: 'Epigraphic Records on Temple Walls',
        region: 'South Asia (Tamil Nadu, India)',
        era: '11th Century CE',
        summary: 'Chiseled Tamil inscriptions document dancers, musicians, grants, and bronze icons.',
        tags: <String>['inscriptions', 'tamil', 'epigraphy'],
        factText:
            'Long horizontal bands of crisp Tamil inscriptions along the plinth record endowments, temple staff salaries, weights, and village taxes.',
        example:
            'Inscriptions list over 400 dancers and musicians relocated from across the Chola realm to serve at the temple.',
        historicalContext:
            'Because stone inscriptions survived far longer than palm-leaf manuscripts, they provide an exact socio-economic ledger of 11th-century South India.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_06_ajanta_ellora',
    title: 'Ajanta & Ellora Rock-Cut Caves',
    categoryId: 'indian_heritage',
    region: 'South Asia (Maharashtra, India)',
    era: '2nd Century BCE – 10th Century CE',
    summary:
        'Basalt cliff monasteries and the monolithic Kailasa temple carved out of living volcanic rock.',
    tags: <String>['basalt', 'rock-cut', 'frescoes'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_06a',
        topicId: 'topic_06_ajanta_ellora',
        title: 'Kailasa Monolith Carved Top-Down',
        region: 'South Asia (Maharashtra, India)',
        era: '8th Century CE',
        summary: 'Ellora Cave 16 was excavated from a single basalt ridge rather than assembled.',
        tags: <String>['ellora', 'kailasa', 'rashtrakuta'],
        factText:
            'Ellora\'s Kailasa Temple (Cave 16) was carved top-down from one continuous basalt cliff by removing roughly 200,000 tonnes of stone.',
        example:
            'Life-size rock-cut elephants, victory pillars, and multi-story galleries stand completely free inside the sunken courtyard.',
        historicalContext:
            'Patronized by Rashtrakuta King Krishna I, Ellora showcases Buddhist, Hindu, and Jain sanctuaries carved side by side in shared coexistence.',
      ),
      LearningFact(
        id: 'fact_06b',
        topicId: 'topic_06_ajanta_ellora',
        title: 'Ajanta Tempera Mural Pigments',
        region: 'South Asia (Maharashtra, India)',
        era: '5th Century CE',
        summary: 'Lapis lazuli, ochre, and clay plasters preserve luminous Jataka tale murals.',
        tags: <String>['ajanta', 'murals', 'vakataka'],
        factText:
            'Ajanta painters applied natural mineral pigments onto damp mud-and-rice-husk plaster illuminated by sunlight bounced off polished metal mirrors.',
        example:
            'Cave 1 preserves the serene Bodhisattva Padmapani mural rendered with expressive shading and flowing linework.',
        historicalContext:
            'Created largely under Vakataka patronage, Ajanta\'s murals became a foundational reference for Asian Buddhist art.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_07_rani_ki_vav',
    title: 'Rani ki Vav Stepwell',
    categoryId: 'indian_heritage',
    region: 'South Asia (Gujarat, India)',
    era: '11th Century CE',
    summary:
        'Seven-story inverted temple stepwell combining groundwater storage with fine sculpture.',
    tags: <String>['stepwell', 'patan', 'water'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_07a',
        topicId: 'topic_07_rani_ki_vav',
        title: 'Inverted Temple Architecture',
        region: 'South Asia (Gujarat, India)',
        era: 'c. 1063 CE',
        summary: 'Designed as a subterranean shrine honoring the sanctity of water.',
        tags: <String>['solanki', 'sculpture', 'subterranean'],
        factText:
            'Rani ki Vav descends seven sculpted pavilion levels into the earth like an inverted temple celebrating water as sacred.',
        example:
            'Over 500 major sandstone sculptures and 1,000 minor reliefs line its stepped corridors down to the deep circular well shaft.',
        historicalContext:
            'Commissioned by Queen Udayamati of the Solanki dynasty in Patan, it sheltered travelers from desert heat while supplying reliable groundwater.',
      ),
      LearningFact(
        id: 'fact_07b',
        topicId: 'topic_07_rani_ki_vav',
        title: 'Silt-Preserved Sculptural Integrity',
        region: 'South Asia (Gujarat, India)',
        era: 'Medieval to 20th Century',
        summary: 'Saraswati river flooding buried and accidentally protected its carvings for centuries.',
        tags: <String>['preservation', 'archaeology', 'gujarat'],
        factText:
            'Heavy river silt buried Rani ki Vav for centuries, shielding its intricate sandstone figures from erosion until careful excavation in the 1980s.',
        example:
            'Crisp floral borders and Dashavatara panels emerged remarkably intact once the Archaeological Survey of India cleared the silt.',
        historicalContext:
            'Its rediscovery transformed scholarly appreciation of western India\'s medieval hydraulic and civic engineering.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_08_hampi',
    title: 'Hampi & Vijayanagara Ruins',
    categoryId: 'indian_heritage',
    region: 'South Asia (Karnataka, India)',
    era: '14th – 16th Century CE',
    summary:
        'Boulder-strewn imperial capital famed for musical stone pillars and thriving bazaars.',
    tags: <String>['vijayanagara', 'hampi', 'granite'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_08a',
        topicId: 'topic_08_hampi',
        title: 'Vittala Temple Musical Pillars',
        region: 'South Asia (Karnataka, India)',
        era: '16th Century CE',
        summary: 'Slender granite colonnettes resonate with distinct percussive pitches.',
        tags: <String>['acoustics', 'pillars', 'vittala'],
        factText:
            'The Maha Mandapa of Hampi\'s Vittala Temple features clusters of slender monolithic granite pillars that produce distinct musical notes when gently tapped.',
        example:
            'Different pillar clusters echo tones associated with classical drums, bells, and stringed instruments.',
        historicalContext:
            'Built at the height of the Vijayanagara Empire under Krishnadevaraya, Hampi blended military fortification with exuberant stone craft.',
      ),
      LearningFact(
        id: 'fact_08b',
        topicId: 'topic_08_hampi',
        title: 'Granite Aqueducts & Stepped Pushkarni Tanks',
        region: 'South Asia (Karnataka, India)',
        era: '15th – 16th Century CE',
        summary: 'Elevated stone channels fed geometric stepped tanks across the royal center.',
        tags: <String>['tanks', 'aqueduct', 'urbanism'],
        factText:
            'Vijayanagara engineers diverted the Tungabhadra River through stone aqueducts into symmetrical stepped ceremonial tanks.',
        example:
            'The Royal Enclosure\'s stepped chlorite tank was prefabricated from numbered stone blocks assembled cleanly on site.',
        historicalContext:
            'Foreign travelers like Domingo Paes compared 16th-century Hampi\'s wealth, gardens, and markets to Rome.',
      ),
    ],
  ),

  // 3. World Monuments (4 topics, 8 facts)
  HeritageTopic(
    id: 'topic_09_machu_picchu',
    title: 'Machu Picchu Citadel',
    categoryId: 'world_monuments',
    region: 'South America (Peru)',
    era: 'c. 1450 CE',
    summary:
        'High-Andean Inca estate built with earthquake-resistant dry-stone ashlar masonry.',
    tags: <String>['inca', 'andes', 'peru'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_09a',
        topicId: 'topic_09_machu_picchu',
        title: 'Seismic-Resilient Dry Ashlar Stones',
        region: 'South America (Peru)',
        era: '15th Century CE',
        summary: 'Interlocking mortarless stones dance during tremors and settle back in place.',
        tags: <String>['seismic', 'masonry', 'inca'],
        factText:
            'Inca masons shaped polygonal granite blocks so tightly without mortar that even a thin blade cannot pass between joints.',
        example:
            'Trapezoidal doorways and inward-leaning walls absorb Andean earthquake shocks without collapsing.',
        historicalContext:
            'Constructed under Emperor Pachacuti, the citadel aligned key temples with solstice sunrise angles.',
      ),
      LearningFact(
        id: 'fact_09b',
        topicId: 'topic_09_machu_picchu',
        title: 'Engineered Agricultural Terraces',
        region: 'South America (Peru)',
        era: '15th Century CE',
        summary: 'Layered gravel and topsoil terraces stabilized steep mountain slopes.',
        tags: <String>['terraces', 'drainage', 'agriculture'],
        factText:
            'Over 60 percent of Machu Picchu\'s construction lies underground as deep stone retaining walls and layered drainage terraces.',
        example:
            'Coarse rock layers beneath fertile soil prevent heavy cloud-forest rains from triggering landslides.',
        historicalContext:
            'Terracing created varied microclimates capable of growing maize and potatoes high in the Andes.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_10_angkor_wat',
    title: 'Angkor Wat Temple Complex',
    categoryId: 'world_monuments',
    region: 'Southeast Asia (Cambodia)',
    era: 'Early 12th Century CE',
    summary:
        'The world\'s largest religious monument, modeling Mount Meru amid Khmer hydraulic moats.',
    tags: <String>['khmer', 'cambodia', 'meru'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_10a',
        topicId: 'topic_10_angkor_wat',
        title: 'Stabilizing Sandstone with a Massive Moat',
        region: 'Southeast Asia (Cambodia)',
        era: '12th Century CE',
        summary: 'Surrounding water keeps the sandy soil beneath the towers evenly firm.',
        tags: <String>['moat', 'hydraulics', 'sandstone'],
        factText:
            'Angkor Wat\'s 190-meter-wide moat is not only symbolic—it maintains steady groundwater pressure so the monument\'s sandy foundation does not shift between monsoon and dry seasons.',
        example:
            'The lotus-bud central towers rest on laterite foundations braced by constant subsurface moisture.',
        historicalContext:
            'Built by Khmer King Suryavarman II, Angkor Wat anchored an immense hydraulic city mapped in detail by modern LiDAR scans.',
      ),
      LearningFact(
        id: 'fact_10b',
        topicId: 'topic_10_angkor_wat',
        title: 'Continuous Bas-Relief Narrative Galleries',
        region: 'Southeast Asia (Cambodia)',
        era: '12th Century CE',
        summary: 'Hundreds of meters of sandstone reliefs depict epics and Khmer processions.',
        tags: <String>['bas-relief', 'epics', 'khmer-art'],
        factText:
            'The outer gallery encloses nearly 800 meters of finely carved sandstone bas-reliefs depicting Hindu epics and royal court parades.',
        example:
            'The east gallery vividly illustrates the Churning of the Ocean of Milk with rows of celestial figures.',
        historicalContext:
            'Over subsequent centuries Angkor Wat transitioned smoothly into a cherished Theravada Buddhist sanctuary.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_11_taj_mahal',
    title: 'Taj Mahal Mausoleum',
    categoryId: 'world_monuments',
    region: 'South Asia (Agra, India)',
    era: '1632 – 1648 CE',
    summary:
        'Symmetrical Makrana marble mausoleum blending Persian, Timurid, and Indian craft.',
    tags: <String>['mughal', 'marble', 'pietra-dura'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_11a',
        topicId: 'topic_11_taj_mahal',
        title: 'Outward-Leaning Minarets for Earthquake Safety',
        region: 'South Asia (Agra, India)',
        era: '17th Century CE',
        summary: 'The four minarets tilt slightly away from the central tomb dome.',
        tags: <String>['minarets', 'symmetry', 'engineering'],
        factText:
            'Each of the Taj Mahal\'s four 40-meter marble minarets is angled slightly outward so that in a severe earthquake it would fall away from the main mausoleum.',
        example:
            'Standing along the central reflecting pool axis reveals both crisp bilateral symmetry and subtle optical depth.',
        historicalContext:
            'Commissioned by Mughal Emperor Shah Jahan for Mumtaz Mahal, its foundation rests on deep brick-and-sal-wood wells beside the Yamuna River.',
      ),
      LearningFact(
        id: 'fact_11b',
        topicId: 'topic_11_taj_mahal',
        title: 'Parchin Kari Semi-Precious Stone Inlay',
        region: 'South Asia (Agra, India)',
        era: '17th Century CE',
        summary: 'Hand-cut jasper, lapis, and carnelian petals sit flush inside carved marble.',
        tags: <String>['inlay', 'craftsmanship', 'makrana'],
        factText:
            'Artisans inlaid Makrana marble panels using parchin kari—carving microscopic recesses filled seamlessly with jade, agate, and malachite.',
        example:
            'Single marble flower blossoms can contain dozens of individually fitted semi-precious stone fragments invisible to the fingertips.',
        historicalContext:
            'Calligraphic bands along the great pishtaq arch scale subtly larger toward the top so lettering appears uniform from ground level.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_12_great_wall',
    title: 'Great Wall of China',
    categoryId: 'world_monuments',
    region: 'East Asia (China)',
    era: '7th Century BCE – 17th Century CE',
    summary:
        'Multi-dynastic network of walls, beacon towers, and mountain passes spanning northern ridges.',
    tags: <String>['china', 'ming', 'fortifications'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_12a',
        topicId: 'topic_12_great_wall',
        title: 'Sticky Rice Lime Mortar',
        region: 'East Asia (China)',
        era: 'Ming Dynasty (1368–1644 CE)',
        summary: 'Amylopectin in glutinous rice soup created ultra-durable brick mortar.',
        tags: <String>['mortar', 'materials', 'ming'],
        factText:
            'Ming-era builders mixed slaked lime with glutinous rice porridge to bind bricks into an exceptionally strong, water-resistant mortar.',
        example:
            'Sections near Mutianyu and Jinshanling retain razor-sharp brick courses despite harsh mountain winters.',
        historicalContext:
            'Rather than a single continuous line, the Great Wall comprises overlapping walls, trenches, and beacon stations built across multiple dynasties.',
      ),
      LearningFact(
        id: 'fact_12b',
        topicId: 'topic_12_great_wall',
        title: 'Smoke & Banner Beacon Relay',
        region: 'East Asia (China)',
        era: 'Han to Ming Dynasties',
        summary: 'Watchtowers transmitted frontier alerts across hundreds of kilometers in hours.',
        tags: <String>['beacons', 'communication', 'towers'],
        factText:
            'Garrisons fired standardized smoke columns by day and signal fires by night—often combined with cannon shots—to indicate enemy troop strength.',
        example:
            'Wolf-dung and straw mixtures produced dense vertical smoke visible across successive mountain ridges.',
        historicalContext:
            'Watchtowers doubled as barracks, supply depots, and custom checkpoints regulating Silk Road border trade.',
      ),
    ],
  ),

  // 4. Art & Architecture (4 topics, 8 facts)
  HeritageTopic(
    id: 'topic_13_hagia_sophia',
    title: 'Hagia Sophia Dome Engineering',
    categoryId: 'art_architecture',
    region: 'Transcontinental (Istanbul, Turkey)',
    era: '532 – 537 CE',
    summary:
        'Byzantine architectural breakthrough suspending a vast circular dome over a square hall.',
    tags: <String>['byzantine', 'pendentives', 'dome'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_13a',
        topicId: 'topic_13_hagia_sophia',
        title: 'Pendentives & Ring of Forty Windows',
        region: 'Transcontinental (Istanbul, Turkey)',
        era: '537 CE',
        summary: 'Curved triangular vaults transferred dome weight to four massive piers.',
        tags: <String>['pendentives', 'light', 'vaulting'],
        factText:
            'Mathematicians Anthemius of Tralles and Isidore of Miletus used four curved pendentives to support a circular dome over a square nave.',
        example:
            'Forty closely spaced windows ring the dome base, making the ceiling appear suspended on a crown of daylight.',
        historicalContext:
            'Built in under six years under Emperor Justinian I, it redefined monumental vaulted architecture across both Christian and Islamic worlds.',
      ),
      LearningFact(
        id: 'fact_13b',
        topicId: 'topic_13_hagia_sophia',
        title: 'Lightweight Porous Rhodian Brick',
        region: 'Transcontinental (Istanbul, Turkey)',
        era: '6th Century CE',
        summary: 'Spongy clay bricks and wide mortar joints cushioned seismic stress.',
        tags: <String>['bricks', 'seismic', 'materials'],
        factText:
            'Builders crafted the dome from lightweight porous bricks mixed with crushed brick-dust pozzolanic mortar.',
        example:
            'Horizontal mortar joints are often nearly as thick as the bricks themselves, lending slight elasticity during Istanbul tremors.',
        historicalContext:
            'Later Ottoman architect Mimar Sinan added external buttresses and minarets while studying Hagia Sophia\'s structural lessons.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_14_alhambra',
    title: 'Alhambra Nasrid Tilework',
    categoryId: 'art_architecture',
    region: 'Southern Europe (Granada, Spain)',
    era: '13th – 14th Century CE',
    summary:
        'Moorish palace complex celebrated for geometric zellij mosaics and muqarnas stalactite vaults.',
    tags: <String>['nasrid', 'geometry', 'granada'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_14a',
        topicId: 'topic_14_alhambra',
        title: 'All Seventeen Wallpaper Symmetry Groups',
        region: 'Southern Europe (Granada, Spain)',
        era: '14th Century CE',
        summary: 'Alhambra tile tessellations showcase advanced mathematical plane symmetries.',
        tags: <String>['tessellation', 'symmetry', 'zellij'],
        factText:
            'Glazed ceramic zellij mosaics in the Alhambra\'s walls exhibit intricate geometric tessellations studied by modern crystallographers.',
        example:
            'Interlocking stars, ribbons, and polygons cover dado panels without gaps or figurative imagery.',
        historicalContext:
            'Nasrid craftsmen paired mathematical precision with calligraphic poetry celebrating gardens, water, and light.',
      ),
      LearningFact(
        id: 'fact_14b',
        topicId: 'topic_14_alhambra',
        title: 'Muqarnas Honeycomb Domes',
        region: 'Southern Europe (Granada, Spain)',
        era: '14th Century CE',
        summary: 'Thousands of sculpted stucco cells diffuse daylight like starry vaults.',
        tags: <String>['muqarnas', 'stucco', 'palace'],
        factText:
            'The Hall of the Two Sisters features a soaring muqarnas dome composed of more than 5,000 interlocking sculpted plaster prisms.',
        example:
            'Tiny side windows graze the hanging facets so shadows shift subtly across the ceiling throughout the afternoon.',
        historicalContext:
            'Gravity-fed channels from the Sierra Nevada mountains powered quiet marble courtyard fountains that naturally cooled palace halls.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_15_sistine',
    title: 'Sistine Chapel Frescoes',
    categoryId: 'art_architecture',
    region: 'Southern Europe (Vatican City)',
    era: '1477 – 1541 CE',
    summary:
        'High Renaissance fresco cycles uniting architectural illusion with anatomical mastery.',
    tags: <String>['renaissance', 'fresco', 'michelangelo'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_15a',
        topicId: 'topic_15_sistine',
        title: 'Buon Fresco Wet-Plaster Chemistry',
        region: 'Southern Europe (Vatican City)',
        era: '1508 – 1512 CE',
        summary: 'Pigments lock permanently into curing lime plaster within a single day.',
        tags: <String>['buon-fresco', 'plaster', 'technique'],
        factText:
            'Michelangelo painted the Sistine Chapel ceiling using buon fresco—applying water-based mineral pigments onto freshly laid wet lime plaster.',
        example:
            'Each day\'s fresh plaster patch, called a giornata, shows subtle seam lines visible under raking inspection light.',
        historicalContext:
            'He designed custom curved bridge scaffolding anchored to upper window sills so services below could continue uninterrupted.',
      ),
      LearningFact(
        id: 'fact_15b',
        topicId: 'topic_15_sistine',
        title: '1980s Restoration Revealed Vivid Color',
        region: 'Southern Europe (Vatican City)',
        era: '1980 – 1994 CE',
        summary: 'Removing candle soot uncovered bright greens, golds, and violets.',
        tags: <String>['restoration', 'color', 'conservation'],
        factText:
            'Centuries of tallow candle smoke and animal glue varnishes had darkened the ceiling until conservation revealed brilliant luminous hues.',
        example:
            'Prophets\' robes glow in crisp lime green, saffron orange, and iridescent rose rather than muted browns.',
        historicalContext:
            'The restoration reshaped modern art history\'s understanding of Michelangelo as an audacious colorist as well as sculptor.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_16_chola_bronzes',
    title: 'Chola Bronze Lost-Wax Casting',
    categoryId: 'art_architecture',
    region: 'South Asia (Tamil Nadu, India)',
    era: '9th – 13th Century CE',
    summary:
        'Solid panchaloha bronze icons cast via madhuchista vidhana (lost-wax) metallurgy.',
    tags: <String>['bronze', 'lost-wax', 'nataraja'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_16a',
        topicId: 'topic_16_chola_bronzes',
        title: 'One-of-a-Kind Beeswax Molds',
        region: 'South Asia (Tamil Nadu, India)',
        era: '10th – 12th Century CE',
        summary: 'Every clay mold is broken after pouring, making each bronze unique.',
        tags: <String>['metallurgy', 'swamimalai', 'sculptors'],
        factText:
            'Stapatis sculpted each figure first in beeswax, encased it in alluvial Kaveri river clay, melted out the wax, and poured molten bronze alloy.',
        example:
            'Hereditary artisans in Swamimalai still follow these same Chola-era proportions and Kaveri clay casting steps.',
        historicalContext:
            'Because festival processions carried icons through temple streets, Chola bronzes include integral base rings for wooden carrying poles.',
      ),
      LearningFact(
        id: 'fact_16b',
        topicId: 'topic_16_chola_bronzes',
        title: 'Dynamic Balance of Shiva Nataraja',
        region: 'South Asia (Tamil Nadu, India)',
        era: '11th Century CE',
        summary: 'Cosmic dance symbolism balanced gracefully within a flaming halo.',
        tags: <String>['nataraja', 'iconography', 'balance'],
        factText:
            'The Chola Nataraja unites creation, preservation, and transformation within a balanced ring of flames resting on a single bent leg.',
        example:
            'Small loops around the prabhamandala halo distribute structural weight without heavy external braces.',
        historicalContext:
            'Iconic Chola bronzes such as Queen Sembiyan Mahadevi\'s commissions represent a pinnacle of global sculptural casting.',
      ),
    ],
  ),

  // 5. Cultural Traditions (4 topics, 8 facts)
  HeritageTopic(
    id: 'topic_17_bharatanatyam',
    title: 'Classical Bharatanatyam & Natya Shastra',
    categoryId: 'cultural_traditions',
    region: 'South Asia (India)',
    era: '2nd Century BCE – Present',
    summary:
        'Classical South Indian dance-drama codifying rhythm, mudras, and expressive abhinaya.',
    tags: <String>['dance', 'natya-shastra', 'mudras'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_17a',
        topicId: 'topic_17_bharatanatyam',
        title: 'Codified Hand Mudras & Storytelling',
        region: 'South Asia (India)',
        era: 'Classical Antiquity to Present',
        summary: 'Single- and double-hand gestures form a visual vocabulary of nature and myth.',
        tags: <String>['hastamudra', 'abhinaya', 'tradition'],
        factText:
            'Rooted in Bharata Muni\'s Natya Shastra, Bharatanatyam pairs rhythmic footwork (nritta) with intricate hand gestures (hastas) and facial expression.',
        example:
            'A single lotus-bud hand gesture (Alapadma) can signify a blooming flower, full moon, or celebratory beauty depending on posture.',
        historicalContext:
            'Preserved by hereditary temple and court artists (Nattuvanars) and revitalized in the 20th century, it thrives on global concert stages.',
      ),
      LearningFact(
        id: 'fact_17b',
        topicId: 'topic_17_bharatanatyam',
        title: 'Margam Suite & Nattuvangam Cymbals',
        region: 'South Asia (India)',
        era: '19th Century CE – Present',
        summary: 'The Tanjore Quartet structured the modern concert sequence.',
        tags: <String>['tanjore-quartet', 'carnatic', 'rhythm'],
        factText:
            'The classical concert sequence (margam)—from Alarippu to Varnam and Tillana—was standardized by the 19th-century Tanjore Quartet.',
        example:
            'Bronze talam hand cymbals played alongside spoken rhythmic syllables (solkattu) keep dancer and Carnatic ensemble synchronized.',
        historicalContext:
            'Stone karana dance reliefs carved on temple gopurams at Chidambaram visually echo postures still practiced today.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_18_noh_kabuki',
    title: 'Japanese Noh & Kabuki Theater',
    categoryId: 'cultural_traditions',
    region: 'East Asia (Japan)',
    era: '14th – 17th Century CE',
    summary:
        'UNESCO-recognized Japanese stage arts spanning minimalist mask drama and dynamic kabuki.',
    tags: <String>['japan', 'noh', 'kabuki'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_18a',
        topicId: 'topic_18_noh_kabuki',
        title: 'Expressive Tilt of Carved Cypress Noh Masks',
        region: 'East Asia (Japan)',
        era: '14th Century CE',
        summary: 'A slight head angle shifts a wooden mask from sorrow to quiet joy.',
        tags: <String>['masks', 'zeami', 'cypress'],
        factText:
            'Carved from Japanese cypress (hinoki), a neutral Noh mask appears to smile when tilted slightly upward (terasu) and grieve when tilted downward (kumorasu).',
        example:
            'Under focused stage lighting, shadows around the carved eyes and lips change emotion mid-scene without altering the mask.',
        historicalContext:
            'Formalized by Kan\'ami and Zeami under Ashikaga patronage, Noh represents one of the world\'s oldest continuously performed theater traditions.',
      ),
      LearningFact(
        id: 'fact_18b',
        topicId: 'topic_18_noh_kabuki',
        title: 'Kabuki Revolving Stages & Hanamichi Walkway',
        region: 'East Asia (Japan)',
        era: '18th Century CE',
        summary: 'Edo-period stagecraft invented the revolving turntable stage.',
        tags: <String>['kabuki', 'stagecraft', 'edo'],
        factText:
            'Japanese Kabuki playwrights pioneered the revolving stage (mawari-butai) and raised audience walkway (hanamichi) long before European theaters.',
        example:
            'Stagehands rotated whole wooden sets beneath actors to switch from palace interiors to snowy street scenes in seconds.',
        historicalContext:
            'Flourishing among Edo merchants, Kabuki fused music, bold kumadori makeup, and acrobatic mie poses.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_19_griot',
    title: 'West African Griot Storytelling',
    categoryId: 'cultural_traditions',
    region: 'West Africa (Mali, Senegal, Guinea)',
    era: '13th Century CE – Present',
    summary:
        'Living oral historians, genealogists, and kora musicians safeguarding West African epics.',
    tags: <String>['griot', 'kora', 'oral-history'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_19a',
        topicId: 'topic_19_griot',
        title: 'The 21-String Kora & Epic of Sundiata',
        region: 'West Africa (Mali & Guinea)',
        era: '13th Century CE – Present',
        summary: 'Calabash harp-lutes accompany multi-hour oral chronicles of the Mali Empire.',
        tags: <String>['sundiata', 'mali', 'music'],
        factText:
            'Griots (jali) preserve centuries of lineage, diplomacy, and epics like the Epic of Sundiata accompanied by the 21-string calabash kora or wooden balafon.',
        example:
            'Opening verses trace Sundiata Keita\'s 13th-century founding of the Mali Empire using rhythmic praise poetry.',
        historicalContext:
            'Acting as mediators and advisors to rulers, griots anchored historical memory across generations without relying solely on paper.',
      ),
      LearningFact(
        id: 'fact_19b',
        topicId: 'topic_19_griot',
        title: 'Koukan Kouma & Living Genealogies',
        region: 'West Africa (Sahel)',
        era: 'Medieval to Present',
        summary: 'Oral training spans decades of apprenticeship within hereditary families.',
        tags: <String>['genealogy', 'apprenticeship', 'memory'],
        factText:
            'Young griots train for years memorizing family lineages, proverbs, and regional dialects so community histories stay accurate during ceremonies.',
        example:
            'Naming ceremonies and civic reconciliations routinely invite griots to recite shared ancestral ties between families.',
        historicalContext:
            'Modern West African music—including Grammy-winning acoustic ensembles—directly extends griot vocal and kora traditions.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_20_quipu',
    title: 'Andean Quechua Quipu & Textiles',
    categoryId: 'cultural_traditions',
    region: 'South America (Andes)',
    era: 'Pre-Inca to 16th Century CE',
    summary:
        'Knotted cotton and camelid cords encoding censuses, calendars, and tribute records.',
    tags: <String>['quipu', 'inca', 'textiles'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_20a',
        topicId: 'topic_20_quipu',
        title: 'Base-10 Positional Knots on Quipu Cords',
        region: 'South America (Andes)',
        era: '15th – 16th Century CE',
        summary: 'Knot types, spacing, and cord colors encoded complex numerical ledgers.',
        tags: <String>['quipu', 'mathematics', 'census'],
        factText:
            'Inca khipukamayuq record-keepers tied figure-eight, long, and simple knots at base-10 vertical levels along dyed cotton or alpaca cords.',
        example:
            'Hundreds of pendant cords hanging from one main cord tracked grain storehouses, livestock, and labor quotas across provinces.',
        historicalContext:
            'Quipus enabled rapid imperial accounting along the 40,000-kilometer Qhapaq Nan road system without alphabetic writing.',
      ),
      LearningFact(
        id: 'fact_20b',
        topicId: 'topic_20_quipu',
        title: 'Tocapu Woven Geometric Motifs',
        region: 'South America (Peru & Bolivia)',
        era: '15th Century CE – Present',
        summary: 'Square woven emblems signified lineage, rank, and Andean cosmology.',
        tags: <String>['weaving', 'alpaca', 'quechua'],
        factText:
            'Fine qompi cloth wove dense square motifs called tocapu that communicated social status and regional identity across the Andes.',
        example:
            'High-altitude Quechua weavers in Chinchero still spin natural cochineal and indigo dyes using traditional backstrap looms.',
        historicalContext:
            'In Andean society, fine textiles were prized above gold as sacred diplomatic gifts and ancestral heirlooms.',
      ),
    ],
  ),

  // 6. Maritime & Silk Routes (4 topics, 8 facts)
  HeritageTopic(
    id: 'topic_21_samarkand',
    title: 'Samarkand Registan Silk Road Hub',
    categoryId: 'maritime_silk_routes',
    region: 'Central Asia (Uzbekistan)',
    era: '14th – 17th Century CE',
    summary:
        'Turquoise-tiled Silk Road square uniting astronomy, madrasas, and caravan commerce.',
    tags: <String>['silk-road', 'samarkand', 'timurid'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_21a',
        topicId: 'topic_21_samarkand',
        title: 'Ulugh Beg\'s Madrasa & Observatory',
        region: 'Central Asia (Uzbekistan)',
        era: '1417 – 1428 CE',
        summary: 'A Silk Road ruler measured the sidereal year within one minute of modern accuracy.',
        tags: <String>['astronomy', 'ulugh-beg', 'madrasa'],
        factText:
            'Timurid astronomer-king Ulugh Beg built a massive 40-meter subterranean marble sextant in Samarkand alongside the Registan madrasa.',
        example:
            'His Zij-i Sultani star catalog accurately charted nearly 1,000 stars and calculated Earth\'s axial tilt with remarkable precision.',
        historicalContext:
            'Samarkand stood at the crossroads of caravans traveling between Xi\'an, Delhi, Baghdad, and Constantinople.',
      ),
      LearningFact(
        id: 'fact_21b',
        topicId: 'topic_21_samarkand',
        title: 'Cobalt & Turquoise Majolica Glazes',
        region: 'Central Asia (Uzbekistan)',
        era: '15th – 17th Century CE',
        summary: 'Vivid glazed tilework shimmered like an oasis landmark across the steppe.',
        tags: <String>['tilework', 'cobalt', 'architecture'],
        factText:
            'Master ceramicists fired cobalt-blue, turquoise, and gold glazed tiles capable of enduring scorching summers and freezing steppe winters.',
        example:
            'The Sher-Dor Madrasa portal boldly pairs geometric calligraphy with rising-sun and tiger-lion motifs.',
        historicalContext:
            'Papermakers in Samarkand also helped refine cotton-and-mulberry rag paper that spread across the Islamic and Mediterranean worlds.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_22_muziris',
    title: 'Muziris & Malabar Spice Ports',
    categoryId: 'maritime_silk_routes',
    region: 'South Asia (Kerala, India)',
    era: '1st Century BCE – 4th Century CE',
    summary:
        'Ancient Indian Ocean emporium linking Roman Red Sea fleets with Malabar black pepper.',
    tags: <String>['muziris', 'kerala', 'spices'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_22a',
        topicId: 'topic_22_muziris',
        title: 'Monsoon Winds & Black Pepper Trade',
        region: 'South Asia (Kerala, India)',
        era: '1st Century CE',
        summary: 'Southwest monsoon sails crossed the Arabian Sea in roughly forty days.',
        tags: <String>['monsoon', 'roman-trade', 'pepper'],
        factText:
            'Ancient Tamil Sangam poems and the Periplus of the Erythraean Sea describe Roman ships arriving at Muziris laden with gold to trade for black pepper.',
        example:
            'Pattanam excavations in Kerala uncovered Roman amphora shards, glass beads, and Mediterranean terra sigillata pottery.',
        historicalContext:
            'Known as "black gold," Malabar pepper connected Chera ports to Alexandria, Rome, and Southeast Asia.',
      ),
      LearningFact(
        id: 'fact_22b',
        topicId: 'topic_22_muziris',
        title: 'The Muziris Papyrus Contract',
        region: 'Indian Ocean & Egypt',
        era: '2nd Century CE',
        summary: 'Surviving Greek papyrus records a massive spice-cargo loan and ship inventory.',
        tags: <String>['papyrus', 'maritime-law', 'cargo'],
        factText:
            'A 2nd-century Greek papyrus found in Egypt details a single cargo shipped from Muziris containing tonnes of ivory, textiles, and spikenard.',
        example:
            'The cargo\'s documented customs valuation could have purchased a prime agricultural estate in Roman Egypt.',
        historicalContext:
            'It provides rare quantitative proof of the scale of ancient Indian Ocean maritime finance.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_23_mahabalipuram',
    title: 'Mahabalipuram Shore Temple & Pallava Ports',
    categoryId: 'maritime_silk_routes',
    region: 'South Asia (Tamil Nadu, India)',
    era: '7th – 8th Century CE',
    summary:
        'Granite sea-facing temples and monolithic rathas marking a thriving Pallava maritime hub.',
    tags: <String>['pallava', 'shore-temple', 'maritime'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_23a',
        topicId: 'topic_23_mahabalipuram',
        title: 'Pancha Rathas Monolithic Chariots',
        region: 'South Asia (Tamil Nadu, India)',
        era: '7th Century CE',
        summary: 'Five temple prototypes carved top-down from single granite boulders.',
        tags: <String>['monoliths', 'rathas', 'pallava'],
        factText:
            'The Pancha Rathas at Mahabalipuram were sculpted from individual granite outcrops to test distinct roof profiles of early Dravidian temples.',
        example:
            'Each ratha showcases a different roof silhouette—from thatched hut style (Draupadi Ratha) to stepped pyramid (Dharmaraja Ratha).',
        historicalContext:
            'Built under Pallava kings Narasimhavarman I and II, these coastal stone designs influenced temple builders across Southeast Asia.',
      ),
      LearningFact(
        id: 'fact_23b',
        topicId: 'topic_23_mahabalipuram',
        title: 'Salt-Wind Resistant Shore Temple',
        region: 'South Asia (Tamil Nadu, India)',
        era: 'c. 700 CE',
        summary: 'Twin granite towers stood beside Bay of Bengal surf for thirteen centuries.',
        tags: <String>['bay-of-bengal', 'granite', 'coastal'],
        factText:
            'Erected directly on the Coromandel shoreline, the Shore Temple acted as both sacred shrine and coastal seamark for incoming merchant vessels.',
        example:
            'Protective casuarina groves and granite seawalls today help buffer the monument against salt spray and cyclones.',
        historicalContext:
            'Mahabalipuram\'s port links carried South Indian scripts, bronze art, and epics toward Sri Lanka, Java, and Cambodia.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_24_kilwa',
    title: 'Kilwa Kisiwani Swahili Coast Port',
    categoryId: 'maritime_silk_routes',
    region: 'East Africa (Tanzania)',
    era: '9th – 16th Century CE',
    summary:
        'Coral-stone island sultanate minting its own coinage along Indian Ocean dhow routes.',
    tags: <String>['swahili', 'coral-stone', 'tanzania'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_24a',
        topicId: 'topic_24_kilwa',
        title: 'Porites Coral Architecture & Great Mosque',
        region: 'East Africa (Tanzania)',
        era: '11th – 14th Century CE',
        summary: 'Artisans carved live reef coral freshly lifted from the ocean floor.',
        tags: <String>['coral', 'mosque', 'architecture'],
        factText:
            'Kilwa\'s builders cut soft marine Porites coral blocks underwater, carved intricate arches while damp, and let them harden in air.',
        example:
            'The Great Mosque of Kilwa features vaulted coral domes and octagonal stone columns erected without timber framing.',
        historicalContext:
            'Traveler Ibn Battuta praised Kilwa in 1331 CE as one of the finest and most solidly built cities he visited.',
      ),
      LearningFact(
        id: 'fact_24b',
        topicId: 'topic_24_kilwa',
        title: 'Swahili Coinage & Indian Ocean Porcelain',
        region: 'East Africa (Tanzania)',
        era: '13th – 15th Century CE',
        summary: 'Kilwa minted copper and silver coins found as far away as Australia.',
        tags: <String>['coins', 'trade', 'porcelain'],
        factText:
            'Kilwa Kisiwani minted its own Arabic-inscribed copper coins and traded Great Zimbabwe gold for Indian textiles and Chinese celadon.',
        example:
            'Chinese porcelain bowls were ceremonially inset into palace and mosque dome ceilings as prized decorative status markers.',
        historicalContext:
            'The city illustrates the cosmopolitan synthesis of Bantu, Arab, Persian, and Indian Ocean maritime cultures.',
      ),
    ],
  ),

  // 7. Sacred & Pilgrimage Sites (3 topics, 6 facts)
  HeritageTopic(
    id: 'topic_25_borobudur',
    title: 'Borobudur Buddhist Stupa',
    categoryId: 'sacred_pilgrimage',
    region: 'Southeast Asia (Java, Indonesia)',
    era: '9th Century CE',
    summary:
        'Nine-tiered volcanic andesite mandala guiding pilgrims through sculpted galleries to enlightenment.',
    tags: <String>['java', 'mandala', 'buddhism'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_25a',
        topicId: 'topic_25_borobudur',
        title: 'Two Million Interlocking Volcanic Blocks',
        region: 'Southeast Asia (Java, Indonesia)',
        era: 'c. 800 CE',
        summary: 'Mortarless basalt-andesite blocks fitted with dovetail stone joints.',
        tags: <String>['andesite', 'drainage', 'mandala'],
        factText:
            'Borobudur\'s nine stepped terraces stack roughly two million volcanic andesite stones locked with mortise-and-tenon joints over a natural hill.',
        example:
            'Over a hundred gargoyle-like makara stone spouts drain tropical Java monsoon rains quickly off every gallery floor.',
        historicalContext:
            'Built under the Sailendra dynasty, its 2,672 relief panels trace a pilgrim\'s ascent from earthly desire to serene formlessness.',
      ),
      LearningFact(
        id: 'fact_25b',
        topicId: 'topic_25_borobudur',
        title: 'Perforated Bell-Shaped Stupas',
        region: 'Southeast Asia (Java, Indonesia)',
        era: '9th Century CE',
        summary: 'Seventy-two lattice stupas shelter seated Buddhas along circular upper terraces.',
        tags: <String>['stupas', 'terraces', 'sculpture'],
        factText:
            'Three concentric circular upper terraces carry 72 perforated bell-shaped stupas encircling the central dome.',
        example:
            'Diamond- and square-shaped lattice openings let light illuminate each meditating Buddha figure inside.',
        historicalContext:
            'A major UNESCO-backed restoration in the 1970s dismantled and re-numbered over a million stones to stabilize the hillside.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_26_sanchi',
    title: 'Sanchi Great Stupa',
    categoryId: 'sacred_pilgrimage',
    region: 'South Asia (Madhya Pradesh, India)',
    era: '3rd Century BCE – 1st Century CE',
    summary:
        'Earliest surviving Indian stone stupa complex famed for intricately carved torana gateways.',
    tags: <String>['maurya', 'ashoka', 'torana'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_26a',
        topicId: 'topic_26_sanchi',
        title: 'Aniconic Symbols on Torana Gateways',
        region: 'South Asia (Madhya Pradesh, India)',
        era: '1st Century BCE',
        summary: 'Early reliefs depict the Buddha through footprints, Bodhi trees, and wheels.',
        tags: <String>['aniconic', 'gateways', 'satavahana'],
        factText:
            'Sanchi\'s four carved sandstone torana gateways recount Jataka stories and life events using sacred symbols—such as the Dharma Wheel, empty throne, and Bodhi tree—instead of human figures.',
        example:
            'Ivory-carvers from nearby Vidisha helped sculpt delicate narrative friezes onto the stone architraves.',
        historicalContext:
            'Originally begun as a brick stupa under Emperor Ashoka, it was doubled in stone and ringed with railings under later dynasties.',
      ),
      LearningFact(
        id: 'fact_26b',
        topicId: 'topic_26_sanchi',
        title: 'Ashokan Pillar & Four-Lion Capital',
        region: 'South Asia (Madhya Pradesh, India)',
        era: '3rd Century BCE',
        summary: 'Mirror-polished Chunar sandstone pillar inscribed with royal edicts.',
        tags: <String>['maurya', 'chunar', 'edicts'],
        factText:
            'Standing near the southern gateway, Emperor Ashoka\'s Mauryan pillar was carved from fine-grained Chunar sandstone finished with mirror-like polish.',
        example:
            'Its Brahmi-script inscription warns against schism inside the monastic community.',
        historicalContext:
            'Similar Ashokan lion capitals later inspired India\'s national emblem.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_27_lalibela',
    title: 'Lalibela Monolithic Churches',
    categoryId: 'sacred_pilgrimage',
    region: 'East Africa (Ethiopia)',
    era: '12th – 13th Century CE',
    summary:
        'Eleven medieval churches excavated straight down into red volcanic tuff bedrock.',
    tags: <String>['ethiopia', 'monolithic', 'tuff'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_27a',
        topicId: 'topic_27_lalibela',
        title: 'Cruciform Bete Giyorgis Cut Below Ground',
        region: 'East Africa (Ethiopia)',
        era: 'Early 13th Century CE',
        summary: 'Its cross-shaped roofline sits flush with the surrounding plateau.',
        tags: <String>['bete-giyorgis', 'zagwe', 'rock-cut'],
        factText:
            'Builders first excavated deep trenches into solid red volcanic scoria, then carved Bete Giyorgis—roof, windows, columns, and hollow interior—from the remaining central block.',
        example:
            'Approaching across the plateau, visitors see only the triple-cross roof sunken 12 meters below ground level.',
        historicalContext:
            'Commissioned by King Gebre Mesqel Lalibela of the Zagwe dynasty to create a pilgrimage sanctuary in northern Ethiopia.',
      ),
      LearningFact(
        id: 'fact_27b',
        topicId: 'topic_27_lalibela',
        title: 'Interconnected Drainage & Ceremonial Trenches',
        region: 'East Africa (Ethiopia)',
        era: '13th Century CE',
        summary: 'Rock-cut tunnels link eleven churches into a single subterranean network.',
        tags: <String>['tunnels', 'pilgrimage', 'drainage'],
        factText:
            'Narrow rock-hewn passageways and rainwater channels link the churches beneath the plateau while protecting sunken courtyards from flooding.',
        example:
            'Baptismal pools fed by natural springs remain active during Timkat and Ethiopian Christmas pilgrimages today.',
        historicalContext:
            'Continuous liturgy for eight centuries keeps Lalibela a living sacred site rather than an abandoned ruin.',
      ),
    ],
  ),

  // 8. Forts & Royal Palaces (3 topics, 6 facts)
  HeritageTopic(
    id: 'topic_28_chittorgarh',
    title: 'Chittorgarh & Hill Forts of Rajasthan',
    categoryId: 'forts_palaces',
    region: 'South Asia (Rajasthan, India)',
    era: '7th – 16th Century CE',
    summary:
        'Plateau citadels using terrain cliffs, zigzag gates, and rainwater reservoirs for defense.',
    tags: <String>['rajput', 'chittorgarh', 'fort'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_28a',
        topicId: 'topic_28_chittorgarh',
        title: 'Seven-Gate Ascent & Anti-Elephant Spikes',
        region: 'South Asia (Rajasthan, India)',
        era: '15th Century CE',
        summary: 'Sharp hairpin turns slowed charging battering rams and war elephants.',
        tags: <String>['gates', 'defense', 'mewar'],
        factText:
            'Chittorgarh Fort\'s steep western approach winds through seven fortified pol gates with tight right-angle turns designed to prevent straight-line charges.',
        example:
            'Heavy timber-and-iron gates carried rows of blunt iron spikes at elephant-forehead height.',
        historicalContext:
            'Spanning a 180-meter-high mesa over 700 acres, Chittorgarh functioned as a self-contained royal city under Mewar rulers.',
      ),
      LearningFact(
        id: 'fact_28b',
        topicId: 'topic_28_chittorgarh',
        title: 'Vijay Stambha & Eighty-Four Water Bodies',
        region: 'South Asia (Rajasthan, India)',
        era: '1448 CE',
        summary: 'Catchment kunds and tanks sustained thousands during prolonged sieges.',
        tags: <String>['vijay-stambha', 'reservoirs', 'kumbha'],
        factText:
            'Built by Rana Kumbha in 1448 CE, the nine-story Vijay Stambha tower stands beside dozens of rock-cut tanks that harvested monsoon runoff across the hilltop plateau.',
        example:
            'Gaumukh Reservoir channels natural spring seepage into a deep stepped bathing and drinking basin.',
        historicalContext:
            'Together with Kumbhalgarh, Amber, and Jaisalmer, Chittorgarh forms part of the UNESCO Hill Forts of Rajasthan.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_29_forbidden_city',
    title: 'Forbidden City Imperial Complex',
    categoryId: 'forts_palaces',
    region: 'East Asia (Beijing, China)',
    era: '1406 – 1420 CE',
    summary:
        'World\'s largest timber palace complex crafted with nail-free interlocking dougong brackets.',
    tags: <String>['beijing', 'dougong', 'ming'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_29a',
        topicId: 'topic_29_forbidden_city',
        title: 'Nail-Free Dougong Timber Brackets',
        region: 'East Asia (China)',
        era: '15th Century CE',
        summary: 'Interlocking wooden brackets flex safely under seismic vibrations.',
        tags: <String>['timber', 'earthquake', 'carpentry'],
        factText:
            'Imperial halls inside the Forbidden City lock pillars and deep overhanging eaves together using dougong wooden mortise brackets without metal nails.',
        example:
            'Modern shake-table tests confirm dougong roofs absorb severe earthquake shocks by flexing and dissipating energy.',
        historicalContext:
            'Over 980 timber buildings built under Ming Emperor Yongle survived more than 200 earthquakes over six centuries.',
      ),
      LearningFact(
        id: 'fact_29b',
        topicId: 'topic_29_forbidden_city',
        title: 'Ice-Road Transport of Massive Marble Slabs',
        region: 'East Asia (China)',
        era: '15th – 16th Century CE',
        summary: 'Winter builders slid 200-tonne stone slabs across watered ice paths.',
        tags: <String>['logistics', 'marble', 'winter'],
        factText:
            'To haul the 200-tonne carved Large Stone Carving from Fangshan quarries, Ming workers poured well water along frozen winter roads and slid sledges on ice.',
        example:
            'Wells spaced roughly every half-kilometer supplied water to keep the ice track slick under heavy timber sleds.',
        historicalContext:
            'Clever winter engineering solved transport loads far beyond wheeled carts of the era.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_30_golconda',
    title: 'Golconda Fort Acoustic Architecture',
    categoryId: 'forts_palaces',
    region: 'South Asia (Telangana, India)',
    era: '16th Century CE',
    summary:
        'Granite hill citadel famous for long-range handclap acoustics and concealed clay water pipes.',
    tags: <String>['hyderabad', 'acoustics', 'qutb-shahi'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_30a',
        topicId: 'topic_30_golconda',
        title: 'One-Kilometer Handclap Echo Warning',
        region: 'South Asia (Telangana, India)',
        era: '16th Century CE',
        summary: 'A sharp clap beneath the Fateh Darwaza dome travels straight to the hilltop pavilion.',
        tags: <String>['acoustics', 'dome', 'warning'],
        factText:
            'Standing at the exact center beneath Golconda\'s Fateh Darwaza portico dome and clapping sends a crisp acoustic wave over a kilometer up to Bala Hisar pavilion.',
        example:
            'Concave diamond-faceted ceiling arches focus sound upward along the granite slope while muffling outside street noise.',
        historicalContext:
            'Developed under the Qutb Shahi rulers, the acoustic relay alerted royal guards on the summit to visitors at the lower gate.',
      ),
      LearningFact(
        id: 'fact_30b',
        topicId: 'topic_30_golconda',
        title: 'Pressurized Terracotta Water Siphons',
        region: 'South Asia (Telangana, India)',
        era: '16th – 17th Century CE',
        summary: 'Concealed ceramic pipes lifted water to upper hilltop royal baths.',
        tags: <String>['hydraulics', 'persian-wheel', 'terracotta'],
        factText:
            'Persian wheels raised water from lower reservoirs into concealed terracotta conduits running up granite walls to supply hilltop gardens and hamams.',
        example:
            'Stone inspection vents embedded in fort walls allowed plumbers to clear sediment without breaking the masonry.',
        historicalContext:
            'Golconda also served as the historic trading center for legendary mines near the Krishna valley.',
      ),
    ],
  ),

  // 9. Archaeological Parks & Ruins (3 topics, 6 facts)
  HeritageTopic(
    id: 'topic_31_dholavira',
    title: 'Dholavira Harappan Water City',
    categoryId: 'archaeological_parks',
    region: 'South Asia (Gujarat, India)',
    era: 'c. 2650 – 1450 BCE',
    summary:
        'Indus Valley metropolis in the Rann of Kutch engineered with cascading rock-cut reservoirs.',
    tags: <String>['indus-valley', 'harappan', 'dholavira'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_31a',
        topicId: 'topic_31_dholavira',
        title: 'Sixteen Cascading Rainwater Reservoirs',
        region: 'South Asia (Gujarat, India)',
        era: '3rd Millennium BCE',
        summary: 'Check-dams diverted flash seasonal streams into rock-cut storage basins.',
        tags: <String>['reservoirs', 'kutch', 'bronze-age'],
        factText:
            'Because Dholavira sat on an arid island in the Rann of Kutch, Harappan planners encircled the city with 16 linked reservoirs storing seasonal monsoon runoff.',
        example:
            'Nearly one-third of the walled city area was dedicated to stone-lined water storage and settling basins.',
        historicalContext:
            'These reservoirs kept Dholavira thriving across centuries despite scarce perennial rivers.',
      ),
      LearningFact(
        id: 'fact_31b',
        topicId: 'topic_31_dholavira',
        title: 'The Dholavira Indus Signboard',
        region: 'South Asia (Gujarat, India)',
        era: 'c. 2200 BCE',
        summary: 'Ten large gypsum-inlaid Indus script characters adorned the northern gate.',
        tags: <String>['indus-script', 'signboard', 'epigraphy'],
        factText:
            'Near the Citadel\'s northern gate, archaeologists uncovered a wooden plank inlaid with ten massive Indus script glyphs cut from sparkling white gypsum.',
        example:
            'Each character measures roughly 37 centimeters tall—far larger than typical steatite stamp seals.',
        historicalContext:
            'Positioned high above the gateway, it is considered one of the earliest known public architectural signboards in South Asia.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_32_pompeii',
    title: 'Pompeii Volcanic Time Capsule',
    categoryId: 'archaeological_parks',
    region: 'Southern Europe (Italy)',
    era: '6th Century BCE – 79 CE',
    summary:
        'Roman port town preserved beneath Mount Vesuvius pumice and ash layers.',
    tags: <String>['pompeii', 'vesuvius', 'roman'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_32a',
        topicId: 'topic_32_pompeii',
        title: 'Street Stepping Stones & Thermopolia',
        region: 'Southern Europe (Italy)',
        era: '1st Century CE',
        summary: 'Raised basalt crosswalks let pedestrians cross streets above rainwater runoff.',
        tags: <String>['streets', 'thermopolium', 'daily-life'],
        factText:
            'Pompeii\'s paved basalt streets feature raised oval stepping stones spaced neatly to allow wagon wheels to pass between them.',
        example:
            'Corner thermopolium snack bars still retain colorful frescoes and sunken terracotta jars where hot food was served.',
        historicalContext:
            'Preserved bakery ovens, election graffiti, and carbonized loaves reveal everyday Roman urban life in rare detail.',
      ),
      LearningFact(
        id: 'fact_32b',
        topicId: 'topic_32_pompeii',
        title: 'Plaster Casts of Ash Voids',
        region: 'Southern Europe (Italy)',
        era: '1863 CE – Present',
        summary: 'Giuseppe Fiorelli poured liquid plaster into hollow impressions left in hardened ash.',
        tags: <String>['fiorelli', 'archaeology', 'preservation'],
        factText:
            'When organic materials decayed inside compacted volcanic ash, they left exact hollow molds that archaeologists filled with liquid plaster.',
        example:
            'Casts preserve folded cloth, wooden doors, tree root cavities, and garden layouts across town.',
        historicalContext:
            'Modern excavations now use non-invasive CT scans and DNA sampling while leaving delicate zones unexcavated for future tools.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_33_teotihuacan',
    title: 'Teotihuacan Avenue of the Dead',
    categoryId: 'archaeological_parks',
    region: 'North America (Mexico)',
    era: '100 BCE – 550 CE',
    summary:
        'Multi-ethnic Mesoamerican metropolis aligned astronomically along a grand central axis.',
    tags: <String>['mexico', 'mesoamerica', 'pyramids'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_33a',
        topicId: 'topic_33_teotihuacan',
        title: 'Fifteen-Degree Astronomical Grid Alignment',
        region: 'North America (Mexico)',
        era: '1st – 4th Century CE',
        summary: 'Every street and pyramid aligns 15.5 degrees east of true north.',
        tags: <String>['astronomy', 'grid', 'sun-pyramid'],
        factText:
            'Teotihuacan\'s Avenue of the Dead and residential apartment compounds follow an exact urban grid tilted 15.5 degrees east of north.',
        example:
            'This orientation aligns the Pyramid of the Sun with sunset positions on key agricultural horizon dates.',
        historicalContext:
            'At its peak around 450 CE, Teotihuacan housed over 100,000 people in multi-family stuccoed apartment compounds.',
      ),
      LearningFact(
        id: 'fact_33b',
        topicId: 'topic_33_teotihuacan',
        title: 'Feathered Serpent Talud-Tablero Facades',
        region: 'North America (Mexico)',
        era: '3rd Century CE',
        summary: 'Sloping stone aprons topped by framed panels defined Mesoamerican temple style.',
        tags: <String>['talud-tablero', 'quetzalcoatl', 'obsidian'],
        factText:
            'Teotihuacan popularized the talud-tablero architectural profile—a sloped base supporting a recessed rectangular frieze—decorated with Feathered Serpent heads.',
        example:
            'Traces of green, red, and yellow mineral pigments once animated the carved stone serpents and shell reliefs.',
        historicalContext:
            'Green obsidian blades quarried nearby connected Teotihuacan to Maya cities over a thousand kilometers away.',
      ),
    ],
  ),

  // 10. Living Crafts & Oral Epics (3 topics, 6 facts)
  HeritageTopic(
    id: 'topic_34_patola',
    title: 'Patan Patola Double-Ikat Weaving',
    categoryId: 'living_crafts_epics',
    region: 'South Asia (Gujarat, India)',
    era: '12th Century CE – Present',
    summary:
        'Rare double-ikat silk weaving where both warp and weft yarns are resist-dyed before weaving.',
    tags: <String>['patola', 'double-ikat', 'silk'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_34a',
        topicId: 'topic_34_patola',
        title: 'Exact Alignment of Pre-Dyed Warp & Weft',
        region: 'South Asia (Gujarat, India)',
        era: 'Medieval to Present',
        summary: 'Both vertical and horizontal threads carry the full motif prior to weaving.',
        tags: <String>['resist-dyeing', 'loom', 'precision'],
        factText:
            'In Patan Patola double-ikat, weavers tie and dye both warp and weft silk threads separately before mounting them so every colored dot intersects precisely on the loom.',
        example:
            'A single five-meter sari can require four to six months of meticulous calculation, dyeing, and hand weaving.',
        historicalContext:
            'Reversible patterns look identical on both sides and were historically exported across Southeast Asia as royal ceremonial textiles.',
      ),
      LearningFact(
        id: 'fact_34b',
        topicId: 'topic_34_patola',
        title: 'Botanical Dyes & Geometric Navratna Motifs',
        region: 'South Asia (Gujarat, India)',
        era: '12th Century CE – Present',
        summary: 'Marigold, madder root, indigo, and pomegranate rind produce lasting color.',
        tags: <String>['natural-dyes', 'motifs', 'salvi'],
        factText:
            'Traditional Salvi master weavers prepare natural dyes from madder root, turmeric, indigo, and catechu so colors mellow gracefully without fading.',
        example:
            'Classic motifs like Navratna (nine gems), elephants, and parrots align sharply within millimeter tolerances.',
        historicalContext:
            'The craft closely parallels sculptural textile patterns carved inside Patan\'s nearby Rani ki Vav stepwell.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_35_koodiyattam',
    title: 'Koodiyattam Sanskrit Theatre',
    categoryId: 'living_crafts_epics',
    region: 'South Asia (Kerala, India)',
    era: '10th Century CE – Present',
    summary:
        'India\'s oldest surviving Sanskrit theater tradition featuring copper mizhavu percussion.',
    tags: <String>['koodiyattam', 'kerala', 'sanskrit'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_35a',
        topicId: 'topic_35_koodiyattam',
        title: 'Koothambalam Temple Stages & Mizhavu Drums',
        region: 'South Asia (Kerala, India)',
        era: '10th Century CE – Present',
        summary: 'Custom timber temple theaters amplify eye expression and resonant drum acoustics.',
        tags: <String>['koothambalam', 'mizhavu', 'stage'],
        factText:
            'Performed inside acoustically tuned wooden temple theaters called koothambalams, Koodiyattam centers on the deep copper pot drum called the mizhavu.',
        example:
            'An actor may spend hours elaborating a single verse solely through controlled eye movements (netrabhinaya) and hand mudras.',
        historicalContext:
            'Recognized by UNESCO as Masterpiece of Oral and Intangible Heritage, it preserves continuous Sanskrit performance spanning over a millennium.',
      ),
      LearningFact(
        id: 'fact_35b',
        topicId: 'topic_35_koodiyattam',
        title: 'Oil-Lamp Lighting & Chutti Rice-Paste Makeup',
        region: 'South Asia (Kerala, India)',
        era: 'Medieval to Present',
        summary: 'A single bronze nilavilakku lamp casts living shadow across layered makeup.',
        tags: <String>['makeup', 'oil-lamp', 'performance'],
        factText:
            'Artists perform under the warm flicker of a tall bronze oil lamp (nilavilakku) with white paper-and-rice-paste facial ridges (chutti) framing their eyes.',
        example:
            'The Vidushaka (royal jester) bridges ancient Sanskrit verse and playful Malayalam commentary for local audiences.',
        historicalContext:
            'Its dramatic conventions later deeply shaped Kerala\'s Kathakali dance-drama.',
      ),
    ],
  ),
  HeritageTopic(
    id: 'topic_36_murano',
    title: 'Venetian Murano Glassblowing',
    categoryId: 'living_crafts_epics',
    region: 'Southern Europe (Venice, Italy)',
    era: '1291 CE – Present',
    summary:
        'Island glassmaking guild famous for cristallo clear glass and millefiori cane patterns.',
    tags: <String>['murano', 'venice', 'glass'],
    facts: <LearningFact>[
      LearningFact(
        id: 'fact_36a',
        topicId: 'topic_36_murano',
        title: '1291 Relocation to Murano Island',
        region: 'Southern Europe (Italy)',
        era: '1291 CE',
        summary: 'Venice moved furnaces offshore to prevent fires and guard trade recipes.',
        tags: <String>['guild', 'furnaces', 'venice'],
        factText:
            'In 1291 CE, the Venetian Republic ordered all glassmakers to move their wood-fired furnaces to Murano Island to protect timber houses from fire.',
        example:
            'Isolating workshops on Murano turned the island into Europe\'s premier center for mirrors, chandeliers, and optical lenses.',
        historicalContext:
            'Master glassmakers held special civic privileges in Venice while strict guild laws protected secret silica and soda-ash formulas.',
      ),
      LearningFact(
        id: 'fact_36b',
        topicId: 'topic_36_murano',
        title: 'Cristallo & Millefiori Mosaic Canes',
        region: 'Southern Europe (Italy)',
        era: '15th Century CE – Present',
        summary: 'Purified plant-ash glass achieved crystal clarity and colorful flower slices.',
        tags: <String>['cristallo', 'millefiori', 'craft'],
        factText:
            'Angelo Barovier pioneered crystal-clear cristallo glass in the 1450s, while Murano artisans revived millefiori by slicing layered multicolored glass rods.',
        example:
            'Tiny star-shaped slices fused side-by-side inside molten glass create vibrant "thousand flowers" bowls and beads.',
        historicalContext:
            'Venetian optical glass also supplied early lenses used by Renaissance scientists including Galileo.',
      ),
    ],
  ),
];

/// Flat unmodifiable list of all 72 structured learning facts across all 36 topics.
final List<LearningFact> heritageLearningFactsData =
    List<LearningFact>.unmodifiable(
  heritageTopicsData.expand((topic) => topic.facts),
);

/// Returns curated topics belonging to [categoryId].
List<HeritageTopic> topicsForCategory(String categoryId) {
  return heritageTopicsData
      .where((topic) => topic.categoryId == categoryId)
      .toList(growable: false);
}

/// Returns structured learning facts belonging to [topicId].
List<LearningFact> factsForTopic(String topicId) {
  return heritageLearningFactsData
      .where((fact) => fact.topicId == topicId)
      .toList(growable: false);
}
