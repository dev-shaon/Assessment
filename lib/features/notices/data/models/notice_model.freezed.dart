// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticeResponse {

 List<NoticeModel> get notices;
/// Create a copy of NoticeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeResponseCopyWith<NoticeResponse> get copyWith => _$NoticeResponseCopyWithImpl<NoticeResponse>(this as NoticeResponse, _$identity);

  /// Serializes this NoticeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoticeResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeResponse&&const DeepCollectionEquality().equals(other.notices, _this.notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoticeResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices));
}

@override
String toString() {
  final _this = this as NoticeResponse;
  return 'NoticeResponse(notices: ${_this.notices})';
}


}

/// @nodoc
abstract mixin class $NoticeResponseCopyWith<$Res>  {
  factory $NoticeResponseCopyWith(NoticeResponse value, $Res Function(NoticeResponse) _then) = _$NoticeResponseCopyWithImpl;
@useResult
$Res call({
 List<NoticeModel> notices
});




}
/// @nodoc
class _$NoticeResponseCopyWithImpl<$Res>
    implements $NoticeResponseCopyWith<$Res> {
  _$NoticeResponseCopyWithImpl(this._self, this._then);

  final NoticeResponse _self;
  final $Res Function(NoticeResponse) _then;

/// Create a copy of NoticeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,}) {
  return _then(NoticeResponse(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeResponse].
extension NoticeResponsePatterns on NoticeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeResponse value)  $default,){
final _that = this;
switch (_that) {
case _NoticeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NoticeModel> notices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeResponse() when $default != null:
return $default(_that.notices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NoticeModel> notices)  $default,) {final _that = this;
switch (_that) {
case _NoticeResponse():
return $default(_that.notices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NoticeModel> notices)?  $default,) {final _that = this;
switch (_that) {
case _NoticeResponse() when $default != null:
return $default(_that.notices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticeResponse implements NoticeResponse {
  const _NoticeResponse({required  List<NoticeModel> notices}): _notices = notices;
  factory _NoticeResponse.fromJson(Map<String, dynamic> json) => _$NoticeResponseFromJson(json);

 final  List<NoticeModel> _notices;
@override List<NoticeModel> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}


/// Create a copy of NoticeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeResponseCopyWith<_NoticeResponse> get copyWith => __$NoticeResponseCopyWithImpl<_NoticeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeResponse&&const DeepCollectionEquality().equals(other.notices, _notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices));
}

@override
String toString() {
    return 'NoticeResponse(notices: $notices)';
}


}

/// @nodoc
abstract mixin class _$NoticeResponseCopyWith<$Res> implements $NoticeResponseCopyWith<$Res> {
  factory _$NoticeResponseCopyWith(_NoticeResponse value, $Res Function(_NoticeResponse) _then) = __$NoticeResponseCopyWithImpl;
@override @useResult
$Res call({
 List<NoticeModel> notices
});




}
/// @nodoc
class __$NoticeResponseCopyWithImpl<$Res>
    implements _$NoticeResponseCopyWith<$Res> {
  __$NoticeResponseCopyWithImpl(this._self, this._then);

  final _NoticeResponse _self;
  final $Res Function(_NoticeResponse) _then;

/// Create a copy of NoticeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,}) {
  return _then(_NoticeResponse(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeModel>,
  ));
}


}


/// @nodoc
mixin _$NoticeModel {

 String get id; String get category;@JsonKey(name: 'title_en') String get titleEn;@JsonKey(name: 'title_bn') String get titleBn;@JsonKey(name: 'body_en') String get bodyEn;@JsonKey(name: 'body_bn') String get bodyBn;@JsonKey(name: 'minutes_ago') int get minutesAgo;@JsonKey(name: 'is_read') bool get isRead;@JsonKey(name: 'link') String? get link;
/// Create a copy of NoticeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeModelCopyWith<NoticeModel> get copyWith => _$NoticeModelCopyWithImpl<NoticeModel>(this as NoticeModel, _$identity);

  /// Serializes this NoticeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoticeModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.titleEn, _this.titleEn) || other.titleEn == _this.titleEn)&&(identical(other.titleBn, _this.titleBn) || other.titleBn == _this.titleBn)&&(identical(other.bodyEn, _this.bodyEn) || other.bodyEn == _this.bodyEn)&&(identical(other.bodyBn, _this.bodyBn) || other.bodyBn == _this.bodyBn)&&(identical(other.minutesAgo, _this.minutesAgo) || other.minutesAgo == _this.minutesAgo)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead)&&(identical(other.link, _this.link) || other.link == _this.link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoticeModel;
  return Object.hash(runtimeType,_this.id,_this.category,_this.titleEn,_this.titleBn,_this.bodyEn,_this.bodyBn,_this.minutesAgo,_this.isRead,_this.link);
}

@override
String toString() {
  final _this = this as NoticeModel;
  return 'NoticeModel(id: ${_this.id}, category: ${_this.category}, titleEn: ${_this.titleEn}, titleBn: ${_this.titleBn}, bodyEn: ${_this.bodyEn}, bodyBn: ${_this.bodyBn}, minutesAgo: ${_this.minutesAgo}, isRead: ${_this.isRead}, link: ${_this.link})';
}


}

/// @nodoc
abstract mixin class $NoticeModelCopyWith<$Res>  {
  factory $NoticeModelCopyWith(NoticeModel value, $Res Function(NoticeModel) _then) = _$NoticeModelCopyWithImpl;
@useResult
$Res call({
 String id, String category,@JsonKey(name: 'title_en') String titleEn,@JsonKey(name: 'title_bn') String titleBn,@JsonKey(name: 'body_en') String bodyEn,@JsonKey(name: 'body_bn') String bodyBn,@JsonKey(name: 'minutes_ago') int minutesAgo,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'link') String? link
});




}
/// @nodoc
class _$NoticeModelCopyWithImpl<$Res>
    implements $NoticeModelCopyWith<$Res> {
  _$NoticeModelCopyWithImpl(this._self, this._then);

  final NoticeModel _self;
  final $Res Function(NoticeModel) _then;

/// Create a copy of NoticeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? titleEn = null,Object? titleBn = null,Object? bodyEn = null,Object? bodyBn = null,Object? minutesAgo = null,Object? isRead = null,Object? link = freezed,}) {
  return _then(NoticeModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,titleBn: null == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,bodyBn: null == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String,minutesAgo: null == minutesAgo ? _self.minutesAgo : minutesAgo // ignore: cast_nullable_to_non_nullable
as int,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeModel].
extension NoticeModelPatterns on NoticeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeModel value)  $default,){
final _that = this;
switch (_that) {
case _NoticeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeModel value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String category, @JsonKey(name: 'title_en')  String titleEn, @JsonKey(name: 'title_bn')  String titleBn, @JsonKey(name: 'body_en')  String bodyEn, @JsonKey(name: 'body_bn')  String bodyBn, @JsonKey(name: 'minutes_ago')  int minutesAgo, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'link')  String? link)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeModel() when $default != null:
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.minutesAgo,_that.isRead,_that.link);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String category, @JsonKey(name: 'title_en')  String titleEn, @JsonKey(name: 'title_bn')  String titleBn, @JsonKey(name: 'body_en')  String bodyEn, @JsonKey(name: 'body_bn')  String bodyBn, @JsonKey(name: 'minutes_ago')  int minutesAgo, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'link')  String? link)  $default,) {final _that = this;
switch (_that) {
case _NoticeModel():
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.minutesAgo,_that.isRead,_that.link);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String category, @JsonKey(name: 'title_en')  String titleEn, @JsonKey(name: 'title_bn')  String titleBn, @JsonKey(name: 'body_en')  String bodyEn, @JsonKey(name: 'body_bn')  String bodyBn, @JsonKey(name: 'minutes_ago')  int minutesAgo, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'link')  String? link)?  $default,) {final _that = this;
switch (_that) {
case _NoticeModel() when $default != null:
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.minutesAgo,_that.isRead,_that.link);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticeModel implements NoticeModel {
  const _NoticeModel({required this.id, required this.category, @JsonKey(name: 'title_en') required this.titleEn, @JsonKey(name: 'title_bn') required this.titleBn, @JsonKey(name: 'body_en') required this.bodyEn, @JsonKey(name: 'body_bn') required this.bodyBn, @JsonKey(name: 'minutes_ago') required this.minutesAgo, @JsonKey(name: 'is_read') this.isRead = false, @JsonKey(name: 'link') this.link});
  factory _NoticeModel.fromJson(Map<String, dynamic> json) => _$NoticeModelFromJson(json);

@override final  String id;
@override final  String category;
@override@JsonKey(name: 'title_en') final  String titleEn;
@override@JsonKey(name: 'title_bn') final  String titleBn;
@override@JsonKey(name: 'body_en') final  String bodyEn;
@override@JsonKey(name: 'body_bn') final  String bodyBn;
@override@JsonKey(name: 'minutes_ago') final  int minutesAgo;
@override@JsonKey(name: 'is_read') final  bool isRead;
@override@JsonKey(name: 'link') final  String? link;

/// Create a copy of NoticeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeModelCopyWith<_NoticeModel> get copyWith => __$NoticeModelCopyWithImpl<_NoticeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeModel&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.titleBn, titleBn) || other.titleBn == titleBn)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&(identical(other.bodyBn, bodyBn) || other.bodyBn == bodyBn)&&(identical(other.minutesAgo, minutesAgo) || other.minutesAgo == minutesAgo)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,category,titleEn,titleBn,bodyEn,bodyBn,minutesAgo,isRead,link);
}

@override
String toString() {
    return 'NoticeModel(id: $id, category: $category, titleEn: $titleEn, titleBn: $titleBn, bodyEn: $bodyEn, bodyBn: $bodyBn, minutesAgo: $minutesAgo, isRead: $isRead, link: $link)';
}


}

/// @nodoc
abstract mixin class _$NoticeModelCopyWith<$Res> implements $NoticeModelCopyWith<$Res> {
  factory _$NoticeModelCopyWith(_NoticeModel value, $Res Function(_NoticeModel) _then) = __$NoticeModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String category,@JsonKey(name: 'title_en') String titleEn,@JsonKey(name: 'title_bn') String titleBn,@JsonKey(name: 'body_en') String bodyEn,@JsonKey(name: 'body_bn') String bodyBn,@JsonKey(name: 'minutes_ago') int minutesAgo,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'link') String? link
});




}
/// @nodoc
class __$NoticeModelCopyWithImpl<$Res>
    implements _$NoticeModelCopyWith<$Res> {
  __$NoticeModelCopyWithImpl(this._self, this._then);

  final _NoticeModel _self;
  final $Res Function(_NoticeModel) _then;

/// Create a copy of NoticeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? titleEn = null,Object? titleBn = null,Object? bodyEn = null,Object? bodyBn = null,Object? minutesAgo = null,Object? isRead = null,Object? link = freezed,}) {
  return _then(_NoticeModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,titleBn: null == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,bodyBn: null == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String,minutesAgo: null == minutesAgo ? _self.minutesAgo : minutesAgo // ignore: cast_nullable_to_non_nullable
as int,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
