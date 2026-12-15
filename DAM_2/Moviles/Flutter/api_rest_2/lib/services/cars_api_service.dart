//Esta clase consumirá los endPoints
import 'package:api_rest_2/model/cars/car_model.dart';
import 'package:http/http.dart' as http;

class CarService {

  // Crearemos las variables que contendrán el URL, el host y el token
  final String _url = "https://car-data.p.rapidapi.com";
  final String _headerKey = "70065f4d26msh609eb49059a4060p10b4a9jsn9d33f015d25c";
  final String _headerHost = "car-data.p.rapidapi.com";

  Future<List<Car>> getCars() async {
    var uri = Uri.parse(_url + "/cars?limit=10&page=0");
    var response = await http.get( uri, headers: {
      'x-rapidapi-key' : _headerKey,
      'x-rapidapi-host' : _headerHost
    });
    if (response.statusCode == 200 ){
      return carFromJson(response.body);
    } else {
      throw( 'Se ha producido un error al realizar la petición de los Coches');
    }
  }
}