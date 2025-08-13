// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movie_liked_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MovieLikedEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MovieLikedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MovieLikedEvent()';
}


}

/// @nodoc
class $MovieLikedEventCopyWith<$Res>  {
$MovieLikedEventCopyWith(MovieLikedEvent _, $Res Function(MovieLikedEvent) __);
}


/// Adds pattern-matching-related methods to [MovieLikedEvent].
extension MovieLikedEventPatterns on MovieLikedEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Fetch value)?  fetch,TResult Function( _Toggle value)?  toggle,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Fetch() when fetch != null:
return fetch(_that);case _Toggle() when toggle != null:
return toggle(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Fetch value)  fetch,required TResult Function( _Toggle value)  toggle,}){
final _that = this;
switch (_that) {
case _Fetch():
return fetch(_that);case _Toggle():
return toggle(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Fetch value)?  fetch,TResult? Function( _Toggle value)?  toggle,}){
final _that = this;
switch (_that) {
case _Fetch() when fetch != null:
return fetch(_that);case _Toggle() when toggle != null:
return toggle(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetch,TResult Function( Movie movie)?  toggle,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Fetch() when fetch != null:
return fetch();case _Toggle() when toggle != null:
return toggle(_that.movie);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetch,required TResult Function( Movie movie)  toggle,}) {final _that = this;
switch (_that) {
case _Fetch():
return fetch();case _Toggle():
return toggle(_that.movie);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetch,TResult? Function( Movie movie)?  toggle,}) {final _that = this;
switch (_that) {
case _Fetch() when fetch != null:
return fetch();case _Toggle() when toggle != null:
return toggle(_that.movie);case _:
  return null;

}
}

}

/// @nodoc


class _Fetch implements MovieLikedEvent {
  const _Fetch();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Fetch);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MovieLikedEvent.fetch()';
}


}




/// @nodoc


class _Toggle implements MovieLikedEvent {
  const _Toggle({required this.movie});
  

 final  Movie movie;

/// Create a copy of MovieLikedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleCopyWith<_Toggle> get copyWith => __$ToggleCopyWithImpl<_Toggle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Toggle&&(identical(other.movie, movie) || other.movie == movie));
}


@override
int get hashCode => Object.hash(runtimeType,movie);

@override
String toString() {
  return 'MovieLikedEvent.toggle(movie: $movie)';
}


}

/// @nodoc
abstract mixin class _$ToggleCopyWith<$Res> implements $MovieLikedEventCopyWith<$Res> {
  factory _$ToggleCopyWith(_Toggle value, $Res Function(_Toggle) _then) = __$ToggleCopyWithImpl;
@useResult
$Res call({
 Movie movie
});


$MovieCopyWith<$Res> get movie;

}
/// @nodoc
class __$ToggleCopyWithImpl<$Res>
    implements _$ToggleCopyWith<$Res> {
  __$ToggleCopyWithImpl(this._self, this._then);

  final _Toggle _self;
  final $Res Function(_Toggle) _then;

/// Create a copy of MovieLikedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? movie = null,}) {
  return _then(_Toggle(
movie: null == movie ? _self.movie : movie // ignore: cast_nullable_to_non_nullable
as Movie,
  ));
}

/// Create a copy of MovieLikedEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MovieCopyWith<$Res> get movie {
  
  return $MovieCopyWith<$Res>(_self.movie, (value) {
    return _then(_self.copyWith(movie: value));
  });
}
}

/// @nodoc
mixin _$MovieLikedState {

 List<MovieLiked> get movieLiked; MovieLikedStatus get status; String get errorMessage;
/// Create a copy of MovieLikedState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovieLikedStateCopyWith<MovieLikedState> get copyWith => _$MovieLikedStateCopyWithImpl<MovieLikedState>(this as MovieLikedState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MovieLikedState&&const DeepCollectionEquality().equals(other.movieLiked, movieLiked)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(movieLiked),status,errorMessage);

@override
String toString() {
  return 'MovieLikedState(movieLiked: $movieLiked, status: $status, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $MovieLikedStateCopyWith<$Res>  {
  factory $MovieLikedStateCopyWith(MovieLikedState value, $Res Function(MovieLikedState) _then) = _$MovieLikedStateCopyWithImpl;
@useResult
$Res call({
 List<MovieLiked> movieLiked, MovieLikedStatus status, String errorMessage
});




}
/// @nodoc
class _$MovieLikedStateCopyWithImpl<$Res>
    implements $MovieLikedStateCopyWith<$Res> {
  _$MovieLikedStateCopyWithImpl(this._self, this._then);

  final MovieLikedState _self;
  final $Res Function(MovieLikedState) _then;

/// Create a copy of MovieLikedState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? movieLiked = null,Object? status = null,Object? errorMessage = null,}) {
  return _then(_self.copyWith(
movieLiked: null == movieLiked ? _self.movieLiked : movieLiked // ignore: cast_nullable_to_non_nullable
as List<MovieLiked>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MovieLikedStatus,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MovieLikedState].
extension MovieLikedStatePatterns on MovieLikedState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MovieLikedState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MovieLikedState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MovieLikedState value)  $default,){
final _that = this;
switch (_that) {
case _MovieLikedState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MovieLikedState value)?  $default,){
final _that = this;
switch (_that) {
case _MovieLikedState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MovieLiked> movieLiked,  MovieLikedStatus status,  String errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MovieLikedState() when $default != null:
return $default(_that.movieLiked,_that.status,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MovieLiked> movieLiked,  MovieLikedStatus status,  String errorMessage)  $default,) {final _that = this;
switch (_that) {
case _MovieLikedState():
return $default(_that.movieLiked,_that.status,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MovieLiked> movieLiked,  MovieLikedStatus status,  String errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _MovieLikedState() when $default != null:
return $default(_that.movieLiked,_that.status,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _MovieLikedState implements MovieLikedState {
  const _MovieLikedState({final  List<MovieLiked> movieLiked = const [], this.status = MovieLikedStatus.initial, this.errorMessage = ''}): _movieLiked = movieLiked;
  

 final  List<MovieLiked> _movieLiked;
@override@JsonKey() List<MovieLiked> get movieLiked {
  if (_movieLiked is EqualUnmodifiableListView) return _movieLiked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_movieLiked);
}

@override@JsonKey() final  MovieLikedStatus status;
@override@JsonKey() final  String errorMessage;

/// Create a copy of MovieLikedState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MovieLikedStateCopyWith<_MovieLikedState> get copyWith => __$MovieLikedStateCopyWithImpl<_MovieLikedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MovieLikedState&&const DeepCollectionEquality().equals(other._movieLiked, _movieLiked)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_movieLiked),status,errorMessage);

@override
String toString() {
  return 'MovieLikedState(movieLiked: $movieLiked, status: $status, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$MovieLikedStateCopyWith<$Res> implements $MovieLikedStateCopyWith<$Res> {
  factory _$MovieLikedStateCopyWith(_MovieLikedState value, $Res Function(_MovieLikedState) _then) = __$MovieLikedStateCopyWithImpl;
@override @useResult
$Res call({
 List<MovieLiked> movieLiked, MovieLikedStatus status, String errorMessage
});




}
/// @nodoc
class __$MovieLikedStateCopyWithImpl<$Res>
    implements _$MovieLikedStateCopyWith<$Res> {
  __$MovieLikedStateCopyWithImpl(this._self, this._then);

  final _MovieLikedState _self;
  final $Res Function(_MovieLikedState) _then;

/// Create a copy of MovieLikedState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? movieLiked = null,Object? status = null,Object? errorMessage = null,}) {
  return _then(_MovieLikedState(
movieLiked: null == movieLiked ? _self._movieLiked : movieLiked // ignore: cast_nullable_to_non_nullable
as List<MovieLiked>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MovieLikedStatus,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
