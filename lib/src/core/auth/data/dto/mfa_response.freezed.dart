// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mfa_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MfaSetupResponse {

 String get message; MfaSetupData get data;
/// Create a copy of MfaSetupResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MfaSetupResponseCopyWith<MfaSetupResponse> get copyWith => _$MfaSetupResponseCopyWithImpl<MfaSetupResponse>(this as MfaSetupResponse, _$identity);

  /// Serializes this MfaSetupResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MfaSetupResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,data);

@override
String toString() {
  return 'MfaSetupResponse(message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $MfaSetupResponseCopyWith<$Res>  {
  factory $MfaSetupResponseCopyWith(MfaSetupResponse value, $Res Function(MfaSetupResponse) _then) = _$MfaSetupResponseCopyWithImpl;
@useResult
$Res call({
 String message, MfaSetupData data
});


$MfaSetupDataCopyWith<$Res> get data;

}
/// @nodoc
class _$MfaSetupResponseCopyWithImpl<$Res>
    implements $MfaSetupResponseCopyWith<$Res> {
  _$MfaSetupResponseCopyWithImpl(this._self, this._then);

  final MfaSetupResponse _self;
  final $Res Function(MfaSetupResponse) _then;

/// Create a copy of MfaSetupResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? data = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as MfaSetupData,
  ));
}
/// Create a copy of MfaSetupResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MfaSetupDataCopyWith<$Res> get data {
  
  return $MfaSetupDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [MfaSetupResponse].
extension MfaSetupResponsePatterns on MfaSetupResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MfaSetupResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MfaSetupResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MfaSetupResponse value)  $default,){
final _that = this;
switch (_that) {
case _MfaSetupResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MfaSetupResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MfaSetupResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  MfaSetupData data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MfaSetupResponse() when $default != null:
return $default(_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  MfaSetupData data)  $default,) {final _that = this;
switch (_that) {
case _MfaSetupResponse():
return $default(_that.message,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  MfaSetupData data)?  $default,) {final _that = this;
switch (_that) {
case _MfaSetupResponse() when $default != null:
return $default(_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MfaSetupResponse implements MfaSetupResponse {
  const _MfaSetupResponse({required this.message, required this.data});
  factory _MfaSetupResponse.fromJson(Map<String, dynamic> json) => _$MfaSetupResponseFromJson(json);

@override final  String message;
@override final  MfaSetupData data;

/// Create a copy of MfaSetupResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MfaSetupResponseCopyWith<_MfaSetupResponse> get copyWith => __$MfaSetupResponseCopyWithImpl<_MfaSetupResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MfaSetupResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MfaSetupResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,data);

@override
String toString() {
  return 'MfaSetupResponse(message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$MfaSetupResponseCopyWith<$Res> implements $MfaSetupResponseCopyWith<$Res> {
  factory _$MfaSetupResponseCopyWith(_MfaSetupResponse value, $Res Function(_MfaSetupResponse) _then) = __$MfaSetupResponseCopyWithImpl;
@override @useResult
$Res call({
 String message, MfaSetupData data
});


@override $MfaSetupDataCopyWith<$Res> get data;

}
/// @nodoc
class __$MfaSetupResponseCopyWithImpl<$Res>
    implements _$MfaSetupResponseCopyWith<$Res> {
  __$MfaSetupResponseCopyWithImpl(this._self, this._then);

  final _MfaSetupResponse _self;
  final $Res Function(_MfaSetupResponse) _then;

/// Create a copy of MfaSetupResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? data = null,}) {
  return _then(_MfaSetupResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as MfaSetupData,
  ));
}

/// Create a copy of MfaSetupResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MfaSetupDataCopyWith<$Res> get data {
  
  return $MfaSetupDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$MfaSetupData {

 String get qrCode; String get manualEntryKey; String get issuer; String get accountName;
/// Create a copy of MfaSetupData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MfaSetupDataCopyWith<MfaSetupData> get copyWith => _$MfaSetupDataCopyWithImpl<MfaSetupData>(this as MfaSetupData, _$identity);

  /// Serializes this MfaSetupData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MfaSetupData&&(identical(other.qrCode, qrCode) || other.qrCode == qrCode)&&(identical(other.manualEntryKey, manualEntryKey) || other.manualEntryKey == manualEntryKey)&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.accountName, accountName) || other.accountName == accountName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qrCode,manualEntryKey,issuer,accountName);

@override
String toString() {
  return 'MfaSetupData(qrCode: $qrCode, manualEntryKey: $manualEntryKey, issuer: $issuer, accountName: $accountName)';
}


}

/// @nodoc
abstract mixin class $MfaSetupDataCopyWith<$Res>  {
  factory $MfaSetupDataCopyWith(MfaSetupData value, $Res Function(MfaSetupData) _then) = _$MfaSetupDataCopyWithImpl;
@useResult
$Res call({
 String qrCode, String manualEntryKey, String issuer, String accountName
});




}
/// @nodoc
class _$MfaSetupDataCopyWithImpl<$Res>
    implements $MfaSetupDataCopyWith<$Res> {
  _$MfaSetupDataCopyWithImpl(this._self, this._then);

  final MfaSetupData _self;
  final $Res Function(MfaSetupData) _then;

/// Create a copy of MfaSetupData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? qrCode = null,Object? manualEntryKey = null,Object? issuer = null,Object? accountName = null,}) {
  return _then(_self.copyWith(
qrCode: null == qrCode ? _self.qrCode : qrCode // ignore: cast_nullable_to_non_nullable
as String,manualEntryKey: null == manualEntryKey ? _self.manualEntryKey : manualEntryKey // ignore: cast_nullable_to_non_nullable
as String,issuer: null == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as String,accountName: null == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MfaSetupData].
extension MfaSetupDataPatterns on MfaSetupData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MfaSetupData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MfaSetupData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MfaSetupData value)  $default,){
final _that = this;
switch (_that) {
case _MfaSetupData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MfaSetupData value)?  $default,){
final _that = this;
switch (_that) {
case _MfaSetupData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String qrCode,  String manualEntryKey,  String issuer,  String accountName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MfaSetupData() when $default != null:
return $default(_that.qrCode,_that.manualEntryKey,_that.issuer,_that.accountName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String qrCode,  String manualEntryKey,  String issuer,  String accountName)  $default,) {final _that = this;
switch (_that) {
case _MfaSetupData():
return $default(_that.qrCode,_that.manualEntryKey,_that.issuer,_that.accountName);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String qrCode,  String manualEntryKey,  String issuer,  String accountName)?  $default,) {final _that = this;
switch (_that) {
case _MfaSetupData() when $default != null:
return $default(_that.qrCode,_that.manualEntryKey,_that.issuer,_that.accountName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MfaSetupData implements MfaSetupData {
  const _MfaSetupData({required this.qrCode, required this.manualEntryKey, required this.issuer, required this.accountName});
  factory _MfaSetupData.fromJson(Map<String, dynamic> json) => _$MfaSetupDataFromJson(json);

@override final  String qrCode;
@override final  String manualEntryKey;
@override final  String issuer;
@override final  String accountName;

/// Create a copy of MfaSetupData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MfaSetupDataCopyWith<_MfaSetupData> get copyWith => __$MfaSetupDataCopyWithImpl<_MfaSetupData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MfaSetupDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MfaSetupData&&(identical(other.qrCode, qrCode) || other.qrCode == qrCode)&&(identical(other.manualEntryKey, manualEntryKey) || other.manualEntryKey == manualEntryKey)&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.accountName, accountName) || other.accountName == accountName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qrCode,manualEntryKey,issuer,accountName);

@override
String toString() {
  return 'MfaSetupData(qrCode: $qrCode, manualEntryKey: $manualEntryKey, issuer: $issuer, accountName: $accountName)';
}


}

/// @nodoc
abstract mixin class _$MfaSetupDataCopyWith<$Res> implements $MfaSetupDataCopyWith<$Res> {
  factory _$MfaSetupDataCopyWith(_MfaSetupData value, $Res Function(_MfaSetupData) _then) = __$MfaSetupDataCopyWithImpl;
@override @useResult
$Res call({
 String qrCode, String manualEntryKey, String issuer, String accountName
});




}
/// @nodoc
class __$MfaSetupDataCopyWithImpl<$Res>
    implements _$MfaSetupDataCopyWith<$Res> {
  __$MfaSetupDataCopyWithImpl(this._self, this._then);

  final _MfaSetupData _self;
  final $Res Function(_MfaSetupData) _then;

/// Create a copy of MfaSetupData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? qrCode = null,Object? manualEntryKey = null,Object? issuer = null,Object? accountName = null,}) {
  return _then(_MfaSetupData(
qrCode: null == qrCode ? _self.qrCode : qrCode // ignore: cast_nullable_to_non_nullable
as String,manualEntryKey: null == manualEntryKey ? _self.manualEntryKey : manualEntryKey // ignore: cast_nullable_to_non_nullable
as String,issuer: null == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as String,accountName: null == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MfaVerifyResponse {

 String get message; MfaVerifyData get data;
/// Create a copy of MfaVerifyResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MfaVerifyResponseCopyWith<MfaVerifyResponse> get copyWith => _$MfaVerifyResponseCopyWithImpl<MfaVerifyResponse>(this as MfaVerifyResponse, _$identity);

  /// Serializes this MfaVerifyResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MfaVerifyResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,data);

@override
String toString() {
  return 'MfaVerifyResponse(message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $MfaVerifyResponseCopyWith<$Res>  {
  factory $MfaVerifyResponseCopyWith(MfaVerifyResponse value, $Res Function(MfaVerifyResponse) _then) = _$MfaVerifyResponseCopyWithImpl;
@useResult
$Res call({
 String message, MfaVerifyData data
});


$MfaVerifyDataCopyWith<$Res> get data;

}
/// @nodoc
class _$MfaVerifyResponseCopyWithImpl<$Res>
    implements $MfaVerifyResponseCopyWith<$Res> {
  _$MfaVerifyResponseCopyWithImpl(this._self, this._then);

  final MfaVerifyResponse _self;
  final $Res Function(MfaVerifyResponse) _then;

/// Create a copy of MfaVerifyResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? data = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as MfaVerifyData,
  ));
}
/// Create a copy of MfaVerifyResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MfaVerifyDataCopyWith<$Res> get data {
  
  return $MfaVerifyDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [MfaVerifyResponse].
extension MfaVerifyResponsePatterns on MfaVerifyResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MfaVerifyResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MfaVerifyResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MfaVerifyResponse value)  $default,){
final _that = this;
switch (_that) {
case _MfaVerifyResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MfaVerifyResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MfaVerifyResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  MfaVerifyData data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MfaVerifyResponse() when $default != null:
return $default(_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  MfaVerifyData data)  $default,) {final _that = this;
switch (_that) {
case _MfaVerifyResponse():
return $default(_that.message,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  MfaVerifyData data)?  $default,) {final _that = this;
switch (_that) {
case _MfaVerifyResponse() when $default != null:
return $default(_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MfaVerifyResponse implements MfaVerifyResponse {
  const _MfaVerifyResponse({required this.message, required this.data});
  factory _MfaVerifyResponse.fromJson(Map<String, dynamic> json) => _$MfaVerifyResponseFromJson(json);

@override final  String message;
@override final  MfaVerifyData data;

/// Create a copy of MfaVerifyResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MfaVerifyResponseCopyWith<_MfaVerifyResponse> get copyWith => __$MfaVerifyResponseCopyWithImpl<_MfaVerifyResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MfaVerifyResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MfaVerifyResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,data);

@override
String toString() {
  return 'MfaVerifyResponse(message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$MfaVerifyResponseCopyWith<$Res> implements $MfaVerifyResponseCopyWith<$Res> {
  factory _$MfaVerifyResponseCopyWith(_MfaVerifyResponse value, $Res Function(_MfaVerifyResponse) _then) = __$MfaVerifyResponseCopyWithImpl;
@override @useResult
$Res call({
 String message, MfaVerifyData data
});


@override $MfaVerifyDataCopyWith<$Res> get data;

}
/// @nodoc
class __$MfaVerifyResponseCopyWithImpl<$Res>
    implements _$MfaVerifyResponseCopyWith<$Res> {
  __$MfaVerifyResponseCopyWithImpl(this._self, this._then);

  final _MfaVerifyResponse _self;
  final $Res Function(_MfaVerifyResponse) _then;

/// Create a copy of MfaVerifyResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? data = null,}) {
  return _then(_MfaVerifyResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as MfaVerifyData,
  ));
}

/// Create a copy of MfaVerifyResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MfaVerifyDataCopyWith<$Res> get data {
  
  return $MfaVerifyDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$MfaVerifyData {

 List<String> get backupCodes;
/// Create a copy of MfaVerifyData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MfaVerifyDataCopyWith<MfaVerifyData> get copyWith => _$MfaVerifyDataCopyWithImpl<MfaVerifyData>(this as MfaVerifyData, _$identity);

  /// Serializes this MfaVerifyData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MfaVerifyData&&const DeepCollectionEquality().equals(other.backupCodes, backupCodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(backupCodes));

@override
String toString() {
  return 'MfaVerifyData(backupCodes: $backupCodes)';
}


}

/// @nodoc
abstract mixin class $MfaVerifyDataCopyWith<$Res>  {
  factory $MfaVerifyDataCopyWith(MfaVerifyData value, $Res Function(MfaVerifyData) _then) = _$MfaVerifyDataCopyWithImpl;
@useResult
$Res call({
 List<String> backupCodes
});




}
/// @nodoc
class _$MfaVerifyDataCopyWithImpl<$Res>
    implements $MfaVerifyDataCopyWith<$Res> {
  _$MfaVerifyDataCopyWithImpl(this._self, this._then);

  final MfaVerifyData _self;
  final $Res Function(MfaVerifyData) _then;

/// Create a copy of MfaVerifyData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? backupCodes = null,}) {
  return _then(_self.copyWith(
backupCodes: null == backupCodes ? _self.backupCodes : backupCodes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MfaVerifyData].
extension MfaVerifyDataPatterns on MfaVerifyData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MfaVerifyData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MfaVerifyData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MfaVerifyData value)  $default,){
final _that = this;
switch (_that) {
case _MfaVerifyData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MfaVerifyData value)?  $default,){
final _that = this;
switch (_that) {
case _MfaVerifyData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> backupCodes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MfaVerifyData() when $default != null:
return $default(_that.backupCodes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> backupCodes)  $default,) {final _that = this;
switch (_that) {
case _MfaVerifyData():
return $default(_that.backupCodes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> backupCodes)?  $default,) {final _that = this;
switch (_that) {
case _MfaVerifyData() when $default != null:
return $default(_that.backupCodes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MfaVerifyData implements MfaVerifyData {
  const _MfaVerifyData({required final  List<String> backupCodes}): _backupCodes = backupCodes;
  factory _MfaVerifyData.fromJson(Map<String, dynamic> json) => _$MfaVerifyDataFromJson(json);

 final  List<String> _backupCodes;
@override List<String> get backupCodes {
  if (_backupCodes is EqualUnmodifiableListView) return _backupCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_backupCodes);
}


/// Create a copy of MfaVerifyData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MfaVerifyDataCopyWith<_MfaVerifyData> get copyWith => __$MfaVerifyDataCopyWithImpl<_MfaVerifyData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MfaVerifyDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MfaVerifyData&&const DeepCollectionEquality().equals(other._backupCodes, _backupCodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_backupCodes));

@override
String toString() {
  return 'MfaVerifyData(backupCodes: $backupCodes)';
}


}

/// @nodoc
abstract mixin class _$MfaVerifyDataCopyWith<$Res> implements $MfaVerifyDataCopyWith<$Res> {
  factory _$MfaVerifyDataCopyWith(_MfaVerifyData value, $Res Function(_MfaVerifyData) _then) = __$MfaVerifyDataCopyWithImpl;
@override @useResult
$Res call({
 List<String> backupCodes
});




}
/// @nodoc
class __$MfaVerifyDataCopyWithImpl<$Res>
    implements _$MfaVerifyDataCopyWith<$Res> {
  __$MfaVerifyDataCopyWithImpl(this._self, this._then);

  final _MfaVerifyData _self;
  final $Res Function(_MfaVerifyData) _then;

/// Create a copy of MfaVerifyData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? backupCodes = null,}) {
  return _then(_MfaVerifyData(
backupCodes: null == backupCodes ? _self._backupCodes : backupCodes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
