// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'DetailState.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$DetailState {
  ContentState get contentState => throw _privateConstructorUsedError;
  Photo? get photo => throw _privateConstructorUsedError;
  int get like => throw _privateConstructorUsedError;
  int get unLike => throw _privateConstructorUsedError;
  String? get showError => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DetailStateCopyWith<DetailState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DetailStateCopyWith<$Res> {
  factory $DetailStateCopyWith(
          DetailState value, $Res Function(DetailState) then) =
      _$DetailStateCopyWithImpl<$Res, DetailState>;
  @useResult
  $Res call(
      {ContentState contentState,
      Photo? photo,
      int like,
      int unLike,
      String? showError});
}

/// @nodoc
class _$DetailStateCopyWithImpl<$Res, $Val extends DetailState>
    implements $DetailStateCopyWith<$Res> {
  _$DetailStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentState = null,
    Object? photo = freezed,
    Object? like = null,
    Object? unLike = null,
    Object? showError = freezed,
  }) {
    return _then(_value.copyWith(
      contentState: null == contentState
          ? _value.contentState
          : contentState // ignore: cast_nullable_to_non_nullable
              as ContentState,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as Photo?,
      like: null == like
          ? _value.like
          : like // ignore: cast_nullable_to_non_nullable
              as int,
      unLike: null == unLike
          ? _value.unLike
          : unLike // ignore: cast_nullable_to_non_nullable
              as int,
      showError: freezed == showError
          ? _value.showError
          : showError // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_DetailStateCopyWith<$Res>
    implements $DetailStateCopyWith<$Res> {
  factory _$$_DetailStateCopyWith(
          _$_DetailState value, $Res Function(_$_DetailState) then) =
      __$$_DetailStateCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {ContentState contentState,
      Photo? photo,
      int like,
      int unLike,
      String? showError});
}

/// @nodoc
class __$$_DetailStateCopyWithImpl<$Res>
    extends _$DetailStateCopyWithImpl<$Res, _$_DetailState>
    implements _$$_DetailStateCopyWith<$Res> {
  __$$_DetailStateCopyWithImpl(
      _$_DetailState _value, $Res Function(_$_DetailState) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentState = null,
    Object? photo = freezed,
    Object? like = null,
    Object? unLike = null,
    Object? showError = freezed,
  }) {
    return _then(_$_DetailState(
      contentState: null == contentState
          ? _value.contentState
          : contentState // ignore: cast_nullable_to_non_nullable
              as ContentState,
      photo: freezed == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as Photo?,
      like: null == like
          ? _value.like
          : like // ignore: cast_nullable_to_non_nullable
              as int,
      unLike: null == unLike
          ? _value.unLike
          : unLike // ignore: cast_nullable_to_non_nullable
              as int,
      showError: freezed == showError
          ? _value.showError
          : showError // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$_DetailState implements _DetailState {
  const _$_DetailState(
      {this.contentState = ContentState.LOADING,
      this.photo = null,
      this.like = 0,
      this.unLike = 0,
      this.showError});

  @override
  @JsonKey()
  final ContentState contentState;
  @override
  @JsonKey()
  final Photo? photo;
  @override
  @JsonKey()
  final int like;
  @override
  @JsonKey()
  final int unLike;
  @override
  final String? showError;

  @override
  String toString() {
    return 'DetailState(contentState: $contentState, photo: $photo, like: $like, unLike: $unLike, showError: $showError)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_DetailState &&
            (identical(other.contentState, contentState) ||
                other.contentState == contentState) &&
            (identical(other.photo, photo) || other.photo == photo) &&
            (identical(other.like, like) || other.like == like) &&
            (identical(other.unLike, unLike) || other.unLike == unLike) &&
            (identical(other.showError, showError) ||
                other.showError == showError));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, contentState, photo, like, unLike, showError);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_DetailStateCopyWith<_$_DetailState> get copyWith =>
      __$$_DetailStateCopyWithImpl<_$_DetailState>(this, _$identity);
}

abstract class _DetailState implements DetailState {
  const factory _DetailState(
      {final ContentState contentState,
      final Photo? photo,
      final int like,
      final int unLike,
      final String? showError}) = _$_DetailState;

  @override
  ContentState get contentState;
  @override
  Photo? get photo;
  @override
  int get like;
  @override
  int get unLike;
  @override
  String? get showError;
  @override
  @JsonKey(ignore: true)
  _$$_DetailStateCopyWith<_$_DetailState> get copyWith =>
      throw _privateConstructorUsedError;
}
