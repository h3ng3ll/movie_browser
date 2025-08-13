// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movie_liked.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MovieLiked {

 Movie get movie; bool get isLiked;
/// Create a copy of MovieLiked
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovieLikedCopyWith<MovieLiked> get copyWith => _$MovieLikedCopyWithImpl<MovieLiked>(this as MovieLiked, _$identity);

  /// Serializes this MovieLiked to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MovieLiked&&(identical(other.movie, movie) || other.movie == movie)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,movie,isLiked);

@override
String toString() {
  return 'MovieLiked(movie: $movie, isLiked: $isLiked)';
}


}

/// @nodoc
abstract mixin class $MovieLikedCopyWith<$Res>  {
  factory $MovieLikedCopyWith(MovieLiked value, $Res Function(MovieLiked) _then) = _$MovieLikedCopyWithImpl;
@useResult
$Res call({
 Movie movie, bool isLiked
});


$MovieCopyWith<$Res> get movie;

}
/// @nodoc
class _$MovieLikedCopyWithImpl<$Res>
    implements $MovieLikedCopyWith<$Res> {
  _$MovieLikedCopyWithImpl(this._self, this._then);

  final MovieLiked _self;
  final $Res Function(MovieLiked) _then;

/// Create a copy of MovieLiked
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? movie = null,Object? isLiked = null,}) {
  return _then(_self.copyWith(
movie: null == movie ? _self.movie : movie // ignore: cast_nullable_to_non_nullable
as Movie,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of MovieLiked
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MovieCopyWith<$Res> get movie {
  
  return $MovieCopyWith<$Res>(_self.movie, (value) {
    return _then(_self.copyWith(movie: value));
  });
}
}


/// Adds pattern-matching-related methods to [MovieLiked].
extension MovieLikedPatterns on MovieLiked {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MovieLiked value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MovieLiked() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MovieLiked value)  $default,){
final _that = this;
switch (_that) {
case _MovieLiked():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MovieLiked value)?  $default,){
final _that = this;
switch (_that) {
case _MovieLiked() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Movie movie,  bool isLiked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MovieLiked() when $default != null:
return $default(_that.movie,_that.isLiked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Movie movie,  bool isLiked)  $default,) {final _that = this;
switch (_that) {
case _MovieLiked():
return $default(_that.movie,_that.isLiked);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Movie movie,  bool isLiked)?  $default,) {final _that = this;
switch (_that) {
case _MovieLiked() when $default != null:
return $default(_that.movie,_that.isLiked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MovieLiked implements MovieLiked {
  const _MovieLiked({required this.movie, this.isLiked = true});
  factory _MovieLiked.fromJson(Map<String, dynamic> json) => _$MovieLikedFromJson(json);

@override final  Movie movie;
@override@JsonKey() final  bool isLiked;

/// Create a copy of MovieLiked
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MovieLikedCopyWith<_MovieLiked> get copyWith => __$MovieLikedCopyWithImpl<_MovieLiked>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MovieLikedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MovieLiked&&(identical(other.movie, movie) || other.movie == movie)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,movie,isLiked);

@override
String toString() {
  return 'MovieLiked(movie: $movie, isLiked: $isLiked)';
}


}

/// @nodoc
abstract mixin class _$MovieLikedCopyWith<$Res> implements $MovieLikedCopyWith<$Res> {
  factory _$MovieLikedCopyWith(_MovieLiked value, $Res Function(_MovieLiked) _then) = __$MovieLikedCopyWithImpl;
@override @useResult
$Res call({
 Movie movie, bool isLiked
});


@override $MovieCopyWith<$Res> get movie;

}
/// @nodoc
class __$MovieLikedCopyWithImpl<$Res>
    implements _$MovieLikedCopyWith<$Res> {
  __$MovieLikedCopyWithImpl(this._self, this._then);

  final _MovieLiked _self;
  final $Res Function(_MovieLiked) _then;

/// Create a copy of MovieLiked
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? movie = null,Object? isLiked = null,}) {
  return _then(_MovieLiked(
movie: null == movie ? _self.movie : movie // ignore: cast_nullable_to_non_nullable
as Movie,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of MovieLiked
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MovieCopyWith<$Res> get movie {
  
  return $MovieCopyWith<$Res>(_self.movie, (value) {
    return _then(_self.copyWith(movie: value));
  });
}
}

// dart format on
