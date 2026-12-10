import 'package:movil_hibrido_ordinario/base/Response.dart';

abstract interface class Adapter<I, O> {
  Response<O> execute(I input);
}
