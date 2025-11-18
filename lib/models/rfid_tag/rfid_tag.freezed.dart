// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rfid_tag.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RfidTag {

// The Electronic Product Code from the RFID tag
 String get epc;
/// Create a copy of RfidTag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RfidTagCopyWith<RfidTag> get copyWith => _$RfidTagCopyWithImpl<RfidTag>(this as RfidTag, _$identity);

  /// Serializes this RfidTag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RfidTag&&(identical(other.epc, epc) || other.epc == epc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,epc);

@override
String toString() {
  return 'RfidTag(epc: $epc)';
}


}

/// @nodoc
abstract mixin class $RfidTagCopyWith<$Res>  {
  factory $RfidTagCopyWith(RfidTag value, $Res Function(RfidTag) _then) = _$RfidTagCopyWithImpl;
@useResult
$Res call({
 String epc
});




}
/// @nodoc
class _$RfidTagCopyWithImpl<$Res>
    implements $RfidTagCopyWith<$Res> {
  _$RfidTagCopyWithImpl(this._self, this._then);

  final RfidTag _self;
  final $Res Function(RfidTag) _then;

/// Create a copy of RfidTag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? epc = null,}) {
  return _then(_self.copyWith(
epc: null == epc ? _self.epc : epc // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RfidTag].
extension RfidTagPatterns on RfidTag {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RfidTag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RfidTag() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RfidTag value)  $default,){
final _that = this;
switch (_that) {
case _RfidTag():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RfidTag value)?  $default,){
final _that = this;
switch (_that) {
case _RfidTag() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String epc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RfidTag() when $default != null:
return $default(_that.epc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String epc)  $default,) {final _that = this;
switch (_that) {
case _RfidTag():
return $default(_that.epc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String epc)?  $default,) {final _that = this;
switch (_that) {
case _RfidTag() when $default != null:
return $default(_that.epc);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RfidTag implements RfidTag {
  const _RfidTag({required this.epc});
  factory _RfidTag.fromJson(Map<String, dynamic> json) => _$RfidTagFromJson(json);

// The Electronic Product Code from the RFID tag
@override final  String epc;

/// Create a copy of RfidTag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RfidTagCopyWith<_RfidTag> get copyWith => __$RfidTagCopyWithImpl<_RfidTag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RfidTagToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RfidTag&&(identical(other.epc, epc) || other.epc == epc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,epc);

@override
String toString() {
  return 'RfidTag(epc: $epc)';
}


}

/// @nodoc
abstract mixin class _$RfidTagCopyWith<$Res> implements $RfidTagCopyWith<$Res> {
  factory _$RfidTagCopyWith(_RfidTag value, $Res Function(_RfidTag) _then) = __$RfidTagCopyWithImpl;
@override @useResult
$Res call({
 String epc
});




}
/// @nodoc
class __$RfidTagCopyWithImpl<$Res>
    implements _$RfidTagCopyWith<$Res> {
  __$RfidTagCopyWithImpl(this._self, this._then);

  final _RfidTag _self;
  final $Res Function(_RfidTag) _then;

/// Create a copy of RfidTag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? epc = null,}) {
  return _then(_RfidTag(
epc: null == epc ? _self.epc : epc // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RfidBatchRequest {

// List of tags goes under the 'data' key
@JsonKey(name: 'data') RfidTagList get tagList;// The device sender string
 String get sender; int get count;
/// Create a copy of RfidBatchRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RfidBatchRequestCopyWith<RfidBatchRequest> get copyWith => _$RfidBatchRequestCopyWithImpl<RfidBatchRequest>(this as RfidBatchRequest, _$identity);

  /// Serializes this RfidBatchRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RfidBatchRequest&&const DeepCollectionEquality().equals(other.tagList, tagList)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(tagList),sender,count);

@override
String toString() {
  return 'RfidBatchRequest(tagList: $tagList, sender: $sender, count: $count)';
}


}

/// @nodoc
abstract mixin class $RfidBatchRequestCopyWith<$Res>  {
  factory $RfidBatchRequestCopyWith(RfidBatchRequest value, $Res Function(RfidBatchRequest) _then) = _$RfidBatchRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'data') RfidTagList tagList, String sender, int count
});




}
/// @nodoc
class _$RfidBatchRequestCopyWithImpl<$Res>
    implements $RfidBatchRequestCopyWith<$Res> {
  _$RfidBatchRequestCopyWithImpl(this._self, this._then);

  final RfidBatchRequest _self;
  final $Res Function(RfidBatchRequest) _then;

/// Create a copy of RfidBatchRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tagList = null,Object? sender = null,Object? count = null,}) {
  return _then(_self.copyWith(
tagList: null == tagList ? _self.tagList : tagList // ignore: cast_nullable_to_non_nullable
as RfidTagList,sender: null == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RfidBatchRequest].
extension RfidBatchRequestPatterns on RfidBatchRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RfidBatchRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RfidBatchRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RfidBatchRequest value)  $default,){
final _that = this;
switch (_that) {
case _RfidBatchRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RfidBatchRequest value)?  $default,){
final _that = this;
switch (_that) {
case _RfidBatchRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'data')  RfidTagList tagList,  String sender,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RfidBatchRequest() when $default != null:
return $default(_that.tagList,_that.sender,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'data')  RfidTagList tagList,  String sender,  int count)  $default,) {final _that = this;
switch (_that) {
case _RfidBatchRequest():
return $default(_that.tagList,_that.sender,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'data')  RfidTagList tagList,  String sender,  int count)?  $default,) {final _that = this;
switch (_that) {
case _RfidBatchRequest() when $default != null:
return $default(_that.tagList,_that.sender,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RfidBatchRequest implements RfidBatchRequest {
  const _RfidBatchRequest({@JsonKey(name: 'data') required final  RfidTagList tagList, required this.sender, required this.count}): _tagList = tagList;
  factory _RfidBatchRequest.fromJson(Map<String, dynamic> json) => _$RfidBatchRequestFromJson(json);

// List of tags goes under the 'data' key
 final  RfidTagList _tagList;
// List of tags goes under the 'data' key
@override@JsonKey(name: 'data') RfidTagList get tagList {
  if (_tagList is EqualUnmodifiableListView) return _tagList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagList);
}

// The device sender string
@override final  String sender;
@override final  int count;

/// Create a copy of RfidBatchRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RfidBatchRequestCopyWith<_RfidBatchRequest> get copyWith => __$RfidBatchRequestCopyWithImpl<_RfidBatchRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RfidBatchRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RfidBatchRequest&&const DeepCollectionEquality().equals(other._tagList, _tagList)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tagList),sender,count);

@override
String toString() {
  return 'RfidBatchRequest(tagList: $tagList, sender: $sender, count: $count)';
}


}

/// @nodoc
abstract mixin class _$RfidBatchRequestCopyWith<$Res> implements $RfidBatchRequestCopyWith<$Res> {
  factory _$RfidBatchRequestCopyWith(_RfidBatchRequest value, $Res Function(_RfidBatchRequest) _then) = __$RfidBatchRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'data') RfidTagList tagList, String sender, int count
});




}
/// @nodoc
class __$RfidBatchRequestCopyWithImpl<$Res>
    implements _$RfidBatchRequestCopyWith<$Res> {
  __$RfidBatchRequestCopyWithImpl(this._self, this._then);

  final _RfidBatchRequest _self;
  final $Res Function(_RfidBatchRequest) _then;

/// Create a copy of RfidBatchRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tagList = null,Object? sender = null,Object? count = null,}) {
  return _then(_RfidBatchRequest(
tagList: null == tagList ? _self._tagList : tagList // ignore: cast_nullable_to_non_nullable
as RfidTagList,sender: null == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
