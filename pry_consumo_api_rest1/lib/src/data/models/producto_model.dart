//la condicion de http
import '../../domain/entities/producto_entity.dart';

class ProductModel extends ProductEntity{
  ProductModel({
    required super.id,
    required super.nombre,
    required super.precio,
    required super.stock,
    required super.categoria});

  //convertir json en objeto, para eso esta factory
  factory ProductModel.fromJson(Map<String, dynamic> json){
    return ProductModel(
      id: (json["_id"] ?? json["id"])?.toString() ?? '',
      nombre: json["nombre"]?.toString() ?? 'Sin nombre',
      precio: (json["precio"] != null) ? (json["precio"] as num).toDouble() : 0.0,
      stock: json["stock"] ?? 0,
      categoria: json["categoria"]?.toString() ?? 'Sin categoría'
    );
  }
}