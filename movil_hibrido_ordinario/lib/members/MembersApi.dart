import 'package:movil_hibrido_ordinario/base/AbstractApiHandler.dart';

class MembersApi extends AbstractApiHandler<void, String> {
  MembersApi({required super.httpClient});

  static const String _url = 'https://dummyjson.com/products';

  @override
  Future<String> doExecute(void input) {
    // webClientGet maneja la petición GET y valida status >= 400
    return webClientGet(_url);
  }
}
