import 'package:flutter_dotenv/flutter_dotenv.dart';

String getStaticMapUrl(
  double latitude,
  double longitude, {
  int width = 600,
  int height = 300,
  int zoom = 15,
  double scale = 2,
}) {
  return Uri.https('maps.googleapis.com', '/maps/api/staticmap', {
    'center': '$latitude,$longitude',
    'zoom': zoom.toString(),
    'size': '${width}x$height',
    'scale': scale.toString(),
    'markers': 'color:red|$latitude,$longitude',
    'key': dotenv.get('MAPS_API_KEY'),
  }).toString();
}
