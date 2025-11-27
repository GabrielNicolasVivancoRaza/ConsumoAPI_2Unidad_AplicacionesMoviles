import '../../domain/entities/producto_entity.dart';
import '../../domain/usecases/get_productos_usecase.dart';
import '../../domain/usecases/create_producto_usecase.dart';
import '../../domain/usecases/update_producto_usecase.dart';
import '../../domain/usecases/delete_producto_usecase.dart';
import 'base_viewmodel.dart';

class ProductoViewModel extends BaseViewModel {
  final GetProductosUseCase usecase;
  final CreateProductosUseCase createProductoUseCase;
  final UpdateProductoUsecase updateProductoUseCase;
  final DeleteProductoUsecase deleteProductoUseCase;

  List<ProductEntity> productos = [];
  String? errorMessage;

  ProductoViewModel({
    required this.usecase,
    required this.createProductoUseCase,
    required this.updateProductoUseCase,
    required this.deleteProductoUseCase,
  });

  Future<void> cargarProductos() async {
    setLoading(true);
    errorMessage = null;
    try {
      productos = await usecase();
    } catch (e) {
      errorMessage = 'Error al cargar productos: $e';
      productos = [];
    }
    setLoading(false);
  }

  //agregar producto
  Future<bool> agregarProducto(ProductEntity producto) async {
    setLoading(true);
    errorMessage = null;
    try {
      await createProductoUseCase(producto);
      await cargarProductos();
      return true;
    } catch (e) {
      errorMessage = 'Error al agregar producto: $e';
      setLoading(false);
      return false;
    }
  }

  //actualizar producto
  Future<bool> actualizarProducto(String id, ProductEntity producto) async {
    setLoading(true);
    errorMessage = null;
    try {
      await updateProductoUseCase(id, producto);
      await cargarProductos();
      return true;
    } catch (e) {
      errorMessage = 'Error al actualizar producto: $e';
      setLoading(false);
      return false;
    }
  }

  //eliminar producto
  Future<bool> eliminarProducto(String id) async {
    setLoading(true);
    errorMessage = null;
    try {
      await deleteProductoUseCase(id);
      await cargarProductos();
      return true;
    } catch (e) {
      errorMessage = 'Error al eliminar producto: $e';
      setLoading(false);
      return false;
    }
  }
}