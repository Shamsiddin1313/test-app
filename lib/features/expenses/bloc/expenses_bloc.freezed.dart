// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expenses_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExpensesEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpensesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExpensesEvent()';
}


}

/// @nodoc
class $ExpensesEventCopyWith<$Res>  {
$ExpensesEventCopyWith(ExpensesEvent _, $Res Function(ExpensesEvent) __);
}


/// Adds pattern-matching-related methods to [ExpensesEvent].
extension ExpensesEventPatterns on ExpensesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ExpenseAdded value)?  expenseAdded,TResult Function( ExpenseUpdated value)?  expenseUpdated,TResult Function( ExpenseDeleted value)?  expenseDeleted,TResult Function( PersonAdded value)?  personAdded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ExpenseAdded() when expenseAdded != null:
return expenseAdded(_that);case ExpenseUpdated() when expenseUpdated != null:
return expenseUpdated(_that);case ExpenseDeleted() when expenseDeleted != null:
return expenseDeleted(_that);case PersonAdded() when personAdded != null:
return personAdded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ExpenseAdded value)  expenseAdded,required TResult Function( ExpenseUpdated value)  expenseUpdated,required TResult Function( ExpenseDeleted value)  expenseDeleted,required TResult Function( PersonAdded value)  personAdded,}){
final _that = this;
switch (_that) {
case ExpenseAdded():
return expenseAdded(_that);case ExpenseUpdated():
return expenseUpdated(_that);case ExpenseDeleted():
return expenseDeleted(_that);case PersonAdded():
return personAdded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ExpenseAdded value)?  expenseAdded,TResult? Function( ExpenseUpdated value)?  expenseUpdated,TResult? Function( ExpenseDeleted value)?  expenseDeleted,TResult? Function( PersonAdded value)?  personAdded,}){
final _that = this;
switch (_that) {
case ExpenseAdded() when expenseAdded != null:
return expenseAdded(_that);case ExpenseUpdated() when expenseUpdated != null:
return expenseUpdated(_that);case ExpenseDeleted() when expenseDeleted != null:
return expenseDeleted(_that);case PersonAdded() when personAdded != null:
return personAdded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String title,  int amount,  String payerId,  List<String> participantIds)?  expenseAdded,TResult Function( ExpenseModel expense)?  expenseUpdated,TResult Function( String id)?  expenseDeleted,TResult Function( String name)?  personAdded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ExpenseAdded() when expenseAdded != null:
return expenseAdded(_that.title,_that.amount,_that.payerId,_that.participantIds);case ExpenseUpdated() when expenseUpdated != null:
return expenseUpdated(_that.expense);case ExpenseDeleted() when expenseDeleted != null:
return expenseDeleted(_that.id);case PersonAdded() when personAdded != null:
return personAdded(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String title,  int amount,  String payerId,  List<String> participantIds)  expenseAdded,required TResult Function( ExpenseModel expense)  expenseUpdated,required TResult Function( String id)  expenseDeleted,required TResult Function( String name)  personAdded,}) {final _that = this;
switch (_that) {
case ExpenseAdded():
return expenseAdded(_that.title,_that.amount,_that.payerId,_that.participantIds);case ExpenseUpdated():
return expenseUpdated(_that.expense);case ExpenseDeleted():
return expenseDeleted(_that.id);case PersonAdded():
return personAdded(_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String title,  int amount,  String payerId,  List<String> participantIds)?  expenseAdded,TResult? Function( ExpenseModel expense)?  expenseUpdated,TResult? Function( String id)?  expenseDeleted,TResult? Function( String name)?  personAdded,}) {final _that = this;
switch (_that) {
case ExpenseAdded() when expenseAdded != null:
return expenseAdded(_that.title,_that.amount,_that.payerId,_that.participantIds);case ExpenseUpdated() when expenseUpdated != null:
return expenseUpdated(_that.expense);case ExpenseDeleted() when expenseDeleted != null:
return expenseDeleted(_that.id);case PersonAdded() when personAdded != null:
return personAdded(_that.name);case _:
  return null;

}
}

}

/// @nodoc


class ExpenseAdded implements ExpensesEvent {
  const ExpenseAdded({required this.title, required this.amount, required this.payerId, required final  List<String> participantIds}): _participantIds = participantIds;
  

 final  String title;
 final  int amount;
 final  String payerId;
 final  List<String> _participantIds;
 List<String> get participantIds {
  if (_participantIds is EqualUnmodifiableListView) return _participantIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_participantIds);
}


/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseAddedCopyWith<ExpenseAdded> get copyWith => _$ExpenseAddedCopyWithImpl<ExpenseAdded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseAdded&&(identical(other.title, title) || other.title == title)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.payerId, payerId) || other.payerId == payerId)&&const DeepCollectionEquality().equals(other._participantIds, _participantIds));
}


@override
int get hashCode => Object.hash(runtimeType,title,amount,payerId,const DeepCollectionEquality().hash(_participantIds));

@override
String toString() {
  return 'ExpensesEvent.expenseAdded(title: $title, amount: $amount, payerId: $payerId, participantIds: $participantIds)';
}


}

/// @nodoc
abstract mixin class $ExpenseAddedCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $ExpenseAddedCopyWith(ExpenseAdded value, $Res Function(ExpenseAdded) _then) = _$ExpenseAddedCopyWithImpl;
@useResult
$Res call({
 String title, int amount, String payerId, List<String> participantIds
});




}
/// @nodoc
class _$ExpenseAddedCopyWithImpl<$Res>
    implements $ExpenseAddedCopyWith<$Res> {
  _$ExpenseAddedCopyWithImpl(this._self, this._then);

  final ExpenseAdded _self;
  final $Res Function(ExpenseAdded) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = null,Object? amount = null,Object? payerId = null,Object? participantIds = null,}) {
  return _then(ExpenseAdded(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,payerId: null == payerId ? _self.payerId : payerId // ignore: cast_nullable_to_non_nullable
as String,participantIds: null == participantIds ? _self._participantIds : participantIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class ExpenseUpdated implements ExpensesEvent {
  const ExpenseUpdated(this.expense);
  

 final  ExpenseModel expense;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseUpdatedCopyWith<ExpenseUpdated> get copyWith => _$ExpenseUpdatedCopyWithImpl<ExpenseUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseUpdated&&(identical(other.expense, expense) || other.expense == expense));
}


@override
int get hashCode => Object.hash(runtimeType,expense);

@override
String toString() {
  return 'ExpensesEvent.expenseUpdated(expense: $expense)';
}


}

/// @nodoc
abstract mixin class $ExpenseUpdatedCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $ExpenseUpdatedCopyWith(ExpenseUpdated value, $Res Function(ExpenseUpdated) _then) = _$ExpenseUpdatedCopyWithImpl;
@useResult
$Res call({
 ExpenseModel expense
});


$ExpenseModelCopyWith<$Res> get expense;

}
/// @nodoc
class _$ExpenseUpdatedCopyWithImpl<$Res>
    implements $ExpenseUpdatedCopyWith<$Res> {
  _$ExpenseUpdatedCopyWithImpl(this._self, this._then);

  final ExpenseUpdated _self;
  final $Res Function(ExpenseUpdated) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? expense = null,}) {
  return _then(ExpenseUpdated(
null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as ExpenseModel,
  ));
}

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExpenseModelCopyWith<$Res> get expense {
  
  return $ExpenseModelCopyWith<$Res>(_self.expense, (value) {
    return _then(_self.copyWith(expense: value));
  });
}
}

/// @nodoc


class ExpenseDeleted implements ExpensesEvent {
  const ExpenseDeleted(this.id);
  

 final  String id;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseDeletedCopyWith<ExpenseDeleted> get copyWith => _$ExpenseDeletedCopyWithImpl<ExpenseDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseDeleted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ExpensesEvent.expenseDeleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $ExpenseDeletedCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $ExpenseDeletedCopyWith(ExpenseDeleted value, $Res Function(ExpenseDeleted) _then) = _$ExpenseDeletedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$ExpenseDeletedCopyWithImpl<$Res>
    implements $ExpenseDeletedCopyWith<$Res> {
  _$ExpenseDeletedCopyWithImpl(this._self, this._then);

  final ExpenseDeleted _self;
  final $Res Function(ExpenseDeleted) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(ExpenseDeleted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class PersonAdded implements ExpensesEvent {
  const PersonAdded(this.name);
  

 final  String name;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonAddedCopyWith<PersonAdded> get copyWith => _$PersonAddedCopyWithImpl<PersonAdded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonAdded&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'ExpensesEvent.personAdded(name: $name)';
}


}

/// @nodoc
abstract mixin class $PersonAddedCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $PersonAddedCopyWith(PersonAdded value, $Res Function(PersonAdded) _then) = _$PersonAddedCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$PersonAddedCopyWithImpl<$Res>
    implements $PersonAddedCopyWith<$Res> {
  _$PersonAddedCopyWithImpl(this._self, this._then);

  final PersonAdded _self;
  final $Res Function(PersonAdded) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(PersonAdded(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ExpensesState {

 List<PersonModel> get people; List<ExpenseModel> get expenses;
/// Create a copy of ExpensesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpensesStateCopyWith<ExpensesState> get copyWith => _$ExpensesStateCopyWithImpl<ExpensesState>(this as ExpensesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpensesState&&const DeepCollectionEquality().equals(other.people, people)&&const DeepCollectionEquality().equals(other.expenses, expenses));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(people),const DeepCollectionEquality().hash(expenses));

@override
String toString() {
  return 'ExpensesState(people: $people, expenses: $expenses)';
}


}

/// @nodoc
abstract mixin class $ExpensesStateCopyWith<$Res>  {
  factory $ExpensesStateCopyWith(ExpensesState value, $Res Function(ExpensesState) _then) = _$ExpensesStateCopyWithImpl;
@useResult
$Res call({
 List<PersonModel> people, List<ExpenseModel> expenses
});




}
/// @nodoc
class _$ExpensesStateCopyWithImpl<$Res>
    implements $ExpensesStateCopyWith<$Res> {
  _$ExpensesStateCopyWithImpl(this._self, this._then);

  final ExpensesState _self;
  final $Res Function(ExpensesState) _then;

/// Create a copy of ExpensesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? people = null,Object? expenses = null,}) {
  return _then(_self.copyWith(
people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as List<PersonModel>,expenses: null == expenses ? _self.expenses : expenses // ignore: cast_nullable_to_non_nullable
as List<ExpenseModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpensesState].
extension ExpensesStatePatterns on ExpensesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpensesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpensesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpensesState value)  $default,){
final _that = this;
switch (_that) {
case _ExpensesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpensesState value)?  $default,){
final _that = this;
switch (_that) {
case _ExpensesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PersonModel> people,  List<ExpenseModel> expenses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpensesState() when $default != null:
return $default(_that.people,_that.expenses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PersonModel> people,  List<ExpenseModel> expenses)  $default,) {final _that = this;
switch (_that) {
case _ExpensesState():
return $default(_that.people,_that.expenses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PersonModel> people,  List<ExpenseModel> expenses)?  $default,) {final _that = this;
switch (_that) {
case _ExpensesState() when $default != null:
return $default(_that.people,_that.expenses);case _:
  return null;

}
}

}

/// @nodoc


class _ExpensesState extends ExpensesState {
  const _ExpensesState({final  List<PersonModel> people = const <PersonModel>[], final  List<ExpenseModel> expenses = const <ExpenseModel>[]}): _people = people,_expenses = expenses,super._();
  

 final  List<PersonModel> _people;
@override@JsonKey() List<PersonModel> get people {
  if (_people is EqualUnmodifiableListView) return _people;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_people);
}

 final  List<ExpenseModel> _expenses;
@override@JsonKey() List<ExpenseModel> get expenses {
  if (_expenses is EqualUnmodifiableListView) return _expenses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expenses);
}


/// Create a copy of ExpensesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpensesStateCopyWith<_ExpensesState> get copyWith => __$ExpensesStateCopyWithImpl<_ExpensesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpensesState&&const DeepCollectionEquality().equals(other._people, _people)&&const DeepCollectionEquality().equals(other._expenses, _expenses));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_people),const DeepCollectionEquality().hash(_expenses));

@override
String toString() {
  return 'ExpensesState(people: $people, expenses: $expenses)';
}


}

/// @nodoc
abstract mixin class _$ExpensesStateCopyWith<$Res> implements $ExpensesStateCopyWith<$Res> {
  factory _$ExpensesStateCopyWith(_ExpensesState value, $Res Function(_ExpensesState) _then) = __$ExpensesStateCopyWithImpl;
@override @useResult
$Res call({
 List<PersonModel> people, List<ExpenseModel> expenses
});




}
/// @nodoc
class __$ExpensesStateCopyWithImpl<$Res>
    implements _$ExpensesStateCopyWith<$Res> {
  __$ExpensesStateCopyWithImpl(this._self, this._then);

  final _ExpensesState _self;
  final $Res Function(_ExpensesState) _then;

/// Create a copy of ExpensesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? people = null,Object? expenses = null,}) {
  return _then(_ExpensesState(
people: null == people ? _self._people : people // ignore: cast_nullable_to_non_nullable
as List<PersonModel>,expenses: null == expenses ? _self._expenses : expenses // ignore: cast_nullable_to_non_nullable
as List<ExpenseModel>,
  ));
}


}

// dart format on
