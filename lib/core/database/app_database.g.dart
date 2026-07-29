// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loginIdMeta = const VerificationMeta(
    'loginId',
  );
  @override
  late final GeneratedColumn<String> loginId = GeneratedColumn<String>(
    'login_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordHashMeta = const VerificationMeta(
    'passwordHash',
  );
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordSaltMeta = const VerificationMeta(
    'passwordSalt',
  );
  @override
  late final GeneratedColumn<String> passwordSalt = GeneratedColumn<String>(
    'password_salt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recoveryCodeHashMeta = const VerificationMeta(
    'recoveryCodeHash',
  );
  @override
  late final GeneratedColumn<String> recoveryCodeHash = GeneratedColumn<String>(
    'recovery_code_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recoveryCodeSaltMeta = const VerificationMeta(
    'recoveryCodeSalt',
  );
  @override
  late final GeneratedColumn<String> recoveryCodeSalt = GeneratedColumn<String>(
    'recovery_code_salt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _approvedAtUtcMeta = const VerificationMeta(
    'approvedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> approvedAtUtc =
      GeneratedColumn<DateTime>(
        'approved_at_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _approvedByUserIdMeta = const VerificationMeta(
    'approvedByUserId',
  );
  @override
  late final GeneratedColumn<String> approvedByUserId = GeneratedColumn<String>(
    'approved_by_user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastLoginAtUtcMeta = const VerificationMeta(
    'lastLoginAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> lastLoginAtUtc =
      GeneratedColumn<DateTime>(
        'last_login_at_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    loginId,
    displayName,
    passwordHash,
    passwordSalt,
    recoveryCodeHash,
    recoveryCodeSalt,
    role,
    status,
    createdAtUtc,
    approvedAtUtc,
    approvedByUserId,
    lastLoginAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<User> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('login_id')) {
      context.handle(
        _loginIdMeta,
        loginId.isAcceptableOrUnknown(data['login_id']!, _loginIdMeta),
      );
    } else if (isInserting) {
      context.missing(_loginIdMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(
          data['password_hash']!,
          _passwordHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
    }
    if (data.containsKey('password_salt')) {
      context.handle(
        _passwordSaltMeta,
        passwordSalt.isAcceptableOrUnknown(
          data['password_salt']!,
          _passwordSaltMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordSaltMeta);
    }
    if (data.containsKey('recovery_code_hash')) {
      context.handle(
        _recoveryCodeHashMeta,
        recoveryCodeHash.isAcceptableOrUnknown(
          data['recovery_code_hash']!,
          _recoveryCodeHashMeta,
        ),
      );
    }
    if (data.containsKey('recovery_code_salt')) {
      context.handle(
        _recoveryCodeSaltMeta,
        recoveryCodeSalt.isAcceptableOrUnknown(
          data['recovery_code_salt']!,
          _recoveryCodeSaltMeta,
        ),
      );
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('approved_at_utc')) {
      context.handle(
        _approvedAtUtcMeta,
        approvedAtUtc.isAcceptableOrUnknown(
          data['approved_at_utc']!,
          _approvedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('approved_by_user_id')) {
      context.handle(
        _approvedByUserIdMeta,
        approvedByUserId.isAcceptableOrUnknown(
          data['approved_by_user_id']!,
          _approvedByUserIdMeta,
        ),
      );
    }
    if (data.containsKey('last_login_at_utc')) {
      context.handle(
        _lastLoginAtUtcMeta,
        lastLoginAtUtc.isAcceptableOrUnknown(
          data['last_login_at_utc']!,
          _lastLoginAtUtcMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      loginId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}login_id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
      )!,
      passwordSalt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_salt'],
      )!,
      recoveryCodeHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recovery_code_hash'],
      ),
      recoveryCodeSalt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recovery_code_salt'],
      ),
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
      approvedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}approved_at_utc'],
      ),
      approvedByUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}approved_by_user_id'],
      ),
      lastLoginAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_login_at_utc'],
      ),
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final String id;
  final String loginId;
  final String displayName;
  final String passwordHash;
  final String passwordSalt;
  final String? recoveryCodeHash;
  final String? recoveryCodeSalt;
  final String role;
  final String status;
  final DateTime createdAtUtc;
  final DateTime? approvedAtUtc;
  final String? approvedByUserId;
  final DateTime? lastLoginAtUtc;
  const User({
    required this.id,
    required this.loginId,
    required this.displayName,
    required this.passwordHash,
    required this.passwordSalt,
    this.recoveryCodeHash,
    this.recoveryCodeSalt,
    required this.role,
    required this.status,
    required this.createdAtUtc,
    this.approvedAtUtc,
    this.approvedByUserId,
    this.lastLoginAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['login_id'] = Variable<String>(loginId);
    map['display_name'] = Variable<String>(displayName);
    map['password_hash'] = Variable<String>(passwordHash);
    map['password_salt'] = Variable<String>(passwordSalt);
    if (!nullToAbsent || recoveryCodeHash != null) {
      map['recovery_code_hash'] = Variable<String>(recoveryCodeHash);
    }
    if (!nullToAbsent || recoveryCodeSalt != null) {
      map['recovery_code_salt'] = Variable<String>(recoveryCodeSalt);
    }
    map['role'] = Variable<String>(role);
    map['status'] = Variable<String>(status);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    if (!nullToAbsent || approvedAtUtc != null) {
      map['approved_at_utc'] = Variable<DateTime>(approvedAtUtc);
    }
    if (!nullToAbsent || approvedByUserId != null) {
      map['approved_by_user_id'] = Variable<String>(approvedByUserId);
    }
    if (!nullToAbsent || lastLoginAtUtc != null) {
      map['last_login_at_utc'] = Variable<DateTime>(lastLoginAtUtc);
    }
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      loginId: Value(loginId),
      displayName: Value(displayName),
      passwordHash: Value(passwordHash),
      passwordSalt: Value(passwordSalt),
      recoveryCodeHash: recoveryCodeHash == null && nullToAbsent
          ? const Value.absent()
          : Value(recoveryCodeHash),
      recoveryCodeSalt: recoveryCodeSalt == null && nullToAbsent
          ? const Value.absent()
          : Value(recoveryCodeSalt),
      role: Value(role),
      status: Value(status),
      createdAtUtc: Value(createdAtUtc),
      approvedAtUtc: approvedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(approvedAtUtc),
      approvedByUserId: approvedByUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(approvedByUserId),
      lastLoginAtUtc: lastLoginAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(lastLoginAtUtc),
    );
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<String>(json['id']),
      loginId: serializer.fromJson<String>(json['loginId']),
      displayName: serializer.fromJson<String>(json['displayName']),
      passwordHash: serializer.fromJson<String>(json['passwordHash']),
      passwordSalt: serializer.fromJson<String>(json['passwordSalt']),
      recoveryCodeHash: serializer.fromJson<String?>(json['recoveryCodeHash']),
      recoveryCodeSalt: serializer.fromJson<String?>(json['recoveryCodeSalt']),
      role: serializer.fromJson<String>(json['role']),
      status: serializer.fromJson<String>(json['status']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
      approvedAtUtc: serializer.fromJson<DateTime?>(json['approvedAtUtc']),
      approvedByUserId: serializer.fromJson<String?>(json['approvedByUserId']),
      lastLoginAtUtc: serializer.fromJson<DateTime?>(json['lastLoginAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'loginId': serializer.toJson<String>(loginId),
      'displayName': serializer.toJson<String>(displayName),
      'passwordHash': serializer.toJson<String>(passwordHash),
      'passwordSalt': serializer.toJson<String>(passwordSalt),
      'recoveryCodeHash': serializer.toJson<String?>(recoveryCodeHash),
      'recoveryCodeSalt': serializer.toJson<String?>(recoveryCodeSalt),
      'role': serializer.toJson<String>(role),
      'status': serializer.toJson<String>(status),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
      'approvedAtUtc': serializer.toJson<DateTime?>(approvedAtUtc),
      'approvedByUserId': serializer.toJson<String?>(approvedByUserId),
      'lastLoginAtUtc': serializer.toJson<DateTime?>(lastLoginAtUtc),
    };
  }

  User copyWith({
    String? id,
    String? loginId,
    String? displayName,
    String? passwordHash,
    String? passwordSalt,
    Value<String?> recoveryCodeHash = const Value.absent(),
    Value<String?> recoveryCodeSalt = const Value.absent(),
    String? role,
    String? status,
    DateTime? createdAtUtc,
    Value<DateTime?> approvedAtUtc = const Value.absent(),
    Value<String?> approvedByUserId = const Value.absent(),
    Value<DateTime?> lastLoginAtUtc = const Value.absent(),
  }) => User(
    id: id ?? this.id,
    loginId: loginId ?? this.loginId,
    displayName: displayName ?? this.displayName,
    passwordHash: passwordHash ?? this.passwordHash,
    passwordSalt: passwordSalt ?? this.passwordSalt,
    recoveryCodeHash: recoveryCodeHash.present
        ? recoveryCodeHash.value
        : this.recoveryCodeHash,
    recoveryCodeSalt: recoveryCodeSalt.present
        ? recoveryCodeSalt.value
        : this.recoveryCodeSalt,
    role: role ?? this.role,
    status: status ?? this.status,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    approvedAtUtc: approvedAtUtc.present
        ? approvedAtUtc.value
        : this.approvedAtUtc,
    approvedByUserId: approvedByUserId.present
        ? approvedByUserId.value
        : this.approvedByUserId,
    lastLoginAtUtc: lastLoginAtUtc.present
        ? lastLoginAtUtc.value
        : this.lastLoginAtUtc,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      loginId: data.loginId.present ? data.loginId.value : this.loginId,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      passwordSalt: data.passwordSalt.present
          ? data.passwordSalt.value
          : this.passwordSalt,
      recoveryCodeHash: data.recoveryCodeHash.present
          ? data.recoveryCodeHash.value
          : this.recoveryCodeHash,
      recoveryCodeSalt: data.recoveryCodeSalt.present
          ? data.recoveryCodeSalt.value
          : this.recoveryCodeSalt,
      role: data.role.present ? data.role.value : this.role,
      status: data.status.present ? data.status.value : this.status,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      approvedAtUtc: data.approvedAtUtc.present
          ? data.approvedAtUtc.value
          : this.approvedAtUtc,
      approvedByUserId: data.approvedByUserId.present
          ? data.approvedByUserId.value
          : this.approvedByUserId,
      lastLoginAtUtc: data.lastLoginAtUtc.present
          ? data.lastLoginAtUtc.value
          : this.lastLoginAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('loginId: $loginId, ')
          ..write('displayName: $displayName, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('passwordSalt: $passwordSalt, ')
          ..write('recoveryCodeHash: $recoveryCodeHash, ')
          ..write('recoveryCodeSalt: $recoveryCodeSalt, ')
          ..write('role: $role, ')
          ..write('status: $status, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('approvedAtUtc: $approvedAtUtc, ')
          ..write('approvedByUserId: $approvedByUserId, ')
          ..write('lastLoginAtUtc: $lastLoginAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    loginId,
    displayName,
    passwordHash,
    passwordSalt,
    recoveryCodeHash,
    recoveryCodeSalt,
    role,
    status,
    createdAtUtc,
    approvedAtUtc,
    approvedByUserId,
    lastLoginAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.loginId == this.loginId &&
          other.displayName == this.displayName &&
          other.passwordHash == this.passwordHash &&
          other.passwordSalt == this.passwordSalt &&
          other.recoveryCodeHash == this.recoveryCodeHash &&
          other.recoveryCodeSalt == this.recoveryCodeSalt &&
          other.role == this.role &&
          other.status == this.status &&
          other.createdAtUtc == this.createdAtUtc &&
          other.approvedAtUtc == this.approvedAtUtc &&
          other.approvedByUserId == this.approvedByUserId &&
          other.lastLoginAtUtc == this.lastLoginAtUtc);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<String> id;
  final Value<String> loginId;
  final Value<String> displayName;
  final Value<String> passwordHash;
  final Value<String> passwordSalt;
  final Value<String?> recoveryCodeHash;
  final Value<String?> recoveryCodeSalt;
  final Value<String> role;
  final Value<String> status;
  final Value<DateTime> createdAtUtc;
  final Value<DateTime?> approvedAtUtc;
  final Value<String?> approvedByUserId;
  final Value<DateTime?> lastLoginAtUtc;
  final Value<int> rowid;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.loginId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.passwordSalt = const Value.absent(),
    this.recoveryCodeHash = const Value.absent(),
    this.recoveryCodeSalt = const Value.absent(),
    this.role = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.approvedAtUtc = const Value.absent(),
    this.approvedByUserId = const Value.absent(),
    this.lastLoginAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersCompanion.insert({
    required String id,
    required String loginId,
    required String displayName,
    required String passwordHash,
    required String passwordSalt,
    this.recoveryCodeHash = const Value.absent(),
    this.recoveryCodeSalt = const Value.absent(),
    required String role,
    required String status,
    required DateTime createdAtUtc,
    this.approvedAtUtc = const Value.absent(),
    this.approvedByUserId = const Value.absent(),
    this.lastLoginAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       loginId = Value(loginId),
       displayName = Value(displayName),
       passwordHash = Value(passwordHash),
       passwordSalt = Value(passwordSalt),
       role = Value(role),
       status = Value(status),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<User> custom({
    Expression<String>? id,
    Expression<String>? loginId,
    Expression<String>? displayName,
    Expression<String>? passwordHash,
    Expression<String>? passwordSalt,
    Expression<String>? recoveryCodeHash,
    Expression<String>? recoveryCodeSalt,
    Expression<String>? role,
    Expression<String>? status,
    Expression<DateTime>? createdAtUtc,
    Expression<DateTime>? approvedAtUtc,
    Expression<String>? approvedByUserId,
    Expression<DateTime>? lastLoginAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (loginId != null) 'login_id': loginId,
      if (displayName != null) 'display_name': displayName,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (passwordSalt != null) 'password_salt': passwordSalt,
      if (recoveryCodeHash != null) 'recovery_code_hash': recoveryCodeHash,
      if (recoveryCodeSalt != null) 'recovery_code_salt': recoveryCodeSalt,
      if (role != null) 'role': role,
      if (status != null) 'status': status,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (approvedAtUtc != null) 'approved_at_utc': approvedAtUtc,
      if (approvedByUserId != null) 'approved_by_user_id': approvedByUserId,
      if (lastLoginAtUtc != null) 'last_login_at_utc': lastLoginAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersCompanion copyWith({
    Value<String>? id,
    Value<String>? loginId,
    Value<String>? displayName,
    Value<String>? passwordHash,
    Value<String>? passwordSalt,
    Value<String?>? recoveryCodeHash,
    Value<String?>? recoveryCodeSalt,
    Value<String>? role,
    Value<String>? status,
    Value<DateTime>? createdAtUtc,
    Value<DateTime?>? approvedAtUtc,
    Value<String?>? approvedByUserId,
    Value<DateTime?>? lastLoginAtUtc,
    Value<int>? rowid,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      loginId: loginId ?? this.loginId,
      displayName: displayName ?? this.displayName,
      passwordHash: passwordHash ?? this.passwordHash,
      passwordSalt: passwordSalt ?? this.passwordSalt,
      recoveryCodeHash: recoveryCodeHash ?? this.recoveryCodeHash,
      recoveryCodeSalt: recoveryCodeSalt ?? this.recoveryCodeSalt,
      role: role ?? this.role,
      status: status ?? this.status,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      approvedAtUtc: approvedAtUtc ?? this.approvedAtUtc,
      approvedByUserId: approvedByUserId ?? this.approvedByUserId,
      lastLoginAtUtc: lastLoginAtUtc ?? this.lastLoginAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (loginId.present) {
      map['login_id'] = Variable<String>(loginId.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (passwordSalt.present) {
      map['password_salt'] = Variable<String>(passwordSalt.value);
    }
    if (recoveryCodeHash.present) {
      map['recovery_code_hash'] = Variable<String>(recoveryCodeHash.value);
    }
    if (recoveryCodeSalt.present) {
      map['recovery_code_salt'] = Variable<String>(recoveryCodeSalt.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (approvedAtUtc.present) {
      map['approved_at_utc'] = Variable<DateTime>(approvedAtUtc.value);
    }
    if (approvedByUserId.present) {
      map['approved_by_user_id'] = Variable<String>(approvedByUserId.value);
    }
    if (lastLoginAtUtc.present) {
      map['last_login_at_utc'] = Variable<DateTime>(lastLoginAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('loginId: $loginId, ')
          ..write('displayName: $displayName, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('passwordSalt: $passwordSalt, ')
          ..write('recoveryCodeHash: $recoveryCodeHash, ')
          ..write('recoveryCodeSalt: $recoveryCodeSalt, ')
          ..write('role: $role, ')
          ..write('status: $status, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('approvedAtUtc: $approvedAtUtc, ')
          ..write('approvedByUserId: $approvedByUserId, ')
          ..write('lastLoginAtUtc: $lastLoginAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSessionsTable extends AppSessions
    with TableInfo<$AppSessionsTable, AppSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastActivityAtUtcMeta = const VerificationMeta(
    'lastActivityAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> lastActivityAtUtc =
      GeneratedColumn<DateTime>(
        'last_activity_at_utc',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAtUtc,
    lastActivityAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('last_activity_at_utc')) {
      context.handle(
        _lastActivityAtUtcMeta,
        lastActivityAtUtc.isAcceptableOrUnknown(
          data['last_activity_at_utc']!,
          _lastActivityAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastActivityAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
      lastActivityAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_activity_at_utc'],
      )!,
    );
  }

  @override
  $AppSessionsTable createAlias(String alias) {
    return $AppSessionsTable(attachedDatabase, alias);
  }
}

class AppSession extends DataClass implements Insertable<AppSession> {
  final int id;
  final String userId;
  final DateTime createdAtUtc;
  final DateTime lastActivityAtUtc;
  const AppSession({
    required this.id,
    required this.userId,
    required this.createdAtUtc,
    required this.lastActivityAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    map['last_activity_at_utc'] = Variable<DateTime>(lastActivityAtUtc);
    return map;
  }

  AppSessionsCompanion toCompanion(bool nullToAbsent) {
    return AppSessionsCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAtUtc: Value(createdAtUtc),
      lastActivityAtUtc: Value(lastActivityAtUtc),
    );
  }

  factory AppSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSession(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
      lastActivityAtUtc: serializer.fromJson<DateTime>(
        json['lastActivityAtUtc'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
      'lastActivityAtUtc': serializer.toJson<DateTime>(lastActivityAtUtc),
    };
  }

  AppSession copyWith({
    int? id,
    String? userId,
    DateTime? createdAtUtc,
    DateTime? lastActivityAtUtc,
  }) => AppSession(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    lastActivityAtUtc: lastActivityAtUtc ?? this.lastActivityAtUtc,
  );
  AppSession copyWithCompanion(AppSessionsCompanion data) {
    return AppSession(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      lastActivityAtUtc: data.lastActivityAtUtc.present
          ? data.lastActivityAtUtc.value
          : this.lastActivityAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSession(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('lastActivityAtUtc: $lastActivityAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, createdAtUtc, lastActivityAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSession &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.lastActivityAtUtc == this.lastActivityAtUtc);
}

class AppSessionsCompanion extends UpdateCompanion<AppSession> {
  final Value<int> id;
  final Value<String> userId;
  final Value<DateTime> createdAtUtc;
  final Value<DateTime> lastActivityAtUtc;
  const AppSessionsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.lastActivityAtUtc = const Value.absent(),
  });
  AppSessionsCompanion.insert({
    this.id = const Value.absent(),
    required String userId,
    required DateTime createdAtUtc,
    required DateTime lastActivityAtUtc,
  }) : userId = Value(userId),
       createdAtUtc = Value(createdAtUtc),
       lastActivityAtUtc = Value(lastActivityAtUtc);
  static Insertable<AppSession> custom({
    Expression<int>? id,
    Expression<String>? userId,
    Expression<DateTime>? createdAtUtc,
    Expression<DateTime>? lastActivityAtUtc,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (lastActivityAtUtc != null) 'last_activity_at_utc': lastActivityAtUtc,
    });
  }

  AppSessionsCompanion copyWith({
    Value<int>? id,
    Value<String>? userId,
    Value<DateTime>? createdAtUtc,
    Value<DateTime>? lastActivityAtUtc,
  }) {
    return AppSessionsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      lastActivityAtUtc: lastActivityAtUtc ?? this.lastActivityAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (lastActivityAtUtc.present) {
      map['last_activity_at_utc'] = Variable<DateTime>(lastActivityAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSessionsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('lastActivityAtUtc: $lastActivityAtUtc')
          ..write(')'))
        .toString();
  }
}

class $AnomaliesTable extends Anomalies
    with TableInfo<$AnomaliesTable, Anomaly> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnomaliesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _createdByUserIdMeta = const VerificationMeta(
    'createdByUserId',
  );
  @override
  late final GeneratedColumn<String> createdByUserId = GeneratedColumn<String>(
    'created_by_user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _siteIdMeta = const VerificationMeta('siteId');
  @override
  late final GeneratedColumn<String> siteId = GeneratedColumn<String>(
    'site_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customSiteNameMeta = const VerificationMeta(
    'customSiteName',
  );
  @override
  late final GeneratedColumn<String> customSiteName = GeneratedColumn<String>(
    'custom_site_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _equipmentTypeMeta = const VerificationMeta(
    'equipmentType',
  );
  @override
  late final GeneratedColumn<String> equipmentType = GeneratedColumn<String>(
    'equipment_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _equipmentCodeMeta = const VerificationMeta(
    'equipmentCode',
  );
  @override
  late final GeneratedColumn<String> equipmentCode = GeneratedColumn<String>(
    'equipment_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _incidentTypeMeta = const VerificationMeta(
    'incidentType',
  );
  @override
  late final GeneratedColumn<String> incidentType = GeneratedColumn<String>(
    'incident_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _criticalityMeta = const VerificationMeta(
    'criticality',
  );
  @override
  late final GeneratedColumn<String> criticality = GeneratedColumn<String>(
    'criticality',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recommendationMeta = const VerificationMeta(
    'recommendation',
  );
  @override
  late final GeneratedColumn<String> recommendation = GeneratedColumn<String>(
    'recommendation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _matchedRuleIdMeta = const VerificationMeta(
    'matchedRuleId',
  );
  @override
  late final GeneratedColumn<String> matchedRuleId = GeneratedColumn<String>(
    'matched_rule_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _matchScoreMeta = const VerificationMeta(
    'matchScore',
  );
  @override
  late final GeneratedColumn<double> matchScore = GeneratedColumn<double>(
    'match_score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _locationAccuracyMeta = const VerificationMeta(
    'locationAccuracy',
  );
  @override
  late final GeneratedColumn<double> locationAccuracy = GeneratedColumn<double>(
    'location_accuracy',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _locationCapturedAtUtcMeta =
      const VerificationMeta('locationCapturedAtUtc');
  @override
  late final GeneratedColumn<DateTime> locationCapturedAtUtc =
      GeneratedColumn<DateTime>(
        'location_captured_at_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _occurredAtUtcMeta = const VerificationMeta(
    'occurredAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAtUtc =
      GeneratedColumn<DateTime>(
        'occurred_at_utc',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAtUtc = GeneratedColumn<DateTime>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resolvedAtUtcMeta = const VerificationMeta(
    'resolvedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> resolvedAtUtc =
      GeneratedColumn<DateTime>(
        'resolved_at_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _closedAtUtcMeta = const VerificationMeta(
    'closedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> closedAtUtc = GeneratedColumn<DateTime>(
    'closed_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _archivedAtUtcMeta = const VerificationMeta(
    'archivedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAtUtc =
      GeneratedColumn<DateTime>(
        'archived_at_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _archivedByUserIdMeta = const VerificationMeta(
    'archivedByUserId',
  );
  @override
  late final GeneratedColumn<String> archivedByUserId = GeneratedColumn<String>(
    'archived_by_user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    reference,
    createdByUserId,
    siteId,
    customSiteName,
    equipmentType,
    equipmentCode,
    title,
    description,
    category,
    incidentType,
    criticality,
    status,
    recommendation,
    matchedRuleId,
    matchScore,
    latitude,
    longitude,
    locationAccuracy,
    locationCapturedAtUtc,
    occurredAtUtc,
    createdAtUtc,
    updatedAtUtc,
    resolvedAtUtc,
    closedAtUtc,
    archivedAtUtc,
    archivedByUserId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anomalies';
  @override
  VerificationContext validateIntegrity(
    Insertable<Anomaly> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    } else if (isInserting) {
      context.missing(_referenceMeta);
    }
    if (data.containsKey('created_by_user_id')) {
      context.handle(
        _createdByUserIdMeta,
        createdByUserId.isAcceptableOrUnknown(
          data['created_by_user_id']!,
          _createdByUserIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdByUserIdMeta);
    }
    if (data.containsKey('site_id')) {
      context.handle(
        _siteIdMeta,
        siteId.isAcceptableOrUnknown(data['site_id']!, _siteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_siteIdMeta);
    }
    if (data.containsKey('custom_site_name')) {
      context.handle(
        _customSiteNameMeta,
        customSiteName.isAcceptableOrUnknown(
          data['custom_site_name']!,
          _customSiteNameMeta,
        ),
      );
    }
    if (data.containsKey('equipment_type')) {
      context.handle(
        _equipmentTypeMeta,
        equipmentType.isAcceptableOrUnknown(
          data['equipment_type']!,
          _equipmentTypeMeta,
        ),
      );
    }
    if (data.containsKey('equipment_code')) {
      context.handle(
        _equipmentCodeMeta,
        equipmentCode.isAcceptableOrUnknown(
          data['equipment_code']!,
          _equipmentCodeMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('incident_type')) {
      context.handle(
        _incidentTypeMeta,
        incidentType.isAcceptableOrUnknown(
          data['incident_type']!,
          _incidentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_incidentTypeMeta);
    }
    if (data.containsKey('criticality')) {
      context.handle(
        _criticalityMeta,
        criticality.isAcceptableOrUnknown(
          data['criticality']!,
          _criticalityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_criticalityMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('recommendation')) {
      context.handle(
        _recommendationMeta,
        recommendation.isAcceptableOrUnknown(
          data['recommendation']!,
          _recommendationMeta,
        ),
      );
    }
    if (data.containsKey('matched_rule_id')) {
      context.handle(
        _matchedRuleIdMeta,
        matchedRuleId.isAcceptableOrUnknown(
          data['matched_rule_id']!,
          _matchedRuleIdMeta,
        ),
      );
    }
    if (data.containsKey('match_score')) {
      context.handle(
        _matchScoreMeta,
        matchScore.isAcceptableOrUnknown(data['match_score']!, _matchScoreMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('location_accuracy')) {
      context.handle(
        _locationAccuracyMeta,
        locationAccuracy.isAcceptableOrUnknown(
          data['location_accuracy']!,
          _locationAccuracyMeta,
        ),
      );
    }
    if (data.containsKey('location_captured_at_utc')) {
      context.handle(
        _locationCapturedAtUtcMeta,
        locationCapturedAtUtc.isAcceptableOrUnknown(
          data['location_captured_at_utc']!,
          _locationCapturedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('occurred_at_utc')) {
      context.handle(
        _occurredAtUtcMeta,
        occurredAtUtc.isAcceptableOrUnknown(
          data['occurred_at_utc']!,
          _occurredAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_occurredAtUtcMeta);
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('resolved_at_utc')) {
      context.handle(
        _resolvedAtUtcMeta,
        resolvedAtUtc.isAcceptableOrUnknown(
          data['resolved_at_utc']!,
          _resolvedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('closed_at_utc')) {
      context.handle(
        _closedAtUtcMeta,
        closedAtUtc.isAcceptableOrUnknown(
          data['closed_at_utc']!,
          _closedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('archived_at_utc')) {
      context.handle(
        _archivedAtUtcMeta,
        archivedAtUtc.isAcceptableOrUnknown(
          data['archived_at_utc']!,
          _archivedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('archived_by_user_id')) {
      context.handle(
        _archivedByUserIdMeta,
        archivedByUserId.isAcceptableOrUnknown(
          data['archived_by_user_id']!,
          _archivedByUserIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Anomaly map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Anomaly(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      createdByUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by_user_id'],
      )!,
      siteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}site_id'],
      )!,
      customSiteName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_site_name'],
      ),
      equipmentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equipment_type'],
      ),
      equipmentCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equipment_code'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      incidentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}incident_type'],
      )!,
      criticality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}criticality'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      recommendation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recommendation'],
      ),
      matchedRuleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}matched_rule_id'],
      ),
      matchScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}match_score'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      locationAccuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}location_accuracy'],
      ),
      locationCapturedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}location_captured_at_utc'],
      ),
      occurredAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at_utc'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      resolvedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}resolved_at_utc'],
      ),
      closedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}closed_at_utc'],
      ),
      archivedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at_utc'],
      ),
      archivedByUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}archived_by_user_id'],
      ),
    );
  }

  @override
  $AnomaliesTable createAlias(String alias) {
    return $AnomaliesTable(attachedDatabase, alias);
  }
}

class Anomaly extends DataClass implements Insertable<Anomaly> {
  final String id;
  final String reference;
  final String createdByUserId;
  final String siteId;
  final String? customSiteName;
  final String? equipmentType;
  final String? equipmentCode;
  final String title;
  final String description;
  final String category;
  final String incidentType;
  final String criticality;
  final String status;
  final String? recommendation;
  final String? matchedRuleId;
  final double? matchScore;
  final double? latitude;
  final double? longitude;
  final double? locationAccuracy;
  final DateTime? locationCapturedAtUtc;
  final DateTime occurredAtUtc;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;
  final DateTime? resolvedAtUtc;
  final DateTime? closedAtUtc;
  final DateTime? archivedAtUtc;
  final String? archivedByUserId;
  const Anomaly({
    required this.id,
    required this.reference,
    required this.createdByUserId,
    required this.siteId,
    this.customSiteName,
    this.equipmentType,
    this.equipmentCode,
    required this.title,
    required this.description,
    required this.category,
    required this.incidentType,
    required this.criticality,
    required this.status,
    this.recommendation,
    this.matchedRuleId,
    this.matchScore,
    this.latitude,
    this.longitude,
    this.locationAccuracy,
    this.locationCapturedAtUtc,
    required this.occurredAtUtc,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.resolvedAtUtc,
    this.closedAtUtc,
    this.archivedAtUtc,
    this.archivedByUserId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['reference'] = Variable<String>(reference);
    map['created_by_user_id'] = Variable<String>(createdByUserId);
    map['site_id'] = Variable<String>(siteId);
    if (!nullToAbsent || customSiteName != null) {
      map['custom_site_name'] = Variable<String>(customSiteName);
    }
    if (!nullToAbsent || equipmentType != null) {
      map['equipment_type'] = Variable<String>(equipmentType);
    }
    if (!nullToAbsent || equipmentCode != null) {
      map['equipment_code'] = Variable<String>(equipmentCode);
    }
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['category'] = Variable<String>(category);
    map['incident_type'] = Variable<String>(incidentType);
    map['criticality'] = Variable<String>(criticality);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || recommendation != null) {
      map['recommendation'] = Variable<String>(recommendation);
    }
    if (!nullToAbsent || matchedRuleId != null) {
      map['matched_rule_id'] = Variable<String>(matchedRuleId);
    }
    if (!nullToAbsent || matchScore != null) {
      map['match_score'] = Variable<double>(matchScore);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || locationAccuracy != null) {
      map['location_accuracy'] = Variable<double>(locationAccuracy);
    }
    if (!nullToAbsent || locationCapturedAtUtc != null) {
      map['location_captured_at_utc'] = Variable<DateTime>(
        locationCapturedAtUtc,
      );
    }
    map['occurred_at_utc'] = Variable<DateTime>(occurredAtUtc);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc);
    if (!nullToAbsent || resolvedAtUtc != null) {
      map['resolved_at_utc'] = Variable<DateTime>(resolvedAtUtc);
    }
    if (!nullToAbsent || closedAtUtc != null) {
      map['closed_at_utc'] = Variable<DateTime>(closedAtUtc);
    }
    if (!nullToAbsent || archivedAtUtc != null) {
      map['archived_at_utc'] = Variable<DateTime>(archivedAtUtc);
    }
    if (!nullToAbsent || archivedByUserId != null) {
      map['archived_by_user_id'] = Variable<String>(archivedByUserId);
    }
    return map;
  }

  AnomaliesCompanion toCompanion(bool nullToAbsent) {
    return AnomaliesCompanion(
      id: Value(id),
      reference: Value(reference),
      createdByUserId: Value(createdByUserId),
      siteId: Value(siteId),
      customSiteName: customSiteName == null && nullToAbsent
          ? const Value.absent()
          : Value(customSiteName),
      equipmentType: equipmentType == null && nullToAbsent
          ? const Value.absent()
          : Value(equipmentType),
      equipmentCode: equipmentCode == null && nullToAbsent
          ? const Value.absent()
          : Value(equipmentCode),
      title: Value(title),
      description: Value(description),
      category: Value(category),
      incidentType: Value(incidentType),
      criticality: Value(criticality),
      status: Value(status),
      recommendation: recommendation == null && nullToAbsent
          ? const Value.absent()
          : Value(recommendation),
      matchedRuleId: matchedRuleId == null && nullToAbsent
          ? const Value.absent()
          : Value(matchedRuleId),
      matchScore: matchScore == null && nullToAbsent
          ? const Value.absent()
          : Value(matchScore),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      locationAccuracy: locationAccuracy == null && nullToAbsent
          ? const Value.absent()
          : Value(locationAccuracy),
      locationCapturedAtUtc: locationCapturedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(locationCapturedAtUtc),
      occurredAtUtc: Value(occurredAtUtc),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      resolvedAtUtc: resolvedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedAtUtc),
      closedAtUtc: closedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(closedAtUtc),
      archivedAtUtc: archivedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAtUtc),
      archivedByUserId: archivedByUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedByUserId),
    );
  }

  factory Anomaly.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Anomaly(
      id: serializer.fromJson<String>(json['id']),
      reference: serializer.fromJson<String>(json['reference']),
      createdByUserId: serializer.fromJson<String>(json['createdByUserId']),
      siteId: serializer.fromJson<String>(json['siteId']),
      customSiteName: serializer.fromJson<String?>(json['customSiteName']),
      equipmentType: serializer.fromJson<String?>(json['equipmentType']),
      equipmentCode: serializer.fromJson<String?>(json['equipmentCode']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      category: serializer.fromJson<String>(json['category']),
      incidentType: serializer.fromJson<String>(json['incidentType']),
      criticality: serializer.fromJson<String>(json['criticality']),
      status: serializer.fromJson<String>(json['status']),
      recommendation: serializer.fromJson<String?>(json['recommendation']),
      matchedRuleId: serializer.fromJson<String?>(json['matchedRuleId']),
      matchScore: serializer.fromJson<double?>(json['matchScore']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      locationAccuracy: serializer.fromJson<double?>(json['locationAccuracy']),
      locationCapturedAtUtc: serializer.fromJson<DateTime?>(
        json['locationCapturedAtUtc'],
      ),
      occurredAtUtc: serializer.fromJson<DateTime>(json['occurredAtUtc']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<DateTime>(json['updatedAtUtc']),
      resolvedAtUtc: serializer.fromJson<DateTime?>(json['resolvedAtUtc']),
      closedAtUtc: serializer.fromJson<DateTime?>(json['closedAtUtc']),
      archivedAtUtc: serializer.fromJson<DateTime?>(json['archivedAtUtc']),
      archivedByUserId: serializer.fromJson<String?>(json['archivedByUserId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'reference': serializer.toJson<String>(reference),
      'createdByUserId': serializer.toJson<String>(createdByUserId),
      'siteId': serializer.toJson<String>(siteId),
      'customSiteName': serializer.toJson<String?>(customSiteName),
      'equipmentType': serializer.toJson<String?>(equipmentType),
      'equipmentCode': serializer.toJson<String?>(equipmentCode),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'category': serializer.toJson<String>(category),
      'incidentType': serializer.toJson<String>(incidentType),
      'criticality': serializer.toJson<String>(criticality),
      'status': serializer.toJson<String>(status),
      'recommendation': serializer.toJson<String?>(recommendation),
      'matchedRuleId': serializer.toJson<String?>(matchedRuleId),
      'matchScore': serializer.toJson<double?>(matchScore),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'locationAccuracy': serializer.toJson<double?>(locationAccuracy),
      'locationCapturedAtUtc': serializer.toJson<DateTime?>(
        locationCapturedAtUtc,
      ),
      'occurredAtUtc': serializer.toJson<DateTime>(occurredAtUtc),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<DateTime>(updatedAtUtc),
      'resolvedAtUtc': serializer.toJson<DateTime?>(resolvedAtUtc),
      'closedAtUtc': serializer.toJson<DateTime?>(closedAtUtc),
      'archivedAtUtc': serializer.toJson<DateTime?>(archivedAtUtc),
      'archivedByUserId': serializer.toJson<String?>(archivedByUserId),
    };
  }

  Anomaly copyWith({
    String? id,
    String? reference,
    String? createdByUserId,
    String? siteId,
    Value<String?> customSiteName = const Value.absent(),
    Value<String?> equipmentType = const Value.absent(),
    Value<String?> equipmentCode = const Value.absent(),
    String? title,
    String? description,
    String? category,
    String? incidentType,
    String? criticality,
    String? status,
    Value<String?> recommendation = const Value.absent(),
    Value<String?> matchedRuleId = const Value.absent(),
    Value<double?> matchScore = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    Value<double?> locationAccuracy = const Value.absent(),
    Value<DateTime?> locationCapturedAtUtc = const Value.absent(),
    DateTime? occurredAtUtc,
    DateTime? createdAtUtc,
    DateTime? updatedAtUtc,
    Value<DateTime?> resolvedAtUtc = const Value.absent(),
    Value<DateTime?> closedAtUtc = const Value.absent(),
    Value<DateTime?> archivedAtUtc = const Value.absent(),
    Value<String?> archivedByUserId = const Value.absent(),
  }) => Anomaly(
    id: id ?? this.id,
    reference: reference ?? this.reference,
    createdByUserId: createdByUserId ?? this.createdByUserId,
    siteId: siteId ?? this.siteId,
    customSiteName: customSiteName.present
        ? customSiteName.value
        : this.customSiteName,
    equipmentType: equipmentType.present
        ? equipmentType.value
        : this.equipmentType,
    equipmentCode: equipmentCode.present
        ? equipmentCode.value
        : this.equipmentCode,
    title: title ?? this.title,
    description: description ?? this.description,
    category: category ?? this.category,
    incidentType: incidentType ?? this.incidentType,
    criticality: criticality ?? this.criticality,
    status: status ?? this.status,
    recommendation: recommendation.present
        ? recommendation.value
        : this.recommendation,
    matchedRuleId: matchedRuleId.present
        ? matchedRuleId.value
        : this.matchedRuleId,
    matchScore: matchScore.present ? matchScore.value : this.matchScore,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    locationAccuracy: locationAccuracy.present
        ? locationAccuracy.value
        : this.locationAccuracy,
    locationCapturedAtUtc: locationCapturedAtUtc.present
        ? locationCapturedAtUtc.value
        : this.locationCapturedAtUtc,
    occurredAtUtc: occurredAtUtc ?? this.occurredAtUtc,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    resolvedAtUtc: resolvedAtUtc.present
        ? resolvedAtUtc.value
        : this.resolvedAtUtc,
    closedAtUtc: closedAtUtc.present ? closedAtUtc.value : this.closedAtUtc,
    archivedAtUtc: archivedAtUtc.present
        ? archivedAtUtc.value
        : this.archivedAtUtc,
    archivedByUserId: archivedByUserId.present
        ? archivedByUserId.value
        : this.archivedByUserId,
  );
  Anomaly copyWithCompanion(AnomaliesCompanion data) {
    return Anomaly(
      id: data.id.present ? data.id.value : this.id,
      reference: data.reference.present ? data.reference.value : this.reference,
      createdByUserId: data.createdByUserId.present
          ? data.createdByUserId.value
          : this.createdByUserId,
      siteId: data.siteId.present ? data.siteId.value : this.siteId,
      customSiteName: data.customSiteName.present
          ? data.customSiteName.value
          : this.customSiteName,
      equipmentType: data.equipmentType.present
          ? data.equipmentType.value
          : this.equipmentType,
      equipmentCode: data.equipmentCode.present
          ? data.equipmentCode.value
          : this.equipmentCode,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      category: data.category.present ? data.category.value : this.category,
      incidentType: data.incidentType.present
          ? data.incidentType.value
          : this.incidentType,
      criticality: data.criticality.present
          ? data.criticality.value
          : this.criticality,
      status: data.status.present ? data.status.value : this.status,
      recommendation: data.recommendation.present
          ? data.recommendation.value
          : this.recommendation,
      matchedRuleId: data.matchedRuleId.present
          ? data.matchedRuleId.value
          : this.matchedRuleId,
      matchScore: data.matchScore.present
          ? data.matchScore.value
          : this.matchScore,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      locationAccuracy: data.locationAccuracy.present
          ? data.locationAccuracy.value
          : this.locationAccuracy,
      locationCapturedAtUtc: data.locationCapturedAtUtc.present
          ? data.locationCapturedAtUtc.value
          : this.locationCapturedAtUtc,
      occurredAtUtc: data.occurredAtUtc.present
          ? data.occurredAtUtc.value
          : this.occurredAtUtc,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      resolvedAtUtc: data.resolvedAtUtc.present
          ? data.resolvedAtUtc.value
          : this.resolvedAtUtc,
      closedAtUtc: data.closedAtUtc.present
          ? data.closedAtUtc.value
          : this.closedAtUtc,
      archivedAtUtc: data.archivedAtUtc.present
          ? data.archivedAtUtc.value
          : this.archivedAtUtc,
      archivedByUserId: data.archivedByUserId.present
          ? data.archivedByUserId.value
          : this.archivedByUserId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Anomaly(')
          ..write('id: $id, ')
          ..write('reference: $reference, ')
          ..write('createdByUserId: $createdByUserId, ')
          ..write('siteId: $siteId, ')
          ..write('customSiteName: $customSiteName, ')
          ..write('equipmentType: $equipmentType, ')
          ..write('equipmentCode: $equipmentCode, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('incidentType: $incidentType, ')
          ..write('criticality: $criticality, ')
          ..write('status: $status, ')
          ..write('recommendation: $recommendation, ')
          ..write('matchedRuleId: $matchedRuleId, ')
          ..write('matchScore: $matchScore, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('locationAccuracy: $locationAccuracy, ')
          ..write('locationCapturedAtUtc: $locationCapturedAtUtc, ')
          ..write('occurredAtUtc: $occurredAtUtc, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('resolvedAtUtc: $resolvedAtUtc, ')
          ..write('closedAtUtc: $closedAtUtc, ')
          ..write('archivedAtUtc: $archivedAtUtc, ')
          ..write('archivedByUserId: $archivedByUserId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    reference,
    createdByUserId,
    siteId,
    customSiteName,
    equipmentType,
    equipmentCode,
    title,
    description,
    category,
    incidentType,
    criticality,
    status,
    recommendation,
    matchedRuleId,
    matchScore,
    latitude,
    longitude,
    locationAccuracy,
    locationCapturedAtUtc,
    occurredAtUtc,
    createdAtUtc,
    updatedAtUtc,
    resolvedAtUtc,
    closedAtUtc,
    archivedAtUtc,
    archivedByUserId,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Anomaly &&
          other.id == this.id &&
          other.reference == this.reference &&
          other.createdByUserId == this.createdByUserId &&
          other.siteId == this.siteId &&
          other.customSiteName == this.customSiteName &&
          other.equipmentType == this.equipmentType &&
          other.equipmentCode == this.equipmentCode &&
          other.title == this.title &&
          other.description == this.description &&
          other.category == this.category &&
          other.incidentType == this.incidentType &&
          other.criticality == this.criticality &&
          other.status == this.status &&
          other.recommendation == this.recommendation &&
          other.matchedRuleId == this.matchedRuleId &&
          other.matchScore == this.matchScore &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.locationAccuracy == this.locationAccuracy &&
          other.locationCapturedAtUtc == this.locationCapturedAtUtc &&
          other.occurredAtUtc == this.occurredAtUtc &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.resolvedAtUtc == this.resolvedAtUtc &&
          other.closedAtUtc == this.closedAtUtc &&
          other.archivedAtUtc == this.archivedAtUtc &&
          other.archivedByUserId == this.archivedByUserId);
}

class AnomaliesCompanion extends UpdateCompanion<Anomaly> {
  final Value<String> id;
  final Value<String> reference;
  final Value<String> createdByUserId;
  final Value<String> siteId;
  final Value<String?> customSiteName;
  final Value<String?> equipmentType;
  final Value<String?> equipmentCode;
  final Value<String> title;
  final Value<String> description;
  final Value<String> category;
  final Value<String> incidentType;
  final Value<String> criticality;
  final Value<String> status;
  final Value<String?> recommendation;
  final Value<String?> matchedRuleId;
  final Value<double?> matchScore;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<double?> locationAccuracy;
  final Value<DateTime?> locationCapturedAtUtc;
  final Value<DateTime> occurredAtUtc;
  final Value<DateTime> createdAtUtc;
  final Value<DateTime> updatedAtUtc;
  final Value<DateTime?> resolvedAtUtc;
  final Value<DateTime?> closedAtUtc;
  final Value<DateTime?> archivedAtUtc;
  final Value<String?> archivedByUserId;
  final Value<int> rowid;
  const AnomaliesCompanion({
    this.id = const Value.absent(),
    this.reference = const Value.absent(),
    this.createdByUserId = const Value.absent(),
    this.siteId = const Value.absent(),
    this.customSiteName = const Value.absent(),
    this.equipmentType = const Value.absent(),
    this.equipmentCode = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.incidentType = const Value.absent(),
    this.criticality = const Value.absent(),
    this.status = const Value.absent(),
    this.recommendation = const Value.absent(),
    this.matchedRuleId = const Value.absent(),
    this.matchScore = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.locationAccuracy = const Value.absent(),
    this.locationCapturedAtUtc = const Value.absent(),
    this.occurredAtUtc = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.resolvedAtUtc = const Value.absent(),
    this.closedAtUtc = const Value.absent(),
    this.archivedAtUtc = const Value.absent(),
    this.archivedByUserId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnomaliesCompanion.insert({
    required String id,
    required String reference,
    required String createdByUserId,
    required String siteId,
    this.customSiteName = const Value.absent(),
    this.equipmentType = const Value.absent(),
    this.equipmentCode = const Value.absent(),
    required String title,
    required String description,
    required String category,
    required String incidentType,
    required String criticality,
    required String status,
    this.recommendation = const Value.absent(),
    this.matchedRuleId = const Value.absent(),
    this.matchScore = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.locationAccuracy = const Value.absent(),
    this.locationCapturedAtUtc = const Value.absent(),
    required DateTime occurredAtUtc,
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    this.resolvedAtUtc = const Value.absent(),
    this.closedAtUtc = const Value.absent(),
    this.archivedAtUtc = const Value.absent(),
    this.archivedByUserId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       reference = Value(reference),
       createdByUserId = Value(createdByUserId),
       siteId = Value(siteId),
       title = Value(title),
       description = Value(description),
       category = Value(category),
       incidentType = Value(incidentType),
       criticality = Value(criticality),
       status = Value(status),
       occurredAtUtc = Value(occurredAtUtc),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<Anomaly> custom({
    Expression<String>? id,
    Expression<String>? reference,
    Expression<String>? createdByUserId,
    Expression<String>? siteId,
    Expression<String>? customSiteName,
    Expression<String>? equipmentType,
    Expression<String>? equipmentCode,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? category,
    Expression<String>? incidentType,
    Expression<String>? criticality,
    Expression<String>? status,
    Expression<String>? recommendation,
    Expression<String>? matchedRuleId,
    Expression<double>? matchScore,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? locationAccuracy,
    Expression<DateTime>? locationCapturedAtUtc,
    Expression<DateTime>? occurredAtUtc,
    Expression<DateTime>? createdAtUtc,
    Expression<DateTime>? updatedAtUtc,
    Expression<DateTime>? resolvedAtUtc,
    Expression<DateTime>? closedAtUtc,
    Expression<DateTime>? archivedAtUtc,
    Expression<String>? archivedByUserId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reference != null) 'reference': reference,
      if (createdByUserId != null) 'created_by_user_id': createdByUserId,
      if (siteId != null) 'site_id': siteId,
      if (customSiteName != null) 'custom_site_name': customSiteName,
      if (equipmentType != null) 'equipment_type': equipmentType,
      if (equipmentCode != null) 'equipment_code': equipmentCode,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (incidentType != null) 'incident_type': incidentType,
      if (criticality != null) 'criticality': criticality,
      if (status != null) 'status': status,
      if (recommendation != null) 'recommendation': recommendation,
      if (matchedRuleId != null) 'matched_rule_id': matchedRuleId,
      if (matchScore != null) 'match_score': matchScore,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (locationAccuracy != null) 'location_accuracy': locationAccuracy,
      if (locationCapturedAtUtc != null)
        'location_captured_at_utc': locationCapturedAtUtc,
      if (occurredAtUtc != null) 'occurred_at_utc': occurredAtUtc,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (resolvedAtUtc != null) 'resolved_at_utc': resolvedAtUtc,
      if (closedAtUtc != null) 'closed_at_utc': closedAtUtc,
      if (archivedAtUtc != null) 'archived_at_utc': archivedAtUtc,
      if (archivedByUserId != null) 'archived_by_user_id': archivedByUserId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnomaliesCompanion copyWith({
    Value<String>? id,
    Value<String>? reference,
    Value<String>? createdByUserId,
    Value<String>? siteId,
    Value<String?>? customSiteName,
    Value<String?>? equipmentType,
    Value<String?>? equipmentCode,
    Value<String>? title,
    Value<String>? description,
    Value<String>? category,
    Value<String>? incidentType,
    Value<String>? criticality,
    Value<String>? status,
    Value<String?>? recommendation,
    Value<String?>? matchedRuleId,
    Value<double?>? matchScore,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<double?>? locationAccuracy,
    Value<DateTime?>? locationCapturedAtUtc,
    Value<DateTime>? occurredAtUtc,
    Value<DateTime>? createdAtUtc,
    Value<DateTime>? updatedAtUtc,
    Value<DateTime?>? resolvedAtUtc,
    Value<DateTime?>? closedAtUtc,
    Value<DateTime?>? archivedAtUtc,
    Value<String?>? archivedByUserId,
    Value<int>? rowid,
  }) {
    return AnomaliesCompanion(
      id: id ?? this.id,
      reference: reference ?? this.reference,
      createdByUserId: createdByUserId ?? this.createdByUserId,
      siteId: siteId ?? this.siteId,
      customSiteName: customSiteName ?? this.customSiteName,
      equipmentType: equipmentType ?? this.equipmentType,
      equipmentCode: equipmentCode ?? this.equipmentCode,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      incidentType: incidentType ?? this.incidentType,
      criticality: criticality ?? this.criticality,
      status: status ?? this.status,
      recommendation: recommendation ?? this.recommendation,
      matchedRuleId: matchedRuleId ?? this.matchedRuleId,
      matchScore: matchScore ?? this.matchScore,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationAccuracy: locationAccuracy ?? this.locationAccuracy,
      locationCapturedAtUtc:
          locationCapturedAtUtc ?? this.locationCapturedAtUtc,
      occurredAtUtc: occurredAtUtc ?? this.occurredAtUtc,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      resolvedAtUtc: resolvedAtUtc ?? this.resolvedAtUtc,
      closedAtUtc: closedAtUtc ?? this.closedAtUtc,
      archivedAtUtc: archivedAtUtc ?? this.archivedAtUtc,
      archivedByUserId: archivedByUserId ?? this.archivedByUserId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (createdByUserId.present) {
      map['created_by_user_id'] = Variable<String>(createdByUserId.value);
    }
    if (siteId.present) {
      map['site_id'] = Variable<String>(siteId.value);
    }
    if (customSiteName.present) {
      map['custom_site_name'] = Variable<String>(customSiteName.value);
    }
    if (equipmentType.present) {
      map['equipment_type'] = Variable<String>(equipmentType.value);
    }
    if (equipmentCode.present) {
      map['equipment_code'] = Variable<String>(equipmentCode.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (incidentType.present) {
      map['incident_type'] = Variable<String>(incidentType.value);
    }
    if (criticality.present) {
      map['criticality'] = Variable<String>(criticality.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (recommendation.present) {
      map['recommendation'] = Variable<String>(recommendation.value);
    }
    if (matchedRuleId.present) {
      map['matched_rule_id'] = Variable<String>(matchedRuleId.value);
    }
    if (matchScore.present) {
      map['match_score'] = Variable<double>(matchScore.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (locationAccuracy.present) {
      map['location_accuracy'] = Variable<double>(locationAccuracy.value);
    }
    if (locationCapturedAtUtc.present) {
      map['location_captured_at_utc'] = Variable<DateTime>(
        locationCapturedAtUtc.value,
      );
    }
    if (occurredAtUtc.present) {
      map['occurred_at_utc'] = Variable<DateTime>(occurredAtUtc.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc.value);
    }
    if (resolvedAtUtc.present) {
      map['resolved_at_utc'] = Variable<DateTime>(resolvedAtUtc.value);
    }
    if (closedAtUtc.present) {
      map['closed_at_utc'] = Variable<DateTime>(closedAtUtc.value);
    }
    if (archivedAtUtc.present) {
      map['archived_at_utc'] = Variable<DateTime>(archivedAtUtc.value);
    }
    if (archivedByUserId.present) {
      map['archived_by_user_id'] = Variable<String>(archivedByUserId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnomaliesCompanion(')
          ..write('id: $id, ')
          ..write('reference: $reference, ')
          ..write('createdByUserId: $createdByUserId, ')
          ..write('siteId: $siteId, ')
          ..write('customSiteName: $customSiteName, ')
          ..write('equipmentType: $equipmentType, ')
          ..write('equipmentCode: $equipmentCode, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('incidentType: $incidentType, ')
          ..write('criticality: $criticality, ')
          ..write('status: $status, ')
          ..write('recommendation: $recommendation, ')
          ..write('matchedRuleId: $matchedRuleId, ')
          ..write('matchScore: $matchScore, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('locationAccuracy: $locationAccuracy, ')
          ..write('locationCapturedAtUtc: $locationCapturedAtUtc, ')
          ..write('occurredAtUtc: $occurredAtUtc, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('resolvedAtUtc: $resolvedAtUtc, ')
          ..write('closedAtUtc: $closedAtUtc, ')
          ..write('archivedAtUtc: $archivedAtUtc, ')
          ..write('archivedByUserId: $archivedByUserId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnomalyPhotosTable extends AnomalyPhotos
    with TableInfo<$AnomalyPhotosTable, AnomalyPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnomalyPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _anomalyIdMeta = const VerificationMeta(
    'anomalyId',
  );
  @override
  late final GeneratedColumn<String> anomalyId = GeneratedColumn<String>(
    'anomaly_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relativePathMeta = const VerificationMeta(
    'relativePath',
  );
  @override
  late final GeneratedColumn<String> relativePath = GeneratedColumn<String>(
    'relative_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _capturedAtUtcMeta = const VerificationMeta(
    'capturedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> capturedAtUtc =
      GeneratedColumn<DateTime>(
        'captured_at_utc',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  @override
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
    'sha256',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    anomalyId,
    relativePath,
    capturedAtUtc,
    sortOrder,
    sizeBytes,
    sha256,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anomaly_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnomalyPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('anomaly_id')) {
      context.handle(
        _anomalyIdMeta,
        anomalyId.isAcceptableOrUnknown(data['anomaly_id']!, _anomalyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_anomalyIdMeta);
    }
    if (data.containsKey('relative_path')) {
      context.handle(
        _relativePathMeta,
        relativePath.isAcceptableOrUnknown(
          data['relative_path']!,
          _relativePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relativePathMeta);
    }
    if (data.containsKey('captured_at_utc')) {
      context.handle(
        _capturedAtUtcMeta,
        capturedAtUtc.isAcceptableOrUnknown(
          data['captured_at_utc']!,
          _capturedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_capturedAtUtcMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('sha256')) {
      context.handle(
        _sha256Meta,
        sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnomalyPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnomalyPhoto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      anomalyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anomaly_id'],
      )!,
      relativePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relative_path'],
      )!,
      capturedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}captured_at_utc'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      sha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256'],
      ),
    );
  }

  @override
  $AnomalyPhotosTable createAlias(String alias) {
    return $AnomalyPhotosTable(attachedDatabase, alias);
  }
}

class AnomalyPhoto extends DataClass implements Insertable<AnomalyPhoto> {
  final String id;
  final String anomalyId;
  final String relativePath;
  final DateTime capturedAtUtc;
  final int sortOrder;
  final int sizeBytes;
  final String? sha256;
  const AnomalyPhoto({
    required this.id,
    required this.anomalyId,
    required this.relativePath,
    required this.capturedAtUtc,
    required this.sortOrder,
    required this.sizeBytes,
    this.sha256,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['anomaly_id'] = Variable<String>(anomalyId);
    map['relative_path'] = Variable<String>(relativePath);
    map['captured_at_utc'] = Variable<DateTime>(capturedAtUtc);
    map['sort_order'] = Variable<int>(sortOrder);
    map['size_bytes'] = Variable<int>(sizeBytes);
    if (!nullToAbsent || sha256 != null) {
      map['sha256'] = Variable<String>(sha256);
    }
    return map;
  }

  AnomalyPhotosCompanion toCompanion(bool nullToAbsent) {
    return AnomalyPhotosCompanion(
      id: Value(id),
      anomalyId: Value(anomalyId),
      relativePath: Value(relativePath),
      capturedAtUtc: Value(capturedAtUtc),
      sortOrder: Value(sortOrder),
      sizeBytes: Value(sizeBytes),
      sha256: sha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(sha256),
    );
  }

  factory AnomalyPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnomalyPhoto(
      id: serializer.fromJson<String>(json['id']),
      anomalyId: serializer.fromJson<String>(json['anomalyId']),
      relativePath: serializer.fromJson<String>(json['relativePath']),
      capturedAtUtc: serializer.fromJson<DateTime>(json['capturedAtUtc']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      sha256: serializer.fromJson<String?>(json['sha256']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'anomalyId': serializer.toJson<String>(anomalyId),
      'relativePath': serializer.toJson<String>(relativePath),
      'capturedAtUtc': serializer.toJson<DateTime>(capturedAtUtc),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'sha256': serializer.toJson<String?>(sha256),
    };
  }

  AnomalyPhoto copyWith({
    String? id,
    String? anomalyId,
    String? relativePath,
    DateTime? capturedAtUtc,
    int? sortOrder,
    int? sizeBytes,
    Value<String?> sha256 = const Value.absent(),
  }) => AnomalyPhoto(
    id: id ?? this.id,
    anomalyId: anomalyId ?? this.anomalyId,
    relativePath: relativePath ?? this.relativePath,
    capturedAtUtc: capturedAtUtc ?? this.capturedAtUtc,
    sortOrder: sortOrder ?? this.sortOrder,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    sha256: sha256.present ? sha256.value : this.sha256,
  );
  AnomalyPhoto copyWithCompanion(AnomalyPhotosCompanion data) {
    return AnomalyPhoto(
      id: data.id.present ? data.id.value : this.id,
      anomalyId: data.anomalyId.present ? data.anomalyId.value : this.anomalyId,
      relativePath: data.relativePath.present
          ? data.relativePath.value
          : this.relativePath,
      capturedAtUtc: data.capturedAtUtc.present
          ? data.capturedAtUtc.value
          : this.capturedAtUtc,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnomalyPhoto(')
          ..write('id: $id, ')
          ..write('anomalyId: $anomalyId, ')
          ..write('relativePath: $relativePath, ')
          ..write('capturedAtUtc: $capturedAtUtc, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('sha256: $sha256')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    anomalyId,
    relativePath,
    capturedAtUtc,
    sortOrder,
    sizeBytes,
    sha256,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnomalyPhoto &&
          other.id == this.id &&
          other.anomalyId == this.anomalyId &&
          other.relativePath == this.relativePath &&
          other.capturedAtUtc == this.capturedAtUtc &&
          other.sortOrder == this.sortOrder &&
          other.sizeBytes == this.sizeBytes &&
          other.sha256 == this.sha256);
}

class AnomalyPhotosCompanion extends UpdateCompanion<AnomalyPhoto> {
  final Value<String> id;
  final Value<String> anomalyId;
  final Value<String> relativePath;
  final Value<DateTime> capturedAtUtc;
  final Value<int> sortOrder;
  final Value<int> sizeBytes;
  final Value<String?> sha256;
  final Value<int> rowid;
  const AnomalyPhotosCompanion({
    this.id = const Value.absent(),
    this.anomalyId = const Value.absent(),
    this.relativePath = const Value.absent(),
    this.capturedAtUtc = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnomalyPhotosCompanion.insert({
    required String id,
    required String anomalyId,
    required String relativePath,
    required DateTime capturedAtUtc,
    required int sortOrder,
    required int sizeBytes,
    this.sha256 = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       anomalyId = Value(anomalyId),
       relativePath = Value(relativePath),
       capturedAtUtc = Value(capturedAtUtc),
       sortOrder = Value(sortOrder),
       sizeBytes = Value(sizeBytes);
  static Insertable<AnomalyPhoto> custom({
    Expression<String>? id,
    Expression<String>? anomalyId,
    Expression<String>? relativePath,
    Expression<DateTime>? capturedAtUtc,
    Expression<int>? sortOrder,
    Expression<int>? sizeBytes,
    Expression<String>? sha256,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (anomalyId != null) 'anomaly_id': anomalyId,
      if (relativePath != null) 'relative_path': relativePath,
      if (capturedAtUtc != null) 'captured_at_utc': capturedAtUtc,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (sha256 != null) 'sha256': sha256,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnomalyPhotosCompanion copyWith({
    Value<String>? id,
    Value<String>? anomalyId,
    Value<String>? relativePath,
    Value<DateTime>? capturedAtUtc,
    Value<int>? sortOrder,
    Value<int>? sizeBytes,
    Value<String?>? sha256,
    Value<int>? rowid,
  }) {
    return AnomalyPhotosCompanion(
      id: id ?? this.id,
      anomalyId: anomalyId ?? this.anomalyId,
      relativePath: relativePath ?? this.relativePath,
      capturedAtUtc: capturedAtUtc ?? this.capturedAtUtc,
      sortOrder: sortOrder ?? this.sortOrder,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      sha256: sha256 ?? this.sha256,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (anomalyId.present) {
      map['anomaly_id'] = Variable<String>(anomalyId.value);
    }
    if (relativePath.present) {
      map['relative_path'] = Variable<String>(relativePath.value);
    }
    if (capturedAtUtc.present) {
      map['captured_at_utc'] = Variable<DateTime>(capturedAtUtc.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnomalyPhotosCompanion(')
          ..write('id: $id, ')
          ..write('anomalyId: $anomalyId, ')
          ..write('relativePath: $relativePath, ')
          ..write('capturedAtUtc: $capturedAtUtc, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('sha256: $sha256, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnomalyEventsTable extends AnomalyEvents
    with TableInfo<$AnomalyEventsTable, AnomalyEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnomalyEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _anomalyIdMeta = const VerificationMeta(
    'anomalyId',
  );
  @override
  late final GeneratedColumn<String> anomalyId = GeneratedColumn<String>(
    'anomaly_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actorUserIdMeta = const VerificationMeta(
    'actorUserId',
  );
  @override
  late final GeneratedColumn<String> actorUserId = GeneratedColumn<String>(
    'actor_user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _oldStatusMeta = const VerificationMeta(
    'oldStatus',
  );
  @override
  late final GeneratedColumn<String> oldStatus = GeneratedColumn<String>(
    'old_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _newStatusMeta = const VerificationMeta(
    'newStatus',
  );
  @override
  late final GeneratedColumn<String> newStatus = GeneratedColumn<String>(
    'new_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    anomalyId,
    actorUserId,
    eventType,
    oldStatus,
    newStatus,
    summary,
    metadataJson,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anomaly_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnomalyEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('anomaly_id')) {
      context.handle(
        _anomalyIdMeta,
        anomalyId.isAcceptableOrUnknown(data['anomaly_id']!, _anomalyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_anomalyIdMeta);
    }
    if (data.containsKey('actor_user_id')) {
      context.handle(
        _actorUserIdMeta,
        actorUserId.isAcceptableOrUnknown(
          data['actor_user_id']!,
          _actorUserIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actorUserIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('old_status')) {
      context.handle(
        _oldStatusMeta,
        oldStatus.isAcceptableOrUnknown(data['old_status']!, _oldStatusMeta),
      );
    }
    if (data.containsKey('new_status')) {
      context.handle(
        _newStatusMeta,
        newStatus.isAcceptableOrUnknown(data['new_status']!, _newStatusMeta),
      );
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnomalyEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnomalyEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      anomalyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anomaly_id'],
      )!,
      actorUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_user_id'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      oldStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}old_status'],
      ),
      newStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_status'],
      ),
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      ),
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $AnomalyEventsTable createAlias(String alias) {
    return $AnomalyEventsTable(attachedDatabase, alias);
  }
}

class AnomalyEvent extends DataClass implements Insertable<AnomalyEvent> {
  final String id;
  final String anomalyId;
  final String actorUserId;
  final String eventType;
  final String? oldStatus;
  final String? newStatus;
  final String summary;
  final String? metadataJson;
  final DateTime createdAtUtc;
  const AnomalyEvent({
    required this.id,
    required this.anomalyId,
    required this.actorUserId,
    required this.eventType,
    this.oldStatus,
    this.newStatus,
    required this.summary,
    this.metadataJson,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['anomaly_id'] = Variable<String>(anomalyId);
    map['actor_user_id'] = Variable<String>(actorUserId);
    map['event_type'] = Variable<String>(eventType);
    if (!nullToAbsent || oldStatus != null) {
      map['old_status'] = Variable<String>(oldStatus);
    }
    if (!nullToAbsent || newStatus != null) {
      map['new_status'] = Variable<String>(newStatus);
    }
    map['summary'] = Variable<String>(summary);
    if (!nullToAbsent || metadataJson != null) {
      map['metadata_json'] = Variable<String>(metadataJson);
    }
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    return map;
  }

  AnomalyEventsCompanion toCompanion(bool nullToAbsent) {
    return AnomalyEventsCompanion(
      id: Value(id),
      anomalyId: Value(anomalyId),
      actorUserId: Value(actorUserId),
      eventType: Value(eventType),
      oldStatus: oldStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(oldStatus),
      newStatus: newStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(newStatus),
      summary: Value(summary),
      metadataJson: metadataJson == null && nullToAbsent
          ? const Value.absent()
          : Value(metadataJson),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory AnomalyEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnomalyEvent(
      id: serializer.fromJson<String>(json['id']),
      anomalyId: serializer.fromJson<String>(json['anomalyId']),
      actorUserId: serializer.fromJson<String>(json['actorUserId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      oldStatus: serializer.fromJson<String?>(json['oldStatus']),
      newStatus: serializer.fromJson<String?>(json['newStatus']),
      summary: serializer.fromJson<String>(json['summary']),
      metadataJson: serializer.fromJson<String?>(json['metadataJson']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'anomalyId': serializer.toJson<String>(anomalyId),
      'actorUserId': serializer.toJson<String>(actorUserId),
      'eventType': serializer.toJson<String>(eventType),
      'oldStatus': serializer.toJson<String?>(oldStatus),
      'newStatus': serializer.toJson<String?>(newStatus),
      'summary': serializer.toJson<String>(summary),
      'metadataJson': serializer.toJson<String?>(metadataJson),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
    };
  }

  AnomalyEvent copyWith({
    String? id,
    String? anomalyId,
    String? actorUserId,
    String? eventType,
    Value<String?> oldStatus = const Value.absent(),
    Value<String?> newStatus = const Value.absent(),
    String? summary,
    Value<String?> metadataJson = const Value.absent(),
    DateTime? createdAtUtc,
  }) => AnomalyEvent(
    id: id ?? this.id,
    anomalyId: anomalyId ?? this.anomalyId,
    actorUserId: actorUserId ?? this.actorUserId,
    eventType: eventType ?? this.eventType,
    oldStatus: oldStatus.present ? oldStatus.value : this.oldStatus,
    newStatus: newStatus.present ? newStatus.value : this.newStatus,
    summary: summary ?? this.summary,
    metadataJson: metadataJson.present ? metadataJson.value : this.metadataJson,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  AnomalyEvent copyWithCompanion(AnomalyEventsCompanion data) {
    return AnomalyEvent(
      id: data.id.present ? data.id.value : this.id,
      anomalyId: data.anomalyId.present ? data.anomalyId.value : this.anomalyId,
      actorUserId: data.actorUserId.present
          ? data.actorUserId.value
          : this.actorUserId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      oldStatus: data.oldStatus.present ? data.oldStatus.value : this.oldStatus,
      newStatus: data.newStatus.present ? data.newStatus.value : this.newStatus,
      summary: data.summary.present ? data.summary.value : this.summary,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnomalyEvent(')
          ..write('id: $id, ')
          ..write('anomalyId: $anomalyId, ')
          ..write('actorUserId: $actorUserId, ')
          ..write('eventType: $eventType, ')
          ..write('oldStatus: $oldStatus, ')
          ..write('newStatus: $newStatus, ')
          ..write('summary: $summary, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    anomalyId,
    actorUserId,
    eventType,
    oldStatus,
    newStatus,
    summary,
    metadataJson,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnomalyEvent &&
          other.id == this.id &&
          other.anomalyId == this.anomalyId &&
          other.actorUserId == this.actorUserId &&
          other.eventType == this.eventType &&
          other.oldStatus == this.oldStatus &&
          other.newStatus == this.newStatus &&
          other.summary == this.summary &&
          other.metadataJson == this.metadataJson &&
          other.createdAtUtc == this.createdAtUtc);
}

class AnomalyEventsCompanion extends UpdateCompanion<AnomalyEvent> {
  final Value<String> id;
  final Value<String> anomalyId;
  final Value<String> actorUserId;
  final Value<String> eventType;
  final Value<String?> oldStatus;
  final Value<String?> newStatus;
  final Value<String> summary;
  final Value<String?> metadataJson;
  final Value<DateTime> createdAtUtc;
  final Value<int> rowid;
  const AnomalyEventsCompanion({
    this.id = const Value.absent(),
    this.anomalyId = const Value.absent(),
    this.actorUserId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.oldStatus = const Value.absent(),
    this.newStatus = const Value.absent(),
    this.summary = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnomalyEventsCompanion.insert({
    required String id,
    required String anomalyId,
    required String actorUserId,
    required String eventType,
    this.oldStatus = const Value.absent(),
    this.newStatus = const Value.absent(),
    required String summary,
    this.metadataJson = const Value.absent(),
    required DateTime createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       anomalyId = Value(anomalyId),
       actorUserId = Value(actorUserId),
       eventType = Value(eventType),
       summary = Value(summary),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<AnomalyEvent> custom({
    Expression<String>? id,
    Expression<String>? anomalyId,
    Expression<String>? actorUserId,
    Expression<String>? eventType,
    Expression<String>? oldStatus,
    Expression<String>? newStatus,
    Expression<String>? summary,
    Expression<String>? metadataJson,
    Expression<DateTime>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (anomalyId != null) 'anomaly_id': anomalyId,
      if (actorUserId != null) 'actor_user_id': actorUserId,
      if (eventType != null) 'event_type': eventType,
      if (oldStatus != null) 'old_status': oldStatus,
      if (newStatus != null) 'new_status': newStatus,
      if (summary != null) 'summary': summary,
      if (metadataJson != null) 'metadata_json': metadataJson,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnomalyEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? anomalyId,
    Value<String>? actorUserId,
    Value<String>? eventType,
    Value<String?>? oldStatus,
    Value<String?>? newStatus,
    Value<String>? summary,
    Value<String?>? metadataJson,
    Value<DateTime>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return AnomalyEventsCompanion(
      id: id ?? this.id,
      anomalyId: anomalyId ?? this.anomalyId,
      actorUserId: actorUserId ?? this.actorUserId,
      eventType: eventType ?? this.eventType,
      oldStatus: oldStatus ?? this.oldStatus,
      newStatus: newStatus ?? this.newStatus,
      summary: summary ?? this.summary,
      metadataJson: metadataJson ?? this.metadataJson,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (anomalyId.present) {
      map['anomaly_id'] = Variable<String>(anomalyId.value);
    }
    if (actorUserId.present) {
      map['actor_user_id'] = Variable<String>(actorUserId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (oldStatus.present) {
      map['old_status'] = Variable<String>(oldStatus.value);
    }
    if (newStatus.present) {
      map['new_status'] = Variable<String>(newStatus.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnomalyEventsCompanion(')
          ..write('id: $id, ')
          ..write('anomalyId: $anomalyId, ')
          ..write('actorUserId: $actorUserId, ')
          ..write('eventType: $eventType, ')
          ..write('oldStatus: $oldStatus, ')
          ..write('newStatus: $newStatus, ')
          ..write('summary: $summary, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  late final $AppSessionsTable appSessions = $AppSessionsTable(this);
  late final $AnomaliesTable anomalies = $AnomaliesTable(this);
  late final $AnomalyPhotosTable anomalyPhotos = $AnomalyPhotosTable(this);
  late final $AnomalyEventsTable anomalyEvents = $AnomalyEventsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    users,
    appSessions,
    anomalies,
    anomalyPhotos,
    anomalyEvents,
  ];
}

typedef $$UsersTableCreateCompanionBuilder =
    UsersCompanion Function({
      required String id,
      required String loginId,
      required String displayName,
      required String passwordHash,
      required String passwordSalt,
      Value<String?> recoveryCodeHash,
      Value<String?> recoveryCodeSalt,
      required String role,
      required String status,
      required DateTime createdAtUtc,
      Value<DateTime?> approvedAtUtc,
      Value<String?> approvedByUserId,
      Value<DateTime?> lastLoginAtUtc,
      Value<int> rowid,
    });
typedef $$UsersTableUpdateCompanionBuilder =
    UsersCompanion Function({
      Value<String> id,
      Value<String> loginId,
      Value<String> displayName,
      Value<String> passwordHash,
      Value<String> passwordSalt,
      Value<String?> recoveryCodeHash,
      Value<String?> recoveryCodeSalt,
      Value<String> role,
      Value<String> status,
      Value<DateTime> createdAtUtc,
      Value<DateTime?> approvedAtUtc,
      Value<String?> approvedByUserId,
      Value<DateTime?> lastLoginAtUtc,
      Value<int> rowid,
    });

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loginId => $composableBuilder(
    column: $table.loginId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordSalt => $composableBuilder(
    column: $table.passwordSalt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recoveryCodeHash => $composableBuilder(
    column: $table.recoveryCodeHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recoveryCodeSalt => $composableBuilder(
    column: $table.recoveryCodeSalt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get approvedAtUtc => $composableBuilder(
    column: $table.approvedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get approvedByUserId => $composableBuilder(
    column: $table.approvedByUserId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastLoginAtUtc => $composableBuilder(
    column: $table.lastLoginAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loginId => $composableBuilder(
    column: $table.loginId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordSalt => $composableBuilder(
    column: $table.passwordSalt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recoveryCodeHash => $composableBuilder(
    column: $table.recoveryCodeHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recoveryCodeSalt => $composableBuilder(
    column: $table.recoveryCodeSalt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get approvedAtUtc => $composableBuilder(
    column: $table.approvedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get approvedByUserId => $composableBuilder(
    column: $table.approvedByUserId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastLoginAtUtc => $composableBuilder(
    column: $table.lastLoginAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get loginId =>
      $composableBuilder(column: $table.loginId, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get passwordSalt => $composableBuilder(
    column: $table.passwordSalt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recoveryCodeHash => $composableBuilder(
    column: $table.recoveryCodeHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recoveryCodeSalt => $composableBuilder(
    column: $table.recoveryCodeSalt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get approvedAtUtc => $composableBuilder(
    column: $table.approvedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get approvedByUserId => $composableBuilder(
    column: $table.approvedByUserId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastLoginAtUtc => $composableBuilder(
    column: $table.lastLoginAtUtc,
    builder: (column) => column,
  );
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTable,
          User,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
          User,
          PrefetchHooks Function()
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> loginId = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> passwordHash = const Value.absent(),
                Value<String> passwordSalt = const Value.absent(),
                Value<String?> recoveryCodeHash = const Value.absent(),
                Value<String?> recoveryCodeSalt = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<DateTime?> approvedAtUtc = const Value.absent(),
                Value<String?> approvedByUserId = const Value.absent(),
                Value<DateTime?> lastLoginAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                loginId: loginId,
                displayName: displayName,
                passwordHash: passwordHash,
                passwordSalt: passwordSalt,
                recoveryCodeHash: recoveryCodeHash,
                recoveryCodeSalt: recoveryCodeSalt,
                role: role,
                status: status,
                createdAtUtc: createdAtUtc,
                approvedAtUtc: approvedAtUtc,
                approvedByUserId: approvedByUserId,
                lastLoginAtUtc: lastLoginAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String loginId,
                required String displayName,
                required String passwordHash,
                required String passwordSalt,
                Value<String?> recoveryCodeHash = const Value.absent(),
                Value<String?> recoveryCodeSalt = const Value.absent(),
                required String role,
                required String status,
                required DateTime createdAtUtc,
                Value<DateTime?> approvedAtUtc = const Value.absent(),
                Value<String?> approvedByUserId = const Value.absent(),
                Value<DateTime?> lastLoginAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                loginId: loginId,
                displayName: displayName,
                passwordHash: passwordHash,
                passwordSalt: passwordSalt,
                recoveryCodeHash: recoveryCodeHash,
                recoveryCodeSalt: recoveryCodeSalt,
                role: role,
                status: status,
                createdAtUtc: createdAtUtc,
                approvedAtUtc: approvedAtUtc,
                approvedByUserId: approvedByUserId,
                lastLoginAtUtc: lastLoginAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTable,
      User,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
      User,
      PrefetchHooks Function()
    >;
typedef $$AppSessionsTableCreateCompanionBuilder =
    AppSessionsCompanion Function({
      Value<int> id,
      required String userId,
      required DateTime createdAtUtc,
      required DateTime lastActivityAtUtc,
    });
typedef $$AppSessionsTableUpdateCompanionBuilder =
    AppSessionsCompanion Function({
      Value<int> id,
      Value<String> userId,
      Value<DateTime> createdAtUtc,
      Value<DateTime> lastActivityAtUtc,
    });

class $$AppSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSessionsTable> {
  $$AppSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastActivityAtUtc => $composableBuilder(
    column: $table.lastActivityAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSessionsTable> {
  $$AppSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastActivityAtUtc => $composableBuilder(
    column: $table.lastActivityAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSessionsTable> {
  $$AppSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastActivityAtUtc => $composableBuilder(
    column: $table.lastActivityAtUtc,
    builder: (column) => column,
  );
}

class $$AppSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSessionsTable,
          AppSession,
          $$AppSessionsTableFilterComposer,
          $$AppSessionsTableOrderingComposer,
          $$AppSessionsTableAnnotationComposer,
          $$AppSessionsTableCreateCompanionBuilder,
          $$AppSessionsTableUpdateCompanionBuilder,
          (
            AppSession,
            BaseReferences<_$AppDatabase, $AppSessionsTable, AppSession>,
          ),
          AppSession,
          PrefetchHooks Function()
        > {
  $$AppSessionsTableTableManager(_$AppDatabase db, $AppSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<DateTime> lastActivityAtUtc = const Value.absent(),
              }) => AppSessionsCompanion(
                id: id,
                userId: userId,
                createdAtUtc: createdAtUtc,
                lastActivityAtUtc: lastActivityAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String userId,
                required DateTime createdAtUtc,
                required DateTime lastActivityAtUtc,
              }) => AppSessionsCompanion.insert(
                id: id,
                userId: userId,
                createdAtUtc: createdAtUtc,
                lastActivityAtUtc: lastActivityAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSessionsTable,
      AppSession,
      $$AppSessionsTableFilterComposer,
      $$AppSessionsTableOrderingComposer,
      $$AppSessionsTableAnnotationComposer,
      $$AppSessionsTableCreateCompanionBuilder,
      $$AppSessionsTableUpdateCompanionBuilder,
      (
        AppSession,
        BaseReferences<_$AppDatabase, $AppSessionsTable, AppSession>,
      ),
      AppSession,
      PrefetchHooks Function()
    >;
typedef $$AnomaliesTableCreateCompanionBuilder =
    AnomaliesCompanion Function({
      required String id,
      required String reference,
      required String createdByUserId,
      required String siteId,
      Value<String?> customSiteName,
      Value<String?> equipmentType,
      Value<String?> equipmentCode,
      required String title,
      required String description,
      required String category,
      required String incidentType,
      required String criticality,
      required String status,
      Value<String?> recommendation,
      Value<String?> matchedRuleId,
      Value<double?> matchScore,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<double?> locationAccuracy,
      Value<DateTime?> locationCapturedAtUtc,
      required DateTime occurredAtUtc,
      required DateTime createdAtUtc,
      required DateTime updatedAtUtc,
      Value<DateTime?> resolvedAtUtc,
      Value<DateTime?> closedAtUtc,
      Value<DateTime?> archivedAtUtc,
      Value<String?> archivedByUserId,
      Value<int> rowid,
    });
typedef $$AnomaliesTableUpdateCompanionBuilder =
    AnomaliesCompanion Function({
      Value<String> id,
      Value<String> reference,
      Value<String> createdByUserId,
      Value<String> siteId,
      Value<String?> customSiteName,
      Value<String?> equipmentType,
      Value<String?> equipmentCode,
      Value<String> title,
      Value<String> description,
      Value<String> category,
      Value<String> incidentType,
      Value<String> criticality,
      Value<String> status,
      Value<String?> recommendation,
      Value<String?> matchedRuleId,
      Value<double?> matchScore,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<double?> locationAccuracy,
      Value<DateTime?> locationCapturedAtUtc,
      Value<DateTime> occurredAtUtc,
      Value<DateTime> createdAtUtc,
      Value<DateTime> updatedAtUtc,
      Value<DateTime?> resolvedAtUtc,
      Value<DateTime?> closedAtUtc,
      Value<DateTime?> archivedAtUtc,
      Value<String?> archivedByUserId,
      Value<int> rowid,
    });

class $$AnomaliesTableFilterComposer
    extends Composer<_$AppDatabase, $AnomaliesTable> {
  $$AnomaliesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdByUserId => $composableBuilder(
    column: $table.createdByUserId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get siteId => $composableBuilder(
    column: $table.siteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customSiteName => $composableBuilder(
    column: $table.customSiteName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get equipmentType => $composableBuilder(
    column: $table.equipmentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get equipmentCode => $composableBuilder(
    column: $table.equipmentCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get incidentType => $composableBuilder(
    column: $table.incidentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get criticality => $composableBuilder(
    column: $table.criticality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recommendation => $composableBuilder(
    column: $table.recommendation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get matchedRuleId => $composableBuilder(
    column: $table.matchedRuleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get matchScore => $composableBuilder(
    column: $table.matchScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get locationAccuracy => $composableBuilder(
    column: $table.locationAccuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get locationCapturedAtUtc => $composableBuilder(
    column: $table.locationCapturedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAtUtc => $composableBuilder(
    column: $table.occurredAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get resolvedAtUtc => $composableBuilder(
    column: $table.resolvedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get closedAtUtc => $composableBuilder(
    column: $table.closedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAtUtc => $composableBuilder(
    column: $table.archivedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get archivedByUserId => $composableBuilder(
    column: $table.archivedByUserId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AnomaliesTableOrderingComposer
    extends Composer<_$AppDatabase, $AnomaliesTable> {
  $$AnomaliesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdByUserId => $composableBuilder(
    column: $table.createdByUserId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get siteId => $composableBuilder(
    column: $table.siteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customSiteName => $composableBuilder(
    column: $table.customSiteName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipmentType => $composableBuilder(
    column: $table.equipmentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipmentCode => $composableBuilder(
    column: $table.equipmentCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get incidentType => $composableBuilder(
    column: $table.incidentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get criticality => $composableBuilder(
    column: $table.criticality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recommendation => $composableBuilder(
    column: $table.recommendation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get matchedRuleId => $composableBuilder(
    column: $table.matchedRuleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get matchScore => $composableBuilder(
    column: $table.matchScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get locationAccuracy => $composableBuilder(
    column: $table.locationAccuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get locationCapturedAtUtc => $composableBuilder(
    column: $table.locationCapturedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAtUtc => $composableBuilder(
    column: $table.occurredAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get resolvedAtUtc => $composableBuilder(
    column: $table.resolvedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get closedAtUtc => $composableBuilder(
    column: $table.closedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAtUtc => $composableBuilder(
    column: $table.archivedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get archivedByUserId => $composableBuilder(
    column: $table.archivedByUserId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AnomaliesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnomaliesTable> {
  $$AnomaliesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<String> get createdByUserId => $composableBuilder(
    column: $table.createdByUserId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get siteId =>
      $composableBuilder(column: $table.siteId, builder: (column) => column);

  GeneratedColumn<String> get customSiteName => $composableBuilder(
    column: $table.customSiteName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get equipmentType => $composableBuilder(
    column: $table.equipmentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get equipmentCode => $composableBuilder(
    column: $table.equipmentCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get incidentType => $composableBuilder(
    column: $table.incidentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get criticality => $composableBuilder(
    column: $table.criticality,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get recommendation => $composableBuilder(
    column: $table.recommendation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get matchedRuleId => $composableBuilder(
    column: $table.matchedRuleId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get matchScore => $composableBuilder(
    column: $table.matchScore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get locationAccuracy => $composableBuilder(
    column: $table.locationAccuracy,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get locationCapturedAtUtc => $composableBuilder(
    column: $table.locationCapturedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get occurredAtUtc => $composableBuilder(
    column: $table.occurredAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get resolvedAtUtc => $composableBuilder(
    column: $table.resolvedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get closedAtUtc => $composableBuilder(
    column: $table.closedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get archivedAtUtc => $composableBuilder(
    column: $table.archivedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get archivedByUserId => $composableBuilder(
    column: $table.archivedByUserId,
    builder: (column) => column,
  );
}

class $$AnomaliesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnomaliesTable,
          Anomaly,
          $$AnomaliesTableFilterComposer,
          $$AnomaliesTableOrderingComposer,
          $$AnomaliesTableAnnotationComposer,
          $$AnomaliesTableCreateCompanionBuilder,
          $$AnomaliesTableUpdateCompanionBuilder,
          (Anomaly, BaseReferences<_$AppDatabase, $AnomaliesTable, Anomaly>),
          Anomaly,
          PrefetchHooks Function()
        > {
  $$AnomaliesTableTableManager(_$AppDatabase db, $AnomaliesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnomaliesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnomaliesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnomaliesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<String> createdByUserId = const Value.absent(),
                Value<String> siteId = const Value.absent(),
                Value<String?> customSiteName = const Value.absent(),
                Value<String?> equipmentType = const Value.absent(),
                Value<String?> equipmentCode = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> incidentType = const Value.absent(),
                Value<String> criticality = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> recommendation = const Value.absent(),
                Value<String?> matchedRuleId = const Value.absent(),
                Value<double?> matchScore = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<double?> locationAccuracy = const Value.absent(),
                Value<DateTime?> locationCapturedAtUtc = const Value.absent(),
                Value<DateTime> occurredAtUtc = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<DateTime> updatedAtUtc = const Value.absent(),
                Value<DateTime?> resolvedAtUtc = const Value.absent(),
                Value<DateTime?> closedAtUtc = const Value.absent(),
                Value<DateTime?> archivedAtUtc = const Value.absent(),
                Value<String?> archivedByUserId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnomaliesCompanion(
                id: id,
                reference: reference,
                createdByUserId: createdByUserId,
                siteId: siteId,
                customSiteName: customSiteName,
                equipmentType: equipmentType,
                equipmentCode: equipmentCode,
                title: title,
                description: description,
                category: category,
                incidentType: incidentType,
                criticality: criticality,
                status: status,
                recommendation: recommendation,
                matchedRuleId: matchedRuleId,
                matchScore: matchScore,
                latitude: latitude,
                longitude: longitude,
                locationAccuracy: locationAccuracy,
                locationCapturedAtUtc: locationCapturedAtUtc,
                occurredAtUtc: occurredAtUtc,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                resolvedAtUtc: resolvedAtUtc,
                closedAtUtc: closedAtUtc,
                archivedAtUtc: archivedAtUtc,
                archivedByUserId: archivedByUserId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String reference,
                required String createdByUserId,
                required String siteId,
                Value<String?> customSiteName = const Value.absent(),
                Value<String?> equipmentType = const Value.absent(),
                Value<String?> equipmentCode = const Value.absent(),
                required String title,
                required String description,
                required String category,
                required String incidentType,
                required String criticality,
                required String status,
                Value<String?> recommendation = const Value.absent(),
                Value<String?> matchedRuleId = const Value.absent(),
                Value<double?> matchScore = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<double?> locationAccuracy = const Value.absent(),
                Value<DateTime?> locationCapturedAtUtc = const Value.absent(),
                required DateTime occurredAtUtc,
                required DateTime createdAtUtc,
                required DateTime updatedAtUtc,
                Value<DateTime?> resolvedAtUtc = const Value.absent(),
                Value<DateTime?> closedAtUtc = const Value.absent(),
                Value<DateTime?> archivedAtUtc = const Value.absent(),
                Value<String?> archivedByUserId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnomaliesCompanion.insert(
                id: id,
                reference: reference,
                createdByUserId: createdByUserId,
                siteId: siteId,
                customSiteName: customSiteName,
                equipmentType: equipmentType,
                equipmentCode: equipmentCode,
                title: title,
                description: description,
                category: category,
                incidentType: incidentType,
                criticality: criticality,
                status: status,
                recommendation: recommendation,
                matchedRuleId: matchedRuleId,
                matchScore: matchScore,
                latitude: latitude,
                longitude: longitude,
                locationAccuracy: locationAccuracy,
                locationCapturedAtUtc: locationCapturedAtUtc,
                occurredAtUtc: occurredAtUtc,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                resolvedAtUtc: resolvedAtUtc,
                closedAtUtc: closedAtUtc,
                archivedAtUtc: archivedAtUtc,
                archivedByUserId: archivedByUserId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AnomaliesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnomaliesTable,
      Anomaly,
      $$AnomaliesTableFilterComposer,
      $$AnomaliesTableOrderingComposer,
      $$AnomaliesTableAnnotationComposer,
      $$AnomaliesTableCreateCompanionBuilder,
      $$AnomaliesTableUpdateCompanionBuilder,
      (Anomaly, BaseReferences<_$AppDatabase, $AnomaliesTable, Anomaly>),
      Anomaly,
      PrefetchHooks Function()
    >;
typedef $$AnomalyPhotosTableCreateCompanionBuilder =
    AnomalyPhotosCompanion Function({
      required String id,
      required String anomalyId,
      required String relativePath,
      required DateTime capturedAtUtc,
      required int sortOrder,
      required int sizeBytes,
      Value<String?> sha256,
      Value<int> rowid,
    });
typedef $$AnomalyPhotosTableUpdateCompanionBuilder =
    AnomalyPhotosCompanion Function({
      Value<String> id,
      Value<String> anomalyId,
      Value<String> relativePath,
      Value<DateTime> capturedAtUtc,
      Value<int> sortOrder,
      Value<int> sizeBytes,
      Value<String?> sha256,
      Value<int> rowid,
    });

class $$AnomalyPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $AnomalyPhotosTable> {
  $$AnomalyPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get anomalyId => $composableBuilder(
    column: $table.anomalyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get capturedAtUtc => $composableBuilder(
    column: $table.capturedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AnomalyPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $AnomalyPhotosTable> {
  $$AnomalyPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get anomalyId => $composableBuilder(
    column: $table.anomalyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get capturedAtUtc => $composableBuilder(
    column: $table.capturedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AnomalyPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnomalyPhotosTable> {
  $$AnomalyPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get anomalyId =>
      $composableBuilder(column: $table.anomalyId, builder: (column) => column);

  GeneratedColumn<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get capturedAtUtc => $composableBuilder(
    column: $table.capturedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);
}

class $$AnomalyPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnomalyPhotosTable,
          AnomalyPhoto,
          $$AnomalyPhotosTableFilterComposer,
          $$AnomalyPhotosTableOrderingComposer,
          $$AnomalyPhotosTableAnnotationComposer,
          $$AnomalyPhotosTableCreateCompanionBuilder,
          $$AnomalyPhotosTableUpdateCompanionBuilder,
          (
            AnomalyPhoto,
            BaseReferences<_$AppDatabase, $AnomalyPhotosTable, AnomalyPhoto>,
          ),
          AnomalyPhoto,
          PrefetchHooks Function()
        > {
  $$AnomalyPhotosTableTableManager(_$AppDatabase db, $AnomalyPhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnomalyPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnomalyPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnomalyPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> anomalyId = const Value.absent(),
                Value<String> relativePath = const Value.absent(),
                Value<DateTime> capturedAtUtc = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<String?> sha256 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnomalyPhotosCompanion(
                id: id,
                anomalyId: anomalyId,
                relativePath: relativePath,
                capturedAtUtc: capturedAtUtc,
                sortOrder: sortOrder,
                sizeBytes: sizeBytes,
                sha256: sha256,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String anomalyId,
                required String relativePath,
                required DateTime capturedAtUtc,
                required int sortOrder,
                required int sizeBytes,
                Value<String?> sha256 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnomalyPhotosCompanion.insert(
                id: id,
                anomalyId: anomalyId,
                relativePath: relativePath,
                capturedAtUtc: capturedAtUtc,
                sortOrder: sortOrder,
                sizeBytes: sizeBytes,
                sha256: sha256,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AnomalyPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnomalyPhotosTable,
      AnomalyPhoto,
      $$AnomalyPhotosTableFilterComposer,
      $$AnomalyPhotosTableOrderingComposer,
      $$AnomalyPhotosTableAnnotationComposer,
      $$AnomalyPhotosTableCreateCompanionBuilder,
      $$AnomalyPhotosTableUpdateCompanionBuilder,
      (
        AnomalyPhoto,
        BaseReferences<_$AppDatabase, $AnomalyPhotosTable, AnomalyPhoto>,
      ),
      AnomalyPhoto,
      PrefetchHooks Function()
    >;
typedef $$AnomalyEventsTableCreateCompanionBuilder =
    AnomalyEventsCompanion Function({
      required String id,
      required String anomalyId,
      required String actorUserId,
      required String eventType,
      Value<String?> oldStatus,
      Value<String?> newStatus,
      required String summary,
      Value<String?> metadataJson,
      required DateTime createdAtUtc,
      Value<int> rowid,
    });
typedef $$AnomalyEventsTableUpdateCompanionBuilder =
    AnomalyEventsCompanion Function({
      Value<String> id,
      Value<String> anomalyId,
      Value<String> actorUserId,
      Value<String> eventType,
      Value<String?> oldStatus,
      Value<String?> newStatus,
      Value<String> summary,
      Value<String?> metadataJson,
      Value<DateTime> createdAtUtc,
      Value<int> rowid,
    });

class $$AnomalyEventsTableFilterComposer
    extends Composer<_$AppDatabase, $AnomalyEventsTable> {
  $$AnomalyEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get anomalyId => $composableBuilder(
    column: $table.anomalyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorUserId => $composableBuilder(
    column: $table.actorUserId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oldStatus => $composableBuilder(
    column: $table.oldStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newStatus => $composableBuilder(
    column: $table.newStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AnomalyEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $AnomalyEventsTable> {
  $$AnomalyEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get anomalyId => $composableBuilder(
    column: $table.anomalyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorUserId => $composableBuilder(
    column: $table.actorUserId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oldStatus => $composableBuilder(
    column: $table.oldStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newStatus => $composableBuilder(
    column: $table.newStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AnomalyEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnomalyEventsTable> {
  $$AnomalyEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get anomalyId =>
      $composableBuilder(column: $table.anomalyId, builder: (column) => column);

  GeneratedColumn<String> get actorUserId => $composableBuilder(
    column: $table.actorUserId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get oldStatus =>
      $composableBuilder(column: $table.oldStatus, builder: (column) => column);

  GeneratedColumn<String> get newStatus =>
      $composableBuilder(column: $table.newStatus, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );
}

class $$AnomalyEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnomalyEventsTable,
          AnomalyEvent,
          $$AnomalyEventsTableFilterComposer,
          $$AnomalyEventsTableOrderingComposer,
          $$AnomalyEventsTableAnnotationComposer,
          $$AnomalyEventsTableCreateCompanionBuilder,
          $$AnomalyEventsTableUpdateCompanionBuilder,
          (
            AnomalyEvent,
            BaseReferences<_$AppDatabase, $AnomalyEventsTable, AnomalyEvent>,
          ),
          AnomalyEvent,
          PrefetchHooks Function()
        > {
  $$AnomalyEventsTableTableManager(_$AppDatabase db, $AnomalyEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnomalyEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnomalyEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnomalyEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> anomalyId = const Value.absent(),
                Value<String> actorUserId = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<String?> oldStatus = const Value.absent(),
                Value<String?> newStatus = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String?> metadataJson = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnomalyEventsCompanion(
                id: id,
                anomalyId: anomalyId,
                actorUserId: actorUserId,
                eventType: eventType,
                oldStatus: oldStatus,
                newStatus: newStatus,
                summary: summary,
                metadataJson: metadataJson,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String anomalyId,
                required String actorUserId,
                required String eventType,
                Value<String?> oldStatus = const Value.absent(),
                Value<String?> newStatus = const Value.absent(),
                required String summary,
                Value<String?> metadataJson = const Value.absent(),
                required DateTime createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => AnomalyEventsCompanion.insert(
                id: id,
                anomalyId: anomalyId,
                actorUserId: actorUserId,
                eventType: eventType,
                oldStatus: oldStatus,
                newStatus: newStatus,
                summary: summary,
                metadataJson: metadataJson,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AnomalyEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnomalyEventsTable,
      AnomalyEvent,
      $$AnomalyEventsTableFilterComposer,
      $$AnomalyEventsTableOrderingComposer,
      $$AnomalyEventsTableAnnotationComposer,
      $$AnomalyEventsTableCreateCompanionBuilder,
      $$AnomalyEventsTableUpdateCompanionBuilder,
      (
        AnomalyEvent,
        BaseReferences<_$AppDatabase, $AnomalyEventsTable, AnomalyEvent>,
      ),
      AnomalyEvent,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$AppSessionsTableTableManager get appSessions =>
      $$AppSessionsTableTableManager(_db, _db.appSessions);
  $$AnomaliesTableTableManager get anomalies =>
      $$AnomaliesTableTableManager(_db, _db.anomalies);
  $$AnomalyPhotosTableTableManager get anomalyPhotos =>
      $$AnomalyPhotosTableTableManager(_db, _db.anomalyPhotos);
  $$AnomalyEventsTableTableManager get anomalyEvents =>
      $$AnomalyEventsTableTableManager(_db, _db.anomalyEvents);
}
