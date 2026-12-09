import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Lugares turisticos de Ecuador';
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: SingleChildScrollView(
          child: Column(
            children: touristPlaces
                .map(
                  (place) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ImageSection(image: place.image),
                      TitleSection(
                        name: place.name,
                        location: place.location,
                        favoriteCount: place.favoriteCount,
                      ),
                      const ButtonSection(),
                      TextSection(description: place.description),
                    ],
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}

class TouristPlace {
  const TouristPlace({
    required this.name,
    required this.location,
    required this.description,
    required this.image,
    required this.favoriteCount,
  });

  final String name;
  final String location;
  final String description;
  final String image;
  final int favoriteCount;
}

const List<TouristPlace> touristPlaces = [
  TouristPlace(
    name: 'Centro historico de Quito',
    location: 'Quito, Pichincha',
    description:
        'Declarado Patrimonio de la Humanidad por la UNESCO, conserva calles '
        'coloniales, iglesias, plazas y edificios historicos en el centro '
        'de la capital ecuatoriana.',
    image: 'images/quito.jpg',
    favoriteCount: 41,
  ),
  TouristPlace(
    name: 'Mitad del Mundo',
    location: 'San Antonio de Pichincha, Quito',
    description:
        'Monumento y complejo turistico ubicado cerca de la linea ecuatorial, '
        'donde los visitantes pueden conocer exhibiciones cientificas y '
        'disfrutar de actividades culturales.',
    image: 'images/mitad_del_mundo.jpg',
    favoriteCount: 35,
  ),
  TouristPlace(
    name: 'Islas Galapagos',
    location: 'Provincia de Galapagos',
    description:
        'Archipielago volcanico famoso por su biodiversidad unica. Permite '
        'observar especies endemicas y realizar excursiones de naturaleza '
        'en islas, playas y aguas marinas.',
    image: 'images/galapagos.jpg',
    favoriteCount: 64,
  ),
  TouristPlace(
    name: 'Cuenca historica',
    location: 'Cuenca, Azuay',
    description:
        'Ciudad patrimonial reconocida por su arquitectura colonial, sus rios, '
        'sus calles empedradas y sus iglesias. Es un importante centro cultural '
        'y artesanal del sur del pais.',
    image: 'images/cuenca.jpg',
    favoriteCount: 29,
  ),
  TouristPlace(
    name: 'Banos de Agua Santa',
    location: 'Banos, Tungurahua',
    description:
        'Destino ecuatoriano conocido por sus cascadas, aguas termales y '
        'actividades de aventura. Se encuentra rodeado por montanas y '
        'senderos con impresionantes paisajes naturales.',
    image: 'images/banos.jpg',
    favoriteCount: 52,
  ),
  TouristPlace(
    name: 'Laguna de Cuicocha',
    location: 'Cotacachi, Imbabura',
    description:
        'Laguna volcanica situada dentro de la caldera del volcan Cotacachi. '
        'Sus aguas reflejan el paisaje andino y ofrecen senderos rodeados '
        'de vegetacion y fauna.',
    image: 'images/cuicocha.jpg',
    favoriteCount: 26,
  ),
  TouristPlace(
    name: 'Quilotoa',
    location: 'Zumbahua, Cotopaxi',
    description:
        'Hermosa laguna de color turquesa formada en el crater de un volcan '
        'activo. Es uno de los principales atractivos de la Sierra ecuatoriana '
        'y tiene varios miradores y rutas de senderismo.',
    image: 'images/quilotoa.jpg',
    favoriteCount: 47,
  ),
  TouristPlace(
    name: 'Parque Nacional Cajas',
    location: 'Cuenca, Azuay',
    description:
        'Reserva natural de altas montanas, lagunas glaciares y paramo. '
        'Ideal para caminatas, observacion de aves y exploracion de ecosistemas '
        'de gran riqueza ambiental.',
    image: 'images/cajas.jpg',
    favoriteCount: 33,
  ),
  TouristPlace(
    name: 'Volcan Chimborazo',
    location: 'Riobamba, Chimborazo',
    description:
        'El punto mas alto de Ecuador y uno de los destinos andinos mas '
        'impresionantes. Sus paisajes de alta montana permiten vivir experiencias '
        'de escalada, fotografia y observacion de fauna.',
    image: 'images/chimborazo.jpg',
    favoriteCount: 58,
  ),
  TouristPlace(
    name: 'Montanita',
    location: 'Santa Elena',
    description:
        'Popular destino costero conocido por sus playas, su ambiente informal '
        'y sus actividades acuaticas. Es especialmente reconocido por el surf, '
        'los atardeceres y la vida nocturna.',
    image: 'images/montanita.jpg',
    favoriteCount: 38,
  ),
];

class TitleSection extends StatelessWidget {
  const TitleSection({
    super.key,
    required this.name,
    required this.location,
    required this.favoriteCount,
  });

  final String name;
  final String location;
  final int favoriteCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            /*1*/
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /*2*/
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          /*3*/
          FavoriteWidget(initialFavoriteCount: favoriteCount),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).primaryColor;
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(color: color, icon: Icons.call, label: 'CALL'),
          ButtonWithText(color: color, icon: Icons.near_me, label: 'ROUTE'),
          ButtonWithText(color: color, icon: Icons.share, label: 'SHARE'),
        ],
      ),
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(image, width: 600, height: 240, fit: BoxFit.cover);
  }
}

class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key, required this.initialFavoriteCount});

  final int initialFavoriteCount;

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  bool _isFavorited = true;
  late int _favoriteCount;

  @override
  void initState() {
    super.initState();
    _favoriteCount = widget.initialFavoriteCount;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            padding: const EdgeInsets.all(0),
            alignment: Alignment.center,
            icon: (_isFavorited
                ? const Icon(Icons.star)
                : const Icon(Icons.star_border)),
            color: Colors.red[500],
            onPressed: _toggleFavorite,
          ),
        ),
        SizedBox(width: 18, child: SizedBox(child: Text('$_favoriteCount'))),
      ],
    );
  }

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _favoriteCount -= 1;
        _isFavorited = false;
      } else {
        _favoriteCount += 1;
        _isFavorited = true;
      }
    });
  }
}
