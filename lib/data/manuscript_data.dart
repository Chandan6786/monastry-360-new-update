import '../models/manuscript_model.dart';

class AppData {
  static final List<Manuscript> manuscripts = [
    Manuscript(
      id: 'm1',
      title: 'Ancient Buddhist Texts',
      description: 'A collection of ancient Buddhist texts from the Rumtek Monastery.',
      imageAsset: 'assets/images/manuscript1.jpg',
    ),
    Manuscript(
      id: 'm2',
      title: 'The Life of the Buddha',
      description: 'A manuscript detailing the life and teachings of the Buddha.',
      imageAsset: 'assets/images/manuscript2.jpg',
    ),
    Manuscript(
      id: 'm3',
      title: 'Tibetan Book of the Dead',
      description: 'A classic text on the journey of the soul after death.',
      imageAsset: 'assets/images/manuscript3.jpg',
    ),
  ];
}
