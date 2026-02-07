// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginResult {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginResult()';
}


}

/// @nodoc
class $LoginResultCopyWith<$Res>  {
$LoginResultCopyWith(LoginResult _, $Res Function(LoginResult) __);
}


/// Adds pattern-matching-related methods to [LoginResult].
extension LoginResultPatterns on LoginResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoginSuccess value)?  success,TResult Function( LoginMfaRequired value)?  mfaRequired,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoginSuccess() when success != null:
return success(_that);case LoginMfaRequired() when mfaRequired != null:
return mfaRequired(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoginSuccess value)  success,required TResult Function( LoginMfaRequired value)  mfaRequired,}){
final _that = this;
switch (_that) {
case LoginSuccess():
return success(_that);case LoginMfaRequired():
return mfaRequired(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoginSuccess value)?  success,TResult? Function( LoginMfaRequired value)?  mfaRequired,}){
final _that = this;
switch (_that) {
case LoginSuccess() when success != null:
return success(_that);case LoginMfaRequired() when mfaRequired != null:
return mfaRequired(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( User user)?  success,TResult Function( String sessionToken,  bool rememberMe)?  mfaRequired,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoginSuccess() when success != null:
return success(_that.user);case LoginMfaRequired() when mfaRequired != null:
return mfaRequired(_that.sessionToken,_that.rememberMe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( User user)  success,required TResult Function( String sessionToken,  bool rememberMe)  mfaRequired,}) {final _that = this;
switch (_that) {
case LoginSuccess():
return success(_that.user);case LoginMfaRequired():
return mfaRequired(_that.sessionToken,_that.rememberMe);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( User user)?  success,TResult? Function( String sessionToken,  bool rememberMe)?  mfaRequired,}) {final _that = this;
switch (_that) {
case LoginSuccess() when success != null:
return success(_that.user);case LoginMfaRequired() when mfaRequired != null:
return mfaRequired(_that.sessionToken,_that.rememberMe);case _:
  return null;

}
}

}

/// @nodoc


class LoginSuccess implements LoginResult {
  const LoginSuccess(this.user);
  

 final  User user;

/// Create a copy of LoginResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginSuccessCopyWith<LoginSuccess> get copyWith => _$LoginSuccessCopyWithImpl<LoginSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginSuccess&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'LoginResult.success(user: $user)';
}


}

/// @nodoc
abstract mixin class $LoginSuccessCopyWith<$Res> implements $LoginResultCopyWith<$Res> {
  factory $LoginSuccessCopyWith(LoginSuccess value, $Res Function(LoginSuccess) _then) = _$LoginSuccessCopyWithImpl;
@useResult
$Res call({
 User user
});


$UserCopyWith<$Res> get user;

}
/// @nodoc
class _$LoginSuccessCopyWithImpl<$Res>
    implements $LoginSuccessCopyWith<$Res> {
  _$LoginSuccessCopyWithImpl(this._self, this._then);

  final LoginSuccess _self;
  final $Res Function(LoginSuccess) _then;

/// Create a copy of LoginResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(LoginSuccess(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,
  ));
}

/// Create a copy of LoginResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get user {
  
  return $UserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc


class LoginMfaRequired implements LoginResult {
  const LoginMfaRequired({required this.sessionToken, required this.rememberMe});
  

 final  String sessionToken;
 final  bool rememberMe;

/// Create a copy of LoginResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginMfaRequiredCopyWith<LoginMfaRequired> get copyWith => _$LoginMfaRequiredCopyWithImpl<LoginMfaRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginMfaRequired&&(identical(other.sessionToken, sessionToken) || other.sessionToken == sessionToken)&&(identical(other.rememberMe, rememberMe) || other.rememberMe == rememberMe));
}


@override
int get hashCode => Object.hash(runtimeType,sessionToken,rememberMe);

@override
String toString() {
  return 'LoginResult.mfaRequired(sessionToken: $sessionToken, rememberMe: $rememberMe)';
}


}

/// @nodoc
abstract mixin class $LoginMfaRequiredCopyWith<$Res> implements $LoginResultCopyWith<$Res> {
  factory $LoginMfaRequiredCopyWith(LoginMfaRequired value, $Res Function(LoginMfaRequired) _then) = _$LoginMfaRequiredCopyWithImpl;
@useResult
$Res call({
 String sessionToken, bool rememberMe
});




}
/// @nodoc
class _$LoginMfaRequiredCopyWithImpl<$Res>
    implements $LoginMfaRequiredCopyWith<$Res> {
  _$LoginMfaRequiredCopyWithImpl(this._self, this._then);

  final LoginMfaRequired _self;
  final $Res Function(LoginMfaRequired) _then;

/// Create a copy of LoginResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sessionToken = null,Object? rememberMe = null,}) {
  return _then(LoginMfaRequired(
sessionToken: null == sessionToken ? _self.sessionToken : sessionToken // ignore: cast_nullable_to_non_nullable
as String,rememberMe: null == rememberMe ? _self.rememberMe : rememberMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
