import '../models/car_model.dart';

final List<Car> carList = [
  Car(
    id: '1',
    name: '911 Turbo S',
    brand: 'Porsche',
    imageUrl: 'https://images.porsche.com/model-highlights.png', 
    horsepower: '650 HP',
    topSpeed: '330 km/h',
    acceleration: '2.7 s',
    description: 'Spor otomobillerin zamansız ikonu.',
  ),
  Car(
    id: '2',
    name: 'R8 V10 Performance',
    brand: 'Audi',
    imageUrl: 'https://www.audi.com/r8-highlights.png',
    horsepower: '620 HP',
    topSpeed: '331 km/h',
    acceleration: '3.1 s',
    description: 'Yarış pistlerinden yollara aktarılan güç.',
  ),
  Car(
    id: '3',
    name: 'RCZ R',
    brand: 'Peugeot',
    imageUrl: 'https://www.peugeot.com/rcz-r.png',
    horsepower: '270 HP',
    topSpeed: '250 km/h',
    acceleration: '5.9 s',
    description: 'Sıradışı tasarımın ve sürüş keyfinin buluşması.',
  ),
];