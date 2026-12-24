import '../models/heritage_category.dart';
import '../models/heritage_question.dart';

/// Offline heritage quiz question bank (expanded in Milestone M2).
const List<HeritageQuestion> heritageQuestionsData = <HeritageQuestion>[
  HeritageQuestion(
    id: 'q_ih_01',
    category: HeritageCategory.indianHeritage,
    prompt: 'Which Chola ruler built the Brihadisvara Temple in Thanjavur?',
    options: <String>[
      'Rajaraja Chola I',
      'Rajendra Chola I',
      'Kulottunga Chola I',
      'Parantaka Chola I',
    ],
    correctIndex: 0,
    explanation:
        'Completed in 1010 CE under Rajaraja Chola I, the Brihadisvara Temple is a UNESCO World Heritage masterpiece of Dravidian architecture.',
    region: 'South Asia',
    era: '11th Century CE',
    difficulty: QuestionDifficulty.easy,
  ),
  HeritageQuestion(
    id: 'q_aw_01',
    category: HeritageCategory.ancientWonders,
    prompt: 'In which modern-day country is the ancient rock-cut city of Petra located?',
    options: <String>['Jordan', 'Egypt', 'Lebanon', 'Oman'],
    correctIndex: 0,
    explanation:
        'Petra served as the thriving Nabataean capital in southern Jordan and is renowned for facades carved directly into rose-red sandstone cliffs.',
    region: 'Middle East',
    era: '4th Century BCE',
    difficulty: QuestionDifficulty.easy,
  ),
];
