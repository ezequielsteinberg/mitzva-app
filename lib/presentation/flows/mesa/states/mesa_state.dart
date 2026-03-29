import 'package:template/domain/entities/mitzva_data.dart';

class MesaState {
  final MitzvaData mitzvaData;

  MesaState({
    required this.mitzvaData,
  });

  factory MesaState.initial() => MesaState(
        mitzvaData: MitzvaData.empty(),
      );

  MesaState copyWith({
    MitzvaData? mitzvaData,
  }) {
    return MesaState(
      mitzvaData: mitzvaData ?? this.mitzvaData,
    );
  }
}
