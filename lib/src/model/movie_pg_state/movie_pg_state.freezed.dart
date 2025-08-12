// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movie_pg_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MoviePgState {

 int get page; List<Movie> get results;@JsonKey(name: 'total_pages') int get totalPages;
/// Create a copy of MoviePgState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoviePgStateCopyWith<MoviePgState> get copyWith => _$MoviePgStateCopyWithImpl<MoviePgState>(this as MoviePgState, _$identity);

  /// Serializes this MoviePgState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MoviePgState&&(identical(other.page, page) || other.page == page)&&const DeepCollectionEquality().equals(other.results, results)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,page,const DeepCollectionEquality().hash(results),totalPages);

@override
String toString() {
  return 'MoviePgState(page: $page, results: $results, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class $MoviePgStateCopyWith<$Res>  {
  factory $MoviePgStateCopyWith(MoviePgState value, $Res Function(MoviePgState) _then) = _$MoviePgStateCopyWithImpl;
@useResult
$Res call({
 int page, List<Movie> results,@JsonKey(name: 'total_pages') int totalPages
});




}
/// @nodoc
class _$MoviePgStateCopyWithImpl<$Res>
    implements $MoviePgStateCopyWith<$Res> {
  _$MoviePgStateCopyWithImpl(this._self, this._then);

  final MoviePgState _self;
  final $Res Function(MoviePgState) _then;

/// Create a copy of MoviePgState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? results = null,Object? totalPages = null,}) {
  return _then(_self.copyWith(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<Movie>,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MoviePgState].
extension MoviePgStatePatterns on MoviePgState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MoviePgState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MoviePgState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MoviePgState value)  $default,){
final _that = this;
switch (_that) {
case _MoviePgState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MoviePgState value)?  $default,){
final _that = this;
switch (_that) {
case _MoviePgState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int page,  List<Movie> results, @JsonKey(name: 'total_pages')  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MoviePgState() when $default != null:
return $default(_that.page,_that.results,_that.totalPages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int page,  List<Movie> results, @JsonKey(name: 'total_pages')  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _MoviePgState():
return $default(_that.page,_that.results,_that.totalPages);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int page,  List<Movie> results, @JsonKey(name: 'total_pages')  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _MoviePgState() when $default != null:
return $default(_that.page,_that.results,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MoviePgState implements MoviePgState {
  const _MoviePgState({this.page = 1, final  List<Movie> results = const [], @JsonKey(name: 'total_pages') this.totalPages = 1}): _results = results;
  factory _MoviePgState.fromJson(Map<String, dynamic> json) => _$MoviePgStateFromJson(json);

@override@JsonKey() final  int page;
 final  List<Movie> _results;
@override@JsonKey() List<Movie> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

@override@JsonKey(name: 'total_pages') final  int totalPages;

/// Create a copy of MoviePgState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MoviePgStateCopyWith<_MoviePgState> get copyWith => __$MoviePgStateCopyWithImpl<_MoviePgState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MoviePgStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MoviePgState&&(identical(other.page, page) || other.page == page)&&const DeepCollectionEquality().equals(other._results, _results)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,page,const DeepCollectionEquality().hash(_results),totalPages);

@override
String toString() {
  return 'MoviePgState(page: $page, results: $results, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$MoviePgStateCopyWith<$Res> implements $MoviePgStateCopyWith<$Res> {
  factory _$MoviePgStateCopyWith(_MoviePgState value, $Res Function(_MoviePgState) _then) = __$MoviePgStateCopyWithImpl;
@override @useResult
$Res call({
 int page, List<Movie> results,@JsonKey(name: 'total_pages') int totalPages
});




}
/// @nodoc
class __$MoviePgStateCopyWithImpl<$Res>
    implements _$MoviePgStateCopyWith<$Res> {
  __$MoviePgStateCopyWithImpl(this._self, this._then);

  final _MoviePgState _self;
  final $Res Function(_MoviePgState) _then;

/// Create a copy of MoviePgState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? results = null,Object? totalPages = null,}) {
  return _then(_MoviePgState(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<Movie>,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
