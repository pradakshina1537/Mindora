import '../models/heritage_category.dart';
import '../models/heritage_site.dart';

/// Offline heritage encyclopedia catalog (expanded in Milestone M2).
const List<HeritageSite> heritageSitesData = <HeritageSite>[
  HeritageSite(
    id: 'site_brihadisvara',
    name: 'Brihadisvara Temple',
    location: 'Thanjavur, India',
    region: 'South Asia',
    era: '1010 CE',
    category: HeritageCategory.indianHeritage,
    summary:
        'Built of granite by Rajaraja Chola I, its 66-meter vimana remains one of the tallest temple towers in South India.',
    funFact:
        'Its monolithic granite Nandi statue weighs around 25 tonnes.',
  ),
  HeritageSite(
    id: 'site_petra',
    name: 'Petra',
    location: 'Ma\'an Governorate, Jordan',
    region: 'Middle East',
    era: 'c. 312 BCE',
    category: HeritageCategory.ancientWonders,
    summary:
        'A Nabataean caravan oasis famous for Al-Khazneh and sophisticated desert water conduits carved into canyon walls.',
    funFact:
        'Its sandstone hues shift from pale rose to deep ochre depending on the sunlight.',
  ),
];
