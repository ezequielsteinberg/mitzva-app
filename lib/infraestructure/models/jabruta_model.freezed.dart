// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'jabruta_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JabrutaModel {

 String get id; String get name; String get motherName;
/// Create a copy of JabrutaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JabrutaModelCopyWith<JabrutaModel> get copyWith => _$JabrutaModelCopyWithImpl<JabrutaModel>(this as JabrutaModel, _$identity);

  /// Serializes this JabrutaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JabrutaModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.motherName, motherName) || other.motherName == motherName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,motherName);

@override
String toString() {
  return 'JabrutaModel(id: $id, name: $name, motherName: $motherName)';
}


}

/// @nodoc
abstract mixin class $JabrutaModelCopyWith<$Res>  {
  factory $JabrutaModelCopyWith(JabrutaModel value, $Res Function(JabrutaModel) _then) = _$JabrutaModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String motherName
});




}
/// @nodoc
class _$JabrutaModelCopyWithImpl<$Res>
    implements $JabrutaModelCopyWith<$Res> {
  _$JabrutaModelCopyWithImpl(this._self, this._then);

  final JabrutaModel _self;
  final $Res Function(JabrutaModel) _then;

/// Create a copy of JabrutaModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? motherName = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,motherName: null == motherName ? _self.motherName : motherName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [JabrutaModel].
extension JabrutaModelPatterns on JabrutaModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JabrutaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JabrutaModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JabrutaModel value)  $default,){
final _that = this;
switch (_that) {
case _JabrutaModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JabrutaModel value)?  $default,){
final _that = this;
switch (_that) {
case _JabrutaModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String motherName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JabrutaModel() when $default != null:
return $default(_that.id,_that.name,_that.motherName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String motherName)  $default,) {final _that = this;
switch (_that) {
case _JabrutaModel():
return $default(_that.id,_that.name,_that.motherName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String motherName)?  $default,) {final _that = this;
switch (_that) {
case _JabrutaModel() when $default != null:
return $default(_that.id,_that.name,_that.motherName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JabrutaModel extends JabrutaModel {
  const _JabrutaModel({required this.id, required this.name, required this.motherName}): super._();
  factory _JabrutaModel.fromJson(Map<String, dynamic> json) => _$JabrutaModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String motherName;

/// Create a copy of JabrutaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JabrutaModelCopyWith<_JabrutaModel> get copyWith => __$JabrutaModelCopyWithImpl<_JabrutaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JabrutaModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JabrutaModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.motherName, motherName) || other.motherName == motherName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,motherName);

@override
String toString() {
  return 'JabrutaModel(id: $id, name: $name, motherName: $motherName)';
}


}

/// @nodoc
abstract mixin class _$JabrutaModelCopyWith<$Res> implements $JabrutaModelCopyWith<$Res> {
  factory _$JabrutaModelCopyWith(_JabrutaModel value, $Res Function(_JabrutaModel) _then) = __$JabrutaModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String motherName
});




}
/// @nodoc
class __$JabrutaModelCopyWithImpl<$Res>
    implements _$JabrutaModelCopyWith<$Res> {
  __$JabrutaModelCopyWithImpl(this._self, this._then);

  final _JabrutaModel _self;
  final $Res Function(_JabrutaModel) _then;

/// Create a copy of JabrutaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? motherName = null,}) {
  return _then(_JabrutaModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,motherName: null == motherName ? _self.motherName : motherName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
