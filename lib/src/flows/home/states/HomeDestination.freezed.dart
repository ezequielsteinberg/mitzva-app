// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'HomeDestination.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HomeDestination {
  int get photoId => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int photoId) gotoDetail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int photoId)? gotoDetail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int photoId)? gotoDetail,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GotoDetail value) gotoDetail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GotoDetail value)? gotoDetail,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GotoDetail value)? gotoDetail,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of HomeDestination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeDestinationCopyWith<HomeDestination> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeDestinationCopyWith<$Res> {
  factory $HomeDestinationCopyWith(
          HomeDestination value, $Res Function(HomeDestination) then) =
      _$HomeDestinationCopyWithImpl<$Res, HomeDestination>;
  @useResult
  $Res call({int photoId});
}

/// @nodoc
class _$HomeDestinationCopyWithImpl<$Res, $Val extends HomeDestination>
    implements $HomeDestinationCopyWith<$Res> {
  _$HomeDestinationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeDestination
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? photoId = null,
  }) {
    return _then(_value.copyWith(
      photoId: null == photoId
          ? _value.photoId
          : photoId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GotoDetailImplCopyWith<$Res>
    implements $HomeDestinationCopyWith<$Res> {
  factory _$$GotoDetailImplCopyWith(
          _$GotoDetailImpl value, $Res Function(_$GotoDetailImpl) then) =
      __$$GotoDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int photoId});
}

/// @nodoc
class __$$GotoDetailImplCopyWithImpl<$Res>
    extends _$HomeDestinationCopyWithImpl<$Res, _$GotoDetailImpl>
    implements _$$GotoDetailImplCopyWith<$Res> {
  __$$GotoDetailImplCopyWithImpl(
      _$GotoDetailImpl _value, $Res Function(_$GotoDetailImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeDestination
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? photoId = null,
  }) {
    return _then(_$GotoDetailImpl(
      photoId: null == photoId
          ? _value.photoId
          : photoId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$GotoDetailImpl implements _GotoDetail {
  const _$GotoDetailImpl({required this.photoId});

  @override
  final int photoId;

  @override
  String toString() {
    return 'HomeDestination.gotoDetail(photoId: $photoId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GotoDetailImpl &&
            (identical(other.photoId, photoId) || other.photoId == photoId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, photoId);

  /// Create a copy of HomeDestination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GotoDetailImplCopyWith<_$GotoDetailImpl> get copyWith =>
      __$$GotoDetailImplCopyWithImpl<_$GotoDetailImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int photoId) gotoDetail,
  }) {
    return gotoDetail(photoId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int photoId)? gotoDetail,
  }) {
    return gotoDetail?.call(photoId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int photoId)? gotoDetail,
    required TResult orElse(),
  }) {
    if (gotoDetail != null) {
      return gotoDetail(photoId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GotoDetail value) gotoDetail,
  }) {
    return gotoDetail(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GotoDetail value)? gotoDetail,
  }) {
    return gotoDetail?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GotoDetail value)? gotoDetail,
    required TResult orElse(),
  }) {
    if (gotoDetail != null) {
      return gotoDetail(this);
    }
    return orElse();
  }
}

abstract class _GotoDetail implements HomeDestination {
  const factory _GotoDetail({required final int photoId}) = _$GotoDetailImpl;

  @override
  int get photoId;

  /// Create a copy of HomeDestination
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GotoDetailImplCopyWith<_$GotoDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
