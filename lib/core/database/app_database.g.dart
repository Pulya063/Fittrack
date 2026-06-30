// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LocalProfilesTable extends LocalProfiles
    with TableInfo<$LocalProfilesTable, LocalProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _avatarUrlMeta =
      const VerificationMeta('avatarUrl');
  @override
  late final GeneratedColumn<String> avatarUrl = GeneratedColumn<String>(
      'avatar_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _weightKgMeta =
      const VerificationMeta('weightKg');
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
      'weight_kg', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _unitsMeta = const VerificationMeta('units');
  @override
  late final GeneratedColumn<String> units = GeneratedColumn<String>(
      'units', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('metric'));
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  @override
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
      'theme', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('system'));
  static const VerificationMeta _languageMeta =
      const VerificationMeta('language');
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
      'language', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('en'));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>('sync_status', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('synced'))
          .withConverter<SyncStatus>($LocalProfilesTable.$convertersyncStatus);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        displayName,
        avatarUrl,
        weightKg,
        units,
        theme,
        language,
        updatedAt,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_profiles';
  @override
  VerificationContext validateIntegrity(Insertable<LocalProfile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    }
    if (data.containsKey('avatar_url')) {
      context.handle(_avatarUrlMeta,
          avatarUrl.isAcceptableOrUnknown(data['avatar_url']!, _avatarUrlMeta));
    }
    if (data.containsKey('weight_kg')) {
      context.handle(_weightKgMeta,
          weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta));
    }
    if (data.containsKey('units')) {
      context.handle(
          _unitsMeta, units.isAcceptableOrUnknown(data['units']!, _unitsMeta));
    }
    if (data.containsKey('theme')) {
      context.handle(
          _themeMeta, theme.isAcceptableOrUnknown(data['theme']!, _themeMeta));
    }
    if (data.containsKey('language')) {
      context.handle(_languageMeta,
          language.isAcceptableOrUnknown(data['language']!, _languageMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    context.handle(_syncStatusMeta, const VerificationResult.success());
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalProfile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name']),
      avatarUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}avatar_url']),
      weightKg: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}weight_kg']),
      units: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}units'])!,
      theme: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}theme'])!,
      language: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}language'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      syncStatus: $LocalProfilesTable.$convertersyncStatus.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}sync_status'])!),
    );
  }

  @override
  $LocalProfilesTable createAlias(String alias) {
    return $LocalProfilesTable(attachedDatabase, alias);
  }

  static TypeConverter<SyncStatus, String> $convertersyncStatus =
      const SyncStatusConverter();
}

class LocalProfile extends DataClass implements Insertable<LocalProfile> {
  final String id;
  final String? displayName;
  final String? avatarUrl;
  final double? weightKg;
  final String units;
  final String theme;
  final String language;
  final DateTime updatedAt;
  final SyncStatus syncStatus;
  const LocalProfile(
      {required this.id,
      this.displayName,
      this.avatarUrl,
      this.weightKg,
      required this.units,
      required this.theme,
      required this.language,
      required this.updatedAt,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || displayName != null) {
      map['display_name'] = Variable<String>(displayName);
    }
    if (!nullToAbsent || avatarUrl != null) {
      map['avatar_url'] = Variable<String>(avatarUrl);
    }
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    map['units'] = Variable<String>(units);
    map['theme'] = Variable<String>(theme);
    map['language'] = Variable<String>(language);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    {
      map['sync_status'] = Variable<String>(
          $LocalProfilesTable.$convertersyncStatus.toSql(syncStatus));
    }
    return map;
  }

  LocalProfilesCompanion toCompanion(bool nullToAbsent) {
    return LocalProfilesCompanion(
      id: Value(id),
      displayName: displayName == null && nullToAbsent
          ? const Value.absent()
          : Value(displayName),
      avatarUrl: avatarUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarUrl),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      units: Value(units),
      theme: Value(theme),
      language: Value(language),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalProfile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalProfile(
      id: serializer.fromJson<String>(json['id']),
      displayName: serializer.fromJson<String?>(json['displayName']),
      avatarUrl: serializer.fromJson<String?>(json['avatarUrl']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      units: serializer.fromJson<String>(json['units']),
      theme: serializer.fromJson<String>(json['theme']),
      language: serializer.fromJson<String>(json['language']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<SyncStatus>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'displayName': serializer.toJson<String?>(displayName),
      'avatarUrl': serializer.toJson<String?>(avatarUrl),
      'weightKg': serializer.toJson<double?>(weightKg),
      'units': serializer.toJson<String>(units),
      'theme': serializer.toJson<String>(theme),
      'language': serializer.toJson<String>(language),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<SyncStatus>(syncStatus),
    };
  }

  LocalProfile copyWith(
          {String? id,
          Value<String?> displayName = const Value.absent(),
          Value<String?> avatarUrl = const Value.absent(),
          Value<double?> weightKg = const Value.absent(),
          String? units,
          String? theme,
          String? language,
          DateTime? updatedAt,
          SyncStatus? syncStatus}) =>
      LocalProfile(
        id: id ?? this.id,
        displayName: displayName.present ? displayName.value : this.displayName,
        avatarUrl: avatarUrl.present ? avatarUrl.value : this.avatarUrl,
        weightKg: weightKg.present ? weightKg.value : this.weightKg,
        units: units ?? this.units,
        theme: theme ?? this.theme,
        language: language ?? this.language,
        updatedAt: updatedAt ?? this.updatedAt,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalProfile copyWithCompanion(LocalProfilesCompanion data) {
    return LocalProfile(
      id: data.id.present ? data.id.value : this.id,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      avatarUrl: data.avatarUrl.present ? data.avatarUrl.value : this.avatarUrl,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      units: data.units.present ? data.units.value : this.units,
      theme: data.theme.present ? data.theme.value : this.theme,
      language: data.language.present ? data.language.value : this.language,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalProfile(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('weightKg: $weightKg, ')
          ..write('units: $units, ')
          ..write('theme: $theme, ')
          ..write('language: $language, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, displayName, avatarUrl, weightKg, units,
      theme, language, updatedAt, syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalProfile &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.avatarUrl == this.avatarUrl &&
          other.weightKg == this.weightKg &&
          other.units == this.units &&
          other.theme == this.theme &&
          other.language == this.language &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus);
}

class LocalProfilesCompanion extends UpdateCompanion<LocalProfile> {
  final Value<String> id;
  final Value<String?> displayName;
  final Value<String?> avatarUrl;
  final Value<double?> weightKg;
  final Value<String> units;
  final Value<String> theme;
  final Value<String> language;
  final Value<DateTime> updatedAt;
  final Value<SyncStatus> syncStatus;
  final Value<int> rowid;
  const LocalProfilesCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.units = const Value.absent(),
    this.theme = const Value.absent(),
    this.language = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalProfilesCompanion.insert({
    required String id,
    this.displayName = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.units = const Value.absent(),
    this.theme = const Value.absent(),
    this.language = const Value.absent(),
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        updatedAt = Value(updatedAt);
  static Insertable<LocalProfile> custom({
    Expression<String>? id,
    Expression<String>? displayName,
    Expression<String>? avatarUrl,
    Expression<double>? weightKg,
    Expression<String>? units,
    Expression<String>? theme,
    Expression<String>? language,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (weightKg != null) 'weight_kg': weightKg,
      if (units != null) 'units': units,
      if (theme != null) 'theme': theme,
      if (language != null) 'language': language,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalProfilesCompanion copyWith(
      {Value<String>? id,
      Value<String?>? displayName,
      Value<String?>? avatarUrl,
      Value<double?>? weightKg,
      Value<String>? units,
      Value<String>? theme,
      Value<String>? language,
      Value<DateTime>? updatedAt,
      Value<SyncStatus>? syncStatus,
      Value<int>? rowid}) {
    return LocalProfilesCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      weightKg: weightKg ?? this.weightKg,
      units: units ?? this.units,
      theme: theme ?? this.theme,
      language: language ?? this.language,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (avatarUrl.present) {
      map['avatar_url'] = Variable<String>(avatarUrl.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (units.present) {
      map['units'] = Variable<String>(units.value);
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
          $LocalProfilesTable.$convertersyncStatus.toSql(syncStatus.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalProfilesCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('weightKg: $weightKg, ')
          ..write('units: $units, ')
          ..write('theme: $theme, ')
          ..write('language: $language, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalWorkoutTypesTable extends LocalWorkoutTypes
    with TableInfo<$LocalWorkoutTypesTable, LocalWorkoutType> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalWorkoutTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
      'label', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _metValueMeta =
      const VerificationMeta('metValue');
  @override
  late final GeneratedColumn<double> metValue = GeneratedColumn<double>(
      'met_value', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _supportsGpsMeta =
      const VerificationMeta('supportsGps');
  @override
  late final GeneratedColumn<bool> supportsGps = GeneratedColumn<bool>(
      'supports_gps', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("supports_gps" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, label, metValue, supportsGps, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_workout_types';
  @override
  VerificationContext validateIntegrity(Insertable<LocalWorkoutType> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
          _labelMeta, label.isAcceptableOrUnknown(data['label']!, _labelMeta));
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('met_value')) {
      context.handle(_metValueMeta,
          metValue.isAcceptableOrUnknown(data['met_value']!, _metValueMeta));
    } else if (isInserting) {
      context.missing(_metValueMeta);
    }
    if (data.containsKey('supports_gps')) {
      context.handle(
          _supportsGpsMeta,
          supportsGps.isAcceptableOrUnknown(
              data['supports_gps']!, _supportsGpsMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalWorkoutType map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalWorkoutType(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      label: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}label'])!,
      metValue: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}met_value'])!,
      supportsGps: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}supports_gps'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
    );
  }

  @override
  $LocalWorkoutTypesTable createAlias(String alias) {
    return $LocalWorkoutTypesTable(attachedDatabase, alias);
  }
}

class LocalWorkoutType extends DataClass
    implements Insertable<LocalWorkoutType> {
  final String id;
  final String label;
  final double metValue;
  final bool supportsGps;
  final int sortOrder;
  const LocalWorkoutType(
      {required this.id,
      required this.label,
      required this.metValue,
      required this.supportsGps,
      required this.sortOrder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['label'] = Variable<String>(label);
    map['met_value'] = Variable<double>(metValue);
    map['supports_gps'] = Variable<bool>(supportsGps);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  LocalWorkoutTypesCompanion toCompanion(bool nullToAbsent) {
    return LocalWorkoutTypesCompanion(
      id: Value(id),
      label: Value(label),
      metValue: Value(metValue),
      supportsGps: Value(supportsGps),
      sortOrder: Value(sortOrder),
    );
  }

  factory LocalWorkoutType.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalWorkoutType(
      id: serializer.fromJson<String>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      metValue: serializer.fromJson<double>(json['metValue']),
      supportsGps: serializer.fromJson<bool>(json['supportsGps']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'label': serializer.toJson<String>(label),
      'metValue': serializer.toJson<double>(metValue),
      'supportsGps': serializer.toJson<bool>(supportsGps),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  LocalWorkoutType copyWith(
          {String? id,
          String? label,
          double? metValue,
          bool? supportsGps,
          int? sortOrder}) =>
      LocalWorkoutType(
        id: id ?? this.id,
        label: label ?? this.label,
        metValue: metValue ?? this.metValue,
        supportsGps: supportsGps ?? this.supportsGps,
        sortOrder: sortOrder ?? this.sortOrder,
      );
  LocalWorkoutType copyWithCompanion(LocalWorkoutTypesCompanion data) {
    return LocalWorkoutType(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      metValue: data.metValue.present ? data.metValue.value : this.metValue,
      supportsGps:
          data.supportsGps.present ? data.supportsGps.value : this.supportsGps,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalWorkoutType(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('metValue: $metValue, ')
          ..write('supportsGps: $supportsGps, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, label, metValue, supportsGps, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalWorkoutType &&
          other.id == this.id &&
          other.label == this.label &&
          other.metValue == this.metValue &&
          other.supportsGps == this.supportsGps &&
          other.sortOrder == this.sortOrder);
}

class LocalWorkoutTypesCompanion extends UpdateCompanion<LocalWorkoutType> {
  final Value<String> id;
  final Value<String> label;
  final Value<double> metValue;
  final Value<bool> supportsGps;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const LocalWorkoutTypesCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.metValue = const Value.absent(),
    this.supportsGps = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalWorkoutTypesCompanion.insert({
    required String id,
    required String label,
    required double metValue,
    this.supportsGps = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        label = Value(label),
        metValue = Value(metValue);
  static Insertable<LocalWorkoutType> custom({
    Expression<String>? id,
    Expression<String>? label,
    Expression<double>? metValue,
    Expression<bool>? supportsGps,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (metValue != null) 'met_value': metValue,
      if (supportsGps != null) 'supports_gps': supportsGps,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalWorkoutTypesCompanion copyWith(
      {Value<String>? id,
      Value<String>? label,
      Value<double>? metValue,
      Value<bool>? supportsGps,
      Value<int>? sortOrder,
      Value<int>? rowid}) {
    return LocalWorkoutTypesCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      metValue: metValue ?? this.metValue,
      supportsGps: supportsGps ?? this.supportsGps,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (metValue.present) {
      map['met_value'] = Variable<double>(metValue.value);
    }
    if (supportsGps.present) {
      map['supports_gps'] = Variable<bool>(supportsGps.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalWorkoutTypesCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('metValue: $metValue, ')
          ..write('supportsGps: $supportsGps, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalWorkoutsTable extends LocalWorkouts
    with TableInfo<$LocalWorkoutsTable, LocalWorkout> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalWorkoutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workoutTypeIdMeta =
      const VerificationMeta('workoutTypeId');
  @override
  late final GeneratedColumn<String> workoutTypeId = GeneratedColumn<String>(
      'workout_type_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isFavoriteMeta =
      const VerificationMeta('isFavorite');
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
      'is_favorite', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_favorite" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('completed'));
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
      'started_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endedAtMeta =
      const VerificationMeta('endedAt');
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
      'ended_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _durationSecondsMeta =
      const VerificationMeta('durationSeconds');
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
      'duration_seconds', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _distanceMetersMeta =
      const VerificationMeta('distanceMeters');
  @override
  late final GeneratedColumn<double> distanceMeters = GeneratedColumn<double>(
      'distance_meters', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _caloriesMeta =
      const VerificationMeta('calories');
  @override
  late final GeneratedColumn<double> calories = GeneratedColumn<double>(
      'calories', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _avgSpeedMpsMeta =
      const VerificationMeta('avgSpeedMps');
  @override
  late final GeneratedColumn<double> avgSpeedMps = GeneratedColumn<double>(
      'avg_speed_mps', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _avgPaceSecondsPerKmMeta =
      const VerificationMeta('avgPaceSecondsPerKm');
  @override
  late final GeneratedColumn<double> avgPaceSecondsPerKm =
      GeneratedColumn<double>('avg_pace_seconds_per_km', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _elevationGainMetersMeta =
      const VerificationMeta('elevationGainMeters');
  @override
  late final GeneratedColumn<double> elevationGainMeters =
      GeneratedColumn<double>('elevation_gain_meters', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _hasRouteMeta =
      const VerificationMeta('hasRoute');
  @override
  late final GeneratedColumn<bool> hasRoute = GeneratedColumn<bool>(
      'has_route', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("has_route" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>('sync_status', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('pending'))
          .withConverter<SyncStatus>($LocalWorkoutsTable.$convertersyncStatus);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userId,
        workoutTypeId,
        name,
        notes,
        isFavorite,
        status,
        startedAt,
        endedAt,
        durationSeconds,
        distanceMeters,
        calories,
        avgSpeedMps,
        avgPaceSecondsPerKm,
        elevationGainMeters,
        hasRoute,
        updatedAt,
        deletedAt,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_workouts';
  @override
  VerificationContext validateIntegrity(Insertable<LocalWorkout> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('workout_type_id')) {
      context.handle(
          _workoutTypeIdMeta,
          workoutTypeId.isAcceptableOrUnknown(
              data['workout_type_id']!, _workoutTypeIdMeta));
    } else if (isInserting) {
      context.missing(_workoutTypeIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
          _isFavoriteMeta,
          isFavorite.isAcceptableOrUnknown(
              data['is_favorite']!, _isFavoriteMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(_endedAtMeta,
          endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta));
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
          _durationSecondsMeta,
          durationSeconds.isAcceptableOrUnknown(
              data['duration_seconds']!, _durationSecondsMeta));
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
          _distanceMetersMeta,
          distanceMeters.isAcceptableOrUnknown(
              data['distance_meters']!, _distanceMetersMeta));
    }
    if (data.containsKey('calories')) {
      context.handle(_caloriesMeta,
          calories.isAcceptableOrUnknown(data['calories']!, _caloriesMeta));
    }
    if (data.containsKey('avg_speed_mps')) {
      context.handle(
          _avgSpeedMpsMeta,
          avgSpeedMps.isAcceptableOrUnknown(
              data['avg_speed_mps']!, _avgSpeedMpsMeta));
    }
    if (data.containsKey('avg_pace_seconds_per_km')) {
      context.handle(
          _avgPaceSecondsPerKmMeta,
          avgPaceSecondsPerKm.isAcceptableOrUnknown(
              data['avg_pace_seconds_per_km']!, _avgPaceSecondsPerKmMeta));
    }
    if (data.containsKey('elevation_gain_meters')) {
      context.handle(
          _elevationGainMetersMeta,
          elevationGainMeters.isAcceptableOrUnknown(
              data['elevation_gain_meters']!, _elevationGainMetersMeta));
    }
    if (data.containsKey('has_route')) {
      context.handle(_hasRouteMeta,
          hasRoute.isAcceptableOrUnknown(data['has_route']!, _hasRouteMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    context.handle(_syncStatusMeta, const VerificationResult.success());
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalWorkout map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalWorkout(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      workoutTypeId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}workout_type_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      isFavorite: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_favorite'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}started_at'])!,
      endedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}ended_at']),
      durationSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_seconds']),
      distanceMeters: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}distance_meters']),
      calories: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}calories']),
      avgSpeedMps: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}avg_speed_mps']),
      avgPaceSecondsPerKm: attachedDatabase.typeMapping.read(
          DriftSqlType.double,
          data['${effectivePrefix}avg_pace_seconds_per_km']),
      elevationGainMeters: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}elevation_gain_meters']),
      hasRoute: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}has_route'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: $LocalWorkoutsTable.$convertersyncStatus.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}sync_status'])!),
    );
  }

  @override
  $LocalWorkoutsTable createAlias(String alias) {
    return $LocalWorkoutsTable(attachedDatabase, alias);
  }

  static TypeConverter<SyncStatus, String> $convertersyncStatus =
      const SyncStatusConverter();
}

class LocalWorkout extends DataClass implements Insertable<LocalWorkout> {
  final String id;
  final String userId;
  final String workoutTypeId;
  final String? name;
  final String? notes;
  final bool isFavorite;
  final String status;
  final DateTime startedAt;
  final DateTime? endedAt;
  final int? durationSeconds;
  final double? distanceMeters;
  final double? calories;
  final double? avgSpeedMps;
  final double? avgPaceSecondsPerKm;
  final double? elevationGainMeters;
  final bool hasRoute;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final SyncStatus syncStatus;
  const LocalWorkout(
      {required this.id,
      required this.userId,
      required this.workoutTypeId,
      this.name,
      this.notes,
      required this.isFavorite,
      required this.status,
      required this.startedAt,
      this.endedAt,
      this.durationSeconds,
      this.distanceMeters,
      this.calories,
      this.avgSpeedMps,
      this.avgPaceSecondsPerKm,
      this.elevationGainMeters,
      required this.hasRoute,
      required this.updatedAt,
      this.deletedAt,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['workout_type_id'] = Variable<String>(workoutTypeId);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['status'] = Variable<String>(status);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    if (!nullToAbsent || distanceMeters != null) {
      map['distance_meters'] = Variable<double>(distanceMeters);
    }
    if (!nullToAbsent || calories != null) {
      map['calories'] = Variable<double>(calories);
    }
    if (!nullToAbsent || avgSpeedMps != null) {
      map['avg_speed_mps'] = Variable<double>(avgSpeedMps);
    }
    if (!nullToAbsent || avgPaceSecondsPerKm != null) {
      map['avg_pace_seconds_per_km'] = Variable<double>(avgPaceSecondsPerKm);
    }
    if (!nullToAbsent || elevationGainMeters != null) {
      map['elevation_gain_meters'] = Variable<double>(elevationGainMeters);
    }
    map['has_route'] = Variable<bool>(hasRoute);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    {
      map['sync_status'] = Variable<String>(
          $LocalWorkoutsTable.$convertersyncStatus.toSql(syncStatus));
    }
    return map;
  }

  LocalWorkoutsCompanion toCompanion(bool nullToAbsent) {
    return LocalWorkoutsCompanion(
      id: Value(id),
      userId: Value(userId),
      workoutTypeId: Value(workoutTypeId),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      isFavorite: Value(isFavorite),
      status: Value(status),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      distanceMeters: distanceMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceMeters),
      calories: calories == null && nullToAbsent
          ? const Value.absent()
          : Value(calories),
      avgSpeedMps: avgSpeedMps == null && nullToAbsent
          ? const Value.absent()
          : Value(avgSpeedMps),
      avgPaceSecondsPerKm: avgPaceSecondsPerKm == null && nullToAbsent
          ? const Value.absent()
          : Value(avgPaceSecondsPerKm),
      elevationGainMeters: elevationGainMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(elevationGainMeters),
      hasRoute: Value(hasRoute),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalWorkout.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalWorkout(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      workoutTypeId: serializer.fromJson<String>(json['workoutTypeId']),
      name: serializer.fromJson<String?>(json['name']),
      notes: serializer.fromJson<String?>(json['notes']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      status: serializer.fromJson<String>(json['status']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
      distanceMeters: serializer.fromJson<double?>(json['distanceMeters']),
      calories: serializer.fromJson<double?>(json['calories']),
      avgSpeedMps: serializer.fromJson<double?>(json['avgSpeedMps']),
      avgPaceSecondsPerKm:
          serializer.fromJson<double?>(json['avgPaceSecondsPerKm']),
      elevationGainMeters:
          serializer.fromJson<double?>(json['elevationGainMeters']),
      hasRoute: serializer.fromJson<bool>(json['hasRoute']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<SyncStatus>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'workoutTypeId': serializer.toJson<String>(workoutTypeId),
      'name': serializer.toJson<String?>(name),
      'notes': serializer.toJson<String?>(notes),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'status': serializer.toJson<String>(status),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
      'distanceMeters': serializer.toJson<double?>(distanceMeters),
      'calories': serializer.toJson<double?>(calories),
      'avgSpeedMps': serializer.toJson<double?>(avgSpeedMps),
      'avgPaceSecondsPerKm': serializer.toJson<double?>(avgPaceSecondsPerKm),
      'elevationGainMeters': serializer.toJson<double?>(elevationGainMeters),
      'hasRoute': serializer.toJson<bool>(hasRoute),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<SyncStatus>(syncStatus),
    };
  }

  LocalWorkout copyWith(
          {String? id,
          String? userId,
          String? workoutTypeId,
          Value<String?> name = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          bool? isFavorite,
          String? status,
          DateTime? startedAt,
          Value<DateTime?> endedAt = const Value.absent(),
          Value<int?> durationSeconds = const Value.absent(),
          Value<double?> distanceMeters = const Value.absent(),
          Value<double?> calories = const Value.absent(),
          Value<double?> avgSpeedMps = const Value.absent(),
          Value<double?> avgPaceSecondsPerKm = const Value.absent(),
          Value<double?> elevationGainMeters = const Value.absent(),
          bool? hasRoute,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          SyncStatus? syncStatus}) =>
      LocalWorkout(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        workoutTypeId: workoutTypeId ?? this.workoutTypeId,
        name: name.present ? name.value : this.name,
        notes: notes.present ? notes.value : this.notes,
        isFavorite: isFavorite ?? this.isFavorite,
        status: status ?? this.status,
        startedAt: startedAt ?? this.startedAt,
        endedAt: endedAt.present ? endedAt.value : this.endedAt,
        durationSeconds: durationSeconds.present
            ? durationSeconds.value
            : this.durationSeconds,
        distanceMeters:
            distanceMeters.present ? distanceMeters.value : this.distanceMeters,
        calories: calories.present ? calories.value : this.calories,
        avgSpeedMps: avgSpeedMps.present ? avgSpeedMps.value : this.avgSpeedMps,
        avgPaceSecondsPerKm: avgPaceSecondsPerKm.present
            ? avgPaceSecondsPerKm.value
            : this.avgPaceSecondsPerKm,
        elevationGainMeters: elevationGainMeters.present
            ? elevationGainMeters.value
            : this.elevationGainMeters,
        hasRoute: hasRoute ?? this.hasRoute,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalWorkout copyWithCompanion(LocalWorkoutsCompanion data) {
    return LocalWorkout(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      workoutTypeId: data.workoutTypeId.present
          ? data.workoutTypeId.value
          : this.workoutTypeId,
      name: data.name.present ? data.name.value : this.name,
      notes: data.notes.present ? data.notes.value : this.notes,
      isFavorite:
          data.isFavorite.present ? data.isFavorite.value : this.isFavorite,
      status: data.status.present ? data.status.value : this.status,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      calories: data.calories.present ? data.calories.value : this.calories,
      avgSpeedMps:
          data.avgSpeedMps.present ? data.avgSpeedMps.value : this.avgSpeedMps,
      avgPaceSecondsPerKm: data.avgPaceSecondsPerKm.present
          ? data.avgPaceSecondsPerKm.value
          : this.avgPaceSecondsPerKm,
      elevationGainMeters: data.elevationGainMeters.present
          ? data.elevationGainMeters.value
          : this.elevationGainMeters,
      hasRoute: data.hasRoute.present ? data.hasRoute.value : this.hasRoute,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalWorkout(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('workoutTypeId: $workoutTypeId, ')
          ..write('name: $name, ')
          ..write('notes: $notes, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('calories: $calories, ')
          ..write('avgSpeedMps: $avgSpeedMps, ')
          ..write('avgPaceSecondsPerKm: $avgPaceSecondsPerKm, ')
          ..write('elevationGainMeters: $elevationGainMeters, ')
          ..write('hasRoute: $hasRoute, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      userId,
      workoutTypeId,
      name,
      notes,
      isFavorite,
      status,
      startedAt,
      endedAt,
      durationSeconds,
      distanceMeters,
      calories,
      avgSpeedMps,
      avgPaceSecondsPerKm,
      elevationGainMeters,
      hasRoute,
      updatedAt,
      deletedAt,
      syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalWorkout &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.workoutTypeId == this.workoutTypeId &&
          other.name == this.name &&
          other.notes == this.notes &&
          other.isFavorite == this.isFavorite &&
          other.status == this.status &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.durationSeconds == this.durationSeconds &&
          other.distanceMeters == this.distanceMeters &&
          other.calories == this.calories &&
          other.avgSpeedMps == this.avgSpeedMps &&
          other.avgPaceSecondsPerKm == this.avgPaceSecondsPerKm &&
          other.elevationGainMeters == this.elevationGainMeters &&
          other.hasRoute == this.hasRoute &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus);
}

class LocalWorkoutsCompanion extends UpdateCompanion<LocalWorkout> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> workoutTypeId;
  final Value<String?> name;
  final Value<String?> notes;
  final Value<bool> isFavorite;
  final Value<String> status;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<int?> durationSeconds;
  final Value<double?> distanceMeters;
  final Value<double?> calories;
  final Value<double?> avgSpeedMps;
  final Value<double?> avgPaceSecondsPerKm;
  final Value<double?> elevationGainMeters;
  final Value<bool> hasRoute;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<SyncStatus> syncStatus;
  final Value<int> rowid;
  const LocalWorkoutsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.workoutTypeId = const Value.absent(),
    this.name = const Value.absent(),
    this.notes = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.calories = const Value.absent(),
    this.avgSpeedMps = const Value.absent(),
    this.avgPaceSecondsPerKm = const Value.absent(),
    this.elevationGainMeters = const Value.absent(),
    this.hasRoute = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalWorkoutsCompanion.insert({
    required String id,
    required String userId,
    required String workoutTypeId,
    this.name = const Value.absent(),
    this.notes = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.calories = const Value.absent(),
    this.avgSpeedMps = const Value.absent(),
    this.avgPaceSecondsPerKm = const Value.absent(),
    this.elevationGainMeters = const Value.absent(),
    this.hasRoute = const Value.absent(),
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId),
        workoutTypeId = Value(workoutTypeId),
        startedAt = Value(startedAt),
        updatedAt = Value(updatedAt);
  static Insertable<LocalWorkout> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? workoutTypeId,
    Expression<String>? name,
    Expression<String>? notes,
    Expression<bool>? isFavorite,
    Expression<String>? status,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<int>? durationSeconds,
    Expression<double>? distanceMeters,
    Expression<double>? calories,
    Expression<double>? avgSpeedMps,
    Expression<double>? avgPaceSecondsPerKm,
    Expression<double>? elevationGainMeters,
    Expression<bool>? hasRoute,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (workoutTypeId != null) 'workout_type_id': workoutTypeId,
      if (name != null) 'name': name,
      if (notes != null) 'notes': notes,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (status != null) 'status': status,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (calories != null) 'calories': calories,
      if (avgSpeedMps != null) 'avg_speed_mps': avgSpeedMps,
      if (avgPaceSecondsPerKm != null)
        'avg_pace_seconds_per_km': avgPaceSecondsPerKm,
      if (elevationGainMeters != null)
        'elevation_gain_meters': elevationGainMeters,
      if (hasRoute != null) 'has_route': hasRoute,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalWorkoutsCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<String>? workoutTypeId,
      Value<String?>? name,
      Value<String?>? notes,
      Value<bool>? isFavorite,
      Value<String>? status,
      Value<DateTime>? startedAt,
      Value<DateTime?>? endedAt,
      Value<int?>? durationSeconds,
      Value<double?>? distanceMeters,
      Value<double?>? calories,
      Value<double?>? avgSpeedMps,
      Value<double?>? avgPaceSecondsPerKm,
      Value<double?>? elevationGainMeters,
      Value<bool>? hasRoute,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<SyncStatus>? syncStatus,
      Value<int>? rowid}) {
    return LocalWorkoutsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      workoutTypeId: workoutTypeId ?? this.workoutTypeId,
      name: name ?? this.name,
      notes: notes ?? this.notes,
      isFavorite: isFavorite ?? this.isFavorite,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      calories: calories ?? this.calories,
      avgSpeedMps: avgSpeedMps ?? this.avgSpeedMps,
      avgPaceSecondsPerKm: avgPaceSecondsPerKm ?? this.avgPaceSecondsPerKm,
      elevationGainMeters: elevationGainMeters ?? this.elevationGainMeters,
      hasRoute: hasRoute ?? this.hasRoute,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (workoutTypeId.present) {
      map['workout_type_id'] = Variable<String>(workoutTypeId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<double>(distanceMeters.value);
    }
    if (calories.present) {
      map['calories'] = Variable<double>(calories.value);
    }
    if (avgSpeedMps.present) {
      map['avg_speed_mps'] = Variable<double>(avgSpeedMps.value);
    }
    if (avgPaceSecondsPerKm.present) {
      map['avg_pace_seconds_per_km'] =
          Variable<double>(avgPaceSecondsPerKm.value);
    }
    if (elevationGainMeters.present) {
      map['elevation_gain_meters'] =
          Variable<double>(elevationGainMeters.value);
    }
    if (hasRoute.present) {
      map['has_route'] = Variable<bool>(hasRoute.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
          $LocalWorkoutsTable.$convertersyncStatus.toSql(syncStatus.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalWorkoutsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('workoutTypeId: $workoutTypeId, ')
          ..write('name: $name, ')
          ..write('notes: $notes, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('calories: $calories, ')
          ..write('avgSpeedMps: $avgSpeedMps, ')
          ..write('avgPaceSecondsPerKm: $avgPaceSecondsPerKm, ')
          ..write('elevationGainMeters: $elevationGainMeters, ')
          ..write('hasRoute: $hasRoute, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalRoutePointsTable extends LocalRoutePoints
    with TableInfo<$LocalRoutePointsTable, LocalRoutePoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalRoutePointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<int> localId = GeneratedColumn<int>(
      'local_id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _workoutIdMeta =
      const VerificationMeta('workoutId');
  @override
  late final GeneratedColumn<String> workoutId = GeneratedColumn<String>(
      'workout_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sequenceIndexMeta =
      const VerificationMeta('sequenceIndex');
  @override
  late final GeneratedColumn<int> sequenceIndex = GeneratedColumn<int>(
      'sequence_index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _altitudeMetersMeta =
      const VerificationMeta('altitudeMeters');
  @override
  late final GeneratedColumn<double> altitudeMeters = GeneratedColumn<double>(
      'altitude_meters', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _accuracyMetersMeta =
      const VerificationMeta('accuracyMeters');
  @override
  late final GeneratedColumn<double> accuracyMeters = GeneratedColumn<double>(
      'accuracy_meters', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _speedMpsMeta =
      const VerificationMeta('speedMps');
  @override
  late final GeneratedColumn<double> speedMps = GeneratedColumn<double>(
      'speed_mps', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>('sync_status', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('pending'))
          .withConverter<SyncStatus>(
              $LocalRoutePointsTable.$convertersyncStatus);
  @override
  List<GeneratedColumn> get $columns => [
        localId,
        workoutId,
        userId,
        sequenceIndex,
        recordedAt,
        latitude,
        longitude,
        altitudeMeters,
        accuracyMeters,
        speedMps,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_route_points';
  @override
  VerificationContext validateIntegrity(Insertable<LocalRoutePoint> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    }
    if (data.containsKey('workout_id')) {
      context.handle(_workoutIdMeta,
          workoutId.isAcceptableOrUnknown(data['workout_id']!, _workoutIdMeta));
    } else if (isInserting) {
      context.missing(_workoutIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('sequence_index')) {
      context.handle(
          _sequenceIndexMeta,
          sequenceIndex.isAcceptableOrUnknown(
              data['sequence_index']!, _sequenceIndexMeta));
    } else if (isInserting) {
      context.missing(_sequenceIndexMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('altitude_meters')) {
      context.handle(
          _altitudeMetersMeta,
          altitudeMeters.isAcceptableOrUnknown(
              data['altitude_meters']!, _altitudeMetersMeta));
    }
    if (data.containsKey('accuracy_meters')) {
      context.handle(
          _accuracyMetersMeta,
          accuracyMeters.isAcceptableOrUnknown(
              data['accuracy_meters']!, _accuracyMetersMeta));
    }
    if (data.containsKey('speed_mps')) {
      context.handle(_speedMpsMeta,
          speedMps.isAcceptableOrUnknown(data['speed_mps']!, _speedMpsMeta));
    }
    context.handle(_syncStatusMeta, const VerificationResult.success());
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {workoutId, sequenceIndex},
      ];
  @override
  LocalRoutePoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalRoutePoint(
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}local_id'])!,
      workoutId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workout_id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      sequenceIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sequence_index'])!,
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_at'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude'])!,
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude'])!,
      altitudeMeters: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}altitude_meters']),
      accuracyMeters: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}accuracy_meters']),
      speedMps: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}speed_mps']),
      syncStatus: $LocalRoutePointsTable.$convertersyncStatus.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}sync_status'])!),
    );
  }

  @override
  $LocalRoutePointsTable createAlias(String alias) {
    return $LocalRoutePointsTable(attachedDatabase, alias);
  }

  static TypeConverter<SyncStatus, String> $convertersyncStatus =
      const SyncStatusConverter();
}

class LocalRoutePoint extends DataClass implements Insertable<LocalRoutePoint> {
  final int localId;
  final String workoutId;
  final String userId;
  final int sequenceIndex;
  final DateTime recordedAt;
  final double latitude;
  final double longitude;
  final double? altitudeMeters;
  final double? accuracyMeters;
  final double? speedMps;
  final SyncStatus syncStatus;
  const LocalRoutePoint(
      {required this.localId,
      required this.workoutId,
      required this.userId,
      required this.sequenceIndex,
      required this.recordedAt,
      required this.latitude,
      required this.longitude,
      this.altitudeMeters,
      this.accuracyMeters,
      this.speedMps,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<int>(localId);
    map['workout_id'] = Variable<String>(workoutId);
    map['user_id'] = Variable<String>(userId);
    map['sequence_index'] = Variable<int>(sequenceIndex);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    if (!nullToAbsent || altitudeMeters != null) {
      map['altitude_meters'] = Variable<double>(altitudeMeters);
    }
    if (!nullToAbsent || accuracyMeters != null) {
      map['accuracy_meters'] = Variable<double>(accuracyMeters);
    }
    if (!nullToAbsent || speedMps != null) {
      map['speed_mps'] = Variable<double>(speedMps);
    }
    {
      map['sync_status'] = Variable<String>(
          $LocalRoutePointsTable.$convertersyncStatus.toSql(syncStatus));
    }
    return map;
  }

  LocalRoutePointsCompanion toCompanion(bool nullToAbsent) {
    return LocalRoutePointsCompanion(
      localId: Value(localId),
      workoutId: Value(workoutId),
      userId: Value(userId),
      sequenceIndex: Value(sequenceIndex),
      recordedAt: Value(recordedAt),
      latitude: Value(latitude),
      longitude: Value(longitude),
      altitudeMeters: altitudeMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(altitudeMeters),
      accuracyMeters: accuracyMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracyMeters),
      speedMps: speedMps == null && nullToAbsent
          ? const Value.absent()
          : Value(speedMps),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalRoutePoint.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalRoutePoint(
      localId: serializer.fromJson<int>(json['localId']),
      workoutId: serializer.fromJson<String>(json['workoutId']),
      userId: serializer.fromJson<String>(json['userId']),
      sequenceIndex: serializer.fromJson<int>(json['sequenceIndex']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      altitudeMeters: serializer.fromJson<double?>(json['altitudeMeters']),
      accuracyMeters: serializer.fromJson<double?>(json['accuracyMeters']),
      speedMps: serializer.fromJson<double?>(json['speedMps']),
      syncStatus: serializer.fromJson<SyncStatus>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<int>(localId),
      'workoutId': serializer.toJson<String>(workoutId),
      'userId': serializer.toJson<String>(userId),
      'sequenceIndex': serializer.toJson<int>(sequenceIndex),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'altitudeMeters': serializer.toJson<double?>(altitudeMeters),
      'accuracyMeters': serializer.toJson<double?>(accuracyMeters),
      'speedMps': serializer.toJson<double?>(speedMps),
      'syncStatus': serializer.toJson<SyncStatus>(syncStatus),
    };
  }

  LocalRoutePoint copyWith(
          {int? localId,
          String? workoutId,
          String? userId,
          int? sequenceIndex,
          DateTime? recordedAt,
          double? latitude,
          double? longitude,
          Value<double?> altitudeMeters = const Value.absent(),
          Value<double?> accuracyMeters = const Value.absent(),
          Value<double?> speedMps = const Value.absent(),
          SyncStatus? syncStatus}) =>
      LocalRoutePoint(
        localId: localId ?? this.localId,
        workoutId: workoutId ?? this.workoutId,
        userId: userId ?? this.userId,
        sequenceIndex: sequenceIndex ?? this.sequenceIndex,
        recordedAt: recordedAt ?? this.recordedAt,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        altitudeMeters:
            altitudeMeters.present ? altitudeMeters.value : this.altitudeMeters,
        accuracyMeters:
            accuracyMeters.present ? accuracyMeters.value : this.accuracyMeters,
        speedMps: speedMps.present ? speedMps.value : this.speedMps,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalRoutePoint copyWithCompanion(LocalRoutePointsCompanion data) {
    return LocalRoutePoint(
      localId: data.localId.present ? data.localId.value : this.localId,
      workoutId: data.workoutId.present ? data.workoutId.value : this.workoutId,
      userId: data.userId.present ? data.userId.value : this.userId,
      sequenceIndex: data.sequenceIndex.present
          ? data.sequenceIndex.value
          : this.sequenceIndex,
      recordedAt:
          data.recordedAt.present ? data.recordedAt.value : this.recordedAt,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      altitudeMeters: data.altitudeMeters.present
          ? data.altitudeMeters.value
          : this.altitudeMeters,
      accuracyMeters: data.accuracyMeters.present
          ? data.accuracyMeters.value
          : this.accuracyMeters,
      speedMps: data.speedMps.present ? data.speedMps.value : this.speedMps,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalRoutePoint(')
          ..write('localId: $localId, ')
          ..write('workoutId: $workoutId, ')
          ..write('userId: $userId, ')
          ..write('sequenceIndex: $sequenceIndex, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitudeMeters: $altitudeMeters, ')
          ..write('accuracyMeters: $accuracyMeters, ')
          ..write('speedMps: $speedMps, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      localId,
      workoutId,
      userId,
      sequenceIndex,
      recordedAt,
      latitude,
      longitude,
      altitudeMeters,
      accuracyMeters,
      speedMps,
      syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalRoutePoint &&
          other.localId == this.localId &&
          other.workoutId == this.workoutId &&
          other.userId == this.userId &&
          other.sequenceIndex == this.sequenceIndex &&
          other.recordedAt == this.recordedAt &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.altitudeMeters == this.altitudeMeters &&
          other.accuracyMeters == this.accuracyMeters &&
          other.speedMps == this.speedMps &&
          other.syncStatus == this.syncStatus);
}

class LocalRoutePointsCompanion extends UpdateCompanion<LocalRoutePoint> {
  final Value<int> localId;
  final Value<String> workoutId;
  final Value<String> userId;
  final Value<int> sequenceIndex;
  final Value<DateTime> recordedAt;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double?> altitudeMeters;
  final Value<double?> accuracyMeters;
  final Value<double?> speedMps;
  final Value<SyncStatus> syncStatus;
  const LocalRoutePointsCompanion({
    this.localId = const Value.absent(),
    this.workoutId = const Value.absent(),
    this.userId = const Value.absent(),
    this.sequenceIndex = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.altitudeMeters = const Value.absent(),
    this.accuracyMeters = const Value.absent(),
    this.speedMps = const Value.absent(),
    this.syncStatus = const Value.absent(),
  });
  LocalRoutePointsCompanion.insert({
    this.localId = const Value.absent(),
    required String workoutId,
    required String userId,
    required int sequenceIndex,
    required DateTime recordedAt,
    required double latitude,
    required double longitude,
    this.altitudeMeters = const Value.absent(),
    this.accuracyMeters = const Value.absent(),
    this.speedMps = const Value.absent(),
    this.syncStatus = const Value.absent(),
  })  : workoutId = Value(workoutId),
        userId = Value(userId),
        sequenceIndex = Value(sequenceIndex),
        recordedAt = Value(recordedAt),
        latitude = Value(latitude),
        longitude = Value(longitude);
  static Insertable<LocalRoutePoint> custom({
    Expression<int>? localId,
    Expression<String>? workoutId,
    Expression<String>? userId,
    Expression<int>? sequenceIndex,
    Expression<DateTime>? recordedAt,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? altitudeMeters,
    Expression<double>? accuracyMeters,
    Expression<double>? speedMps,
    Expression<String>? syncStatus,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (workoutId != null) 'workout_id': workoutId,
      if (userId != null) 'user_id': userId,
      if (sequenceIndex != null) 'sequence_index': sequenceIndex,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (altitudeMeters != null) 'altitude_meters': altitudeMeters,
      if (accuracyMeters != null) 'accuracy_meters': accuracyMeters,
      if (speedMps != null) 'speed_mps': speedMps,
      if (syncStatus != null) 'sync_status': syncStatus,
    });
  }

  LocalRoutePointsCompanion copyWith(
      {Value<int>? localId,
      Value<String>? workoutId,
      Value<String>? userId,
      Value<int>? sequenceIndex,
      Value<DateTime>? recordedAt,
      Value<double>? latitude,
      Value<double>? longitude,
      Value<double?>? altitudeMeters,
      Value<double?>? accuracyMeters,
      Value<double?>? speedMps,
      Value<SyncStatus>? syncStatus}) {
    return LocalRoutePointsCompanion(
      localId: localId ?? this.localId,
      workoutId: workoutId ?? this.workoutId,
      userId: userId ?? this.userId,
      sequenceIndex: sequenceIndex ?? this.sequenceIndex,
      recordedAt: recordedAt ?? this.recordedAt,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitudeMeters: altitudeMeters ?? this.altitudeMeters,
      accuracyMeters: accuracyMeters ?? this.accuracyMeters,
      speedMps: speedMps ?? this.speedMps,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<int>(localId.value);
    }
    if (workoutId.present) {
      map['workout_id'] = Variable<String>(workoutId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (sequenceIndex.present) {
      map['sequence_index'] = Variable<int>(sequenceIndex.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (altitudeMeters.present) {
      map['altitude_meters'] = Variable<double>(altitudeMeters.value);
    }
    if (accuracyMeters.present) {
      map['accuracy_meters'] = Variable<double>(accuracyMeters.value);
    }
    if (speedMps.present) {
      map['speed_mps'] = Variable<double>(speedMps.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
          $LocalRoutePointsTable.$convertersyncStatus.toSql(syncStatus.value));
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalRoutePointsCompanion(')
          ..write('localId: $localId, ')
          ..write('workoutId: $workoutId, ')
          ..write('userId: $userId, ')
          ..write('sequenceIndex: $sequenceIndex, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitudeMeters: $altitudeMeters, ')
          ..write('accuracyMeters: $accuracyMeters, ')
          ..write('speedMps: $speedMps, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }
}

class $LocalWorkoutPhotosTable extends LocalWorkoutPhotos
    with TableInfo<$LocalWorkoutPhotosTable, LocalWorkoutPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalWorkoutPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workoutIdMeta =
      const VerificationMeta('workoutId');
  @override
  late final GeneratedColumn<String> workoutId = GeneratedColumn<String>(
      'workout_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _localPathMeta =
      const VerificationMeta('localPath');
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
      'local_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _storagePathMeta =
      const VerificationMeta('storagePath');
  @override
  late final GeneratedColumn<String> storagePath = GeneratedColumn<String>(
      'storage_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>('sync_status', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('pending'))
          .withConverter<SyncStatus>(
              $LocalWorkoutPhotosTable.$convertersyncStatus);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        workoutId,
        userId,
        localPath,
        storagePath,
        sortOrder,
        createdAt,
        deletedAt,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_workout_photos';
  @override
  VerificationContext validateIntegrity(Insertable<LocalWorkoutPhoto> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workout_id')) {
      context.handle(_workoutIdMeta,
          workoutId.isAcceptableOrUnknown(data['workout_id']!, _workoutIdMeta));
    } else if (isInserting) {
      context.missing(_workoutIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(_localPathMeta,
          localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta));
    }
    if (data.containsKey('storage_path')) {
      context.handle(
          _storagePathMeta,
          storagePath.isAcceptableOrUnknown(
              data['storage_path']!, _storagePathMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    context.handle(_syncStatusMeta, const VerificationResult.success());
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalWorkoutPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalWorkoutPhoto(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      workoutId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workout_id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      localPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_path']),
      storagePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}storage_path']),
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: $LocalWorkoutPhotosTable.$convertersyncStatus.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}sync_status'])!),
    );
  }

  @override
  $LocalWorkoutPhotosTable createAlias(String alias) {
    return $LocalWorkoutPhotosTable(attachedDatabase, alias);
  }

  static TypeConverter<SyncStatus, String> $convertersyncStatus =
      const SyncStatusConverter();
}

class LocalWorkoutPhoto extends DataClass
    implements Insertable<LocalWorkoutPhoto> {
  final String id;
  final String workoutId;
  final String userId;
  final String? localPath;
  final String? storagePath;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime? deletedAt;
  final SyncStatus syncStatus;
  const LocalWorkoutPhoto(
      {required this.id,
      required this.workoutId,
      required this.userId,
      this.localPath,
      this.storagePath,
      required this.sortOrder,
      required this.createdAt,
      this.deletedAt,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workout_id'] = Variable<String>(workoutId);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || localPath != null) {
      map['local_path'] = Variable<String>(localPath);
    }
    if (!nullToAbsent || storagePath != null) {
      map['storage_path'] = Variable<String>(storagePath);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    {
      map['sync_status'] = Variable<String>(
          $LocalWorkoutPhotosTable.$convertersyncStatus.toSql(syncStatus));
    }
    return map;
  }

  LocalWorkoutPhotosCompanion toCompanion(bool nullToAbsent) {
    return LocalWorkoutPhotosCompanion(
      id: Value(id),
      workoutId: Value(workoutId),
      userId: Value(userId),
      localPath: localPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localPath),
      storagePath: storagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(storagePath),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalWorkoutPhoto.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalWorkoutPhoto(
      id: serializer.fromJson<String>(json['id']),
      workoutId: serializer.fromJson<String>(json['workoutId']),
      userId: serializer.fromJson<String>(json['userId']),
      localPath: serializer.fromJson<String?>(json['localPath']),
      storagePath: serializer.fromJson<String?>(json['storagePath']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<SyncStatus>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workoutId': serializer.toJson<String>(workoutId),
      'userId': serializer.toJson<String>(userId),
      'localPath': serializer.toJson<String?>(localPath),
      'storagePath': serializer.toJson<String?>(storagePath),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<SyncStatus>(syncStatus),
    };
  }

  LocalWorkoutPhoto copyWith(
          {String? id,
          String? workoutId,
          String? userId,
          Value<String?> localPath = const Value.absent(),
          Value<String?> storagePath = const Value.absent(),
          int? sortOrder,
          DateTime? createdAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          SyncStatus? syncStatus}) =>
      LocalWorkoutPhoto(
        id: id ?? this.id,
        workoutId: workoutId ?? this.workoutId,
        userId: userId ?? this.userId,
        localPath: localPath.present ? localPath.value : this.localPath,
        storagePath: storagePath.present ? storagePath.value : this.storagePath,
        sortOrder: sortOrder ?? this.sortOrder,
        createdAt: createdAt ?? this.createdAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalWorkoutPhoto copyWithCompanion(LocalWorkoutPhotosCompanion data) {
    return LocalWorkoutPhoto(
      id: data.id.present ? data.id.value : this.id,
      workoutId: data.workoutId.present ? data.workoutId.value : this.workoutId,
      userId: data.userId.present ? data.userId.value : this.userId,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      storagePath:
          data.storagePath.present ? data.storagePath.value : this.storagePath,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalWorkoutPhoto(')
          ..write('id: $id, ')
          ..write('workoutId: $workoutId, ')
          ..write('userId: $userId, ')
          ..write('localPath: $localPath, ')
          ..write('storagePath: $storagePath, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, workoutId, userId, localPath, storagePath,
      sortOrder, createdAt, deletedAt, syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalWorkoutPhoto &&
          other.id == this.id &&
          other.workoutId == this.workoutId &&
          other.userId == this.userId &&
          other.localPath == this.localPath &&
          other.storagePath == this.storagePath &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus);
}

class LocalWorkoutPhotosCompanion extends UpdateCompanion<LocalWorkoutPhoto> {
  final Value<String> id;
  final Value<String> workoutId;
  final Value<String> userId;
  final Value<String?> localPath;
  final Value<String?> storagePath;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime?> deletedAt;
  final Value<SyncStatus> syncStatus;
  final Value<int> rowid;
  const LocalWorkoutPhotosCompanion({
    this.id = const Value.absent(),
    this.workoutId = const Value.absent(),
    this.userId = const Value.absent(),
    this.localPath = const Value.absent(),
    this.storagePath = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalWorkoutPhotosCompanion.insert({
    required String id,
    required String workoutId,
    required String userId,
    this.localPath = const Value.absent(),
    this.storagePath = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        workoutId = Value(workoutId),
        userId = Value(userId),
        createdAt = Value(createdAt);
  static Insertable<LocalWorkoutPhoto> custom({
    Expression<String>? id,
    Expression<String>? workoutId,
    Expression<String>? userId,
    Expression<String>? localPath,
    Expression<String>? storagePath,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workoutId != null) 'workout_id': workoutId,
      if (userId != null) 'user_id': userId,
      if (localPath != null) 'local_path': localPath,
      if (storagePath != null) 'storage_path': storagePath,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalWorkoutPhotosCompanion copyWith(
      {Value<String>? id,
      Value<String>? workoutId,
      Value<String>? userId,
      Value<String?>? localPath,
      Value<String?>? storagePath,
      Value<int>? sortOrder,
      Value<DateTime>? createdAt,
      Value<DateTime?>? deletedAt,
      Value<SyncStatus>? syncStatus,
      Value<int>? rowid}) {
    return LocalWorkoutPhotosCompanion(
      id: id ?? this.id,
      workoutId: workoutId ?? this.workoutId,
      userId: userId ?? this.userId,
      localPath: localPath ?? this.localPath,
      storagePath: storagePath ?? this.storagePath,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workoutId.present) {
      map['workout_id'] = Variable<String>(workoutId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (storagePath.present) {
      map['storage_path'] = Variable<String>(storagePath.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>($LocalWorkoutPhotosTable
          .$convertersyncStatus
          .toSql(syncStatus.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalWorkoutPhotosCompanion(')
          ..write('id: $id, ')
          ..write('workoutId: $workoutId, ')
          ..write('userId: $userId, ')
          ..write('localPath: $localPath, ')
          ..write('storagePath: $storagePath, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalGoalsTable extends LocalGoals
    with TableInfo<$LocalGoalsTable, LocalGoal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalGoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _goalTypeMeta =
      const VerificationMeta('goalType');
  @override
  late final GeneratedColumn<String> goalType = GeneratedColumn<String>(
      'goal_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetValueMeta =
      const VerificationMeta('targetValue');
  @override
  late final GeneratedColumn<double> targetValue = GeneratedColumn<double>(
      'target_value', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _effectiveFromMeta =
      const VerificationMeta('effectiveFrom');
  @override
  late final GeneratedColumn<DateTime> effectiveFrom =
      GeneratedColumn<DateTime>('effective_from', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>('sync_status', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('pending'))
          .withConverter<SyncStatus>($LocalGoalsTable.$convertersyncStatus);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userId,
        goalType,
        targetValue,
        effectiveFrom,
        updatedAt,
        deletedAt,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_goals';
  @override
  VerificationContext validateIntegrity(Insertable<LocalGoal> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('goal_type')) {
      context.handle(_goalTypeMeta,
          goalType.isAcceptableOrUnknown(data['goal_type']!, _goalTypeMeta));
    } else if (isInserting) {
      context.missing(_goalTypeMeta);
    }
    if (data.containsKey('target_value')) {
      context.handle(
          _targetValueMeta,
          targetValue.isAcceptableOrUnknown(
              data['target_value']!, _targetValueMeta));
    } else if (isInserting) {
      context.missing(_targetValueMeta);
    }
    if (data.containsKey('effective_from')) {
      context.handle(
          _effectiveFromMeta,
          effectiveFrom.isAcceptableOrUnknown(
              data['effective_from']!, _effectiveFromMeta));
    } else if (isInserting) {
      context.missing(_effectiveFromMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    context.handle(_syncStatusMeta, const VerificationResult.success());
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalGoal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalGoal(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      goalType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}goal_type'])!,
      targetValue: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}target_value'])!,
      effectiveFrom: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}effective_from'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: $LocalGoalsTable.$convertersyncStatus.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!),
    );
  }

  @override
  $LocalGoalsTable createAlias(String alias) {
    return $LocalGoalsTable(attachedDatabase, alias);
  }

  static TypeConverter<SyncStatus, String> $convertersyncStatus =
      const SyncStatusConverter();
}

class LocalGoal extends DataClass implements Insertable<LocalGoal> {
  final String id;
  final String userId;
  final String goalType;
  final double targetValue;
  final DateTime effectiveFrom;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final SyncStatus syncStatus;
  const LocalGoal(
      {required this.id,
      required this.userId,
      required this.goalType,
      required this.targetValue,
      required this.effectiveFrom,
      required this.updatedAt,
      this.deletedAt,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['goal_type'] = Variable<String>(goalType);
    map['target_value'] = Variable<double>(targetValue);
    map['effective_from'] = Variable<DateTime>(effectiveFrom);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    {
      map['sync_status'] = Variable<String>(
          $LocalGoalsTable.$convertersyncStatus.toSql(syncStatus));
    }
    return map;
  }

  LocalGoalsCompanion toCompanion(bool nullToAbsent) {
    return LocalGoalsCompanion(
      id: Value(id),
      userId: Value(userId),
      goalType: Value(goalType),
      targetValue: Value(targetValue),
      effectiveFrom: Value(effectiveFrom),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalGoal.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalGoal(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      goalType: serializer.fromJson<String>(json['goalType']),
      targetValue: serializer.fromJson<double>(json['targetValue']),
      effectiveFrom: serializer.fromJson<DateTime>(json['effectiveFrom']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<SyncStatus>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'goalType': serializer.toJson<String>(goalType),
      'targetValue': serializer.toJson<double>(targetValue),
      'effectiveFrom': serializer.toJson<DateTime>(effectiveFrom),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<SyncStatus>(syncStatus),
    };
  }

  LocalGoal copyWith(
          {String? id,
          String? userId,
          String? goalType,
          double? targetValue,
          DateTime? effectiveFrom,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          SyncStatus? syncStatus}) =>
      LocalGoal(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        goalType: goalType ?? this.goalType,
        targetValue: targetValue ?? this.targetValue,
        effectiveFrom: effectiveFrom ?? this.effectiveFrom,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalGoal copyWithCompanion(LocalGoalsCompanion data) {
    return LocalGoal(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      goalType: data.goalType.present ? data.goalType.value : this.goalType,
      targetValue:
          data.targetValue.present ? data.targetValue.value : this.targetValue,
      effectiveFrom: data.effectiveFrom.present
          ? data.effectiveFrom.value
          : this.effectiveFrom,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalGoal(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('goalType: $goalType, ')
          ..write('targetValue: $targetValue, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, goalType, targetValue,
      effectiveFrom, updatedAt, deletedAt, syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalGoal &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.goalType == this.goalType &&
          other.targetValue == this.targetValue &&
          other.effectiveFrom == this.effectiveFrom &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus);
}

class LocalGoalsCompanion extends UpdateCompanion<LocalGoal> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> goalType;
  final Value<double> targetValue;
  final Value<DateTime> effectiveFrom;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<SyncStatus> syncStatus;
  final Value<int> rowid;
  const LocalGoalsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.goalType = const Value.absent(),
    this.targetValue = const Value.absent(),
    this.effectiveFrom = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalGoalsCompanion.insert({
    required String id,
    required String userId,
    required String goalType,
    required double targetValue,
    required DateTime effectiveFrom,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId),
        goalType = Value(goalType),
        targetValue = Value(targetValue),
        effectiveFrom = Value(effectiveFrom),
        updatedAt = Value(updatedAt);
  static Insertable<LocalGoal> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? goalType,
    Expression<double>? targetValue,
    Expression<DateTime>? effectiveFrom,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (goalType != null) 'goal_type': goalType,
      if (targetValue != null) 'target_value': targetValue,
      if (effectiveFrom != null) 'effective_from': effectiveFrom,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalGoalsCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<String>? goalType,
      Value<double>? targetValue,
      Value<DateTime>? effectiveFrom,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<SyncStatus>? syncStatus,
      Value<int>? rowid}) {
    return LocalGoalsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      goalType: goalType ?? this.goalType,
      targetValue: targetValue ?? this.targetValue,
      effectiveFrom: effectiveFrom ?? this.effectiveFrom,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (goalType.present) {
      map['goal_type'] = Variable<String>(goalType.value);
    }
    if (targetValue.present) {
      map['target_value'] = Variable<double>(targetValue.value);
    }
    if (effectiveFrom.present) {
      map['effective_from'] = Variable<DateTime>(effectiveFrom.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
          $LocalGoalsTable.$convertersyncStatus.toSql(syncStatus.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalGoalsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('goalType: $goalType, ')
          ..write('targetValue: $targetValue, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalDailyStepsTable extends LocalDailySteps
    with TableInfo<$LocalDailyStepsTable, LocalDailyStep> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalDailyStepsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<DateTime> day = GeneratedColumn<DateTime>(
      'day', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
      'steps', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pedometer'));
  static const VerificationMeta _estimatedCaloriesMeta =
      const VerificationMeta('estimatedCalories');
  @override
  late final GeneratedColumn<double> estimatedCalories =
      GeneratedColumn<double>('estimated_calories', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _estimatedDistanceMetersMeta =
      const VerificationMeta('estimatedDistanceMeters');
  @override
  late final GeneratedColumn<double> estimatedDistanceMeters =
      GeneratedColumn<double>('estimated_distance_meters', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>('sync_status', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('pending'))
          .withConverter<SyncStatus>(
              $LocalDailyStepsTable.$convertersyncStatus);
  @override
  List<GeneratedColumn> get $columns => [
        userId,
        day,
        steps,
        source,
        estimatedCalories,
        estimatedDistanceMeters,
        updatedAt,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_daily_steps';
  @override
  VerificationContext validateIntegrity(Insertable<LocalDailyStep> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('day')) {
      context.handle(
          _dayMeta, day.isAcceptableOrUnknown(data['day']!, _dayMeta));
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('steps')) {
      context.handle(
          _stepsMeta, steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta));
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    }
    if (data.containsKey('estimated_calories')) {
      context.handle(
          _estimatedCaloriesMeta,
          estimatedCalories.isAcceptableOrUnknown(
              data['estimated_calories']!, _estimatedCaloriesMeta));
    }
    if (data.containsKey('estimated_distance_meters')) {
      context.handle(
          _estimatedDistanceMetersMeta,
          estimatedDistanceMeters.isAcceptableOrUnknown(
              data['estimated_distance_meters']!,
              _estimatedDistanceMetersMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    context.handle(_syncStatusMeta, const VerificationResult.success());
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, day};
  @override
  LocalDailyStep map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalDailyStep(
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      day: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}day'])!,
      steps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}steps'])!,
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
      estimatedCalories: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}estimated_calories']),
      estimatedDistanceMeters: attachedDatabase.typeMapping.read(
          DriftSqlType.double,
          data['${effectivePrefix}estimated_distance_meters']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      syncStatus: $LocalDailyStepsTable.$convertersyncStatus.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}sync_status'])!),
    );
  }

  @override
  $LocalDailyStepsTable createAlias(String alias) {
    return $LocalDailyStepsTable(attachedDatabase, alias);
  }

  static TypeConverter<SyncStatus, String> $convertersyncStatus =
      const SyncStatusConverter();
}

class LocalDailyStep extends DataClass implements Insertable<LocalDailyStep> {
  final String userId;
  final DateTime day;
  final int steps;
  final String source;
  final double? estimatedCalories;
  final double? estimatedDistanceMeters;
  final DateTime updatedAt;
  final SyncStatus syncStatus;
  const LocalDailyStep(
      {required this.userId,
      required this.day,
      required this.steps,
      required this.source,
      this.estimatedCalories,
      this.estimatedDistanceMeters,
      required this.updatedAt,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['day'] = Variable<DateTime>(day);
    map['steps'] = Variable<int>(steps);
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || estimatedCalories != null) {
      map['estimated_calories'] = Variable<double>(estimatedCalories);
    }
    if (!nullToAbsent || estimatedDistanceMeters != null) {
      map['estimated_distance_meters'] =
          Variable<double>(estimatedDistanceMeters);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    {
      map['sync_status'] = Variable<String>(
          $LocalDailyStepsTable.$convertersyncStatus.toSql(syncStatus));
    }
    return map;
  }

  LocalDailyStepsCompanion toCompanion(bool nullToAbsent) {
    return LocalDailyStepsCompanion(
      userId: Value(userId),
      day: Value(day),
      steps: Value(steps),
      source: Value(source),
      estimatedCalories: estimatedCalories == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedCalories),
      estimatedDistanceMeters: estimatedDistanceMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedDistanceMeters),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalDailyStep.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalDailyStep(
      userId: serializer.fromJson<String>(json['userId']),
      day: serializer.fromJson<DateTime>(json['day']),
      steps: serializer.fromJson<int>(json['steps']),
      source: serializer.fromJson<String>(json['source']),
      estimatedCalories:
          serializer.fromJson<double?>(json['estimatedCalories']),
      estimatedDistanceMeters:
          serializer.fromJson<double?>(json['estimatedDistanceMeters']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<SyncStatus>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'day': serializer.toJson<DateTime>(day),
      'steps': serializer.toJson<int>(steps),
      'source': serializer.toJson<String>(source),
      'estimatedCalories': serializer.toJson<double?>(estimatedCalories),
      'estimatedDistanceMeters':
          serializer.toJson<double?>(estimatedDistanceMeters),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<SyncStatus>(syncStatus),
    };
  }

  LocalDailyStep copyWith(
          {String? userId,
          DateTime? day,
          int? steps,
          String? source,
          Value<double?> estimatedCalories = const Value.absent(),
          Value<double?> estimatedDistanceMeters = const Value.absent(),
          DateTime? updatedAt,
          SyncStatus? syncStatus}) =>
      LocalDailyStep(
        userId: userId ?? this.userId,
        day: day ?? this.day,
        steps: steps ?? this.steps,
        source: source ?? this.source,
        estimatedCalories: estimatedCalories.present
            ? estimatedCalories.value
            : this.estimatedCalories,
        estimatedDistanceMeters: estimatedDistanceMeters.present
            ? estimatedDistanceMeters.value
            : this.estimatedDistanceMeters,
        updatedAt: updatedAt ?? this.updatedAt,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalDailyStep copyWithCompanion(LocalDailyStepsCompanion data) {
    return LocalDailyStep(
      userId: data.userId.present ? data.userId.value : this.userId,
      day: data.day.present ? data.day.value : this.day,
      steps: data.steps.present ? data.steps.value : this.steps,
      source: data.source.present ? data.source.value : this.source,
      estimatedCalories: data.estimatedCalories.present
          ? data.estimatedCalories.value
          : this.estimatedCalories,
      estimatedDistanceMeters: data.estimatedDistanceMeters.present
          ? data.estimatedDistanceMeters.value
          : this.estimatedDistanceMeters,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalDailyStep(')
          ..write('userId: $userId, ')
          ..write('day: $day, ')
          ..write('steps: $steps, ')
          ..write('source: $source, ')
          ..write('estimatedCalories: $estimatedCalories, ')
          ..write('estimatedDistanceMeters: $estimatedDistanceMeters, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(userId, day, steps, source, estimatedCalories,
      estimatedDistanceMeters, updatedAt, syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalDailyStep &&
          other.userId == this.userId &&
          other.day == this.day &&
          other.steps == this.steps &&
          other.source == this.source &&
          other.estimatedCalories == this.estimatedCalories &&
          other.estimatedDistanceMeters == this.estimatedDistanceMeters &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus);
}

class LocalDailyStepsCompanion extends UpdateCompanion<LocalDailyStep> {
  final Value<String> userId;
  final Value<DateTime> day;
  final Value<int> steps;
  final Value<String> source;
  final Value<double?> estimatedCalories;
  final Value<double?> estimatedDistanceMeters;
  final Value<DateTime> updatedAt;
  final Value<SyncStatus> syncStatus;
  final Value<int> rowid;
  const LocalDailyStepsCompanion({
    this.userId = const Value.absent(),
    this.day = const Value.absent(),
    this.steps = const Value.absent(),
    this.source = const Value.absent(),
    this.estimatedCalories = const Value.absent(),
    this.estimatedDistanceMeters = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalDailyStepsCompanion.insert({
    required String userId,
    required DateTime day,
    this.steps = const Value.absent(),
    this.source = const Value.absent(),
    this.estimatedCalories = const Value.absent(),
    this.estimatedDistanceMeters = const Value.absent(),
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : userId = Value(userId),
        day = Value(day),
        updatedAt = Value(updatedAt);
  static Insertable<LocalDailyStep> custom({
    Expression<String>? userId,
    Expression<DateTime>? day,
    Expression<int>? steps,
    Expression<String>? source,
    Expression<double>? estimatedCalories,
    Expression<double>? estimatedDistanceMeters,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (day != null) 'day': day,
      if (steps != null) 'steps': steps,
      if (source != null) 'source': source,
      if (estimatedCalories != null) 'estimated_calories': estimatedCalories,
      if (estimatedDistanceMeters != null)
        'estimated_distance_meters': estimatedDistanceMeters,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalDailyStepsCompanion copyWith(
      {Value<String>? userId,
      Value<DateTime>? day,
      Value<int>? steps,
      Value<String>? source,
      Value<double?>? estimatedCalories,
      Value<double?>? estimatedDistanceMeters,
      Value<DateTime>? updatedAt,
      Value<SyncStatus>? syncStatus,
      Value<int>? rowid}) {
    return LocalDailyStepsCompanion(
      userId: userId ?? this.userId,
      day: day ?? this.day,
      steps: steps ?? this.steps,
      source: source ?? this.source,
      estimatedCalories: estimatedCalories ?? this.estimatedCalories,
      estimatedDistanceMeters:
          estimatedDistanceMeters ?? this.estimatedDistanceMeters,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (day.present) {
      map['day'] = Variable<DateTime>(day.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (estimatedCalories.present) {
      map['estimated_calories'] = Variable<double>(estimatedCalories.value);
    }
    if (estimatedDistanceMeters.present) {
      map['estimated_distance_meters'] =
          Variable<double>(estimatedDistanceMeters.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
          $LocalDailyStepsTable.$convertersyncStatus.toSql(syncStatus.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalDailyStepsCompanion(')
          ..write('userId: $userId, ')
          ..write('day: $day, ')
          ..write('steps: $steps, ')
          ..write('source: $source, ')
          ..write('estimatedCalories: $estimatedCalories, ')
          ..write('estimatedDistanceMeters: $estimatedDistanceMeters, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueEntriesTable extends SyncQueueEntries
    with TableInfo<$SyncQueueEntriesTable, SyncQueueEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _entityTableMeta =
      const VerificationMeta('entityTable');
  @override
  late final GeneratedColumn<String> entityTable = GeneratedColumn<String>(
      'entity_table', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityIdMeta =
      const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
      'entity_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _operationMeta =
      const VerificationMeta('operation');
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
      'operation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _queuedAtMeta =
      const VerificationMeta('queuedAt');
  @override
  late final GeneratedColumn<DateTime> queuedAt = GeneratedColumn<DateTime>(
      'queued_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _retryCountMeta =
      const VerificationMeta('retryCount');
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
      'retry_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, entityTable, entityId, operation, queuedAt, retryCount, lastError];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue_entries';
  @override
  VerificationContext validateIntegrity(Insertable<SyncQueueEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_table')) {
      context.handle(
          _entityTableMeta,
          entityTable.isAcceptableOrUnknown(
              data['entity_table']!, _entityTableMeta));
    } else if (isInserting) {
      context.missing(_entityTableMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta,
          entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(_operationMeta,
          operation.isAcceptableOrUnknown(data['operation']!, _operationMeta));
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('queued_at')) {
      context.handle(_queuedAtMeta,
          queuedAt.isAcceptableOrUnknown(data['queued_at']!, _queuedAtMeta));
    } else if (isInserting) {
      context.missing(_queuedAtMeta);
    }
    if (data.containsKey('retry_count')) {
      context.handle(
          _retryCountMeta,
          retryCount.isAcceptableOrUnknown(
              data['retry_count']!, _retryCountMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      entityTable: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_table'])!,
      entityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      operation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation'])!,
      queuedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}queued_at'])!,
      retryCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}retry_count'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
    );
  }

  @override
  $SyncQueueEntriesTable createAlias(String alias) {
    return $SyncQueueEntriesTable(attachedDatabase, alias);
  }
}

class SyncQueueEntry extends DataClass implements Insertable<SyncQueueEntry> {
  final int id;
  final String entityTable;
  final String entityId;
  final String operation;
  final DateTime queuedAt;
  final int retryCount;
  final String? lastError;
  const SyncQueueEntry(
      {required this.id,
      required this.entityTable,
      required this.entityId,
      required this.operation,
      required this.queuedAt,
      required this.retryCount,
      this.lastError});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entity_table'] = Variable<String>(entityTable);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['queued_at'] = Variable<DateTime>(queuedAt);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  SyncQueueEntriesCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueEntriesCompanion(
      id: Value(id),
      entityTable: Value(entityTable),
      entityId: Value(entityId),
      operation: Value(operation),
      queuedAt: Value(queuedAt),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory SyncQueueEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueEntry(
      id: serializer.fromJson<int>(json['id']),
      entityTable: serializer.fromJson<String>(json['entityTable']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      queuedAt: serializer.fromJson<DateTime>(json['queuedAt']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityTable': serializer.toJson<String>(entityTable),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'queuedAt': serializer.toJson<DateTime>(queuedAt),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  SyncQueueEntry copyWith(
          {int? id,
          String? entityTable,
          String? entityId,
          String? operation,
          DateTime? queuedAt,
          int? retryCount,
          Value<String?> lastError = const Value.absent()}) =>
      SyncQueueEntry(
        id: id ?? this.id,
        entityTable: entityTable ?? this.entityTable,
        entityId: entityId ?? this.entityId,
        operation: operation ?? this.operation,
        queuedAt: queuedAt ?? this.queuedAt,
        retryCount: retryCount ?? this.retryCount,
        lastError: lastError.present ? lastError.value : this.lastError,
      );
  SyncQueueEntry copyWithCompanion(SyncQueueEntriesCompanion data) {
    return SyncQueueEntry(
      id: data.id.present ? data.id.value : this.id,
      entityTable:
          data.entityTable.present ? data.entityTable.value : this.entityTable,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      queuedAt: data.queuedAt.present ? data.queuedAt.value : this.queuedAt,
      retryCount:
          data.retryCount.present ? data.retryCount.value : this.retryCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueEntry(')
          ..write('id: $id, ')
          ..write('entityTable: $entityTable, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, entityTable, entityId, operation, queuedAt, retryCount, lastError);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueEntry &&
          other.id == this.id &&
          other.entityTable == this.entityTable &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.queuedAt == this.queuedAt &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError);
}

class SyncQueueEntriesCompanion extends UpdateCompanion<SyncQueueEntry> {
  final Value<int> id;
  final Value<String> entityTable;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<DateTime> queuedAt;
  final Value<int> retryCount;
  final Value<String?> lastError;
  const SyncQueueEntriesCompanion({
    this.id = const Value.absent(),
    this.entityTable = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.queuedAt = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
  });
  SyncQueueEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String entityTable,
    required String entityId,
    required String operation,
    required DateTime queuedAt,
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
  })  : entityTable = Value(entityTable),
        entityId = Value(entityId),
        operation = Value(operation),
        queuedAt = Value(queuedAt);
  static Insertable<SyncQueueEntry> custom({
    Expression<int>? id,
    Expression<String>? entityTable,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<DateTime>? queuedAt,
    Expression<int>? retryCount,
    Expression<String>? lastError,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityTable != null) 'entity_table': entityTable,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (queuedAt != null) 'queued_at': queuedAt,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
    });
  }

  SyncQueueEntriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? entityTable,
      Value<String>? entityId,
      Value<String>? operation,
      Value<DateTime>? queuedAt,
      Value<int>? retryCount,
      Value<String?>? lastError}) {
    return SyncQueueEntriesCompanion(
      id: id ?? this.id,
      entityTable: entityTable ?? this.entityTable,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      queuedAt: queuedAt ?? this.queuedAt,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityTable.present) {
      map['entity_table'] = Variable<String>(entityTable.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (queuedAt.present) {
      map['queued_at'] = Variable<DateTime>(queuedAt.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueEntriesCompanion(')
          ..write('id: $id, ')
          ..write('entityTable: $entityTable, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LocalProfilesTable localProfiles = $LocalProfilesTable(this);
  late final $LocalWorkoutTypesTable localWorkoutTypes =
      $LocalWorkoutTypesTable(this);
  late final $LocalWorkoutsTable localWorkouts = $LocalWorkoutsTable(this);
  late final $LocalRoutePointsTable localRoutePoints =
      $LocalRoutePointsTable(this);
  late final $LocalWorkoutPhotosTable localWorkoutPhotos =
      $LocalWorkoutPhotosTable(this);
  late final $LocalGoalsTable localGoals = $LocalGoalsTable(this);
  late final $LocalDailyStepsTable localDailySteps =
      $LocalDailyStepsTable(this);
  late final $SyncQueueEntriesTable syncQueueEntries =
      $SyncQueueEntriesTable(this);
  late final ProfileDao profileDao = ProfileDao(this as AppDatabase);
  late final WorkoutDao workoutDao = WorkoutDao(this as AppDatabase);
  late final SyncQueueDao syncQueueDao = SyncQueueDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        localProfiles,
        localWorkoutTypes,
        localWorkouts,
        localRoutePoints,
        localWorkoutPhotos,
        localGoals,
        localDailySteps,
        syncQueueEntries
      ];
}

typedef $$LocalProfilesTableCreateCompanionBuilder = LocalProfilesCompanion
    Function({
  required String id,
  Value<String?> displayName,
  Value<String?> avatarUrl,
  Value<double?> weightKg,
  Value<String> units,
  Value<String> theme,
  Value<String> language,
  required DateTime updatedAt,
  Value<SyncStatus> syncStatus,
  Value<int> rowid,
});
typedef $$LocalProfilesTableUpdateCompanionBuilder = LocalProfilesCompanion
    Function({
  Value<String> id,
  Value<String?> displayName,
  Value<String?> avatarUrl,
  Value<double?> weightKg,
  Value<String> units,
  Value<String> theme,
  Value<String> language,
  Value<DateTime> updatedAt,
  Value<SyncStatus> syncStatus,
  Value<int> rowid,
});

class $$LocalProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalProfilesTable> {
  $$LocalProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get avatarUrl => $composableBuilder(
      column: $table.avatarUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get weightKg => $composableBuilder(
      column: $table.weightKg, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get units => $composableBuilder(
      column: $table.units, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get theme => $composableBuilder(
      column: $table.theme, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get language => $composableBuilder(
      column: $table.language, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
      get syncStatus => $composableBuilder(
          column: $table.syncStatus,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$LocalProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalProfilesTable> {
  $$LocalProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get avatarUrl => $composableBuilder(
      column: $table.avatarUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get weightKg => $composableBuilder(
      column: $table.weightKg, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get units => $composableBuilder(
      column: $table.units, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get theme => $composableBuilder(
      column: $table.theme, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get language => $composableBuilder(
      column: $table.language, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalProfilesTable> {
  $$LocalProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => column);

  GeneratedColumn<String> get avatarUrl =>
      $composableBuilder(column: $table.avatarUrl, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<String> get units =>
      $composableBuilder(column: $table.units, builder: (column) => column);

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
          column: $table.syncStatus, builder: (column) => column);
}

class $$LocalProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalProfilesTable,
    LocalProfile,
    $$LocalProfilesTableFilterComposer,
    $$LocalProfilesTableOrderingComposer,
    $$LocalProfilesTableAnnotationComposer,
    $$LocalProfilesTableCreateCompanionBuilder,
    $$LocalProfilesTableUpdateCompanionBuilder,
    (
      LocalProfile,
      BaseReferences<_$AppDatabase, $LocalProfilesTable, LocalProfile>
    ),
    LocalProfile,
    PrefetchHooks Function()> {
  $$LocalProfilesTableTableManager(_$AppDatabase db, $LocalProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> displayName = const Value.absent(),
            Value<String?> avatarUrl = const Value.absent(),
            Value<double?> weightKg = const Value.absent(),
            Value<String> units = const Value.absent(),
            Value<String> theme = const Value.absent(),
            Value<String> language = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<SyncStatus> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalProfilesCompanion(
            id: id,
            displayName: displayName,
            avatarUrl: avatarUrl,
            weightKg: weightKg,
            units: units,
            theme: theme,
            language: language,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> displayName = const Value.absent(),
            Value<String?> avatarUrl = const Value.absent(),
            Value<double?> weightKg = const Value.absent(),
            Value<String> units = const Value.absent(),
            Value<String> theme = const Value.absent(),
            Value<String> language = const Value.absent(),
            required DateTime updatedAt,
            Value<SyncStatus> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalProfilesCompanion.insert(
            id: id,
            displayName: displayName,
            avatarUrl: avatarUrl,
            weightKg: weightKg,
            units: units,
            theme: theme,
            language: language,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalProfilesTable,
    LocalProfile,
    $$LocalProfilesTableFilterComposer,
    $$LocalProfilesTableOrderingComposer,
    $$LocalProfilesTableAnnotationComposer,
    $$LocalProfilesTableCreateCompanionBuilder,
    $$LocalProfilesTableUpdateCompanionBuilder,
    (
      LocalProfile,
      BaseReferences<_$AppDatabase, $LocalProfilesTable, LocalProfile>
    ),
    LocalProfile,
    PrefetchHooks Function()>;
typedef $$LocalWorkoutTypesTableCreateCompanionBuilder
    = LocalWorkoutTypesCompanion Function({
  required String id,
  required String label,
  required double metValue,
  Value<bool> supportsGps,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$LocalWorkoutTypesTableUpdateCompanionBuilder
    = LocalWorkoutTypesCompanion Function({
  Value<String> id,
  Value<String> label,
  Value<double> metValue,
  Value<bool> supportsGps,
  Value<int> sortOrder,
  Value<int> rowid,
});

class $$LocalWorkoutTypesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalWorkoutTypesTable> {
  $$LocalWorkoutTypesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get label => $composableBuilder(
      column: $table.label, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get metValue => $composableBuilder(
      column: $table.metValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get supportsGps => $composableBuilder(
      column: $table.supportsGps, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));
}

class $$LocalWorkoutTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalWorkoutTypesTable> {
  $$LocalWorkoutTypesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get label => $composableBuilder(
      column: $table.label, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get metValue => $composableBuilder(
      column: $table.metValue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get supportsGps => $composableBuilder(
      column: $table.supportsGps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));
}

class $$LocalWorkoutTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalWorkoutTypesTable> {
  $$LocalWorkoutTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<double> get metValue =>
      $composableBuilder(column: $table.metValue, builder: (column) => column);

  GeneratedColumn<bool> get supportsGps => $composableBuilder(
      column: $table.supportsGps, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$LocalWorkoutTypesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalWorkoutTypesTable,
    LocalWorkoutType,
    $$LocalWorkoutTypesTableFilterComposer,
    $$LocalWorkoutTypesTableOrderingComposer,
    $$LocalWorkoutTypesTableAnnotationComposer,
    $$LocalWorkoutTypesTableCreateCompanionBuilder,
    $$LocalWorkoutTypesTableUpdateCompanionBuilder,
    (
      LocalWorkoutType,
      BaseReferences<_$AppDatabase, $LocalWorkoutTypesTable, LocalWorkoutType>
    ),
    LocalWorkoutType,
    PrefetchHooks Function()> {
  $$LocalWorkoutTypesTableTableManager(
      _$AppDatabase db, $LocalWorkoutTypesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalWorkoutTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalWorkoutTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalWorkoutTypesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> label = const Value.absent(),
            Value<double> metValue = const Value.absent(),
            Value<bool> supportsGps = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalWorkoutTypesCompanion(
            id: id,
            label: label,
            metValue: metValue,
            supportsGps: supportsGps,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String label,
            required double metValue,
            Value<bool> supportsGps = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalWorkoutTypesCompanion.insert(
            id: id,
            label: label,
            metValue: metValue,
            supportsGps: supportsGps,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalWorkoutTypesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalWorkoutTypesTable,
    LocalWorkoutType,
    $$LocalWorkoutTypesTableFilterComposer,
    $$LocalWorkoutTypesTableOrderingComposer,
    $$LocalWorkoutTypesTableAnnotationComposer,
    $$LocalWorkoutTypesTableCreateCompanionBuilder,
    $$LocalWorkoutTypesTableUpdateCompanionBuilder,
    (
      LocalWorkoutType,
      BaseReferences<_$AppDatabase, $LocalWorkoutTypesTable, LocalWorkoutType>
    ),
    LocalWorkoutType,
    PrefetchHooks Function()>;
typedef $$LocalWorkoutsTableCreateCompanionBuilder = LocalWorkoutsCompanion
    Function({
  required String id,
  required String userId,
  required String workoutTypeId,
  Value<String?> name,
  Value<String?> notes,
  Value<bool> isFavorite,
  Value<String> status,
  required DateTime startedAt,
  Value<DateTime?> endedAt,
  Value<int?> durationSeconds,
  Value<double?> distanceMeters,
  Value<double?> calories,
  Value<double?> avgSpeedMps,
  Value<double?> avgPaceSecondsPerKm,
  Value<double?> elevationGainMeters,
  Value<bool> hasRoute,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<SyncStatus> syncStatus,
  Value<int> rowid,
});
typedef $$LocalWorkoutsTableUpdateCompanionBuilder = LocalWorkoutsCompanion
    Function({
  Value<String> id,
  Value<String> userId,
  Value<String> workoutTypeId,
  Value<String?> name,
  Value<String?> notes,
  Value<bool> isFavorite,
  Value<String> status,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<int?> durationSeconds,
  Value<double?> distanceMeters,
  Value<double?> calories,
  Value<double?> avgSpeedMps,
  Value<double?> avgPaceSecondsPerKm,
  Value<double?> elevationGainMeters,
  Value<bool> hasRoute,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<SyncStatus> syncStatus,
  Value<int> rowid,
});

class $$LocalWorkoutsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalWorkoutsTable> {
  $$LocalWorkoutsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workoutTypeId => $composableBuilder(
      column: $table.workoutTypeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get calories => $composableBuilder(
      column: $table.calories, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get avgSpeedMps => $composableBuilder(
      column: $table.avgSpeedMps, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get avgPaceSecondsPerKm => $composableBuilder(
      column: $table.avgPaceSecondsPerKm,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get elevationGainMeters => $composableBuilder(
      column: $table.elevationGainMeters,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get hasRoute => $composableBuilder(
      column: $table.hasRoute, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
      get syncStatus => $composableBuilder(
          column: $table.syncStatus,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$LocalWorkoutsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalWorkoutsTable> {
  $$LocalWorkoutsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workoutTypeId => $composableBuilder(
      column: $table.workoutTypeId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get calories => $composableBuilder(
      column: $table.calories, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get avgSpeedMps => $composableBuilder(
      column: $table.avgSpeedMps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get avgPaceSecondsPerKm => $composableBuilder(
      column: $table.avgPaceSecondsPerKm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get elevationGainMeters => $composableBuilder(
      column: $table.elevationGainMeters,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get hasRoute => $composableBuilder(
      column: $table.hasRoute, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalWorkoutsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalWorkoutsTable> {
  $$LocalWorkoutsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get workoutTypeId => $composableBuilder(
      column: $table.workoutTypeId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds, builder: (column) => column);

  GeneratedColumn<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters, builder: (column) => column);

  GeneratedColumn<double> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => column);

  GeneratedColumn<double> get avgSpeedMps => $composableBuilder(
      column: $table.avgSpeedMps, builder: (column) => column);

  GeneratedColumn<double> get avgPaceSecondsPerKm => $composableBuilder(
      column: $table.avgPaceSecondsPerKm, builder: (column) => column);

  GeneratedColumn<double> get elevationGainMeters => $composableBuilder(
      column: $table.elevationGainMeters, builder: (column) => column);

  GeneratedColumn<bool> get hasRoute =>
      $composableBuilder(column: $table.hasRoute, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
          column: $table.syncStatus, builder: (column) => column);
}

class $$LocalWorkoutsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalWorkoutsTable,
    LocalWorkout,
    $$LocalWorkoutsTableFilterComposer,
    $$LocalWorkoutsTableOrderingComposer,
    $$LocalWorkoutsTableAnnotationComposer,
    $$LocalWorkoutsTableCreateCompanionBuilder,
    $$LocalWorkoutsTableUpdateCompanionBuilder,
    (
      LocalWorkout,
      BaseReferences<_$AppDatabase, $LocalWorkoutsTable, LocalWorkout>
    ),
    LocalWorkout,
    PrefetchHooks Function()> {
  $$LocalWorkoutsTableTableManager(_$AppDatabase db, $LocalWorkoutsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalWorkoutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalWorkoutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalWorkoutsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> workoutTypeId = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isFavorite = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> startedAt = const Value.absent(),
            Value<DateTime?> endedAt = const Value.absent(),
            Value<int?> durationSeconds = const Value.absent(),
            Value<double?> distanceMeters = const Value.absent(),
            Value<double?> calories = const Value.absent(),
            Value<double?> avgSpeedMps = const Value.absent(),
            Value<double?> avgPaceSecondsPerKm = const Value.absent(),
            Value<double?> elevationGainMeters = const Value.absent(),
            Value<bool> hasRoute = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<SyncStatus> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalWorkoutsCompanion(
            id: id,
            userId: userId,
            workoutTypeId: workoutTypeId,
            name: name,
            notes: notes,
            isFavorite: isFavorite,
            status: status,
            startedAt: startedAt,
            endedAt: endedAt,
            durationSeconds: durationSeconds,
            distanceMeters: distanceMeters,
            calories: calories,
            avgSpeedMps: avgSpeedMps,
            avgPaceSecondsPerKm: avgPaceSecondsPerKm,
            elevationGainMeters: elevationGainMeters,
            hasRoute: hasRoute,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            required String workoutTypeId,
            Value<String?> name = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isFavorite = const Value.absent(),
            Value<String> status = const Value.absent(),
            required DateTime startedAt,
            Value<DateTime?> endedAt = const Value.absent(),
            Value<int?> durationSeconds = const Value.absent(),
            Value<double?> distanceMeters = const Value.absent(),
            Value<double?> calories = const Value.absent(),
            Value<double?> avgSpeedMps = const Value.absent(),
            Value<double?> avgPaceSecondsPerKm = const Value.absent(),
            Value<double?> elevationGainMeters = const Value.absent(),
            Value<bool> hasRoute = const Value.absent(),
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<SyncStatus> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalWorkoutsCompanion.insert(
            id: id,
            userId: userId,
            workoutTypeId: workoutTypeId,
            name: name,
            notes: notes,
            isFavorite: isFavorite,
            status: status,
            startedAt: startedAt,
            endedAt: endedAt,
            durationSeconds: durationSeconds,
            distanceMeters: distanceMeters,
            calories: calories,
            avgSpeedMps: avgSpeedMps,
            avgPaceSecondsPerKm: avgPaceSecondsPerKm,
            elevationGainMeters: elevationGainMeters,
            hasRoute: hasRoute,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalWorkoutsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalWorkoutsTable,
    LocalWorkout,
    $$LocalWorkoutsTableFilterComposer,
    $$LocalWorkoutsTableOrderingComposer,
    $$LocalWorkoutsTableAnnotationComposer,
    $$LocalWorkoutsTableCreateCompanionBuilder,
    $$LocalWorkoutsTableUpdateCompanionBuilder,
    (
      LocalWorkout,
      BaseReferences<_$AppDatabase, $LocalWorkoutsTable, LocalWorkout>
    ),
    LocalWorkout,
    PrefetchHooks Function()>;
typedef $$LocalRoutePointsTableCreateCompanionBuilder
    = LocalRoutePointsCompanion Function({
  Value<int> localId,
  required String workoutId,
  required String userId,
  required int sequenceIndex,
  required DateTime recordedAt,
  required double latitude,
  required double longitude,
  Value<double?> altitudeMeters,
  Value<double?> accuracyMeters,
  Value<double?> speedMps,
  Value<SyncStatus> syncStatus,
});
typedef $$LocalRoutePointsTableUpdateCompanionBuilder
    = LocalRoutePointsCompanion Function({
  Value<int> localId,
  Value<String> workoutId,
  Value<String> userId,
  Value<int> sequenceIndex,
  Value<DateTime> recordedAt,
  Value<double> latitude,
  Value<double> longitude,
  Value<double?> altitudeMeters,
  Value<double?> accuracyMeters,
  Value<double?> speedMps,
  Value<SyncStatus> syncStatus,
});

class $$LocalRoutePointsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalRoutePointsTable> {
  $$LocalRoutePointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workoutId => $composableBuilder(
      column: $table.workoutId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sequenceIndex => $composableBuilder(
      column: $table.sequenceIndex, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get altitudeMeters => $composableBuilder(
      column: $table.altitudeMeters,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get accuracyMeters => $composableBuilder(
      column: $table.accuracyMeters,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get speedMps => $composableBuilder(
      column: $table.speedMps, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
      get syncStatus => $composableBuilder(
          column: $table.syncStatus,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$LocalRoutePointsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalRoutePointsTable> {
  $$LocalRoutePointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workoutId => $composableBuilder(
      column: $table.workoutId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sequenceIndex => $composableBuilder(
      column: $table.sequenceIndex,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get altitudeMeters => $composableBuilder(
      column: $table.altitudeMeters,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get accuracyMeters => $composableBuilder(
      column: $table.accuracyMeters,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get speedMps => $composableBuilder(
      column: $table.speedMps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalRoutePointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalRoutePointsTable> {
  $$LocalRoutePointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get workoutId =>
      $composableBuilder(column: $table.workoutId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get sequenceIndex => $composableBuilder(
      column: $table.sequenceIndex, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get altitudeMeters => $composableBuilder(
      column: $table.altitudeMeters, builder: (column) => column);

  GeneratedColumn<double> get accuracyMeters => $composableBuilder(
      column: $table.accuracyMeters, builder: (column) => column);

  GeneratedColumn<double> get speedMps =>
      $composableBuilder(column: $table.speedMps, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
          column: $table.syncStatus, builder: (column) => column);
}

class $$LocalRoutePointsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalRoutePointsTable,
    LocalRoutePoint,
    $$LocalRoutePointsTableFilterComposer,
    $$LocalRoutePointsTableOrderingComposer,
    $$LocalRoutePointsTableAnnotationComposer,
    $$LocalRoutePointsTableCreateCompanionBuilder,
    $$LocalRoutePointsTableUpdateCompanionBuilder,
    (
      LocalRoutePoint,
      BaseReferences<_$AppDatabase, $LocalRoutePointsTable, LocalRoutePoint>
    ),
    LocalRoutePoint,
    PrefetchHooks Function()> {
  $$LocalRoutePointsTableTableManager(
      _$AppDatabase db, $LocalRoutePointsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalRoutePointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalRoutePointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalRoutePointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> workoutId = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<int> sequenceIndex = const Value.absent(),
            Value<DateTime> recordedAt = const Value.absent(),
            Value<double> latitude = const Value.absent(),
            Value<double> longitude = const Value.absent(),
            Value<double?> altitudeMeters = const Value.absent(),
            Value<double?> accuracyMeters = const Value.absent(),
            Value<double?> speedMps = const Value.absent(),
            Value<SyncStatus> syncStatus = const Value.absent(),
          }) =>
              LocalRoutePointsCompanion(
            localId: localId,
            workoutId: workoutId,
            userId: userId,
            sequenceIndex: sequenceIndex,
            recordedAt: recordedAt,
            latitude: latitude,
            longitude: longitude,
            altitudeMeters: altitudeMeters,
            accuracyMeters: accuracyMeters,
            speedMps: speedMps,
            syncStatus: syncStatus,
          ),
          createCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            required String workoutId,
            required String userId,
            required int sequenceIndex,
            required DateTime recordedAt,
            required double latitude,
            required double longitude,
            Value<double?> altitudeMeters = const Value.absent(),
            Value<double?> accuracyMeters = const Value.absent(),
            Value<double?> speedMps = const Value.absent(),
            Value<SyncStatus> syncStatus = const Value.absent(),
          }) =>
              LocalRoutePointsCompanion.insert(
            localId: localId,
            workoutId: workoutId,
            userId: userId,
            sequenceIndex: sequenceIndex,
            recordedAt: recordedAt,
            latitude: latitude,
            longitude: longitude,
            altitudeMeters: altitudeMeters,
            accuracyMeters: accuracyMeters,
            speedMps: speedMps,
            syncStatus: syncStatus,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalRoutePointsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalRoutePointsTable,
    LocalRoutePoint,
    $$LocalRoutePointsTableFilterComposer,
    $$LocalRoutePointsTableOrderingComposer,
    $$LocalRoutePointsTableAnnotationComposer,
    $$LocalRoutePointsTableCreateCompanionBuilder,
    $$LocalRoutePointsTableUpdateCompanionBuilder,
    (
      LocalRoutePoint,
      BaseReferences<_$AppDatabase, $LocalRoutePointsTable, LocalRoutePoint>
    ),
    LocalRoutePoint,
    PrefetchHooks Function()>;
typedef $$LocalWorkoutPhotosTableCreateCompanionBuilder
    = LocalWorkoutPhotosCompanion Function({
  required String id,
  required String workoutId,
  required String userId,
  Value<String?> localPath,
  Value<String?> storagePath,
  Value<int> sortOrder,
  required DateTime createdAt,
  Value<DateTime?> deletedAt,
  Value<SyncStatus> syncStatus,
  Value<int> rowid,
});
typedef $$LocalWorkoutPhotosTableUpdateCompanionBuilder
    = LocalWorkoutPhotosCompanion Function({
  Value<String> id,
  Value<String> workoutId,
  Value<String> userId,
  Value<String?> localPath,
  Value<String?> storagePath,
  Value<int> sortOrder,
  Value<DateTime> createdAt,
  Value<DateTime?> deletedAt,
  Value<SyncStatus> syncStatus,
  Value<int> rowid,
});

class $$LocalWorkoutPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $LocalWorkoutPhotosTable> {
  $$LocalWorkoutPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workoutId => $composableBuilder(
      column: $table.workoutId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get storagePath => $composableBuilder(
      column: $table.storagePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
      get syncStatus => $composableBuilder(
          column: $table.syncStatus,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$LocalWorkoutPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalWorkoutPhotosTable> {
  $$LocalWorkoutPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workoutId => $composableBuilder(
      column: $table.workoutId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get storagePath => $composableBuilder(
      column: $table.storagePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalWorkoutPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalWorkoutPhotosTable> {
  $$LocalWorkoutPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workoutId =>
      $composableBuilder(column: $table.workoutId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get storagePath => $composableBuilder(
      column: $table.storagePath, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
          column: $table.syncStatus, builder: (column) => column);
}

class $$LocalWorkoutPhotosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalWorkoutPhotosTable,
    LocalWorkoutPhoto,
    $$LocalWorkoutPhotosTableFilterComposer,
    $$LocalWorkoutPhotosTableOrderingComposer,
    $$LocalWorkoutPhotosTableAnnotationComposer,
    $$LocalWorkoutPhotosTableCreateCompanionBuilder,
    $$LocalWorkoutPhotosTableUpdateCompanionBuilder,
    (
      LocalWorkoutPhoto,
      BaseReferences<_$AppDatabase, $LocalWorkoutPhotosTable, LocalWorkoutPhoto>
    ),
    LocalWorkoutPhoto,
    PrefetchHooks Function()> {
  $$LocalWorkoutPhotosTableTableManager(
      _$AppDatabase db, $LocalWorkoutPhotosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalWorkoutPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalWorkoutPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalWorkoutPhotosTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> workoutId = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String?> localPath = const Value.absent(),
            Value<String?> storagePath = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<SyncStatus> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalWorkoutPhotosCompanion(
            id: id,
            workoutId: workoutId,
            userId: userId,
            localPath: localPath,
            storagePath: storagePath,
            sortOrder: sortOrder,
            createdAt: createdAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String workoutId,
            required String userId,
            Value<String?> localPath = const Value.absent(),
            Value<String?> storagePath = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            required DateTime createdAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<SyncStatus> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalWorkoutPhotosCompanion.insert(
            id: id,
            workoutId: workoutId,
            userId: userId,
            localPath: localPath,
            storagePath: storagePath,
            sortOrder: sortOrder,
            createdAt: createdAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalWorkoutPhotosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalWorkoutPhotosTable,
    LocalWorkoutPhoto,
    $$LocalWorkoutPhotosTableFilterComposer,
    $$LocalWorkoutPhotosTableOrderingComposer,
    $$LocalWorkoutPhotosTableAnnotationComposer,
    $$LocalWorkoutPhotosTableCreateCompanionBuilder,
    $$LocalWorkoutPhotosTableUpdateCompanionBuilder,
    (
      LocalWorkoutPhoto,
      BaseReferences<_$AppDatabase, $LocalWorkoutPhotosTable, LocalWorkoutPhoto>
    ),
    LocalWorkoutPhoto,
    PrefetchHooks Function()>;
typedef $$LocalGoalsTableCreateCompanionBuilder = LocalGoalsCompanion Function({
  required String id,
  required String userId,
  required String goalType,
  required double targetValue,
  required DateTime effectiveFrom,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<SyncStatus> syncStatus,
  Value<int> rowid,
});
typedef $$LocalGoalsTableUpdateCompanionBuilder = LocalGoalsCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> goalType,
  Value<double> targetValue,
  Value<DateTime> effectiveFrom,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<SyncStatus> syncStatus,
  Value<int> rowid,
});

class $$LocalGoalsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalGoalsTable> {
  $$LocalGoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get goalType => $composableBuilder(
      column: $table.goalType, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get targetValue => $composableBuilder(
      column: $table.targetValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get effectiveFrom => $composableBuilder(
      column: $table.effectiveFrom, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
      get syncStatus => $composableBuilder(
          column: $table.syncStatus,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$LocalGoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalGoalsTable> {
  $$LocalGoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get goalType => $composableBuilder(
      column: $table.goalType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get targetValue => $composableBuilder(
      column: $table.targetValue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get effectiveFrom => $composableBuilder(
      column: $table.effectiveFrom,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalGoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalGoalsTable> {
  $$LocalGoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get goalType =>
      $composableBuilder(column: $table.goalType, builder: (column) => column);

  GeneratedColumn<double> get targetValue => $composableBuilder(
      column: $table.targetValue, builder: (column) => column);

  GeneratedColumn<DateTime> get effectiveFrom => $composableBuilder(
      column: $table.effectiveFrom, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
          column: $table.syncStatus, builder: (column) => column);
}

class $$LocalGoalsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalGoalsTable,
    LocalGoal,
    $$LocalGoalsTableFilterComposer,
    $$LocalGoalsTableOrderingComposer,
    $$LocalGoalsTableAnnotationComposer,
    $$LocalGoalsTableCreateCompanionBuilder,
    $$LocalGoalsTableUpdateCompanionBuilder,
    (LocalGoal, BaseReferences<_$AppDatabase, $LocalGoalsTable, LocalGoal>),
    LocalGoal,
    PrefetchHooks Function()> {
  $$LocalGoalsTableTableManager(_$AppDatabase db, $LocalGoalsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalGoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalGoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalGoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> goalType = const Value.absent(),
            Value<double> targetValue = const Value.absent(),
            Value<DateTime> effectiveFrom = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<SyncStatus> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalGoalsCompanion(
            id: id,
            userId: userId,
            goalType: goalType,
            targetValue: targetValue,
            effectiveFrom: effectiveFrom,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            required String goalType,
            required double targetValue,
            required DateTime effectiveFrom,
            required DateTime updatedAt,
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<SyncStatus> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalGoalsCompanion.insert(
            id: id,
            userId: userId,
            goalType: goalType,
            targetValue: targetValue,
            effectiveFrom: effectiveFrom,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalGoalsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalGoalsTable,
    LocalGoal,
    $$LocalGoalsTableFilterComposer,
    $$LocalGoalsTableOrderingComposer,
    $$LocalGoalsTableAnnotationComposer,
    $$LocalGoalsTableCreateCompanionBuilder,
    $$LocalGoalsTableUpdateCompanionBuilder,
    (LocalGoal, BaseReferences<_$AppDatabase, $LocalGoalsTable, LocalGoal>),
    LocalGoal,
    PrefetchHooks Function()>;
typedef $$LocalDailyStepsTableCreateCompanionBuilder = LocalDailyStepsCompanion
    Function({
  required String userId,
  required DateTime day,
  Value<int> steps,
  Value<String> source,
  Value<double?> estimatedCalories,
  Value<double?> estimatedDistanceMeters,
  required DateTime updatedAt,
  Value<SyncStatus> syncStatus,
  Value<int> rowid,
});
typedef $$LocalDailyStepsTableUpdateCompanionBuilder = LocalDailyStepsCompanion
    Function({
  Value<String> userId,
  Value<DateTime> day,
  Value<int> steps,
  Value<String> source,
  Value<double?> estimatedCalories,
  Value<double?> estimatedDistanceMeters,
  Value<DateTime> updatedAt,
  Value<SyncStatus> syncStatus,
  Value<int> rowid,
});

class $$LocalDailyStepsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalDailyStepsTable> {
  $$LocalDailyStepsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get day => $composableBuilder(
      column: $table.day, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get steps => $composableBuilder(
      column: $table.steps, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get estimatedCalories => $composableBuilder(
      column: $table.estimatedCalories,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get estimatedDistanceMeters => $composableBuilder(
      column: $table.estimatedDistanceMeters,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
      get syncStatus => $composableBuilder(
          column: $table.syncStatus,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$LocalDailyStepsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalDailyStepsTable> {
  $$LocalDailyStepsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get day => $composableBuilder(
      column: $table.day, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get steps => $composableBuilder(
      column: $table.steps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get estimatedCalories => $composableBuilder(
      column: $table.estimatedCalories,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get estimatedDistanceMeters => $composableBuilder(
      column: $table.estimatedDistanceMeters,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalDailyStepsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalDailyStepsTable> {
  $$LocalDailyStepsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<double> get estimatedCalories => $composableBuilder(
      column: $table.estimatedCalories, builder: (column) => column);

  GeneratedColumn<double> get estimatedDistanceMeters => $composableBuilder(
      column: $table.estimatedDistanceMeters, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
          column: $table.syncStatus, builder: (column) => column);
}

class $$LocalDailyStepsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalDailyStepsTable,
    LocalDailyStep,
    $$LocalDailyStepsTableFilterComposer,
    $$LocalDailyStepsTableOrderingComposer,
    $$LocalDailyStepsTableAnnotationComposer,
    $$LocalDailyStepsTableCreateCompanionBuilder,
    $$LocalDailyStepsTableUpdateCompanionBuilder,
    (
      LocalDailyStep,
      BaseReferences<_$AppDatabase, $LocalDailyStepsTable, LocalDailyStep>
    ),
    LocalDailyStep,
    PrefetchHooks Function()> {
  $$LocalDailyStepsTableTableManager(
      _$AppDatabase db, $LocalDailyStepsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalDailyStepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalDailyStepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalDailyStepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> userId = const Value.absent(),
            Value<DateTime> day = const Value.absent(),
            Value<int> steps = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<double?> estimatedCalories = const Value.absent(),
            Value<double?> estimatedDistanceMeters = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<SyncStatus> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalDailyStepsCompanion(
            userId: userId,
            day: day,
            steps: steps,
            source: source,
            estimatedCalories: estimatedCalories,
            estimatedDistanceMeters: estimatedDistanceMeters,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String userId,
            required DateTime day,
            Value<int> steps = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<double?> estimatedCalories = const Value.absent(),
            Value<double?> estimatedDistanceMeters = const Value.absent(),
            required DateTime updatedAt,
            Value<SyncStatus> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalDailyStepsCompanion.insert(
            userId: userId,
            day: day,
            steps: steps,
            source: source,
            estimatedCalories: estimatedCalories,
            estimatedDistanceMeters: estimatedDistanceMeters,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalDailyStepsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalDailyStepsTable,
    LocalDailyStep,
    $$LocalDailyStepsTableFilterComposer,
    $$LocalDailyStepsTableOrderingComposer,
    $$LocalDailyStepsTableAnnotationComposer,
    $$LocalDailyStepsTableCreateCompanionBuilder,
    $$LocalDailyStepsTableUpdateCompanionBuilder,
    (
      LocalDailyStep,
      BaseReferences<_$AppDatabase, $LocalDailyStepsTable, LocalDailyStep>
    ),
    LocalDailyStep,
    PrefetchHooks Function()>;
typedef $$SyncQueueEntriesTableCreateCompanionBuilder
    = SyncQueueEntriesCompanion Function({
  Value<int> id,
  required String entityTable,
  required String entityId,
  required String operation,
  required DateTime queuedAt,
  Value<int> retryCount,
  Value<String?> lastError,
});
typedef $$SyncQueueEntriesTableUpdateCompanionBuilder
    = SyncQueueEntriesCompanion Function({
  Value<int> id,
  Value<String> entityTable,
  Value<String> entityId,
  Value<String> operation,
  Value<DateTime> queuedAt,
  Value<int> retryCount,
  Value<String?> lastError,
});

class $$SyncQueueEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueEntriesTable> {
  $$SyncQueueEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityTable => $composableBuilder(
      column: $table.entityTable, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get queuedAt => $composableBuilder(
      column: $table.queuedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));
}

class $$SyncQueueEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueEntriesTable> {
  $$SyncQueueEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityTable => $composableBuilder(
      column: $table.entityTable, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get queuedAt => $composableBuilder(
      column: $table.queuedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));
}

class $$SyncQueueEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueEntriesTable> {
  $$SyncQueueEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityTable => $composableBuilder(
      column: $table.entityTable, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<DateTime> get queuedAt =>
      $composableBuilder(column: $table.queuedAt, builder: (column) => column);

  GeneratedColumn<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);
}

class $$SyncQueueEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncQueueEntriesTable,
    SyncQueueEntry,
    $$SyncQueueEntriesTableFilterComposer,
    $$SyncQueueEntriesTableOrderingComposer,
    $$SyncQueueEntriesTableAnnotationComposer,
    $$SyncQueueEntriesTableCreateCompanionBuilder,
    $$SyncQueueEntriesTableUpdateCompanionBuilder,
    (
      SyncQueueEntry,
      BaseReferences<_$AppDatabase, $SyncQueueEntriesTable, SyncQueueEntry>
    ),
    SyncQueueEntry,
    PrefetchHooks Function()> {
  $$SyncQueueEntriesTableTableManager(
      _$AppDatabase db, $SyncQueueEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> entityTable = const Value.absent(),
            Value<String> entityId = const Value.absent(),
            Value<String> operation = const Value.absent(),
            Value<DateTime> queuedAt = const Value.absent(),
            Value<int> retryCount = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
          }) =>
              SyncQueueEntriesCompanion(
            id: id,
            entityTable: entityTable,
            entityId: entityId,
            operation: operation,
            queuedAt: queuedAt,
            retryCount: retryCount,
            lastError: lastError,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String entityTable,
            required String entityId,
            required String operation,
            required DateTime queuedAt,
            Value<int> retryCount = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
          }) =>
              SyncQueueEntriesCompanion.insert(
            id: id,
            entityTable: entityTable,
            entityId: entityId,
            operation: operation,
            queuedAt: queuedAt,
            retryCount: retryCount,
            lastError: lastError,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncQueueEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncQueueEntriesTable,
    SyncQueueEntry,
    $$SyncQueueEntriesTableFilterComposer,
    $$SyncQueueEntriesTableOrderingComposer,
    $$SyncQueueEntriesTableAnnotationComposer,
    $$SyncQueueEntriesTableCreateCompanionBuilder,
    $$SyncQueueEntriesTableUpdateCompanionBuilder,
    (
      SyncQueueEntry,
      BaseReferences<_$AppDatabase, $SyncQueueEntriesTable, SyncQueueEntry>
    ),
    SyncQueueEntry,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LocalProfilesTableTableManager get localProfiles =>
      $$LocalProfilesTableTableManager(_db, _db.localProfiles);
  $$LocalWorkoutTypesTableTableManager get localWorkoutTypes =>
      $$LocalWorkoutTypesTableTableManager(_db, _db.localWorkoutTypes);
  $$LocalWorkoutsTableTableManager get localWorkouts =>
      $$LocalWorkoutsTableTableManager(_db, _db.localWorkouts);
  $$LocalRoutePointsTableTableManager get localRoutePoints =>
      $$LocalRoutePointsTableTableManager(_db, _db.localRoutePoints);
  $$LocalWorkoutPhotosTableTableManager get localWorkoutPhotos =>
      $$LocalWorkoutPhotosTableTableManager(_db, _db.localWorkoutPhotos);
  $$LocalGoalsTableTableManager get localGoals =>
      $$LocalGoalsTableTableManager(_db, _db.localGoals);
  $$LocalDailyStepsTableTableManager get localDailySteps =>
      $$LocalDailyStepsTableTableManager(_db, _db.localDailySteps);
  $$SyncQueueEntriesTableTableManager get syncQueueEntries =>
      $$SyncQueueEntriesTableTableManager(_db, _db.syncQueueEntries);
}
