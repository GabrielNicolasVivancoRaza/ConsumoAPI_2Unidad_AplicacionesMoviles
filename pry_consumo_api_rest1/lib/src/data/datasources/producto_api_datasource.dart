//consume la api, la api se consume con http + future
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'base_datasources.dart';
import '../models/producto_model.dart';

class ProductoApiDataSource implements BaseDataSource {

  final String baseUrl= "http://localhost:3000/api/productos";

  @override
  Future<List<ProductModel>> fetchProductos() async {
    try {
      final url = Uri.parse(baseUrl);
      final resp = await http.get(url);

      if(resp.statusCode != 200){
        throw Exception("Error HTTP ${resp.statusCode}: ${resp.body}");
      }

      //decodificacion JSON
      final dynamic decodedData = json.decode(resp.body);
      
      // Validar que sea una lista
      if (decodedData is! List) {
        throw Exception("La respuesta no es una lista válida");
      }
      
      final List data = decodedData;
      
      //mapear el json a modelo
      return data.map((item) => ProductModel.fromJson(item)).toList();
    } catch (e) {
      throw Exception("Error de conexión: $e. Verifica que el backend esté corriendo en $baseUrl");
    }
  }

  /*Crear*/
  @override
  Future<ProductModel> createProductos(Map<String, dynamic> data) async{
    try {
      final resp = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(data),
      );

      if(resp.statusCode != 200 && resp.statusCode != 201){
        throw Exception("Error HTTP ${resp.statusCode}: ${resp.body}");
      }

      return ProductModel.fromJson(json.decode(resp.body));
    } catch (e) {
      throw Exception("Error al crear producto: $e");
    }
  }

  @override
  Future<bool> deleteProductos(String id) async{
    try {
      final resp = await http.delete(Uri.parse("$baseUrl/$id"));
      
      if (resp.statusCode != 200 && resp.statusCode != 204) {
        throw Exception("Error HTTP ${resp.statusCode}: ${resp.body}");
      }
      
      return true;
    } catch (e) {
      throw Exception("Error al eliminar producto: $e");
    }
  }

  @override
  Future<ProductModel> updateProductos(String id, Map<String, dynamic> data) async{
    try {
      final resp = await http.put(
        Uri.parse("$baseUrl/$id"),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(data),
      );

      if(resp.statusCode != 200 && resp.statusCode != 201){
        throw Exception("Error HTTP ${resp.statusCode}: ${resp.body}");
      }

      return ProductModel.fromJson(json.decode(resp.body));
    } catch (e) {
      throw Exception("Error al actualizar producto: $e");
    }
  }

}
