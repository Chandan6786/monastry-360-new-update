import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/manuscript_model.dart';
import '../models/monastery_model.dart';
import '../models/document_model.dart';

class AppData {
  static final List<Monastery> monasteries = [
    Monastery(
      id: '1',
      name: 'Rumtek Monastery',
      description: 'The largest monastery in Sikkim, it is the seat of the Karmapa Lama, the head of the Karma Kagyu school of Tibetan Buddhism.',
      location: const LatLng(27.3033, 88.5755),
      imageAsset: 'assets/images/monastery1.png',
      establishmentYear: 1960,
      significance: 'Seat of the Karmapa Lama',
    ),
    Monastery(
      id: '2',
      name: 'Pemayangtse Monastery',
      description: 'One of the oldest and most important monasteries in Sikkim, it is affiliated with the Nyingma school of Tibetan Buddhism.',
      location: const LatLng(27.3005, 88.2541),
      imageAsset: 'assets/images/monastery2.png',
      establishmentYear: 1705,
      significance: 'Nyingma school of Tibetan Buddhism',
    ),
    Monastery(
      id: '3',
      name: 'Tashiding Monastery',
      description: 'Considered one of the most sacred monasteries in Sikkim, it is believed that a single glimpse of the monastery can cleanse one of all sins.',
      location: const LatLng(27.3592, 88.2833),
      imageAsset: 'assets/images/monastery3.png',
      establishmentYear: 1641,
      significance: 'Cleanses all sins',
    ),
    Monastery(
      id: '4',
      name: 'Enchey Monastery',
      description: 'Known for its beautiful architecture and serene atmosphere, it is an important seat of the Nyingma order.',
      location: const LatLng(27.3392, 88.6143),
      imageAsset: 'assets/images/monastery_hero.png',
      establishmentYear: 1909,
      significance: 'Seat of the Nyingma order',
    ),
    Monastery(
      id: '5',
      name: 'Ralang Monastery',
      description: 'Famous for its annual festival, Pang Lhabsol, which is a major attraction for tourists and devotees.',
      location: const LatLng(27.3195, 88.3842),
      imageAsset: 'assets/images/monastery1.png',
      establishmentYear: 1768,
      significance: 'Pang Lhabsol festival',
    ),
  ];

  static final List<Manuscript> manuscripts = [
    Manuscript(
      id: 'm1',
      title: 'Ancient Buddhist Texts',
      description: 'A collection of ancient Buddhist texts, including the Kangyur and Tengyur, which are the teachings of the Buddha and their commentaries.',
      imageAsset: 'assets/images/monastery1.png',
    ),
    Manuscript(
      id: 'm2',
      title: 'The Life of Padmasambhava',
      description: 'A biographical manuscript detailing the life and teachings of Padmasambhava, the founder of Tibetan Buddhism.',
      imageAsset: 'assets/images/monastery2.png',
    ),
    Manuscript(
      id: 'm3',
      title: 'The History of Sikkim',
      description: 'A historical document chronicling the history of Sikkim, from its origins to the present day.',
      imageAsset: 'assets/images/monastery3.png',
    ),
    Manuscript(
      id: 'm4',
      title: 'The Rituals of the Nyingma School',
      description: 'A manuscript detailing the rituals and practices of the Nyingma school of Tibetan Buddhism.',
      imageAsset: 'assets/images/monastery_hero.png',
    ),
    Manuscript(
      id: 'm5',
      title: 'The Legend of Pang Lhabsol',
      description: 'A manuscript recounting the legend of Pang Lhabsol, the festival that celebrates the consecration of Mount Khangchendzonga as the guardian deity of Sikkim.',
      imageAsset: 'assets/images/monastery1.png',
    ),
    Manuscript(
      id: 'm6',
      title: 'Additional Rumtek Texts',
      description: 'Another set of important texts from the Rumtek Monastery.',
      imageAsset: 'assets/images/monastery2.png',
    ),
  ];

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
      description: 'A biographical document detailing the life and teachings of Padmasambhava, the founder of Tibetan Buddhism.',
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
      description: 'A document detailing the rituals and practices of the Nyingma school of Tibetan Buddhism.',
      imageAsset: 'assets/images/monastery_hero.png',
    ),
    Document(
      id: 'd5',
      title: 'The Legend of Pang Lhabsol',
      description: 'A document recounting the legend of Pang Lhabsol, the festival that celebrates the consecration of Mount Khangchendzonga as the guardian deity of Sikkim.',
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
