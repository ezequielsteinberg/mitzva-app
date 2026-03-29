// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mitzva_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MitzvaDataModel {

 double get tzedaka; int get velas; int get tefilin; int get mitzvotDelDia; List<JabrutaModel> get jabrutot; String get lugar; String get notas;
/// Create a copy of MitzvaDataModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MitzvaDataModelCopyWith<MitzvaDataModel> get copyWith => _$MitzvaDataModelCopyWithImpl<MitzvaDataModel>(this as MitzvaDataModel, _$identity);

  /// Serializes this MitzvaDataModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MitzvaDataModel&&(identical(other.tzedaka, tzedaka) || other.tzedaka == tzedaka)&&(identical(other.velas, velas) || other.velas == velas)&&(identical(other.tefilin, tefilin) || other.tefilin == tefilin)&&(identical(other.mitzvotDelDia, mitzvotDelDia) || other.mitzvotDelDia == mitzvotDelDia)&&const DeepCollectionEquality().equals(other.jabrutot, jabrutot)&&(identical(other.lugar, lugar) || other.lugar == lugar)&&(identical(other.notas, notas) || other.notas == notas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tzedaka,velas,tefilin,mitzvotDelDia,const DeepCollectionEquality().hash(jabrutot),lugar,notas);

@override
String toString() {
  return 'MitzvaDataModel(tzedaka: $tzedaka, velas: $velas, tefilin: $tefilin, mitzvotDelDia: $mitzvotDelDia, jabrutot: $jabrutot, lugar: $lugar, notas: $notas)';
}


}

/// @nodoc
abstract mixin class $MitzvaDataModelCopyWith<$Res>  {
  factory $MitzvaDataModelCopyWith(MitzvaDataModel value, $Res Function(MitzvaDataModel) _then) = _$MitzvaDataModelCopyWithImpl;
@useResult
$Res call({
 double tzedaka, int velas, int tefilin, int mitzvotDelDia, List<JabrutaModel> jabrutot, String lugar, String notas
});




}
/// @nodoc
class _$MitzvaDataModelCopyWithImpl<$Res>
    implements $MitzvaDataModelCopyWith<$Res> {
  _$MitzvaDataModelCopyWithImpl(this._self, this._then);

  final MitzvaDataModel _self;
  final $Res Function(MitzvaDataModel) _then;

/// Create a copy of MitzvaDataModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tzedaka = null,Object? velas = null,Object? tefilin = null,Object? mitzvotDelDia = null,Object? jabrutot = null,Object? lugar = null,Object? notas = null,}) {
  return _then(_self.copyWith(
tzedaka: null == tzedaka ? _self.tzedaka : tzedaka // ignore: cast_nullable_to_non_nullable
as double,velas: null == velas ? _self.velas : velas // ignore: cast_nullable_to_non_nullable
as int,tefilin: null == tefilin ? _self.tefilin : tefilin // ignore: cast_nullable_to_non_nullable
as int,mitzvotDelDia: null == mitzvotDelDia ? _self.mitzvotDelDia : mitzvotDelDia // ignore: cast_nullable_to_non_nullable
as int,jabrutot: null == jabrutot ? _self.jabrutot : jabrutot // ignore: cast_nullable_to_non_nullable
as List<JabrutaModel>,lugar: null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as String,notas: null == notas ? _self.notas : notas // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MitzvaDataModel].
extension MitzvaDataModelPatterns on MitzvaDataModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MitzvaDataModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MitzvaDataModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MitzvaDataModel value)  $default,){
final _that = this;
switch (_that) {
case _MitzvaDataModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MitzvaDataModel value)?  $default,){
final _that = this;
switch (_that) {
case _MitzvaDataModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double tzedaka,  int velas,  int tefilin,  int mitzvotDelDia,  List<JabrutaModel> jabrutot,  String lugar,  String notas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MitzvaDataModel() when $default != null:
return $default(_that.tzedaka,_that.velas,_that.tefilin,_that.mitzvotDelDia,_that.jabrutot,_that.lugar,_that.notas);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double tzedaka,  int velas,  int tefilin,  int mitzvotDelDia,  List<JabrutaModel> jabrutot,  String lugar,  String notas)  $default,) {final _that = this;
switch (_that) {
case _MitzvaDataModel():
return $default(_that.tzedaka,_that.velas,_that.tefilin,_that.mitzvotDelDia,_that.jabrutot,_that.lugar,_that.notas);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double tzedaka,  int velas,  int tefilin,  int mitzvotDelDia,  List<JabrutaModel> jabrutot,  String lugar,  String notas)?  $default,) {final _that = this;
switch (_that) {
case _MitzvaDataModel() when $default != null:
return $default(_that.tzedaka,_that.velas,_that.tefilin,_that.mitzvotDelDia,_that.jabrutot,_that.lugar,_that.notas);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MitzvaDataModel extends MitzvaDataModel {
  const _MitzvaDataModel({required this.tzedaka, required this.velas, required this.tefilin, required this.mitzvotDelDia, required final  List<JabrutaModel> jabrutot, required this.lugar, required this.notas}): _jabrutot = jabrutot,super._();
  factory _MitzvaDataModel.fromJson(Map<String, dynamic> json) => _$MitzvaDataModelFromJson(json);

@override final  double tzedaka;
@override final  int velas;
@override final  int tefilin;
@override final  int mitzvotDelDia;
 final  List<JabrutaModel> _jabrutot;
@override List<JabrutaModel> get jabrutot {
  if (_jabrutot is EqualUnmodifiableListView) return _jabrutot;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_jabrutot);
}

@override final  String lugar;
@override final  String notas;

/// Create a copy of MitzvaDataModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MitzvaDataModelCopyWith<_MitzvaDataModel> get copyWith => __$MitzvaDataModelCopyWithImpl<_MitzvaDataModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MitzvaDataModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MitzvaDataModel&&(identical(other.tzedaka, tzedaka) || other.tzedaka == tzedaka)&&(identical(other.velas, velas) || other.velas == velas)&&(identical(other.tefilin, tefilin) || other.tefilin == tefilin)&&(identical(other.mitzvotDelDia, mitzvotDelDia) || other.mitzvotDelDia == mitzvotDelDia)&&const DeepCollectionEquality().equals(other._jabrutot, _jabrutot)&&(identical(other.lugar, lugar) || other.lugar == lugar)&&(identical(other.notas, notas) || other.notas == notas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tzedaka,velas,tefilin,mitzvotDelDia,const DeepCollectionEquality().hash(_jabrutot),lugar,notas);

@override
String toString() {
  return 'MitzvaDataModel(tzedaka: $tzedaka, velas: $velas, tefilin: $tefilin, mitzvotDelDia: $mitzvotDelDia, jabrutot: $jabrutot, lugar: $lugar, notas: $notas)';
}


}

/// @nodoc
abstract mixin class _$MitzvaDataModelCopyWith<$Res> implements $MitzvaDataModelCopyWith<$Res> {
  factory _$MitzvaDataModelCopyWith(_MitzvaDataModel value, $Res Function(_MitzvaDataModel) _then) = __$MitzvaDataModelCopyWithImpl;
@override @useResult
$Res call({
 double tzedaka, int velas, int tefilin, int mitzvotDelDia, List<JabrutaModel> jabrutot, String lugar, String notas
});




}
/// @nodoc
class __$MitzvaDataModelCopyWithImpl<$Res>
    implements _$MitzvaDataModelCopyWith<$Res> {
  __$MitzvaDataModelCopyWithImpl(this._self, this._then);

  final _MitzvaDataModel _self;
  final $Res Function(_MitzvaDataModel) _then;

/// Create a copy of MitzvaDataModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tzedaka = null,Object? velas = null,Object? tefilin = null,Object? mitzvotDelDia = null,Object? jabrutot = null,Object? lugar = null,Object? notas = null,}) {
  return _then(_MitzvaDataModel(
tzedaka: null == tzedaka ? _self.tzedaka : tzedaka // ignore: cast_nullable_to_non_nullable
as double,velas: null == velas ? _self.velas : velas // ignore: cast_nullable_to_non_nullable
as int,tefilin: null == tefilin ? _self.tefilin : tefilin // ignore: cast_nullable_to_non_nullable
as int,mitzvotDelDia: null == mitzvotDelDia ? _self.mitzvotDelDia : mitzvotDelDia // ignore: cast_nullable_to_non_nullable
as int,jabrutot: null == jabrutot ? _self._jabrutot : jabrutot // ignore: cast_nullable_to_non_nullable
as List<JabrutaModel>,lugar: null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as String,notas: null == notas ? _self.notas : notas // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
