import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:template/domain/entities/jabruta.dart';
import 'package:template/domain/entities/mitzva_data.dart';
import 'package:template/domain/use_cases/get_mitzva_data_use_case.dart';
import 'package:template/domain/use_cases/save_mitzva_data_use_case.dart';
import 'package:template/presentation/base/providers/base_state_notifier.dart';
import 'package:template/presentation/flows/mesa/states/mesa_action.dart';
import 'package:template/presentation/flows/mesa/states/mesa_state.dart';

class MesaProvider extends BaseStateNotifier<MesaState, MesaAction> {
  final GetMitzvaDataUseCase getMitzvaDataUseCase;
  final SaveMitzvaDataUseCase saveMitzvaDataUseCase;

  MesaProvider({
    required super.ref,
    required this.getMitzvaDataUseCase,
    required this.saveMitzvaDataUseCase,
  }) : super(state: MesaState.initial()) {
    init();
  }

  void init() {
    showLoading();
    super.callService<MitzvaData>(
      service: () => getMitzvaDataUseCase(),
      onSuccess: (data) {
        reducer(action: LoadMesaAction(data: data));
        showContent();
      },
    );
  }

  void updateCounter({
    double? addTzedaka,
    bool addVela = false,
    bool addTefilin = false,
    bool addMitzva = false,
  }) {
    if (addTzedaka != null) reducer(action: IncrementTzedakaAction(amount: addTzedaka));
    if (addVela) reducer(action: IncrementVelasAction());
    if (addTefilin) reducer(action: IncrementTefilinAction());
    if (addMitzva) reducer(action: IncrementMitzvotAction());
    _saveData();
  }

  void addJabruta(String name, String motherName) {
    if (name.isEmpty || motherName.isEmpty) return;
    final jabruta = Jabruta(id: DateTime.now().millisecondsSinceEpoch.toString(), name: name, motherName: motherName);
    reducer(action: AddJabrutaAction(jabruta: jabruta));
    _saveData();
  }

  void updateLugar(String lugar) {
    reducer(action: UpdateLugarAction(lugar: lugar));
    _saveData();
  }

  void updateNotas(String notas) {
    reducer(action: UpdateNotasAction(notas: notas));
    _saveData();
  }

  void _saveData() {
    super.callService<void>(
      service: () => saveMitzvaDataUseCase(params: state.mitzvaData),
      onSuccess: (_) {},
    );
  }

  @override
  void reducer({required MesaAction action}) {
    switch (action) {
      case LoadMesaAction():
        state = state.copyWith(mitzvaData: action.data);
      case IncrementTzedakaAction():
        state = state.copyWith(mitzvaData: state.mitzvaData.copyWith(tzedaka: state.mitzvaData.tzedaka + action.amount));
      case IncrementVelasAction():
        state = state.copyWith(mitzvaData: state.mitzvaData.copyWith(velas: state.mitzvaData.velas + 1));
      case IncrementTefilinAction():
        state = state.copyWith(mitzvaData: state.mitzvaData.copyWith(tefilin: state.mitzvaData.tefilin + 1));
      case IncrementMitzvotAction():
        state = state.copyWith(mitzvaData: state.mitzvaData.copyWith(mitzvotDelDia: state.mitzvaData.mitzvotDelDia + 1));
      case AddJabrutaAction():
        state = state.copyWith(mitzvaData: state.mitzvaData.copyWith(jabrutot: [...state.mitzvaData.jabrutot, action.jabruta]));
      case UpdateNotasAction():
        state = state.copyWith(mitzvaData: state.mitzvaData.copyWith(notas: action.notas));
      case UpdateLugarAction():
        state = state.copyWith(mitzvaData: state.mitzvaData.copyWith(lugar: action.lugar));
    }
  }
}

final mesaProvider = StateNotifierProvider.autoDispose<MesaProvider, MesaState>(
  (ref) => MesaProvider(
    ref: ref,
    getMitzvaDataUseCase: ref.watch(getMitzvaDataUseCase),
    saveMitzvaDataUseCase: ref.watch(saveMitzvaDataUseCase),
  ),
);
