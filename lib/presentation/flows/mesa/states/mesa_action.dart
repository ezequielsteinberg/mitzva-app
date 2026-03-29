import 'package:template/domain/entities/jabruta.dart';
import 'package:template/domain/entities/mitzva_data.dart';

sealed class MesaAction {}

class LoadMesaAction extends MesaAction {
  final MitzvaData data;
  LoadMesaAction({required this.data});
}

class IncrementTzedakaAction extends MesaAction {
  final double amount;
  IncrementTzedakaAction({required this.amount});
}

class IncrementVelasAction extends MesaAction {}

class IncrementTefilinAction extends MesaAction {}

class IncrementMitzvotAction extends MesaAction {}

class AddJabrutaAction extends MesaAction {
  final Jabruta jabruta;
  AddJabrutaAction({required this.jabruta});
}

class UpdateNotasAction extends MesaAction {
  final String notas;
  UpdateNotasAction({required this.notas});
}

class UpdateLugarAction extends MesaAction {
  final String lugar;
  UpdateLugarAction({required this.lugar});
}
