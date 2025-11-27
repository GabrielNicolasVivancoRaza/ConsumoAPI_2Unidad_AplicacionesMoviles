import '../entities/producto_entity.dart';
import '../../data/repositories/base_repository.dart';

class UpdateProductoUsecase{
  final BaseRepository repository;

  UpdateProductoUsecase(this.repository);

  Future<ProductEntity> call(String id, ProductEntity p){
    return repository.updateProductos(id, p);
  }
}