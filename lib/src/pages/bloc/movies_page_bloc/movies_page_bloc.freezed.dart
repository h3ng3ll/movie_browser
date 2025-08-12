// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movies_page_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MoviesPageEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MoviesPageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MoviesPageEvent()';
}


}

/// @nodoc
class $MoviesPageEventCopyWith<$Res>  {
$MoviesPageEventCopyWith(MoviesPageEvent _, $Res Function(MoviesPageEvent) __);
}


/// Adds pattern-matching-related methods to [MoviesPageEvent].
extension MoviesPageEventPatterns on MoviesPageEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchTrending value)?  fetchTrending,TResult Function( _LoadMore value)?  loadMore,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchTrending() when fetchTrending != null:
return fetchTrending(_that);case _LoadMore() when loadMore != null:
return loadMore(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchTrending value)  fetchTrending,required TResult Function( _LoadMore value)  loadMore,}){
final _that = this;
switch (_that) {
case _FetchTrending():
return fetchTrending(_that);case _LoadMore():
return loadMore(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchTrending value)?  fetchTrending,TResult? Function( _LoadMore value)?  loadMore,}){
final _that = this;
switch (_that) {
case _FetchTrending() when fetchTrending != null:
return fetchTrending(_that);case _LoadMore() when loadMore != null:
return loadMore(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetchTrending,TResult Function()?  loadMore,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchTrending() when fetchTrending != null:
return fetchTrending();case _LoadMore() when loadMore != null:
return loadMore();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetchTrending,required TResult Function()  loadMore,}) {final _that = this;
switch (_that) {
case _FetchTrending():
return fetchTrending();case _LoadMore():
return loadMore();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetchTrending,TResult? Function()?  loadMore,}) {final _that = this;
switch (_that) {
case _FetchTrending() when fetchTrending != null:
return fetchTrending();case _LoadMore() when loadMore != null:
return loadMore();case _:
  return null;

}
}

}

/// @nodoc


class _FetchTrending implements MoviesPageEvent {
  const _FetchTrending();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchTrending);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MoviesPageEvent.fetchTrending()';
}


}




/// @nodoc


class _LoadMore implements MoviesPageEvent {
  const _LoadMore();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadMore);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MoviesPageEvent.loadMore()';
}


}




/// @nodoc
mixin _$MoviesPageState {

 TMDB get tmDb; MoviePgState get moviesPgState; MoviesPageStatus get status; String get errorMessage;
/// Create a copy of MoviesPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoviesPageStateCopyWith<MoviesPageState> get copyWith => _$MoviesPageStateCopyWithImpl<MoviesPageState>(this as MoviesPageState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MoviesPageState&&(identical(other.tmDb, tmDb) || other.tmDb == tmDb)&&(identical(other.moviesPgState, moviesPgState) || other.moviesPgState == moviesPgState)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,tmDb,moviesPgState,status,errorMessage);

@override
String toString() {
  return 'MoviesPageState(tmDb: $tmDb, moviesPgState: $moviesPgState, status: $status, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $MoviesPageStateCopyWith<$Res>  {
  factory $MoviesPageStateCopyWith(MoviesPageState value, $Res Function(MoviesPageState) _then) = _$MoviesPageStateCopyWithImpl;
@useResult
$Res call({
 TMDB tmDb, MoviePgState moviesPgState, MoviesPageStatus status, String errorMessage
});


$MoviePgStateCopyWith<$Res> get moviesPgState;

}
/// @nodoc
class _$MoviesPageStateCopyWithImpl<$Res>
    implements $MoviesPageStateCopyWith<$Res> {
  _$MoviesPageStateCopyWithImpl(this._self, this._then);

  final MoviesPageState _self;
  final $Res Function(MoviesPageState) _then;

/// Create a copy of MoviesPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tmDb = null,Object? moviesPgState = null,Object? status = null,Object? errorMessage = null,}) {
  return _then(_self.copyWith(
tmDb: null == tmDb ? _self.tmDb : tmDb // ignore: cast_nullable_to_non_nullable
as TMDB,moviesPgState: null == moviesPgState ? _self.moviesPgState : moviesPgState // ignore: cast_nullable_to_non_nullable
as MoviePgState,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MoviesPageStatus,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of MoviesPageState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoviePgStateCopyWith<$Res> get moviesPgState {
  
  return $MoviePgStateCopyWith<$Res>(_self.moviesPgState, (value) {
    return _then(_self.copyWith(moviesPgState: value));
  });
}
}


/// Adds pattern-matching-related methods to [MoviesPageState].
extension MoviesPageStatePatterns on MoviesPageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MoviesPageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MoviesPageState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MoviesPageState value)  $default,){
final _that = this;
switch (_that) {
case _MoviesPageState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MoviesPageState value)?  $default,){
final _that = this;
switch (_that) {
case _MoviesPageState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TMDB tmDb,  MoviePgState moviesPgState,  MoviesPageStatus status,  String errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MoviesPageState() when $default != null:
return $default(_that.tmDb,_that.moviesPgState,_that.status,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TMDB tmDb,  MoviePgState moviesPgState,  MoviesPageStatus status,  String errorMessage)  $default,) {final _that = this;
switch (_that) {
case _MoviesPageState():
return $default(_that.tmDb,_that.moviesPgState,_that.status,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TMDB tmDb,  MoviePgState moviesPgState,  MoviesPageStatus status,  String errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _MoviesPageState() when $default != null:
return $default(_that.tmDb,_that.moviesPgState,_that.status,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _MoviesPageState implements MoviesPageState {
  const _MoviesPageState({required this.tmDb, this.moviesPgState = const MoviePgState(), this.status = MoviesPageStatus.initial, this.errorMessage = ''});
  

@override final  TMDB tmDb;
@override@JsonKey() final  MoviePgState moviesPgState;
@override@JsonKey() final  MoviesPageStatus status;
@override@JsonKey() final  String errorMessage;

/// Create a copy of MoviesPageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MoviesPageStateCopyWith<_MoviesPageState> get copyWith => __$MoviesPageStateCopyWithImpl<_MoviesPageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MoviesPageState&&(identical(other.tmDb, tmDb) || other.tmDb == tmDb)&&(identical(other.moviesPgState, moviesPgState) || other.moviesPgState == moviesPgState)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,tmDb,moviesPgState,status,errorMessage);

@override
String toString() {
  return 'MoviesPageState(tmDb: $tmDb, moviesPgState: $moviesPgState, status: $status, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$MoviesPageStateCopyWith<$Res> implements $MoviesPageStateCopyWith<$Res> {
  factory _$MoviesPageStateCopyWith(_MoviesPageState value, $Res Function(_MoviesPageState) _then) = __$MoviesPageStateCopyWithImpl;
@override @useResult
$Res call({
 TMDB tmDb, MoviePgState moviesPgState, MoviesPageStatus status, String errorMessage
});


@override $MoviePgStateCopyWith<$Res> get moviesPgState;

}
/// @nodoc
class __$MoviesPageStateCopyWithImpl<$Res>
    implements _$MoviesPageStateCopyWith<$Res> {
  __$MoviesPageStateCopyWithImpl(this._self, this._then);

  final _MoviesPageState _self;
  final $Res Function(_MoviesPageState) _then;

/// Create a copy of MoviesPageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tmDb = null,Object? moviesPgState = null,Object? status = null,Object? errorMessage = null,}) {
  return _then(_MoviesPageState(
tmDb: null == tmDb ? _self.tmDb : tmDb // ignore: cast_nullable_to_non_nullable
as TMDB,moviesPgState: null == moviesPgState ? _self.moviesPgState : moviesPgState // ignore: cast_nullable_to_non_nullable
as MoviePgState,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MoviesPageStatus,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of MoviesPageState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoviePgStateCopyWith<$Res> get moviesPgState {
  
  return $MoviePgStateCopyWith<$Res>(_self.moviesPgState, (value) {
    return _then(_self.copyWith(moviesPgState: value));
  });
}
}

// dart format on
