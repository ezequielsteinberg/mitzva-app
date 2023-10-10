// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'HomeState.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$HomeState {
  ContentState get contentState => throw _privateConstructorUsedError;
  List<Photo> get photos => throw _privateConstructorUsedError;
  HomeDestination? get destination => throw _privateConstructorUsedError;
  String? get showError => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $HomeStateCopyWith<HomeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeStateCopyWith<$Res> {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) then) =
      _$HomeStateCopyWithImpl<$Res, HomeState>;
  @useResult
  $Res call(
      {ContentState contentState,
      List<Photo> photos,
      HomeDestination? destination,
      String? showError});

  $HomeDestinationCopyWith<$Res>? get destination;
}

/// @nodoc
class _$HomeStateCopyWithImpl<$Res, $Val extends HomeState>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentState = null,
    Object? photos = null,
    Object? destination = freezed,
    Object? showError = freezed,
  }) {
    return _then(_value.copyWith(
      contentState: null == contentState
          ? _value.contentState
          : contentState // ignore: cast_nullable_to_non_nullable
              as ContentState,
      photos: null == photos
          ? _value.photos
          : photos // ignore: cast_nullable_to_non_nullable
              as List<Photo>,
      destination: freezed == destination
          ? _value.destination
          : destination // ignore: cast_nullable_to_non_nullable
              as HomeDestination?,
      showError: freezed == showError
          ? _value.showError
          : showError // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $HomeDestinationCopyWith<$Res>? get destination {
    if (_value.destination == null) {
      return null;
    }

    return $HomeDestinationCopyWith<$Res>(_value.destination!, (value) {
      return _then(_value.copyWith(destination: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$_HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$$_HomeStateCopyWith(
          _$_HomeState value, $Res Function(_$_HomeState) then) =
      __$$_HomeStateCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {ContentState contentState,
      List<Photo> photos,
      HomeDestination? destination,
      String? showError});

  @override
  $HomeDestinationCopyWith<$Res>? get destination;
}

/// @nodoc
class __$$_HomeStateCopyWithImpl<$Res>
    extends _$HomeStateCopyWithImpl<$Res, _$_HomeState>
    implements _$$_HomeStateCopyWith<$Res> {
  __$$_HomeStateCopyWithImpl(
      _$_HomeState _value, $Res Function(_$_HomeState) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentState = null,
    Object? photos = null,
    Object? destination = freezed,
    Object? showError = freezed,
  }) {
    return _then(_$_HomeState(
      contentState: null == contentState
          ? _value.contentState
          : contentState // ignore: cast_nullable_to_non_nullable
              as ContentState,
      photos: null == photos
          ? _value._photos
          : photos // ignore: cast_nullable_to_non_nullable
              as List<Photo>,
      destination: freezed == destination
          ? _value.destination
          : destination // ignore: cast_nullable_to_non_nullable
              as HomeDestination?,
      showError: freezed == showError
          ? _value.showError
          : showError // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$_HomeState implements _HomeState {
  const _$_HomeState(
      {this.contentState = ContentState.LOADING,
      final List<Photo> photos = const [],
      this.destination = null,
      this.showError})
      : _photos = photos;

  @override
  @JsonKey()
  final ContentState contentState;
  final List<Photo> _photos;
  @override
  @JsonKey()
  List<Photo> get photos {
    if (_photos is EqualUnmodifiableListView) return _photos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_photos);
  }

  @override
  @JsonKey()
  final HomeDestination? destination;
  @override
  final String? showError;

  @override
  String toString() {
    return 'HomeState(contentState: $contentState, photos: $photos, destination: $destination, showError: $showError)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_HomeState &&
            (identical(other.contentState, contentState) ||
                other.contentState == contentState) &&
            const DeepCollectionEquality().equals(other._photos, _photos) &&
            (identical(other.destination, destination) ||
                other.destination == destination) &&
            (identical(other.showError, showError) ||
                other.showError == showError));
  }

  @override
  int get hashCode => Object.hash(runtimeType, contentState,
      const DeepCollectionEquality().hash(_photos), destination, showError);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_HomeStateCopyWith<_$_HomeState> get copyWith =>
      __$$_HomeStateCopyWithImpl<_$_HomeState>(this, _$identity);
}

abstract class _HomeState implements HomeState {
  const factory _HomeState(
      {final ContentState contentState,
      final List<Photo> photos,
      final HomeDestination? destination,
      final String? showError}) = _$_HomeState;

  @override
  ContentState get contentState;
  @override
  List<Photo> get photos;
  @override
  HomeDestination? get destination;
  @override
  String? get showError;
  @override
  @JsonKey(ignore: true)
  _$$_HomeStateCopyWith<_$_HomeState> get copyWith =>
      throw _privateConstructorUsedError;
}
