import '../models/document_model.dart';

class DocumentData {
  static final List<Document> documents = [
    Document(
      id: 'd1',
      title: 'Ancient Buddhist Texts',
      description: 'A collection of ancient Buddhist texts, including the Kangyur and Tengyur, which are the teachings of the Buddha and their commentaries.',
      imageAsset: 'assets/images/monastery1.png',
    ),
    Document(
      id: 'd2',
      title: 'The Life of Padmasambhava',
      description: 'A biographical manuscript detailing the life and teachings of Padmasambhava, the founder of Tibetan Buddhism.',
      imageAsset: 'assets/images/monastery2.png',
    ),
    Document(
      id: 'd3',
      title: 'The History of Sikkim',
      description: 'A historical document chronicling the history of Sikkim, from its origins to the present day.',
      imageAsset: 'assets/images/monastery3.png',
    ),
    Document(
      id: 'd4',
      title: 'The Rituals of the Nyingma School',
      description: 'A manuscript detailing the rituals and practices of the Nyingma school of Tibetan Buddhism.',
      imageAsset: 'assets/images/monastery_hero.png',
    ),
    Document(
      id: 'd5',
      title: 'The Legend of Pang Lhabsol',
      description: 'A manuscript recounting the legend of Pang Lhabsol, the festival that celebrates the consecration of Mount Khangchendzonga as the guardian deity of Sikkim.',
      imageAsset: 'assets/images/monastery1.png',
    ),
    Document(
      id: 'd6',
      title: 'Additional Rumtek Texts',
      description: 'Another set of important texts from the Rumtek Monastery.',
      imageAsset: 'assets/images/monastery2.png',
    ),
  ];
}
