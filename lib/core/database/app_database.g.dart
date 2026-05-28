// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ClientesTableTable extends ClientesTable
    with TableInfo<$ClientesTableTable, ClientesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _telefoneMeta = const VerificationMeta(
    'telefone',
  );
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
    'telefone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bairroMeta = const VerificationMeta('bairro');
  @override
  late final GeneratedColumn<String> bairro = GeneratedColumn<String>(
    'bairro',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cidadeMeta = const VerificationMeta('cidade');
  @override
  late final GeneratedColumn<String> cidade = GeneratedColumn<String>(
    'cidade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('São Paulo'),
  );
  static const VerificationMeta _enderecoMeta = const VerificationMeta(
    'endereco',
  );
  @override
  late final GeneratedColumn<String> endereco = GeneratedColumn<String>(
    'endereco',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacoesMeta = const VerificationMeta(
    'observacoes',
  );
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    telefone,
    bairro,
    cidade,
    endereco,
    observacoes,
    criadoEm,
    atualizadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clientes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClientesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('telefone')) {
      context.handle(
        _telefoneMeta,
        telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta),
      );
    } else if (isInserting) {
      context.missing(_telefoneMeta);
    }
    if (data.containsKey('bairro')) {
      context.handle(
        _bairroMeta,
        bairro.isAcceptableOrUnknown(data['bairro']!, _bairroMeta),
      );
    } else if (isInserting) {
      context.missing(_bairroMeta);
    }
    if (data.containsKey('cidade')) {
      context.handle(
        _cidadeMeta,
        cidade.isAcceptableOrUnknown(data['cidade']!, _cidadeMeta),
      );
    }
    if (data.containsKey('endereco')) {
      context.handle(
        _enderecoMeta,
        endereco.isAcceptableOrUnknown(data['endereco']!, _enderecoMeta),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(
        _observacoesMeta,
        observacoes.isAcceptableOrUnknown(
          data['observacoes']!,
          _observacoesMeta,
        ),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      telefone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefone'],
      )!,
      bairro: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bairro'],
      )!,
      cidade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cidade'],
      )!,
      endereco: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}endereco'],
      ),
      observacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes'],
      ),
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}atualizado_em'],
      )!,
    );
  }

  @override
  $ClientesTableTable createAlias(String alias) {
    return $ClientesTableTable(attachedDatabase, alias);
  }
}

class ClientesTableData extends DataClass
    implements Insertable<ClientesTableData> {
  final int id;
  final String nome;
  final String telefone;
  final String bairro;
  final String cidade;
  final String? endereco;
  final String? observacoes;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  const ClientesTableData({
    required this.id,
    required this.nome,
    required this.telefone,
    required this.bairro,
    required this.cidade,
    this.endereco,
    this.observacoes,
    required this.criadoEm,
    required this.atualizadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    map['telefone'] = Variable<String>(telefone);
    map['bairro'] = Variable<String>(bairro);
    map['cidade'] = Variable<String>(cidade);
    if (!nullToAbsent || endereco != null) {
      map['endereco'] = Variable<String>(endereco);
    }
    if (!nullToAbsent || observacoes != null) {
      map['observacoes'] = Variable<String>(observacoes);
    }
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    return map;
  }

  ClientesTableCompanion toCompanion(bool nullToAbsent) {
    return ClientesTableCompanion(
      id: Value(id),
      nome: Value(nome),
      telefone: Value(telefone),
      bairro: Value(bairro),
      cidade: Value(cidade),
      endereco: endereco == null && nullToAbsent
          ? const Value.absent()
          : Value(endereco),
      observacoes: observacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoes),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
    );
  }

  factory ClientesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientesTableData(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      telefone: serializer.fromJson<String>(json['telefone']),
      bairro: serializer.fromJson<String>(json['bairro']),
      cidade: serializer.fromJson<String>(json['cidade']),
      endereco: serializer.fromJson<String?>(json['endereco']),
      observacoes: serializer.fromJson<String?>(json['observacoes']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'telefone': serializer.toJson<String>(telefone),
      'bairro': serializer.toJson<String>(bairro),
      'cidade': serializer.toJson<String>(cidade),
      'endereco': serializer.toJson<String?>(endereco),
      'observacoes': serializer.toJson<String?>(observacoes),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
    };
  }

  ClientesTableData copyWith({
    int? id,
    String? nome,
    String? telefone,
    String? bairro,
    String? cidade,
    Value<String?> endereco = const Value.absent(),
    Value<String?> observacoes = const Value.absent(),
    DateTime? criadoEm,
    DateTime? atualizadoEm,
  }) => ClientesTableData(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    telefone: telefone ?? this.telefone,
    bairro: bairro ?? this.bairro,
    cidade: cidade ?? this.cidade,
    endereco: endereco.present ? endereco.value : this.endereco,
    observacoes: observacoes.present ? observacoes.value : this.observacoes,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
  );
  ClientesTableData copyWithCompanion(ClientesTableCompanion data) {
    return ClientesTableData(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      telefone: data.telefone.present ? data.telefone.value : this.telefone,
      bairro: data.bairro.present ? data.bairro.value : this.bairro,
      cidade: data.cidade.present ? data.cidade.value : this.cidade,
      endereco: data.endereco.present ? data.endereco.value : this.endereco,
      observacoes: data.observacoes.present
          ? data.observacoes.value
          : this.observacoes,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientesTableData(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('telefone: $telefone, ')
          ..write('bairro: $bairro, ')
          ..write('cidade: $cidade, ')
          ..write('endereco: $endereco, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nome,
    telefone,
    bairro,
    cidade,
    endereco,
    observacoes,
    criadoEm,
    atualizadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientesTableData &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.telefone == this.telefone &&
          other.bairro == this.bairro &&
          other.cidade == this.cidade &&
          other.endereco == this.endereco &&
          other.observacoes == this.observacoes &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm);
}

class ClientesTableCompanion extends UpdateCompanion<ClientesTableData> {
  final Value<int> id;
  final Value<String> nome;
  final Value<String> telefone;
  final Value<String> bairro;
  final Value<String> cidade;
  final Value<String?> endereco;
  final Value<String?> observacoes;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  const ClientesTableCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.telefone = const Value.absent(),
    this.bairro = const Value.absent(),
    this.cidade = const Value.absent(),
    this.endereco = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  });
  ClientesTableCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    required String telefone,
    required String bairro,
    this.cidade = const Value.absent(),
    this.endereco = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  }) : nome = Value(nome),
       telefone = Value(telefone),
       bairro = Value(bairro);
  static Insertable<ClientesTableData> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? telefone,
    Expression<String>? bairro,
    Expression<String>? cidade,
    Expression<String>? endereco,
    Expression<String>? observacoes,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (telefone != null) 'telefone': telefone,
      if (bairro != null) 'bairro': bairro,
      if (cidade != null) 'cidade': cidade,
      if (endereco != null) 'endereco': endereco,
      if (observacoes != null) 'observacoes': observacoes,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
    });
  }

  ClientesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<String>? telefone,
    Value<String>? bairro,
    Value<String>? cidade,
    Value<String?>? endereco,
    Value<String?>? observacoes,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
  }) {
    return ClientesTableCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      telefone: telefone ?? this.telefone,
      bairro: bairro ?? this.bairro,
      cidade: cidade ?? this.cidade,
      endereco: endereco ?? this.endereco,
      observacoes: observacoes ?? this.observacoes,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (bairro.present) {
      map['bairro'] = Variable<String>(bairro.value);
    }
    if (cidade.present) {
      map['cidade'] = Variable<String>(cidade.value);
    }
    if (endereco.present) {
      map['endereco'] = Variable<String>(endereco.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientesTableCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('telefone: $telefone, ')
          ..write('bairro: $bairro, ')
          ..write('cidade: $cidade, ')
          ..write('endereco: $endereco, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }
}

class $PetsTableTable extends PetsTable
    with TableInfo<$PetsTableTable, PetsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PetsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _clienteIdMeta = const VerificationMeta(
    'clienteId',
  );
  @override
  late final GeneratedColumn<int> clienteId = GeneratedColumn<int>(
    'cliente_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clientes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _especieMeta = const VerificationMeta(
    'especie',
  );
  @override
  late final GeneratedColumn<String> especie = GeneratedColumn<String>(
    'especie',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _racaMeta = const VerificationMeta('raca');
  @override
  late final GeneratedColumn<String> raca = GeneratedColumn<String>(
    'raca',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pesoMeta = const VerificationMeta('peso');
  @override
  late final GeneratedColumn<double> peso = GeneratedColumn<double>(
    'peso',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sexoMeta = const VerificationMeta('sexo');
  @override
  late final GeneratedColumn<String> sexo = GeneratedColumn<String>(
    'sexo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _castradoMeta = const VerificationMeta(
    'castrado',
  );
  @override
  late final GeneratedColumn<bool> castrado = GeneratedColumn<bool>(
    'castrado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("castrado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dataNascimentoMeta = const VerificationMeta(
    'dataNascimento',
  );
  @override
  late final GeneratedColumn<DateTime> dataNascimento =
      GeneratedColumn<DateTime>(
        'data_nascimento',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _observacoesMeta = const VerificationMeta(
    'observacoes',
  );
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clienteId,
    nome,
    especie,
    raca,
    peso,
    sexo,
    castrado,
    dataNascimento,
    observacoes,
    criadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pets';
  @override
  VerificationContext validateIntegrity(
    Insertable<PetsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cliente_id')) {
      context.handle(
        _clienteIdMeta,
        clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clienteIdMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('especie')) {
      context.handle(
        _especieMeta,
        especie.isAcceptableOrUnknown(data['especie']!, _especieMeta),
      );
    } else if (isInserting) {
      context.missing(_especieMeta);
    }
    if (data.containsKey('raca')) {
      context.handle(
        _racaMeta,
        raca.isAcceptableOrUnknown(data['raca']!, _racaMeta),
      );
    }
    if (data.containsKey('peso')) {
      context.handle(
        _pesoMeta,
        peso.isAcceptableOrUnknown(data['peso']!, _pesoMeta),
      );
    }
    if (data.containsKey('sexo')) {
      context.handle(
        _sexoMeta,
        sexo.isAcceptableOrUnknown(data['sexo']!, _sexoMeta),
      );
    }
    if (data.containsKey('castrado')) {
      context.handle(
        _castradoMeta,
        castrado.isAcceptableOrUnknown(data['castrado']!, _castradoMeta),
      );
    }
    if (data.containsKey('data_nascimento')) {
      context.handle(
        _dataNascimentoMeta,
        dataNascimento.isAcceptableOrUnknown(
          data['data_nascimento']!,
          _dataNascimentoMeta,
        ),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(
        _observacoesMeta,
        observacoes.isAcceptableOrUnknown(
          data['observacoes']!,
          _observacoesMeta,
        ),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PetsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PetsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cliente_id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      especie: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}especie'],
      )!,
      raca: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raca'],
      ),
      peso: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso'],
      ),
      sexo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sexo'],
      ),
      castrado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}castrado'],
      )!,
      dataNascimento: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_nascimento'],
      ),
      observacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes'],
      ),
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
    );
  }

  @override
  $PetsTableTable createAlias(String alias) {
    return $PetsTableTable(attachedDatabase, alias);
  }
}

class PetsTableData extends DataClass implements Insertable<PetsTableData> {
  final int id;
  final int clienteId;
  final String nome;

  /// 'cao' ou 'gato'
  final String especie;
  final String? raca;
  final double? peso;

  /// 'M' ou 'F'
  final String? sexo;
  final bool castrado;
  final DateTime? dataNascimento;
  final String? observacoes;
  final DateTime criadoEm;
  const PetsTableData({
    required this.id,
    required this.clienteId,
    required this.nome,
    required this.especie,
    this.raca,
    this.peso,
    this.sexo,
    required this.castrado,
    this.dataNascimento,
    this.observacoes,
    required this.criadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cliente_id'] = Variable<int>(clienteId);
    map['nome'] = Variable<String>(nome);
    map['especie'] = Variable<String>(especie);
    if (!nullToAbsent || raca != null) {
      map['raca'] = Variable<String>(raca);
    }
    if (!nullToAbsent || peso != null) {
      map['peso'] = Variable<double>(peso);
    }
    if (!nullToAbsent || sexo != null) {
      map['sexo'] = Variable<String>(sexo);
    }
    map['castrado'] = Variable<bool>(castrado);
    if (!nullToAbsent || dataNascimento != null) {
      map['data_nascimento'] = Variable<DateTime>(dataNascimento);
    }
    if (!nullToAbsent || observacoes != null) {
      map['observacoes'] = Variable<String>(observacoes);
    }
    map['criado_em'] = Variable<DateTime>(criadoEm);
    return map;
  }

  PetsTableCompanion toCompanion(bool nullToAbsent) {
    return PetsTableCompanion(
      id: Value(id),
      clienteId: Value(clienteId),
      nome: Value(nome),
      especie: Value(especie),
      raca: raca == null && nullToAbsent ? const Value.absent() : Value(raca),
      peso: peso == null && nullToAbsent ? const Value.absent() : Value(peso),
      sexo: sexo == null && nullToAbsent ? const Value.absent() : Value(sexo),
      castrado: Value(castrado),
      dataNascimento: dataNascimento == null && nullToAbsent
          ? const Value.absent()
          : Value(dataNascimento),
      observacoes: observacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoes),
      criadoEm: Value(criadoEm),
    );
  }

  factory PetsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PetsTableData(
      id: serializer.fromJson<int>(json['id']),
      clienteId: serializer.fromJson<int>(json['clienteId']),
      nome: serializer.fromJson<String>(json['nome']),
      especie: serializer.fromJson<String>(json['especie']),
      raca: serializer.fromJson<String?>(json['raca']),
      peso: serializer.fromJson<double?>(json['peso']),
      sexo: serializer.fromJson<String?>(json['sexo']),
      castrado: serializer.fromJson<bool>(json['castrado']),
      dataNascimento: serializer.fromJson<DateTime?>(json['dataNascimento']),
      observacoes: serializer.fromJson<String?>(json['observacoes']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clienteId': serializer.toJson<int>(clienteId),
      'nome': serializer.toJson<String>(nome),
      'especie': serializer.toJson<String>(especie),
      'raca': serializer.toJson<String?>(raca),
      'peso': serializer.toJson<double?>(peso),
      'sexo': serializer.toJson<String?>(sexo),
      'castrado': serializer.toJson<bool>(castrado),
      'dataNascimento': serializer.toJson<DateTime?>(dataNascimento),
      'observacoes': serializer.toJson<String?>(observacoes),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
    };
  }

  PetsTableData copyWith({
    int? id,
    int? clienteId,
    String? nome,
    String? especie,
    Value<String?> raca = const Value.absent(),
    Value<double?> peso = const Value.absent(),
    Value<String?> sexo = const Value.absent(),
    bool? castrado,
    Value<DateTime?> dataNascimento = const Value.absent(),
    Value<String?> observacoes = const Value.absent(),
    DateTime? criadoEm,
  }) => PetsTableData(
    id: id ?? this.id,
    clienteId: clienteId ?? this.clienteId,
    nome: nome ?? this.nome,
    especie: especie ?? this.especie,
    raca: raca.present ? raca.value : this.raca,
    peso: peso.present ? peso.value : this.peso,
    sexo: sexo.present ? sexo.value : this.sexo,
    castrado: castrado ?? this.castrado,
    dataNascimento: dataNascimento.present
        ? dataNascimento.value
        : this.dataNascimento,
    observacoes: observacoes.present ? observacoes.value : this.observacoes,
    criadoEm: criadoEm ?? this.criadoEm,
  );
  PetsTableData copyWithCompanion(PetsTableCompanion data) {
    return PetsTableData(
      id: data.id.present ? data.id.value : this.id,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      nome: data.nome.present ? data.nome.value : this.nome,
      especie: data.especie.present ? data.especie.value : this.especie,
      raca: data.raca.present ? data.raca.value : this.raca,
      peso: data.peso.present ? data.peso.value : this.peso,
      sexo: data.sexo.present ? data.sexo.value : this.sexo,
      castrado: data.castrado.present ? data.castrado.value : this.castrado,
      dataNascimento: data.dataNascimento.present
          ? data.dataNascimento.value
          : this.dataNascimento,
      observacoes: data.observacoes.present
          ? data.observacoes.value
          : this.observacoes,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PetsTableData(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('nome: $nome, ')
          ..write('especie: $especie, ')
          ..write('raca: $raca, ')
          ..write('peso: $peso, ')
          ..write('sexo: $sexo, ')
          ..write('castrado: $castrado, ')
          ..write('dataNascimento: $dataNascimento, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clienteId,
    nome,
    especie,
    raca,
    peso,
    sexo,
    castrado,
    dataNascimento,
    observacoes,
    criadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PetsTableData &&
          other.id == this.id &&
          other.clienteId == this.clienteId &&
          other.nome == this.nome &&
          other.especie == this.especie &&
          other.raca == this.raca &&
          other.peso == this.peso &&
          other.sexo == this.sexo &&
          other.castrado == this.castrado &&
          other.dataNascimento == this.dataNascimento &&
          other.observacoes == this.observacoes &&
          other.criadoEm == this.criadoEm);
}

class PetsTableCompanion extends UpdateCompanion<PetsTableData> {
  final Value<int> id;
  final Value<int> clienteId;
  final Value<String> nome;
  final Value<String> especie;
  final Value<String?> raca;
  final Value<double?> peso;
  final Value<String?> sexo;
  final Value<bool> castrado;
  final Value<DateTime?> dataNascimento;
  final Value<String?> observacoes;
  final Value<DateTime> criadoEm;
  const PetsTableCompanion({
    this.id = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.nome = const Value.absent(),
    this.especie = const Value.absent(),
    this.raca = const Value.absent(),
    this.peso = const Value.absent(),
    this.sexo = const Value.absent(),
    this.castrado = const Value.absent(),
    this.dataNascimento = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  });
  PetsTableCompanion.insert({
    this.id = const Value.absent(),
    required int clienteId,
    required String nome,
    required String especie,
    this.raca = const Value.absent(),
    this.peso = const Value.absent(),
    this.sexo = const Value.absent(),
    this.castrado = const Value.absent(),
    this.dataNascimento = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  }) : clienteId = Value(clienteId),
       nome = Value(nome),
       especie = Value(especie);
  static Insertable<PetsTableData> custom({
    Expression<int>? id,
    Expression<int>? clienteId,
    Expression<String>? nome,
    Expression<String>? especie,
    Expression<String>? raca,
    Expression<double>? peso,
    Expression<String>? sexo,
    Expression<bool>? castrado,
    Expression<DateTime>? dataNascimento,
    Expression<String>? observacoes,
    Expression<DateTime>? criadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clienteId != null) 'cliente_id': clienteId,
      if (nome != null) 'nome': nome,
      if (especie != null) 'especie': especie,
      if (raca != null) 'raca': raca,
      if (peso != null) 'peso': peso,
      if (sexo != null) 'sexo': sexo,
      if (castrado != null) 'castrado': castrado,
      if (dataNascimento != null) 'data_nascimento': dataNascimento,
      if (observacoes != null) 'observacoes': observacoes,
      if (criadoEm != null) 'criado_em': criadoEm,
    });
  }

  PetsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? clienteId,
    Value<String>? nome,
    Value<String>? especie,
    Value<String?>? raca,
    Value<double?>? peso,
    Value<String?>? sexo,
    Value<bool>? castrado,
    Value<DateTime?>? dataNascimento,
    Value<String?>? observacoes,
    Value<DateTime>? criadoEm,
  }) {
    return PetsTableCompanion(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      nome: nome ?? this.nome,
      especie: especie ?? this.especie,
      raca: raca ?? this.raca,
      peso: peso ?? this.peso,
      sexo: sexo ?? this.sexo,
      castrado: castrado ?? this.castrado,
      dataNascimento: dataNascimento ?? this.dataNascimento,
      observacoes: observacoes ?? this.observacoes,
      criadoEm: criadoEm ?? this.criadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<int>(clienteId.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (especie.present) {
      map['especie'] = Variable<String>(especie.value);
    }
    if (raca.present) {
      map['raca'] = Variable<String>(raca.value);
    }
    if (peso.present) {
      map['peso'] = Variable<double>(peso.value);
    }
    if (sexo.present) {
      map['sexo'] = Variable<String>(sexo.value);
    }
    if (castrado.present) {
      map['castrado'] = Variable<bool>(castrado.value);
    }
    if (dataNascimento.present) {
      map['data_nascimento'] = Variable<DateTime>(dataNascimento.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PetsTableCompanion(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('nome: $nome, ')
          ..write('especie: $especie, ')
          ..write('raca: $raca, ')
          ..write('peso: $peso, ')
          ..write('sexo: $sexo, ')
          ..write('castrado: $castrado, ')
          ..write('dataNascimento: $dataNascimento, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }
}

class $AgendamentosTableTable extends AgendamentosTable
    with TableInfo<$AgendamentosTableTable, AgendamentosTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AgendamentosTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _clienteIdMeta = const VerificationMeta(
    'clienteId',
  );
  @override
  late final GeneratedColumn<int> clienteId = GeneratedColumn<int>(
    'cliente_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clientes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _petIdMeta = const VerificationMeta('petId');
  @override
  late final GeneratedColumn<int> petId = GeneratedColumn<int>(
    'pet_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pets (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dataHoraMeta = const VerificationMeta(
    'dataHora',
  );
  @override
  late final GeneratedColumn<DateTime> dataHora = GeneratedColumn<DateTime>(
    'data_hora',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bairroMeta = const VerificationMeta('bairro');
  @override
  late final GeneratedColumn<String> bairro = GeneratedColumn<String>(
    'bairro',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enderecoMeta = const VerificationMeta(
    'endereco',
  );
  @override
  late final GeneratedColumn<String> endereco = GeneratedColumn<String>(
    'endereco',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('agendado'),
  );
  static const VerificationMeta _motivoConsultaMeta = const VerificationMeta(
    'motivoConsulta',
  );
  @override
  late final GeneratedColumn<String> motivoConsulta = GeneratedColumn<String>(
    'motivo_consulta',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacoesMeta = const VerificationMeta(
    'observacoes',
  );
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clienteId,
    petId,
    dataHora,
    bairro,
    endereco,
    status,
    motivoConsulta,
    observacoes,
    criadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'agendamentos';
  @override
  VerificationContext validateIntegrity(
    Insertable<AgendamentosTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cliente_id')) {
      context.handle(
        _clienteIdMeta,
        clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clienteIdMeta);
    }
    if (data.containsKey('pet_id')) {
      context.handle(
        _petIdMeta,
        petId.isAcceptableOrUnknown(data['pet_id']!, _petIdMeta),
      );
    } else if (isInserting) {
      context.missing(_petIdMeta);
    }
    if (data.containsKey('data_hora')) {
      context.handle(
        _dataHoraMeta,
        dataHora.isAcceptableOrUnknown(data['data_hora']!, _dataHoraMeta),
      );
    } else if (isInserting) {
      context.missing(_dataHoraMeta);
    }
    if (data.containsKey('bairro')) {
      context.handle(
        _bairroMeta,
        bairro.isAcceptableOrUnknown(data['bairro']!, _bairroMeta),
      );
    } else if (isInserting) {
      context.missing(_bairroMeta);
    }
    if (data.containsKey('endereco')) {
      context.handle(
        _enderecoMeta,
        endereco.isAcceptableOrUnknown(data['endereco']!, _enderecoMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('motivo_consulta')) {
      context.handle(
        _motivoConsultaMeta,
        motivoConsulta.isAcceptableOrUnknown(
          data['motivo_consulta']!,
          _motivoConsultaMeta,
        ),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(
        _observacoesMeta,
        observacoes.isAcceptableOrUnknown(
          data['observacoes']!,
          _observacoesMeta,
        ),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AgendamentosTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AgendamentosTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cliente_id'],
      )!,
      petId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pet_id'],
      )!,
      dataHora: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_hora'],
      )!,
      bairro: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bairro'],
      )!,
      endereco: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}endereco'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      motivoConsulta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo_consulta'],
      ),
      observacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes'],
      ),
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
    );
  }

  @override
  $AgendamentosTableTable createAlias(String alias) {
    return $AgendamentosTableTable(attachedDatabase, alias);
  }
}

class AgendamentosTableData extends DataClass
    implements Insertable<AgendamentosTableData> {
  final int id;
  final int clienteId;
  final int petId;
  final DateTime dataHora;
  final String bairro;
  final String? endereco;

  /// 'agendado', 'concluido', 'cancelado'
  final String status;
  final String? motivoConsulta;
  final String? observacoes;
  final DateTime criadoEm;
  const AgendamentosTableData({
    required this.id,
    required this.clienteId,
    required this.petId,
    required this.dataHora,
    required this.bairro,
    this.endereco,
    required this.status,
    this.motivoConsulta,
    this.observacoes,
    required this.criadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cliente_id'] = Variable<int>(clienteId);
    map['pet_id'] = Variable<int>(petId);
    map['data_hora'] = Variable<DateTime>(dataHora);
    map['bairro'] = Variable<String>(bairro);
    if (!nullToAbsent || endereco != null) {
      map['endereco'] = Variable<String>(endereco);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || motivoConsulta != null) {
      map['motivo_consulta'] = Variable<String>(motivoConsulta);
    }
    if (!nullToAbsent || observacoes != null) {
      map['observacoes'] = Variable<String>(observacoes);
    }
    map['criado_em'] = Variable<DateTime>(criadoEm);
    return map;
  }

  AgendamentosTableCompanion toCompanion(bool nullToAbsent) {
    return AgendamentosTableCompanion(
      id: Value(id),
      clienteId: Value(clienteId),
      petId: Value(petId),
      dataHora: Value(dataHora),
      bairro: Value(bairro),
      endereco: endereco == null && nullToAbsent
          ? const Value.absent()
          : Value(endereco),
      status: Value(status),
      motivoConsulta: motivoConsulta == null && nullToAbsent
          ? const Value.absent()
          : Value(motivoConsulta),
      observacoes: observacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoes),
      criadoEm: Value(criadoEm),
    );
  }

  factory AgendamentosTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AgendamentosTableData(
      id: serializer.fromJson<int>(json['id']),
      clienteId: serializer.fromJson<int>(json['clienteId']),
      petId: serializer.fromJson<int>(json['petId']),
      dataHora: serializer.fromJson<DateTime>(json['dataHora']),
      bairro: serializer.fromJson<String>(json['bairro']),
      endereco: serializer.fromJson<String?>(json['endereco']),
      status: serializer.fromJson<String>(json['status']),
      motivoConsulta: serializer.fromJson<String?>(json['motivoConsulta']),
      observacoes: serializer.fromJson<String?>(json['observacoes']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clienteId': serializer.toJson<int>(clienteId),
      'petId': serializer.toJson<int>(petId),
      'dataHora': serializer.toJson<DateTime>(dataHora),
      'bairro': serializer.toJson<String>(bairro),
      'endereco': serializer.toJson<String?>(endereco),
      'status': serializer.toJson<String>(status),
      'motivoConsulta': serializer.toJson<String?>(motivoConsulta),
      'observacoes': serializer.toJson<String?>(observacoes),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
    };
  }

  AgendamentosTableData copyWith({
    int? id,
    int? clienteId,
    int? petId,
    DateTime? dataHora,
    String? bairro,
    Value<String?> endereco = const Value.absent(),
    String? status,
    Value<String?> motivoConsulta = const Value.absent(),
    Value<String?> observacoes = const Value.absent(),
    DateTime? criadoEm,
  }) => AgendamentosTableData(
    id: id ?? this.id,
    clienteId: clienteId ?? this.clienteId,
    petId: petId ?? this.petId,
    dataHora: dataHora ?? this.dataHora,
    bairro: bairro ?? this.bairro,
    endereco: endereco.present ? endereco.value : this.endereco,
    status: status ?? this.status,
    motivoConsulta: motivoConsulta.present
        ? motivoConsulta.value
        : this.motivoConsulta,
    observacoes: observacoes.present ? observacoes.value : this.observacoes,
    criadoEm: criadoEm ?? this.criadoEm,
  );
  AgendamentosTableData copyWithCompanion(AgendamentosTableCompanion data) {
    return AgendamentosTableData(
      id: data.id.present ? data.id.value : this.id,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      petId: data.petId.present ? data.petId.value : this.petId,
      dataHora: data.dataHora.present ? data.dataHora.value : this.dataHora,
      bairro: data.bairro.present ? data.bairro.value : this.bairro,
      endereco: data.endereco.present ? data.endereco.value : this.endereco,
      status: data.status.present ? data.status.value : this.status,
      motivoConsulta: data.motivoConsulta.present
          ? data.motivoConsulta.value
          : this.motivoConsulta,
      observacoes: data.observacoes.present
          ? data.observacoes.value
          : this.observacoes,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AgendamentosTableData(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('petId: $petId, ')
          ..write('dataHora: $dataHora, ')
          ..write('bairro: $bairro, ')
          ..write('endereco: $endereco, ')
          ..write('status: $status, ')
          ..write('motivoConsulta: $motivoConsulta, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clienteId,
    petId,
    dataHora,
    bairro,
    endereco,
    status,
    motivoConsulta,
    observacoes,
    criadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgendamentosTableData &&
          other.id == this.id &&
          other.clienteId == this.clienteId &&
          other.petId == this.petId &&
          other.dataHora == this.dataHora &&
          other.bairro == this.bairro &&
          other.endereco == this.endereco &&
          other.status == this.status &&
          other.motivoConsulta == this.motivoConsulta &&
          other.observacoes == this.observacoes &&
          other.criadoEm == this.criadoEm);
}

class AgendamentosTableCompanion
    extends UpdateCompanion<AgendamentosTableData> {
  final Value<int> id;
  final Value<int> clienteId;
  final Value<int> petId;
  final Value<DateTime> dataHora;
  final Value<String> bairro;
  final Value<String?> endereco;
  final Value<String> status;
  final Value<String?> motivoConsulta;
  final Value<String?> observacoes;
  final Value<DateTime> criadoEm;
  const AgendamentosTableCompanion({
    this.id = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.petId = const Value.absent(),
    this.dataHora = const Value.absent(),
    this.bairro = const Value.absent(),
    this.endereco = const Value.absent(),
    this.status = const Value.absent(),
    this.motivoConsulta = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  });
  AgendamentosTableCompanion.insert({
    this.id = const Value.absent(),
    required int clienteId,
    required int petId,
    required DateTime dataHora,
    required String bairro,
    this.endereco = const Value.absent(),
    this.status = const Value.absent(),
    this.motivoConsulta = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  }) : clienteId = Value(clienteId),
       petId = Value(petId),
       dataHora = Value(dataHora),
       bairro = Value(bairro);
  static Insertable<AgendamentosTableData> custom({
    Expression<int>? id,
    Expression<int>? clienteId,
    Expression<int>? petId,
    Expression<DateTime>? dataHora,
    Expression<String>? bairro,
    Expression<String>? endereco,
    Expression<String>? status,
    Expression<String>? motivoConsulta,
    Expression<String>? observacoes,
    Expression<DateTime>? criadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clienteId != null) 'cliente_id': clienteId,
      if (petId != null) 'pet_id': petId,
      if (dataHora != null) 'data_hora': dataHora,
      if (bairro != null) 'bairro': bairro,
      if (endereco != null) 'endereco': endereco,
      if (status != null) 'status': status,
      if (motivoConsulta != null) 'motivo_consulta': motivoConsulta,
      if (observacoes != null) 'observacoes': observacoes,
      if (criadoEm != null) 'criado_em': criadoEm,
    });
  }

  AgendamentosTableCompanion copyWith({
    Value<int>? id,
    Value<int>? clienteId,
    Value<int>? petId,
    Value<DateTime>? dataHora,
    Value<String>? bairro,
    Value<String?>? endereco,
    Value<String>? status,
    Value<String?>? motivoConsulta,
    Value<String?>? observacoes,
    Value<DateTime>? criadoEm,
  }) {
    return AgendamentosTableCompanion(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      petId: petId ?? this.petId,
      dataHora: dataHora ?? this.dataHora,
      bairro: bairro ?? this.bairro,
      endereco: endereco ?? this.endereco,
      status: status ?? this.status,
      motivoConsulta: motivoConsulta ?? this.motivoConsulta,
      observacoes: observacoes ?? this.observacoes,
      criadoEm: criadoEm ?? this.criadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<int>(clienteId.value);
    }
    if (petId.present) {
      map['pet_id'] = Variable<int>(petId.value);
    }
    if (dataHora.present) {
      map['data_hora'] = Variable<DateTime>(dataHora.value);
    }
    if (bairro.present) {
      map['bairro'] = Variable<String>(bairro.value);
    }
    if (endereco.present) {
      map['endereco'] = Variable<String>(endereco.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (motivoConsulta.present) {
      map['motivo_consulta'] = Variable<String>(motivoConsulta.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AgendamentosTableCompanion(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('petId: $petId, ')
          ..write('dataHora: $dataHora, ')
          ..write('bairro: $bairro, ')
          ..write('endereco: $endereco, ')
          ..write('status: $status, ')
          ..write('motivoConsulta: $motivoConsulta, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }
}

class $ProntuariosTableTable extends ProntuariosTable
    with TableInfo<$ProntuariosTableTable, ProntuariosTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProntuariosTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _petIdMeta = const VerificationMeta('petId');
  @override
  late final GeneratedColumn<int> petId = GeneratedColumn<int>(
    'pet_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pets (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _agendamentoIdMeta = const VerificationMeta(
    'agendamentoId',
  );
  @override
  late final GeneratedColumn<int> agendamentoId = GeneratedColumn<int>(
    'agendamento_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES agendamentos (id)',
    ),
  );
  static const VerificationMeta _dataConsultaMeta = const VerificationMeta(
    'dataConsulta',
  );
  @override
  late final GeneratedColumn<DateTime> dataConsulta = GeneratedColumn<DateTime>(
    'data_consulta',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _queixaPrincipalMeta = const VerificationMeta(
    'queixaPrincipal',
  );
  @override
  late final GeneratedColumn<String> queixaPrincipal = GeneratedColumn<String>(
    'queixa_principal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vacinacaoEmDiaMeta = const VerificationMeta(
    'vacinacaoEmDia',
  );
  @override
  late final GeneratedColumn<bool> vacinacaoEmDia = GeneratedColumn<bool>(
    'vacinacao_em_dia',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("vacinacao_em_dia" IN (0, 1))',
    ),
  );
  static const VerificationMeta _vermifugacaoEmDiaMeta = const VerificationMeta(
    'vermifugacaoEmDia',
  );
  @override
  late final GeneratedColumn<bool> vermifugacaoEmDia = GeneratedColumn<bool>(
    'vermifugacao_em_dia',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("vermifugacao_em_dia" IN (0, 1))',
    ),
  );
  static const VerificationMeta _medicamentosEmUsoMeta = const VerificationMeta(
    'medicamentosEmUso',
  );
  @override
  late final GeneratedColumn<String> medicamentosEmUso =
      GeneratedColumn<String>(
        'medicamentos_em_uso',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _doencasAnterioresMeta = const VerificationMeta(
    'doencasAnteriores',
  );
  @override
  late final GeneratedColumn<String> doencasAnteriores =
      GeneratedColumn<String>(
        'doencas_anteriores',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sintomasMeta = const VerificationMeta(
    'sintomas',
  );
  @override
  late final GeneratedColumn<String> sintomas = GeneratedColumn<String>(
    'sintomas',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alimentacaoNormalMeta = const VerificationMeta(
    'alimentacaoNormal',
  );
  @override
  late final GeneratedColumn<bool> alimentacaoNormal = GeneratedColumn<bool>(
    'alimentacao_normal',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("alimentacao_normal" IN (0, 1))',
    ),
  );
  static const VerificationMeta _aguaNormalMeta = const VerificationMeta(
    'aguaNormal',
  );
  @override
  late final GeneratedColumn<bool> aguaNormal = GeneratedColumn<bool>(
    'agua_normal',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("agua_normal" IN (0, 1))',
    ),
  );
  static const VerificationMeta _fezesMeta = const VerificationMeta('fezes');
  @override
  late final GeneratedColumn<String> fezes = GeneratedColumn<String>(
    'fezes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _temperaturaMeta = const VerificationMeta(
    'temperatura',
  );
  @override
  late final GeneratedColumn<double> temperatura = GeneratedColumn<double>(
    'temperatura',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mucosasMeta = const VerificationMeta(
    'mucosas',
  );
  @override
  late final GeneratedColumn<String> mucosas = GeneratedColumn<String>(
    'mucosas',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _achadosMeta = const VerificationMeta(
    'achados',
  );
  @override
  late final GeneratedColumn<String> achados = GeneratedColumn<String>(
    'achados',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hipoteseDiagnosticaMeta =
      const VerificationMeta('hipoteseDiagnostica');
  @override
  late final GeneratedColumn<String> hipoteseDiagnostica =
      GeneratedColumn<String>(
        'hipotese_diagnostica',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _medicamentosPrescritosMeta =
      const VerificationMeta('medicamentosPrescritos');
  @override
  late final GeneratedColumn<String> medicamentosPrescritos =
      GeneratedColumn<String>(
        'medicamentos_prescritos',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _examesSolicitadosMeta = const VerificationMeta(
    'examesSolicitados',
  );
  @override
  late final GeneratedColumn<String> examesSolicitados =
      GeneratedColumn<String>(
        'exames_solicitados',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _retornoEmDiasMeta = const VerificationMeta(
    'retornoEmDias',
  );
  @override
  late final GeneratedColumn<int> retornoEmDias = GeneratedColumn<int>(
    'retorno_em_dias',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacoesMeta = const VerificationMeta(
    'observacoes',
  );
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pesoMeta = const VerificationMeta('peso');
  @override
  late final GeneratedColumn<double> peso = GeneratedColumn<double>(
    'peso',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vacinasAplicadasMeta = const VerificationMeta(
    'vacinasAplicadas',
  );
  @override
  late final GeneratedColumn<String> vacinasAplicadas = GeneratedColumn<String>(
    'vacinas_aplicadas',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    petId,
    agendamentoId,
    dataConsulta,
    queixaPrincipal,
    vacinacaoEmDia,
    vermifugacaoEmDia,
    medicamentosEmUso,
    doencasAnteriores,
    sintomas,
    alimentacaoNormal,
    aguaNormal,
    fezes,
    temperatura,
    mucosas,
    achados,
    hipoteseDiagnostica,
    medicamentosPrescritos,
    examesSolicitados,
    retornoEmDias,
    observacoes,
    peso,
    vacinasAplicadas,
    criadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prontuarios';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProntuariosTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pet_id')) {
      context.handle(
        _petIdMeta,
        petId.isAcceptableOrUnknown(data['pet_id']!, _petIdMeta),
      );
    } else if (isInserting) {
      context.missing(_petIdMeta);
    }
    if (data.containsKey('agendamento_id')) {
      context.handle(
        _agendamentoIdMeta,
        agendamentoId.isAcceptableOrUnknown(
          data['agendamento_id']!,
          _agendamentoIdMeta,
        ),
      );
    }
    if (data.containsKey('data_consulta')) {
      context.handle(
        _dataConsultaMeta,
        dataConsulta.isAcceptableOrUnknown(
          data['data_consulta']!,
          _dataConsultaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dataConsultaMeta);
    }
    if (data.containsKey('queixa_principal')) {
      context.handle(
        _queixaPrincipalMeta,
        queixaPrincipal.isAcceptableOrUnknown(
          data['queixa_principal']!,
          _queixaPrincipalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_queixaPrincipalMeta);
    }
    if (data.containsKey('vacinacao_em_dia')) {
      context.handle(
        _vacinacaoEmDiaMeta,
        vacinacaoEmDia.isAcceptableOrUnknown(
          data['vacinacao_em_dia']!,
          _vacinacaoEmDiaMeta,
        ),
      );
    }
    if (data.containsKey('vermifugacao_em_dia')) {
      context.handle(
        _vermifugacaoEmDiaMeta,
        vermifugacaoEmDia.isAcceptableOrUnknown(
          data['vermifugacao_em_dia']!,
          _vermifugacaoEmDiaMeta,
        ),
      );
    }
    if (data.containsKey('medicamentos_em_uso')) {
      context.handle(
        _medicamentosEmUsoMeta,
        medicamentosEmUso.isAcceptableOrUnknown(
          data['medicamentos_em_uso']!,
          _medicamentosEmUsoMeta,
        ),
      );
    }
    if (data.containsKey('doencas_anteriores')) {
      context.handle(
        _doencasAnterioresMeta,
        doencasAnteriores.isAcceptableOrUnknown(
          data['doencas_anteriores']!,
          _doencasAnterioresMeta,
        ),
      );
    }
    if (data.containsKey('sintomas')) {
      context.handle(
        _sintomasMeta,
        sintomas.isAcceptableOrUnknown(data['sintomas']!, _sintomasMeta),
      );
    }
    if (data.containsKey('alimentacao_normal')) {
      context.handle(
        _alimentacaoNormalMeta,
        alimentacaoNormal.isAcceptableOrUnknown(
          data['alimentacao_normal']!,
          _alimentacaoNormalMeta,
        ),
      );
    }
    if (data.containsKey('agua_normal')) {
      context.handle(
        _aguaNormalMeta,
        aguaNormal.isAcceptableOrUnknown(data['agua_normal']!, _aguaNormalMeta),
      );
    }
    if (data.containsKey('fezes')) {
      context.handle(
        _fezesMeta,
        fezes.isAcceptableOrUnknown(data['fezes']!, _fezesMeta),
      );
    }
    if (data.containsKey('temperatura')) {
      context.handle(
        _temperaturaMeta,
        temperatura.isAcceptableOrUnknown(
          data['temperatura']!,
          _temperaturaMeta,
        ),
      );
    }
    if (data.containsKey('mucosas')) {
      context.handle(
        _mucosasMeta,
        mucosas.isAcceptableOrUnknown(data['mucosas']!, _mucosasMeta),
      );
    }
    if (data.containsKey('achados')) {
      context.handle(
        _achadosMeta,
        achados.isAcceptableOrUnknown(data['achados']!, _achadosMeta),
      );
    }
    if (data.containsKey('hipotese_diagnostica')) {
      context.handle(
        _hipoteseDiagnosticaMeta,
        hipoteseDiagnostica.isAcceptableOrUnknown(
          data['hipotese_diagnostica']!,
          _hipoteseDiagnosticaMeta,
        ),
      );
    }
    if (data.containsKey('medicamentos_prescritos')) {
      context.handle(
        _medicamentosPrescritosMeta,
        medicamentosPrescritos.isAcceptableOrUnknown(
          data['medicamentos_prescritos']!,
          _medicamentosPrescritosMeta,
        ),
      );
    }
    if (data.containsKey('exames_solicitados')) {
      context.handle(
        _examesSolicitadosMeta,
        examesSolicitados.isAcceptableOrUnknown(
          data['exames_solicitados']!,
          _examesSolicitadosMeta,
        ),
      );
    }
    if (data.containsKey('retorno_em_dias')) {
      context.handle(
        _retornoEmDiasMeta,
        retornoEmDias.isAcceptableOrUnknown(
          data['retorno_em_dias']!,
          _retornoEmDiasMeta,
        ),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(
        _observacoesMeta,
        observacoes.isAcceptableOrUnknown(
          data['observacoes']!,
          _observacoesMeta,
        ),
      );
    }
    if (data.containsKey('peso')) {
      context.handle(
        _pesoMeta,
        peso.isAcceptableOrUnknown(data['peso']!, _pesoMeta),
      );
    }
    if (data.containsKey('vacinas_aplicadas')) {
      context.handle(
        _vacinasAplicadasMeta,
        vacinasAplicadas.isAcceptableOrUnknown(
          data['vacinas_aplicadas']!,
          _vacinasAplicadasMeta,
        ),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProntuariosTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProntuariosTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      petId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pet_id'],
      )!,
      agendamentoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}agendamento_id'],
      ),
      dataConsulta: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_consulta'],
      )!,
      queixaPrincipal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}queixa_principal'],
      )!,
      vacinacaoEmDia: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}vacinacao_em_dia'],
      ),
      vermifugacaoEmDia: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}vermifugacao_em_dia'],
      ),
      medicamentosEmUso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medicamentos_em_uso'],
      ),
      doencasAnteriores: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}doencas_anteriores'],
      ),
      sintomas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sintomas'],
      ),
      alimentacaoNormal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}alimentacao_normal'],
      ),
      aguaNormal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}agua_normal'],
      ),
      fezes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fezes'],
      ),
      temperatura: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temperatura'],
      ),
      mucosas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mucosas'],
      ),
      achados: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}achados'],
      ),
      hipoteseDiagnostica: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hipotese_diagnostica'],
      ),
      medicamentosPrescritos: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medicamentos_prescritos'],
      ),
      examesSolicitados: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exames_solicitados'],
      ),
      retornoEmDias: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retorno_em_dias'],
      ),
      observacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes'],
      ),
      peso: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso'],
      ),
      vacinasAplicadas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vacinas_aplicadas'],
      ),
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
    );
  }

  @override
  $ProntuariosTableTable createAlias(String alias) {
    return $ProntuariosTableTable(attachedDatabase, alias);
  }
}

class ProntuariosTableData extends DataClass
    implements Insertable<ProntuariosTableData> {
  final int id;
  final int petId;
  final int? agendamentoId;
  final DateTime dataConsulta;
  final String queixaPrincipal;
  final bool? vacinacaoEmDia;
  final bool? vermifugacaoEmDia;
  final String? medicamentosEmUso;
  final String? doencasAnteriores;
  final String? sintomas;
  final bool? alimentacaoNormal;
  final bool? aguaNormal;
  final String? fezes;
  final double? temperatura;
  final String? mucosas;
  final String? achados;
  final String? hipoteseDiagnostica;
  final String? medicamentosPrescritos;
  final String? examesSolicitados;
  final int? retornoEmDias;
  final String? observacoes;
  final double? peso;
  final String? vacinasAplicadas;
  final DateTime criadoEm;
  const ProntuariosTableData({
    required this.id,
    required this.petId,
    this.agendamentoId,
    required this.dataConsulta,
    required this.queixaPrincipal,
    this.vacinacaoEmDia,
    this.vermifugacaoEmDia,
    this.medicamentosEmUso,
    this.doencasAnteriores,
    this.sintomas,
    this.alimentacaoNormal,
    this.aguaNormal,
    this.fezes,
    this.temperatura,
    this.mucosas,
    this.achados,
    this.hipoteseDiagnostica,
    this.medicamentosPrescritos,
    this.examesSolicitados,
    this.retornoEmDias,
    this.observacoes,
    this.peso,
    this.vacinasAplicadas,
    required this.criadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pet_id'] = Variable<int>(petId);
    if (!nullToAbsent || agendamentoId != null) {
      map['agendamento_id'] = Variable<int>(agendamentoId);
    }
    map['data_consulta'] = Variable<DateTime>(dataConsulta);
    map['queixa_principal'] = Variable<String>(queixaPrincipal);
    if (!nullToAbsent || vacinacaoEmDia != null) {
      map['vacinacao_em_dia'] = Variable<bool>(vacinacaoEmDia);
    }
    if (!nullToAbsent || vermifugacaoEmDia != null) {
      map['vermifugacao_em_dia'] = Variable<bool>(vermifugacaoEmDia);
    }
    if (!nullToAbsent || medicamentosEmUso != null) {
      map['medicamentos_em_uso'] = Variable<String>(medicamentosEmUso);
    }
    if (!nullToAbsent || doencasAnteriores != null) {
      map['doencas_anteriores'] = Variable<String>(doencasAnteriores);
    }
    if (!nullToAbsent || sintomas != null) {
      map['sintomas'] = Variable<String>(sintomas);
    }
    if (!nullToAbsent || alimentacaoNormal != null) {
      map['alimentacao_normal'] = Variable<bool>(alimentacaoNormal);
    }
    if (!nullToAbsent || aguaNormal != null) {
      map['agua_normal'] = Variable<bool>(aguaNormal);
    }
    if (!nullToAbsent || fezes != null) {
      map['fezes'] = Variable<String>(fezes);
    }
    if (!nullToAbsent || temperatura != null) {
      map['temperatura'] = Variable<double>(temperatura);
    }
    if (!nullToAbsent || mucosas != null) {
      map['mucosas'] = Variable<String>(mucosas);
    }
    if (!nullToAbsent || achados != null) {
      map['achados'] = Variable<String>(achados);
    }
    if (!nullToAbsent || hipoteseDiagnostica != null) {
      map['hipotese_diagnostica'] = Variable<String>(hipoteseDiagnostica);
    }
    if (!nullToAbsent || medicamentosPrescritos != null) {
      map['medicamentos_prescritos'] = Variable<String>(medicamentosPrescritos);
    }
    if (!nullToAbsent || examesSolicitados != null) {
      map['exames_solicitados'] = Variable<String>(examesSolicitados);
    }
    if (!nullToAbsent || retornoEmDias != null) {
      map['retorno_em_dias'] = Variable<int>(retornoEmDias);
    }
    if (!nullToAbsent || observacoes != null) {
      map['observacoes'] = Variable<String>(observacoes);
    }
    if (!nullToAbsent || peso != null) {
      map['peso'] = Variable<double>(peso);
    }
    if (!nullToAbsent || vacinasAplicadas != null) {
      map['vacinas_aplicadas'] = Variable<String>(vacinasAplicadas);
    }
    map['criado_em'] = Variable<DateTime>(criadoEm);
    return map;
  }

  ProntuariosTableCompanion toCompanion(bool nullToAbsent) {
    return ProntuariosTableCompanion(
      id: Value(id),
      petId: Value(petId),
      agendamentoId: agendamentoId == null && nullToAbsent
          ? const Value.absent()
          : Value(agendamentoId),
      dataConsulta: Value(dataConsulta),
      queixaPrincipal: Value(queixaPrincipal),
      vacinacaoEmDia: vacinacaoEmDia == null && nullToAbsent
          ? const Value.absent()
          : Value(vacinacaoEmDia),
      vermifugacaoEmDia: vermifugacaoEmDia == null && nullToAbsent
          ? const Value.absent()
          : Value(vermifugacaoEmDia),
      medicamentosEmUso: medicamentosEmUso == null && nullToAbsent
          ? const Value.absent()
          : Value(medicamentosEmUso),
      doencasAnteriores: doencasAnteriores == null && nullToAbsent
          ? const Value.absent()
          : Value(doencasAnteriores),
      sintomas: sintomas == null && nullToAbsent
          ? const Value.absent()
          : Value(sintomas),
      alimentacaoNormal: alimentacaoNormal == null && nullToAbsent
          ? const Value.absent()
          : Value(alimentacaoNormal),
      aguaNormal: aguaNormal == null && nullToAbsent
          ? const Value.absent()
          : Value(aguaNormal),
      fezes: fezes == null && nullToAbsent
          ? const Value.absent()
          : Value(fezes),
      temperatura: temperatura == null && nullToAbsent
          ? const Value.absent()
          : Value(temperatura),
      mucosas: mucosas == null && nullToAbsent
          ? const Value.absent()
          : Value(mucosas),
      achados: achados == null && nullToAbsent
          ? const Value.absent()
          : Value(achados),
      hipoteseDiagnostica: hipoteseDiagnostica == null && nullToAbsent
          ? const Value.absent()
          : Value(hipoteseDiagnostica),
      medicamentosPrescritos: medicamentosPrescritos == null && nullToAbsent
          ? const Value.absent()
          : Value(medicamentosPrescritos),
      examesSolicitados: examesSolicitados == null && nullToAbsent
          ? const Value.absent()
          : Value(examesSolicitados),
      retornoEmDias: retornoEmDias == null && nullToAbsent
          ? const Value.absent()
          : Value(retornoEmDias),
      observacoes: observacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoes),
      peso: peso == null && nullToAbsent ? const Value.absent() : Value(peso),
      vacinasAplicadas: vacinasAplicadas == null && nullToAbsent
          ? const Value.absent()
          : Value(vacinasAplicadas),
      criadoEm: Value(criadoEm),
    );
  }

  factory ProntuariosTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProntuariosTableData(
      id: serializer.fromJson<int>(json['id']),
      petId: serializer.fromJson<int>(json['petId']),
      agendamentoId: serializer.fromJson<int?>(json['agendamentoId']),
      dataConsulta: serializer.fromJson<DateTime>(json['dataConsulta']),
      queixaPrincipal: serializer.fromJson<String>(json['queixaPrincipal']),
      vacinacaoEmDia: serializer.fromJson<bool?>(json['vacinacaoEmDia']),
      vermifugacaoEmDia: serializer.fromJson<bool?>(json['vermifugacaoEmDia']),
      medicamentosEmUso: serializer.fromJson<String?>(
        json['medicamentosEmUso'],
      ),
      doencasAnteriores: serializer.fromJson<String?>(
        json['doencasAnteriores'],
      ),
      sintomas: serializer.fromJson<String?>(json['sintomas']),
      alimentacaoNormal: serializer.fromJson<bool?>(json['alimentacaoNormal']),
      aguaNormal: serializer.fromJson<bool?>(json['aguaNormal']),
      fezes: serializer.fromJson<String?>(json['fezes']),
      temperatura: serializer.fromJson<double?>(json['temperatura']),
      mucosas: serializer.fromJson<String?>(json['mucosas']),
      achados: serializer.fromJson<String?>(json['achados']),
      hipoteseDiagnostica: serializer.fromJson<String?>(
        json['hipoteseDiagnostica'],
      ),
      medicamentosPrescritos: serializer.fromJson<String?>(
        json['medicamentosPrescritos'],
      ),
      examesSolicitados: serializer.fromJson<String?>(
        json['examesSolicitados'],
      ),
      retornoEmDias: serializer.fromJson<int?>(json['retornoEmDias']),
      observacoes: serializer.fromJson<String?>(json['observacoes']),
      peso: serializer.fromJson<double?>(json['peso']),
      vacinasAplicadas: serializer.fromJson<String?>(json['vacinasAplicadas']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'petId': serializer.toJson<int>(petId),
      'agendamentoId': serializer.toJson<int?>(agendamentoId),
      'dataConsulta': serializer.toJson<DateTime>(dataConsulta),
      'queixaPrincipal': serializer.toJson<String>(queixaPrincipal),
      'vacinacaoEmDia': serializer.toJson<bool?>(vacinacaoEmDia),
      'vermifugacaoEmDia': serializer.toJson<bool?>(vermifugacaoEmDia),
      'medicamentosEmUso': serializer.toJson<String?>(medicamentosEmUso),
      'doencasAnteriores': serializer.toJson<String?>(doencasAnteriores),
      'sintomas': serializer.toJson<String?>(sintomas),
      'alimentacaoNormal': serializer.toJson<bool?>(alimentacaoNormal),
      'aguaNormal': serializer.toJson<bool?>(aguaNormal),
      'fezes': serializer.toJson<String?>(fezes),
      'temperatura': serializer.toJson<double?>(temperatura),
      'mucosas': serializer.toJson<String?>(mucosas),
      'achados': serializer.toJson<String?>(achados),
      'hipoteseDiagnostica': serializer.toJson<String?>(hipoteseDiagnostica),
      'medicamentosPrescritos': serializer.toJson<String?>(
        medicamentosPrescritos,
      ),
      'examesSolicitados': serializer.toJson<String?>(examesSolicitados),
      'retornoEmDias': serializer.toJson<int?>(retornoEmDias),
      'observacoes': serializer.toJson<String?>(observacoes),
      'peso': serializer.toJson<double?>(peso),
      'vacinasAplicadas': serializer.toJson<String?>(vacinasAplicadas),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
    };
  }

  ProntuariosTableData copyWith({
    int? id,
    int? petId,
    Value<int?> agendamentoId = const Value.absent(),
    DateTime? dataConsulta,
    String? queixaPrincipal,
    Value<bool?> vacinacaoEmDia = const Value.absent(),
    Value<bool?> vermifugacaoEmDia = const Value.absent(),
    Value<String?> medicamentosEmUso = const Value.absent(),
    Value<String?> doencasAnteriores = const Value.absent(),
    Value<String?> sintomas = const Value.absent(),
    Value<bool?> alimentacaoNormal = const Value.absent(),
    Value<bool?> aguaNormal = const Value.absent(),
    Value<String?> fezes = const Value.absent(),
    Value<double?> temperatura = const Value.absent(),
    Value<String?> mucosas = const Value.absent(),
    Value<String?> achados = const Value.absent(),
    Value<String?> hipoteseDiagnostica = const Value.absent(),
    Value<String?> medicamentosPrescritos = const Value.absent(),
    Value<String?> examesSolicitados = const Value.absent(),
    Value<int?> retornoEmDias = const Value.absent(),
    Value<String?> observacoes = const Value.absent(),
    Value<double?> peso = const Value.absent(),
    Value<String?> vacinasAplicadas = const Value.absent(),
    DateTime? criadoEm,
  }) => ProntuariosTableData(
    id: id ?? this.id,
    petId: petId ?? this.petId,
    agendamentoId: agendamentoId.present
        ? agendamentoId.value
        : this.agendamentoId,
    dataConsulta: dataConsulta ?? this.dataConsulta,
    queixaPrincipal: queixaPrincipal ?? this.queixaPrincipal,
    vacinacaoEmDia: vacinacaoEmDia.present
        ? vacinacaoEmDia.value
        : this.vacinacaoEmDia,
    vermifugacaoEmDia: vermifugacaoEmDia.present
        ? vermifugacaoEmDia.value
        : this.vermifugacaoEmDia,
    medicamentosEmUso: medicamentosEmUso.present
        ? medicamentosEmUso.value
        : this.medicamentosEmUso,
    doencasAnteriores: doencasAnteriores.present
        ? doencasAnteriores.value
        : this.doencasAnteriores,
    sintomas: sintomas.present ? sintomas.value : this.sintomas,
    alimentacaoNormal: alimentacaoNormal.present
        ? alimentacaoNormal.value
        : this.alimentacaoNormal,
    aguaNormal: aguaNormal.present ? aguaNormal.value : this.aguaNormal,
    fezes: fezes.present ? fezes.value : this.fezes,
    temperatura: temperatura.present ? temperatura.value : this.temperatura,
    mucosas: mucosas.present ? mucosas.value : this.mucosas,
    achados: achados.present ? achados.value : this.achados,
    hipoteseDiagnostica: hipoteseDiagnostica.present
        ? hipoteseDiagnostica.value
        : this.hipoteseDiagnostica,
    medicamentosPrescritos: medicamentosPrescritos.present
        ? medicamentosPrescritos.value
        : this.medicamentosPrescritos,
    examesSolicitados: examesSolicitados.present
        ? examesSolicitados.value
        : this.examesSolicitados,
    retornoEmDias: retornoEmDias.present
        ? retornoEmDias.value
        : this.retornoEmDias,
    observacoes: observacoes.present ? observacoes.value : this.observacoes,
    peso: peso.present ? peso.value : this.peso,
    vacinasAplicadas: vacinasAplicadas.present
        ? vacinasAplicadas.value
        : this.vacinasAplicadas,
    criadoEm: criadoEm ?? this.criadoEm,
  );
  ProntuariosTableData copyWithCompanion(ProntuariosTableCompanion data) {
    return ProntuariosTableData(
      id: data.id.present ? data.id.value : this.id,
      petId: data.petId.present ? data.petId.value : this.petId,
      agendamentoId: data.agendamentoId.present
          ? data.agendamentoId.value
          : this.agendamentoId,
      dataConsulta: data.dataConsulta.present
          ? data.dataConsulta.value
          : this.dataConsulta,
      queixaPrincipal: data.queixaPrincipal.present
          ? data.queixaPrincipal.value
          : this.queixaPrincipal,
      vacinacaoEmDia: data.vacinacaoEmDia.present
          ? data.vacinacaoEmDia.value
          : this.vacinacaoEmDia,
      vermifugacaoEmDia: data.vermifugacaoEmDia.present
          ? data.vermifugacaoEmDia.value
          : this.vermifugacaoEmDia,
      medicamentosEmUso: data.medicamentosEmUso.present
          ? data.medicamentosEmUso.value
          : this.medicamentosEmUso,
      doencasAnteriores: data.doencasAnteriores.present
          ? data.doencasAnteriores.value
          : this.doencasAnteriores,
      sintomas: data.sintomas.present ? data.sintomas.value : this.sintomas,
      alimentacaoNormal: data.alimentacaoNormal.present
          ? data.alimentacaoNormal.value
          : this.alimentacaoNormal,
      aguaNormal: data.aguaNormal.present
          ? data.aguaNormal.value
          : this.aguaNormal,
      fezes: data.fezes.present ? data.fezes.value : this.fezes,
      temperatura: data.temperatura.present
          ? data.temperatura.value
          : this.temperatura,
      mucosas: data.mucosas.present ? data.mucosas.value : this.mucosas,
      achados: data.achados.present ? data.achados.value : this.achados,
      hipoteseDiagnostica: data.hipoteseDiagnostica.present
          ? data.hipoteseDiagnostica.value
          : this.hipoteseDiagnostica,
      medicamentosPrescritos: data.medicamentosPrescritos.present
          ? data.medicamentosPrescritos.value
          : this.medicamentosPrescritos,
      examesSolicitados: data.examesSolicitados.present
          ? data.examesSolicitados.value
          : this.examesSolicitados,
      retornoEmDias: data.retornoEmDias.present
          ? data.retornoEmDias.value
          : this.retornoEmDias,
      observacoes: data.observacoes.present
          ? data.observacoes.value
          : this.observacoes,
      peso: data.peso.present ? data.peso.value : this.peso,
      vacinasAplicadas: data.vacinasAplicadas.present
          ? data.vacinasAplicadas.value
          : this.vacinasAplicadas,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProntuariosTableData(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('agendamentoId: $agendamentoId, ')
          ..write('dataConsulta: $dataConsulta, ')
          ..write('queixaPrincipal: $queixaPrincipal, ')
          ..write('vacinacaoEmDia: $vacinacaoEmDia, ')
          ..write('vermifugacaoEmDia: $vermifugacaoEmDia, ')
          ..write('medicamentosEmUso: $medicamentosEmUso, ')
          ..write('doencasAnteriores: $doencasAnteriores, ')
          ..write('sintomas: $sintomas, ')
          ..write('alimentacaoNormal: $alimentacaoNormal, ')
          ..write('aguaNormal: $aguaNormal, ')
          ..write('fezes: $fezes, ')
          ..write('temperatura: $temperatura, ')
          ..write('mucosas: $mucosas, ')
          ..write('achados: $achados, ')
          ..write('hipoteseDiagnostica: $hipoteseDiagnostica, ')
          ..write('medicamentosPrescritos: $medicamentosPrescritos, ')
          ..write('examesSolicitados: $examesSolicitados, ')
          ..write('retornoEmDias: $retornoEmDias, ')
          ..write('observacoes: $observacoes, ')
          ..write('peso: $peso, ')
          ..write('vacinasAplicadas: $vacinasAplicadas, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    petId,
    agendamentoId,
    dataConsulta,
    queixaPrincipal,
    vacinacaoEmDia,
    vermifugacaoEmDia,
    medicamentosEmUso,
    doencasAnteriores,
    sintomas,
    alimentacaoNormal,
    aguaNormal,
    fezes,
    temperatura,
    mucosas,
    achados,
    hipoteseDiagnostica,
    medicamentosPrescritos,
    examesSolicitados,
    retornoEmDias,
    observacoes,
    peso,
    vacinasAplicadas,
    criadoEm,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProntuariosTableData &&
          other.id == this.id &&
          other.petId == this.petId &&
          other.agendamentoId == this.agendamentoId &&
          other.dataConsulta == this.dataConsulta &&
          other.queixaPrincipal == this.queixaPrincipal &&
          other.vacinacaoEmDia == this.vacinacaoEmDia &&
          other.vermifugacaoEmDia == this.vermifugacaoEmDia &&
          other.medicamentosEmUso == this.medicamentosEmUso &&
          other.doencasAnteriores == this.doencasAnteriores &&
          other.sintomas == this.sintomas &&
          other.alimentacaoNormal == this.alimentacaoNormal &&
          other.aguaNormal == this.aguaNormal &&
          other.fezes == this.fezes &&
          other.temperatura == this.temperatura &&
          other.mucosas == this.mucosas &&
          other.achados == this.achados &&
          other.hipoteseDiagnostica == this.hipoteseDiagnostica &&
          other.medicamentosPrescritos == this.medicamentosPrescritos &&
          other.examesSolicitados == this.examesSolicitados &&
          other.retornoEmDias == this.retornoEmDias &&
          other.observacoes == this.observacoes &&
          other.peso == this.peso &&
          other.vacinasAplicadas == this.vacinasAplicadas &&
          other.criadoEm == this.criadoEm);
}

class ProntuariosTableCompanion extends UpdateCompanion<ProntuariosTableData> {
  final Value<int> id;
  final Value<int> petId;
  final Value<int?> agendamentoId;
  final Value<DateTime> dataConsulta;
  final Value<String> queixaPrincipal;
  final Value<bool?> vacinacaoEmDia;
  final Value<bool?> vermifugacaoEmDia;
  final Value<String?> medicamentosEmUso;
  final Value<String?> doencasAnteriores;
  final Value<String?> sintomas;
  final Value<bool?> alimentacaoNormal;
  final Value<bool?> aguaNormal;
  final Value<String?> fezes;
  final Value<double?> temperatura;
  final Value<String?> mucosas;
  final Value<String?> achados;
  final Value<String?> hipoteseDiagnostica;
  final Value<String?> medicamentosPrescritos;
  final Value<String?> examesSolicitados;
  final Value<int?> retornoEmDias;
  final Value<String?> observacoes;
  final Value<double?> peso;
  final Value<String?> vacinasAplicadas;
  final Value<DateTime> criadoEm;
  const ProntuariosTableCompanion({
    this.id = const Value.absent(),
    this.petId = const Value.absent(),
    this.agendamentoId = const Value.absent(),
    this.dataConsulta = const Value.absent(),
    this.queixaPrincipal = const Value.absent(),
    this.vacinacaoEmDia = const Value.absent(),
    this.vermifugacaoEmDia = const Value.absent(),
    this.medicamentosEmUso = const Value.absent(),
    this.doencasAnteriores = const Value.absent(),
    this.sintomas = const Value.absent(),
    this.alimentacaoNormal = const Value.absent(),
    this.aguaNormal = const Value.absent(),
    this.fezes = const Value.absent(),
    this.temperatura = const Value.absent(),
    this.mucosas = const Value.absent(),
    this.achados = const Value.absent(),
    this.hipoteseDiagnostica = const Value.absent(),
    this.medicamentosPrescritos = const Value.absent(),
    this.examesSolicitados = const Value.absent(),
    this.retornoEmDias = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.peso = const Value.absent(),
    this.vacinasAplicadas = const Value.absent(),
    this.criadoEm = const Value.absent(),
  });
  ProntuariosTableCompanion.insert({
    this.id = const Value.absent(),
    required int petId,
    this.agendamentoId = const Value.absent(),
    required DateTime dataConsulta,
    required String queixaPrincipal,
    this.vacinacaoEmDia = const Value.absent(),
    this.vermifugacaoEmDia = const Value.absent(),
    this.medicamentosEmUso = const Value.absent(),
    this.doencasAnteriores = const Value.absent(),
    this.sintomas = const Value.absent(),
    this.alimentacaoNormal = const Value.absent(),
    this.aguaNormal = const Value.absent(),
    this.fezes = const Value.absent(),
    this.temperatura = const Value.absent(),
    this.mucosas = const Value.absent(),
    this.achados = const Value.absent(),
    this.hipoteseDiagnostica = const Value.absent(),
    this.medicamentosPrescritos = const Value.absent(),
    this.examesSolicitados = const Value.absent(),
    this.retornoEmDias = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.peso = const Value.absent(),
    this.vacinasAplicadas = const Value.absent(),
    this.criadoEm = const Value.absent(),
  }) : petId = Value(petId),
       dataConsulta = Value(dataConsulta),
       queixaPrincipal = Value(queixaPrincipal);
  static Insertable<ProntuariosTableData> custom({
    Expression<int>? id,
    Expression<int>? petId,
    Expression<int>? agendamentoId,
    Expression<DateTime>? dataConsulta,
    Expression<String>? queixaPrincipal,
    Expression<bool>? vacinacaoEmDia,
    Expression<bool>? vermifugacaoEmDia,
    Expression<String>? medicamentosEmUso,
    Expression<String>? doencasAnteriores,
    Expression<String>? sintomas,
    Expression<bool>? alimentacaoNormal,
    Expression<bool>? aguaNormal,
    Expression<String>? fezes,
    Expression<double>? temperatura,
    Expression<String>? mucosas,
    Expression<String>? achados,
    Expression<String>? hipoteseDiagnostica,
    Expression<String>? medicamentosPrescritos,
    Expression<String>? examesSolicitados,
    Expression<int>? retornoEmDias,
    Expression<String>? observacoes,
    Expression<double>? peso,
    Expression<String>? vacinasAplicadas,
    Expression<DateTime>? criadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (petId != null) 'pet_id': petId,
      if (agendamentoId != null) 'agendamento_id': agendamentoId,
      if (dataConsulta != null) 'data_consulta': dataConsulta,
      if (queixaPrincipal != null) 'queixa_principal': queixaPrincipal,
      if (vacinacaoEmDia != null) 'vacinacao_em_dia': vacinacaoEmDia,
      if (vermifugacaoEmDia != null) 'vermifugacao_em_dia': vermifugacaoEmDia,
      if (medicamentosEmUso != null) 'medicamentos_em_uso': medicamentosEmUso,
      if (doencasAnteriores != null) 'doencas_anteriores': doencasAnteriores,
      if (sintomas != null) 'sintomas': sintomas,
      if (alimentacaoNormal != null) 'alimentacao_normal': alimentacaoNormal,
      if (aguaNormal != null) 'agua_normal': aguaNormal,
      if (fezes != null) 'fezes': fezes,
      if (temperatura != null) 'temperatura': temperatura,
      if (mucosas != null) 'mucosas': mucosas,
      if (achados != null) 'achados': achados,
      if (hipoteseDiagnostica != null)
        'hipotese_diagnostica': hipoteseDiagnostica,
      if (medicamentosPrescritos != null)
        'medicamentos_prescritos': medicamentosPrescritos,
      if (examesSolicitados != null) 'exames_solicitados': examesSolicitados,
      if (retornoEmDias != null) 'retorno_em_dias': retornoEmDias,
      if (observacoes != null) 'observacoes': observacoes,
      if (peso != null) 'peso': peso,
      if (vacinasAplicadas != null) 'vacinas_aplicadas': vacinasAplicadas,
      if (criadoEm != null) 'criado_em': criadoEm,
    });
  }

  ProntuariosTableCompanion copyWith({
    Value<int>? id,
    Value<int>? petId,
    Value<int?>? agendamentoId,
    Value<DateTime>? dataConsulta,
    Value<String>? queixaPrincipal,
    Value<bool?>? vacinacaoEmDia,
    Value<bool?>? vermifugacaoEmDia,
    Value<String?>? medicamentosEmUso,
    Value<String?>? doencasAnteriores,
    Value<String?>? sintomas,
    Value<bool?>? alimentacaoNormal,
    Value<bool?>? aguaNormal,
    Value<String?>? fezes,
    Value<double?>? temperatura,
    Value<String?>? mucosas,
    Value<String?>? achados,
    Value<String?>? hipoteseDiagnostica,
    Value<String?>? medicamentosPrescritos,
    Value<String?>? examesSolicitados,
    Value<int?>? retornoEmDias,
    Value<String?>? observacoes,
    Value<double?>? peso,
    Value<String?>? vacinasAplicadas,
    Value<DateTime>? criadoEm,
  }) {
    return ProntuariosTableCompanion(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      agendamentoId: agendamentoId ?? this.agendamentoId,
      dataConsulta: dataConsulta ?? this.dataConsulta,
      queixaPrincipal: queixaPrincipal ?? this.queixaPrincipal,
      vacinacaoEmDia: vacinacaoEmDia ?? this.vacinacaoEmDia,
      vermifugacaoEmDia: vermifugacaoEmDia ?? this.vermifugacaoEmDia,
      medicamentosEmUso: medicamentosEmUso ?? this.medicamentosEmUso,
      doencasAnteriores: doencasAnteriores ?? this.doencasAnteriores,
      sintomas: sintomas ?? this.sintomas,
      alimentacaoNormal: alimentacaoNormal ?? this.alimentacaoNormal,
      aguaNormal: aguaNormal ?? this.aguaNormal,
      fezes: fezes ?? this.fezes,
      temperatura: temperatura ?? this.temperatura,
      mucosas: mucosas ?? this.mucosas,
      achados: achados ?? this.achados,
      hipoteseDiagnostica: hipoteseDiagnostica ?? this.hipoteseDiagnostica,
      medicamentosPrescritos:
          medicamentosPrescritos ?? this.medicamentosPrescritos,
      examesSolicitados: examesSolicitados ?? this.examesSolicitados,
      retornoEmDias: retornoEmDias ?? this.retornoEmDias,
      observacoes: observacoes ?? this.observacoes,
      peso: peso ?? this.peso,
      vacinasAplicadas: vacinasAplicadas ?? this.vacinasAplicadas,
      criadoEm: criadoEm ?? this.criadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (petId.present) {
      map['pet_id'] = Variable<int>(petId.value);
    }
    if (agendamentoId.present) {
      map['agendamento_id'] = Variable<int>(agendamentoId.value);
    }
    if (dataConsulta.present) {
      map['data_consulta'] = Variable<DateTime>(dataConsulta.value);
    }
    if (queixaPrincipal.present) {
      map['queixa_principal'] = Variable<String>(queixaPrincipal.value);
    }
    if (vacinacaoEmDia.present) {
      map['vacinacao_em_dia'] = Variable<bool>(vacinacaoEmDia.value);
    }
    if (vermifugacaoEmDia.present) {
      map['vermifugacao_em_dia'] = Variable<bool>(vermifugacaoEmDia.value);
    }
    if (medicamentosEmUso.present) {
      map['medicamentos_em_uso'] = Variable<String>(medicamentosEmUso.value);
    }
    if (doencasAnteriores.present) {
      map['doencas_anteriores'] = Variable<String>(doencasAnteriores.value);
    }
    if (sintomas.present) {
      map['sintomas'] = Variable<String>(sintomas.value);
    }
    if (alimentacaoNormal.present) {
      map['alimentacao_normal'] = Variable<bool>(alimentacaoNormal.value);
    }
    if (aguaNormal.present) {
      map['agua_normal'] = Variable<bool>(aguaNormal.value);
    }
    if (fezes.present) {
      map['fezes'] = Variable<String>(fezes.value);
    }
    if (temperatura.present) {
      map['temperatura'] = Variable<double>(temperatura.value);
    }
    if (mucosas.present) {
      map['mucosas'] = Variable<String>(mucosas.value);
    }
    if (achados.present) {
      map['achados'] = Variable<String>(achados.value);
    }
    if (hipoteseDiagnostica.present) {
      map['hipotese_diagnostica'] = Variable<String>(hipoteseDiagnostica.value);
    }
    if (medicamentosPrescritos.present) {
      map['medicamentos_prescritos'] = Variable<String>(
        medicamentosPrescritos.value,
      );
    }
    if (examesSolicitados.present) {
      map['exames_solicitados'] = Variable<String>(examesSolicitados.value);
    }
    if (retornoEmDias.present) {
      map['retorno_em_dias'] = Variable<int>(retornoEmDias.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    if (peso.present) {
      map['peso'] = Variable<double>(peso.value);
    }
    if (vacinasAplicadas.present) {
      map['vacinas_aplicadas'] = Variable<String>(vacinasAplicadas.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProntuariosTableCompanion(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('agendamentoId: $agendamentoId, ')
          ..write('dataConsulta: $dataConsulta, ')
          ..write('queixaPrincipal: $queixaPrincipal, ')
          ..write('vacinacaoEmDia: $vacinacaoEmDia, ')
          ..write('vermifugacaoEmDia: $vermifugacaoEmDia, ')
          ..write('medicamentosEmUso: $medicamentosEmUso, ')
          ..write('doencasAnteriores: $doencasAnteriores, ')
          ..write('sintomas: $sintomas, ')
          ..write('alimentacaoNormal: $alimentacaoNormal, ')
          ..write('aguaNormal: $aguaNormal, ')
          ..write('fezes: $fezes, ')
          ..write('temperatura: $temperatura, ')
          ..write('mucosas: $mucosas, ')
          ..write('achados: $achados, ')
          ..write('hipoteseDiagnostica: $hipoteseDiagnostica, ')
          ..write('medicamentosPrescritos: $medicamentosPrescritos, ')
          ..write('examesSolicitados: $examesSolicitados, ')
          ..write('retornoEmDias: $retornoEmDias, ')
          ..write('observacoes: $observacoes, ')
          ..write('peso: $peso, ')
          ..write('vacinasAplicadas: $vacinasAplicadas, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }
}

class $MedicamentosTableTable extends MedicamentosTable
    with TableInfo<$MedicamentosTableTable, MedicamentosTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicamentosTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nomeGenericoMeta = const VerificationMeta(
    'nomeGenerico',
  );
  @override
  late final GeneratedColumn<String> nomeGenerico = GeneratedColumn<String>(
    'nome_generico',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _classeMeta = const VerificationMeta('classe');
  @override
  late final GeneratedColumn<String> classe = GeneratedColumn<String>(
    'classe',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _especieMeta = const VerificationMeta(
    'especie',
  );
  @override
  late final GeneratedColumn<String> especie = GeneratedColumn<String>(
    'especie',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dosagemMeta = const VerificationMeta(
    'dosagem',
  );
  @override
  late final GeneratedColumn<String> dosagem = GeneratedColumn<String>(
    'dosagem',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _viaAdministracaoMeta = const VerificationMeta(
    'viaAdministracao',
  );
  @override
  late final GeneratedColumn<String> viaAdministracao = GeneratedColumn<String>(
    'via_administracao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequenciaMeta = const VerificationMeta(
    'frequencia',
  );
  @override
  late final GeneratedColumn<String> frequencia = GeneratedColumn<String>(
    'frequencia',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contraindicacoesMeta = const VerificationMeta(
    'contraindicacoes',
  );
  @override
  late final GeneratedColumn<String> contraindicacoes = GeneratedColumn<String>(
    'contraindicacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacoesMeta = const VerificationMeta(
    'observacoes',
  );
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    nomeGenerico,
    classe,
    especie,
    dosagem,
    viaAdministracao,
    frequencia,
    contraindicacoes,
    observacoes,
    atualizadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medicamentos';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicamentosTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('nome_generico')) {
      context.handle(
        _nomeGenericoMeta,
        nomeGenerico.isAcceptableOrUnknown(
          data['nome_generico']!,
          _nomeGenericoMeta,
        ),
      );
    }
    if (data.containsKey('classe')) {
      context.handle(
        _classeMeta,
        classe.isAcceptableOrUnknown(data['classe']!, _classeMeta),
      );
    }
    if (data.containsKey('especie')) {
      context.handle(
        _especieMeta,
        especie.isAcceptableOrUnknown(data['especie']!, _especieMeta),
      );
    } else if (isInserting) {
      context.missing(_especieMeta);
    }
    if (data.containsKey('dosagem')) {
      context.handle(
        _dosagemMeta,
        dosagem.isAcceptableOrUnknown(data['dosagem']!, _dosagemMeta),
      );
    } else if (isInserting) {
      context.missing(_dosagemMeta);
    }
    if (data.containsKey('via_administracao')) {
      context.handle(
        _viaAdministracaoMeta,
        viaAdministracao.isAcceptableOrUnknown(
          data['via_administracao']!,
          _viaAdministracaoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_viaAdministracaoMeta);
    }
    if (data.containsKey('frequencia')) {
      context.handle(
        _frequenciaMeta,
        frequencia.isAcceptableOrUnknown(data['frequencia']!, _frequenciaMeta),
      );
    }
    if (data.containsKey('contraindicacoes')) {
      context.handle(
        _contraindicacoesMeta,
        contraindicacoes.isAcceptableOrUnknown(
          data['contraindicacoes']!,
          _contraindicacoesMeta,
        ),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(
        _observacoesMeta,
        observacoes.isAcceptableOrUnknown(
          data['observacoes']!,
          _observacoesMeta,
        ),
      );
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicamentosTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicamentosTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      nomeGenerico: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome_generico'],
      ),
      classe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}classe'],
      ),
      especie: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}especie'],
      )!,
      dosagem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosagem'],
      )!,
      viaAdministracao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}via_administracao'],
      )!,
      frequencia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequencia'],
      ),
      contraindicacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contraindicacoes'],
      ),
      observacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes'],
      ),
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}atualizado_em'],
      )!,
    );
  }

  @override
  $MedicamentosTableTable createAlias(String alias) {
    return $MedicamentosTableTable(attachedDatabase, alias);
  }
}

class MedicamentosTableData extends DataClass
    implements Insertable<MedicamentosTableData> {
  final int id;
  final String nome;
  final String? nomeGenerico;
  final String? classe;

  /// 'cao', 'gato', 'ambos'
  final String especie;
  final String dosagem;
  final String viaAdministracao;
  final String? frequencia;
  final String? contraindicacoes;
  final String? observacoes;
  final DateTime atualizadoEm;
  const MedicamentosTableData({
    required this.id,
    required this.nome,
    this.nomeGenerico,
    this.classe,
    required this.especie,
    required this.dosagem,
    required this.viaAdministracao,
    this.frequencia,
    this.contraindicacoes,
    this.observacoes,
    required this.atualizadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || nomeGenerico != null) {
      map['nome_generico'] = Variable<String>(nomeGenerico);
    }
    if (!nullToAbsent || classe != null) {
      map['classe'] = Variable<String>(classe);
    }
    map['especie'] = Variable<String>(especie);
    map['dosagem'] = Variable<String>(dosagem);
    map['via_administracao'] = Variable<String>(viaAdministracao);
    if (!nullToAbsent || frequencia != null) {
      map['frequencia'] = Variable<String>(frequencia);
    }
    if (!nullToAbsent || contraindicacoes != null) {
      map['contraindicacoes'] = Variable<String>(contraindicacoes);
    }
    if (!nullToAbsent || observacoes != null) {
      map['observacoes'] = Variable<String>(observacoes);
    }
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    return map;
  }

  MedicamentosTableCompanion toCompanion(bool nullToAbsent) {
    return MedicamentosTableCompanion(
      id: Value(id),
      nome: Value(nome),
      nomeGenerico: nomeGenerico == null && nullToAbsent
          ? const Value.absent()
          : Value(nomeGenerico),
      classe: classe == null && nullToAbsent
          ? const Value.absent()
          : Value(classe),
      especie: Value(especie),
      dosagem: Value(dosagem),
      viaAdministracao: Value(viaAdministracao),
      frequencia: frequencia == null && nullToAbsent
          ? const Value.absent()
          : Value(frequencia),
      contraindicacoes: contraindicacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(contraindicacoes),
      observacoes: observacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoes),
      atualizadoEm: Value(atualizadoEm),
    );
  }

  factory MedicamentosTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicamentosTableData(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      nomeGenerico: serializer.fromJson<String?>(json['nomeGenerico']),
      classe: serializer.fromJson<String?>(json['classe']),
      especie: serializer.fromJson<String>(json['especie']),
      dosagem: serializer.fromJson<String>(json['dosagem']),
      viaAdministracao: serializer.fromJson<String>(json['viaAdministracao']),
      frequencia: serializer.fromJson<String?>(json['frequencia']),
      contraindicacoes: serializer.fromJson<String?>(json['contraindicacoes']),
      observacoes: serializer.fromJson<String?>(json['observacoes']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'nomeGenerico': serializer.toJson<String?>(nomeGenerico),
      'classe': serializer.toJson<String?>(classe),
      'especie': serializer.toJson<String>(especie),
      'dosagem': serializer.toJson<String>(dosagem),
      'viaAdministracao': serializer.toJson<String>(viaAdministracao),
      'frequencia': serializer.toJson<String?>(frequencia),
      'contraindicacoes': serializer.toJson<String?>(contraindicacoes),
      'observacoes': serializer.toJson<String?>(observacoes),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
    };
  }

  MedicamentosTableData copyWith({
    int? id,
    String? nome,
    Value<String?> nomeGenerico = const Value.absent(),
    Value<String?> classe = const Value.absent(),
    String? especie,
    String? dosagem,
    String? viaAdministracao,
    Value<String?> frequencia = const Value.absent(),
    Value<String?> contraindicacoes = const Value.absent(),
    Value<String?> observacoes = const Value.absent(),
    DateTime? atualizadoEm,
  }) => MedicamentosTableData(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    nomeGenerico: nomeGenerico.present ? nomeGenerico.value : this.nomeGenerico,
    classe: classe.present ? classe.value : this.classe,
    especie: especie ?? this.especie,
    dosagem: dosagem ?? this.dosagem,
    viaAdministracao: viaAdministracao ?? this.viaAdministracao,
    frequencia: frequencia.present ? frequencia.value : this.frequencia,
    contraindicacoes: contraindicacoes.present
        ? contraindicacoes.value
        : this.contraindicacoes,
    observacoes: observacoes.present ? observacoes.value : this.observacoes,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
  );
  MedicamentosTableData copyWithCompanion(MedicamentosTableCompanion data) {
    return MedicamentosTableData(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      nomeGenerico: data.nomeGenerico.present
          ? data.nomeGenerico.value
          : this.nomeGenerico,
      classe: data.classe.present ? data.classe.value : this.classe,
      especie: data.especie.present ? data.especie.value : this.especie,
      dosagem: data.dosagem.present ? data.dosagem.value : this.dosagem,
      viaAdministracao: data.viaAdministracao.present
          ? data.viaAdministracao.value
          : this.viaAdministracao,
      frequencia: data.frequencia.present
          ? data.frequencia.value
          : this.frequencia,
      contraindicacoes: data.contraindicacoes.present
          ? data.contraindicacoes.value
          : this.contraindicacoes,
      observacoes: data.observacoes.present
          ? data.observacoes.value
          : this.observacoes,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicamentosTableData(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('nomeGenerico: $nomeGenerico, ')
          ..write('classe: $classe, ')
          ..write('especie: $especie, ')
          ..write('dosagem: $dosagem, ')
          ..write('viaAdministracao: $viaAdministracao, ')
          ..write('frequencia: $frequencia, ')
          ..write('contraindicacoes: $contraindicacoes, ')
          ..write('observacoes: $observacoes, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nome,
    nomeGenerico,
    classe,
    especie,
    dosagem,
    viaAdministracao,
    frequencia,
    contraindicacoes,
    observacoes,
    atualizadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicamentosTableData &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.nomeGenerico == this.nomeGenerico &&
          other.classe == this.classe &&
          other.especie == this.especie &&
          other.dosagem == this.dosagem &&
          other.viaAdministracao == this.viaAdministracao &&
          other.frequencia == this.frequencia &&
          other.contraindicacoes == this.contraindicacoes &&
          other.observacoes == this.observacoes &&
          other.atualizadoEm == this.atualizadoEm);
}

class MedicamentosTableCompanion
    extends UpdateCompanion<MedicamentosTableData> {
  final Value<int> id;
  final Value<String> nome;
  final Value<String?> nomeGenerico;
  final Value<String?> classe;
  final Value<String> especie;
  final Value<String> dosagem;
  final Value<String> viaAdministracao;
  final Value<String?> frequencia;
  final Value<String?> contraindicacoes;
  final Value<String?> observacoes;
  final Value<DateTime> atualizadoEm;
  const MedicamentosTableCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.nomeGenerico = const Value.absent(),
    this.classe = const Value.absent(),
    this.especie = const Value.absent(),
    this.dosagem = const Value.absent(),
    this.viaAdministracao = const Value.absent(),
    this.frequencia = const Value.absent(),
    this.contraindicacoes = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  });
  MedicamentosTableCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    this.nomeGenerico = const Value.absent(),
    this.classe = const Value.absent(),
    required String especie,
    required String dosagem,
    required String viaAdministracao,
    this.frequencia = const Value.absent(),
    this.contraindicacoes = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  }) : nome = Value(nome),
       especie = Value(especie),
       dosagem = Value(dosagem),
       viaAdministracao = Value(viaAdministracao);
  static Insertable<MedicamentosTableData> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? nomeGenerico,
    Expression<String>? classe,
    Expression<String>? especie,
    Expression<String>? dosagem,
    Expression<String>? viaAdministracao,
    Expression<String>? frequencia,
    Expression<String>? contraindicacoes,
    Expression<String>? observacoes,
    Expression<DateTime>? atualizadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (nomeGenerico != null) 'nome_generico': nomeGenerico,
      if (classe != null) 'classe': classe,
      if (especie != null) 'especie': especie,
      if (dosagem != null) 'dosagem': dosagem,
      if (viaAdministracao != null) 'via_administracao': viaAdministracao,
      if (frequencia != null) 'frequencia': frequencia,
      if (contraindicacoes != null) 'contraindicacoes': contraindicacoes,
      if (observacoes != null) 'observacoes': observacoes,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
    });
  }

  MedicamentosTableCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<String?>? nomeGenerico,
    Value<String?>? classe,
    Value<String>? especie,
    Value<String>? dosagem,
    Value<String>? viaAdministracao,
    Value<String?>? frequencia,
    Value<String?>? contraindicacoes,
    Value<String?>? observacoes,
    Value<DateTime>? atualizadoEm,
  }) {
    return MedicamentosTableCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      nomeGenerico: nomeGenerico ?? this.nomeGenerico,
      classe: classe ?? this.classe,
      especie: especie ?? this.especie,
      dosagem: dosagem ?? this.dosagem,
      viaAdministracao: viaAdministracao ?? this.viaAdministracao,
      frequencia: frequencia ?? this.frequencia,
      contraindicacoes: contraindicacoes ?? this.contraindicacoes,
      observacoes: observacoes ?? this.observacoes,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (nomeGenerico.present) {
      map['nome_generico'] = Variable<String>(nomeGenerico.value);
    }
    if (classe.present) {
      map['classe'] = Variable<String>(classe.value);
    }
    if (especie.present) {
      map['especie'] = Variable<String>(especie.value);
    }
    if (dosagem.present) {
      map['dosagem'] = Variable<String>(dosagem.value);
    }
    if (viaAdministracao.present) {
      map['via_administracao'] = Variable<String>(viaAdministracao.value);
    }
    if (frequencia.present) {
      map['frequencia'] = Variable<String>(frequencia.value);
    }
    if (contraindicacoes.present) {
      map['contraindicacoes'] = Variable<String>(contraindicacoes.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicamentosTableCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('nomeGenerico: $nomeGenerico, ')
          ..write('classe: $classe, ')
          ..write('especie: $especie, ')
          ..write('dosagem: $dosagem, ')
          ..write('viaAdministracao: $viaAdministracao, ')
          ..write('frequencia: $frequencia, ')
          ..write('contraindicacoes: $contraindicacoes, ')
          ..write('observacoes: $observacoes, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }
}

class $ExamesTableTable extends ExamesTable
    with TableInfo<$ExamesTableTable, ExamesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExamesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _prontuarioIdMeta = const VerificationMeta(
    'prontuarioId',
  );
  @override
  late final GeneratedColumn<int> prontuarioId = GeneratedColumn<int>(
    'prontuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES prontuarios (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataRealizacaoMeta = const VerificationMeta(
    'dataRealizacao',
  );
  @override
  late final GeneratedColumn<DateTime> dataRealizacao =
      GeneratedColumn<DateTime>(
        'data_realizacao',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _caminhoArquivoMeta = const VerificationMeta(
    'caminhoArquivo',
  );
  @override
  late final GeneratedColumn<String> caminhoArquivo = GeneratedColumn<String>(
    'caminho_arquivo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoArquivoMeta = const VerificationMeta(
    'tipoArquivo',
  );
  @override
  late final GeneratedColumn<String> tipoArquivo = GeneratedColumn<String>(
    'tipo_arquivo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacoesMeta = const VerificationMeta(
    'observacoes',
  );
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    prontuarioId,
    tipo,
    dataRealizacao,
    caminhoArquivo,
    tipoArquivo,
    observacoes,
    criadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exames';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExamesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('prontuario_id')) {
      context.handle(
        _prontuarioIdMeta,
        prontuarioId.isAcceptableOrUnknown(
          data['prontuario_id']!,
          _prontuarioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_prontuarioIdMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('data_realizacao')) {
      context.handle(
        _dataRealizacaoMeta,
        dataRealizacao.isAcceptableOrUnknown(
          data['data_realizacao']!,
          _dataRealizacaoMeta,
        ),
      );
    }
    if (data.containsKey('caminho_arquivo')) {
      context.handle(
        _caminhoArquivoMeta,
        caminhoArquivo.isAcceptableOrUnknown(
          data['caminho_arquivo']!,
          _caminhoArquivoMeta,
        ),
      );
    }
    if (data.containsKey('tipo_arquivo')) {
      context.handle(
        _tipoArquivoMeta,
        tipoArquivo.isAcceptableOrUnknown(
          data['tipo_arquivo']!,
          _tipoArquivoMeta,
        ),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(
        _observacoesMeta,
        observacoes.isAcceptableOrUnknown(
          data['observacoes']!,
          _observacoesMeta,
        ),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExamesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExamesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      prontuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prontuario_id'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      dataRealizacao: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_realizacao'],
      ),
      caminhoArquivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caminho_arquivo'],
      ),
      tipoArquivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_arquivo'],
      ),
      observacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes'],
      ),
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
    );
  }

  @override
  $ExamesTableTable createAlias(String alias) {
    return $ExamesTableTable(attachedDatabase, alias);
  }
}

class ExamesTableData extends DataClass implements Insertable<ExamesTableData> {
  final int id;
  final int prontuarioId;
  final String tipo;
  final DateTime? dataRealizacao;
  final String? caminhoArquivo;
  final String? tipoArquivo;
  final String? observacoes;
  final DateTime criadoEm;
  const ExamesTableData({
    required this.id,
    required this.prontuarioId,
    required this.tipo,
    this.dataRealizacao,
    this.caminhoArquivo,
    this.tipoArquivo,
    this.observacoes,
    required this.criadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['prontuario_id'] = Variable<int>(prontuarioId);
    map['tipo'] = Variable<String>(tipo);
    if (!nullToAbsent || dataRealizacao != null) {
      map['data_realizacao'] = Variable<DateTime>(dataRealizacao);
    }
    if (!nullToAbsent || caminhoArquivo != null) {
      map['caminho_arquivo'] = Variable<String>(caminhoArquivo);
    }
    if (!nullToAbsent || tipoArquivo != null) {
      map['tipo_arquivo'] = Variable<String>(tipoArquivo);
    }
    if (!nullToAbsent || observacoes != null) {
      map['observacoes'] = Variable<String>(observacoes);
    }
    map['criado_em'] = Variable<DateTime>(criadoEm);
    return map;
  }

  ExamesTableCompanion toCompanion(bool nullToAbsent) {
    return ExamesTableCompanion(
      id: Value(id),
      prontuarioId: Value(prontuarioId),
      tipo: Value(tipo),
      dataRealizacao: dataRealizacao == null && nullToAbsent
          ? const Value.absent()
          : Value(dataRealizacao),
      caminhoArquivo: caminhoArquivo == null && nullToAbsent
          ? const Value.absent()
          : Value(caminhoArquivo),
      tipoArquivo: tipoArquivo == null && nullToAbsent
          ? const Value.absent()
          : Value(tipoArquivo),
      observacoes: observacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoes),
      criadoEm: Value(criadoEm),
    );
  }

  factory ExamesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExamesTableData(
      id: serializer.fromJson<int>(json['id']),
      prontuarioId: serializer.fromJson<int>(json['prontuarioId']),
      tipo: serializer.fromJson<String>(json['tipo']),
      dataRealizacao: serializer.fromJson<DateTime?>(json['dataRealizacao']),
      caminhoArquivo: serializer.fromJson<String?>(json['caminhoArquivo']),
      tipoArquivo: serializer.fromJson<String?>(json['tipoArquivo']),
      observacoes: serializer.fromJson<String?>(json['observacoes']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'prontuarioId': serializer.toJson<int>(prontuarioId),
      'tipo': serializer.toJson<String>(tipo),
      'dataRealizacao': serializer.toJson<DateTime?>(dataRealizacao),
      'caminhoArquivo': serializer.toJson<String?>(caminhoArquivo),
      'tipoArquivo': serializer.toJson<String?>(tipoArquivo),
      'observacoes': serializer.toJson<String?>(observacoes),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
    };
  }

  ExamesTableData copyWith({
    int? id,
    int? prontuarioId,
    String? tipo,
    Value<DateTime?> dataRealizacao = const Value.absent(),
    Value<String?> caminhoArquivo = const Value.absent(),
    Value<String?> tipoArquivo = const Value.absent(),
    Value<String?> observacoes = const Value.absent(),
    DateTime? criadoEm,
  }) => ExamesTableData(
    id: id ?? this.id,
    prontuarioId: prontuarioId ?? this.prontuarioId,
    tipo: tipo ?? this.tipo,
    dataRealizacao: dataRealizacao.present
        ? dataRealizacao.value
        : this.dataRealizacao,
    caminhoArquivo: caminhoArquivo.present
        ? caminhoArquivo.value
        : this.caminhoArquivo,
    tipoArquivo: tipoArquivo.present ? tipoArquivo.value : this.tipoArquivo,
    observacoes: observacoes.present ? observacoes.value : this.observacoes,
    criadoEm: criadoEm ?? this.criadoEm,
  );
  ExamesTableData copyWithCompanion(ExamesTableCompanion data) {
    return ExamesTableData(
      id: data.id.present ? data.id.value : this.id,
      prontuarioId: data.prontuarioId.present
          ? data.prontuarioId.value
          : this.prontuarioId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      dataRealizacao: data.dataRealizacao.present
          ? data.dataRealizacao.value
          : this.dataRealizacao,
      caminhoArquivo: data.caminhoArquivo.present
          ? data.caminhoArquivo.value
          : this.caminhoArquivo,
      tipoArquivo: data.tipoArquivo.present
          ? data.tipoArquivo.value
          : this.tipoArquivo,
      observacoes: data.observacoes.present
          ? data.observacoes.value
          : this.observacoes,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExamesTableData(')
          ..write('id: $id, ')
          ..write('prontuarioId: $prontuarioId, ')
          ..write('tipo: $tipo, ')
          ..write('dataRealizacao: $dataRealizacao, ')
          ..write('caminhoArquivo: $caminhoArquivo, ')
          ..write('tipoArquivo: $tipoArquivo, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    prontuarioId,
    tipo,
    dataRealizacao,
    caminhoArquivo,
    tipoArquivo,
    observacoes,
    criadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExamesTableData &&
          other.id == this.id &&
          other.prontuarioId == this.prontuarioId &&
          other.tipo == this.tipo &&
          other.dataRealizacao == this.dataRealizacao &&
          other.caminhoArquivo == this.caminhoArquivo &&
          other.tipoArquivo == this.tipoArquivo &&
          other.observacoes == this.observacoes &&
          other.criadoEm == this.criadoEm);
}

class ExamesTableCompanion extends UpdateCompanion<ExamesTableData> {
  final Value<int> id;
  final Value<int> prontuarioId;
  final Value<String> tipo;
  final Value<DateTime?> dataRealizacao;
  final Value<String?> caminhoArquivo;
  final Value<String?> tipoArquivo;
  final Value<String?> observacoes;
  final Value<DateTime> criadoEm;
  const ExamesTableCompanion({
    this.id = const Value.absent(),
    this.prontuarioId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.dataRealizacao = const Value.absent(),
    this.caminhoArquivo = const Value.absent(),
    this.tipoArquivo = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  });
  ExamesTableCompanion.insert({
    this.id = const Value.absent(),
    required int prontuarioId,
    required String tipo,
    this.dataRealizacao = const Value.absent(),
    this.caminhoArquivo = const Value.absent(),
    this.tipoArquivo = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  }) : prontuarioId = Value(prontuarioId),
       tipo = Value(tipo);
  static Insertable<ExamesTableData> custom({
    Expression<int>? id,
    Expression<int>? prontuarioId,
    Expression<String>? tipo,
    Expression<DateTime>? dataRealizacao,
    Expression<String>? caminhoArquivo,
    Expression<String>? tipoArquivo,
    Expression<String>? observacoes,
    Expression<DateTime>? criadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (prontuarioId != null) 'prontuario_id': prontuarioId,
      if (tipo != null) 'tipo': tipo,
      if (dataRealizacao != null) 'data_realizacao': dataRealizacao,
      if (caminhoArquivo != null) 'caminho_arquivo': caminhoArquivo,
      if (tipoArquivo != null) 'tipo_arquivo': tipoArquivo,
      if (observacoes != null) 'observacoes': observacoes,
      if (criadoEm != null) 'criado_em': criadoEm,
    });
  }

  ExamesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? prontuarioId,
    Value<String>? tipo,
    Value<DateTime?>? dataRealizacao,
    Value<String?>? caminhoArquivo,
    Value<String?>? tipoArquivo,
    Value<String?>? observacoes,
    Value<DateTime>? criadoEm,
  }) {
    return ExamesTableCompanion(
      id: id ?? this.id,
      prontuarioId: prontuarioId ?? this.prontuarioId,
      tipo: tipo ?? this.tipo,
      dataRealizacao: dataRealizacao ?? this.dataRealizacao,
      caminhoArquivo: caminhoArquivo ?? this.caminhoArquivo,
      tipoArquivo: tipoArquivo ?? this.tipoArquivo,
      observacoes: observacoes ?? this.observacoes,
      criadoEm: criadoEm ?? this.criadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (prontuarioId.present) {
      map['prontuario_id'] = Variable<int>(prontuarioId.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (dataRealizacao.present) {
      map['data_realizacao'] = Variable<DateTime>(dataRealizacao.value);
    }
    if (caminhoArquivo.present) {
      map['caminho_arquivo'] = Variable<String>(caminhoArquivo.value);
    }
    if (tipoArquivo.present) {
      map['tipo_arquivo'] = Variable<String>(tipoArquivo.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExamesTableCompanion(')
          ..write('id: $id, ')
          ..write('prontuarioId: $prontuarioId, ')
          ..write('tipo: $tipo, ')
          ..write('dataRealizacao: $dataRealizacao, ')
          ..write('caminhoArquivo: $caminhoArquivo, ')
          ..write('tipoArquivo: $tipoArquivo, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }
}

class $ReceituarioTableTable extends ReceituarioTable
    with TableInfo<$ReceituarioTableTable, ReceituarioTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReceituarioTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _prontuarioIdMeta = const VerificationMeta(
    'prontuarioId',
  );
  @override
  late final GeneratedColumn<int> prontuarioId = GeneratedColumn<int>(
    'prontuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES prontuarios (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _viaAdministracaoMeta = const VerificationMeta(
    'viaAdministracao',
  );
  @override
  late final GeneratedColumn<String> viaAdministracao = GeneratedColumn<String>(
    'via_administracao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacoesMeta = const VerificationMeta(
    'observacoes',
  );
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    prontuarioId,
    viaAdministracao,
    observacoes,
    criadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'receituario';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReceituarioTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('prontuario_id')) {
      context.handle(
        _prontuarioIdMeta,
        prontuarioId.isAcceptableOrUnknown(
          data['prontuario_id']!,
          _prontuarioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_prontuarioIdMeta);
    }
    if (data.containsKey('via_administracao')) {
      context.handle(
        _viaAdministracaoMeta,
        viaAdministracao.isAcceptableOrUnknown(
          data['via_administracao']!,
          _viaAdministracaoMeta,
        ),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(
        _observacoesMeta,
        observacoes.isAcceptableOrUnknown(
          data['observacoes']!,
          _observacoesMeta,
        ),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReceituarioTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReceituarioTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      prontuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prontuario_id'],
      )!,
      viaAdministracao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}via_administracao'],
      ),
      observacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes'],
      ),
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
    );
  }

  @override
  $ReceituarioTableTable createAlias(String alias) {
    return $ReceituarioTableTable(attachedDatabase, alias);
  }
}

class ReceituarioTableData extends DataClass
    implements Insertable<ReceituarioTableData> {
  final int id;
  final int prontuarioId;
  final String? viaAdministracao;
  final String? observacoes;
  final DateTime criadoEm;
  const ReceituarioTableData({
    required this.id,
    required this.prontuarioId,
    this.viaAdministracao,
    this.observacoes,
    required this.criadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['prontuario_id'] = Variable<int>(prontuarioId);
    if (!nullToAbsent || viaAdministracao != null) {
      map['via_administracao'] = Variable<String>(viaAdministracao);
    }
    if (!nullToAbsent || observacoes != null) {
      map['observacoes'] = Variable<String>(observacoes);
    }
    map['criado_em'] = Variable<DateTime>(criadoEm);
    return map;
  }

  ReceituarioTableCompanion toCompanion(bool nullToAbsent) {
    return ReceituarioTableCompanion(
      id: Value(id),
      prontuarioId: Value(prontuarioId),
      viaAdministracao: viaAdministracao == null && nullToAbsent
          ? const Value.absent()
          : Value(viaAdministracao),
      observacoes: observacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoes),
      criadoEm: Value(criadoEm),
    );
  }

  factory ReceituarioTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReceituarioTableData(
      id: serializer.fromJson<int>(json['id']),
      prontuarioId: serializer.fromJson<int>(json['prontuarioId']),
      viaAdministracao: serializer.fromJson<String?>(json['viaAdministracao']),
      observacoes: serializer.fromJson<String?>(json['observacoes']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'prontuarioId': serializer.toJson<int>(prontuarioId),
      'viaAdministracao': serializer.toJson<String?>(viaAdministracao),
      'observacoes': serializer.toJson<String?>(observacoes),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
    };
  }

  ReceituarioTableData copyWith({
    int? id,
    int? prontuarioId,
    Value<String?> viaAdministracao = const Value.absent(),
    Value<String?> observacoes = const Value.absent(),
    DateTime? criadoEm,
  }) => ReceituarioTableData(
    id: id ?? this.id,
    prontuarioId: prontuarioId ?? this.prontuarioId,
    viaAdministracao: viaAdministracao.present
        ? viaAdministracao.value
        : this.viaAdministracao,
    observacoes: observacoes.present ? observacoes.value : this.observacoes,
    criadoEm: criadoEm ?? this.criadoEm,
  );
  ReceituarioTableData copyWithCompanion(ReceituarioTableCompanion data) {
    return ReceituarioTableData(
      id: data.id.present ? data.id.value : this.id,
      prontuarioId: data.prontuarioId.present
          ? data.prontuarioId.value
          : this.prontuarioId,
      viaAdministracao: data.viaAdministracao.present
          ? data.viaAdministracao.value
          : this.viaAdministracao,
      observacoes: data.observacoes.present
          ? data.observacoes.value
          : this.observacoes,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReceituarioTableData(')
          ..write('id: $id, ')
          ..write('prontuarioId: $prontuarioId, ')
          ..write('viaAdministracao: $viaAdministracao, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, prontuarioId, viaAdministracao, observacoes, criadoEm);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReceituarioTableData &&
          other.id == this.id &&
          other.prontuarioId == this.prontuarioId &&
          other.viaAdministracao == this.viaAdministracao &&
          other.observacoes == this.observacoes &&
          other.criadoEm == this.criadoEm);
}

class ReceituarioTableCompanion extends UpdateCompanion<ReceituarioTableData> {
  final Value<int> id;
  final Value<int> prontuarioId;
  final Value<String?> viaAdministracao;
  final Value<String?> observacoes;
  final Value<DateTime> criadoEm;
  const ReceituarioTableCompanion({
    this.id = const Value.absent(),
    this.prontuarioId = const Value.absent(),
    this.viaAdministracao = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  });
  ReceituarioTableCompanion.insert({
    this.id = const Value.absent(),
    required int prontuarioId,
    this.viaAdministracao = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  }) : prontuarioId = Value(prontuarioId);
  static Insertable<ReceituarioTableData> custom({
    Expression<int>? id,
    Expression<int>? prontuarioId,
    Expression<String>? viaAdministracao,
    Expression<String>? observacoes,
    Expression<DateTime>? criadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (prontuarioId != null) 'prontuario_id': prontuarioId,
      if (viaAdministracao != null) 'via_administracao': viaAdministracao,
      if (observacoes != null) 'observacoes': observacoes,
      if (criadoEm != null) 'criado_em': criadoEm,
    });
  }

  ReceituarioTableCompanion copyWith({
    Value<int>? id,
    Value<int>? prontuarioId,
    Value<String?>? viaAdministracao,
    Value<String?>? observacoes,
    Value<DateTime>? criadoEm,
  }) {
    return ReceituarioTableCompanion(
      id: id ?? this.id,
      prontuarioId: prontuarioId ?? this.prontuarioId,
      viaAdministracao: viaAdministracao ?? this.viaAdministracao,
      observacoes: observacoes ?? this.observacoes,
      criadoEm: criadoEm ?? this.criadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (prontuarioId.present) {
      map['prontuario_id'] = Variable<int>(prontuarioId.value);
    }
    if (viaAdministracao.present) {
      map['via_administracao'] = Variable<String>(viaAdministracao.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReceituarioTableCompanion(')
          ..write('id: $id, ')
          ..write('prontuarioId: $prontuarioId, ')
          ..write('viaAdministracao: $viaAdministracao, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }
}

class $ReceituarioItemTableTable extends ReceituarioItemTable
    with TableInfo<$ReceituarioItemTableTable, ReceituarioItemTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReceituarioItemTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _receituarioIdMeta = const VerificationMeta(
    'receituarioId',
  );
  @override
  late final GeneratedColumn<int> receituarioId = GeneratedColumn<int>(
    'receituario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES receituario (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _medicamentoMeta = const VerificationMeta(
    'medicamento',
  );
  @override
  late final GeneratedColumn<String> medicamento = GeneratedColumn<String>(
    'medicamento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doseMeta = const VerificationMeta('dose');
  @override
  late final GeneratedColumn<String> dose = GeneratedColumn<String>(
    'dose',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequenciaMeta = const VerificationMeta(
    'frequencia',
  );
  @override
  late final GeneratedColumn<String> frequencia = GeneratedColumn<String>(
    'frequencia',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _duracaoMeta = const VerificationMeta(
    'duracao',
  );
  @override
  late final GeneratedColumn<String> duracao = GeneratedColumn<String>(
    'duracao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacoesMeta = const VerificationMeta(
    'observacoes',
  );
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    receituarioId,
    medicamento,
    dose,
    frequencia,
    duracao,
    observacoes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'receituario_itens';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReceituarioItemTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('receituario_id')) {
      context.handle(
        _receituarioIdMeta,
        receituarioId.isAcceptableOrUnknown(
          data['receituario_id']!,
          _receituarioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receituarioIdMeta);
    }
    if (data.containsKey('medicamento')) {
      context.handle(
        _medicamentoMeta,
        medicamento.isAcceptableOrUnknown(
          data['medicamento']!,
          _medicamentoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicamentoMeta);
    }
    if (data.containsKey('dose')) {
      context.handle(
        _doseMeta,
        dose.isAcceptableOrUnknown(data['dose']!, _doseMeta),
      );
    } else if (isInserting) {
      context.missing(_doseMeta);
    }
    if (data.containsKey('frequencia')) {
      context.handle(
        _frequenciaMeta,
        frequencia.isAcceptableOrUnknown(data['frequencia']!, _frequenciaMeta),
      );
    }
    if (data.containsKey('duracao')) {
      context.handle(
        _duracaoMeta,
        duracao.isAcceptableOrUnknown(data['duracao']!, _duracaoMeta),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(
        _observacoesMeta,
        observacoes.isAcceptableOrUnknown(
          data['observacoes']!,
          _observacoesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReceituarioItemTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReceituarioItemTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      receituarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}receituario_id'],
      )!,
      medicamento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medicamento'],
      )!,
      dose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dose'],
      )!,
      frequencia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequencia'],
      ),
      duracao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}duracao'],
      ),
      observacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes'],
      ),
    );
  }

  @override
  $ReceituarioItemTableTable createAlias(String alias) {
    return $ReceituarioItemTableTable(attachedDatabase, alias);
  }
}

class ReceituarioItemTableData extends DataClass
    implements Insertable<ReceituarioItemTableData> {
  final int id;
  final int receituarioId;
  final String medicamento;
  final String dose;
  final String? frequencia;
  final String? duracao;
  final String? observacoes;
  const ReceituarioItemTableData({
    required this.id,
    required this.receituarioId,
    required this.medicamento,
    required this.dose,
    this.frequencia,
    this.duracao,
    this.observacoes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['receituario_id'] = Variable<int>(receituarioId);
    map['medicamento'] = Variable<String>(medicamento);
    map['dose'] = Variable<String>(dose);
    if (!nullToAbsent || frequencia != null) {
      map['frequencia'] = Variable<String>(frequencia);
    }
    if (!nullToAbsent || duracao != null) {
      map['duracao'] = Variable<String>(duracao);
    }
    if (!nullToAbsent || observacoes != null) {
      map['observacoes'] = Variable<String>(observacoes);
    }
    return map;
  }

  ReceituarioItemTableCompanion toCompanion(bool nullToAbsent) {
    return ReceituarioItemTableCompanion(
      id: Value(id),
      receituarioId: Value(receituarioId),
      medicamento: Value(medicamento),
      dose: Value(dose),
      frequencia: frequencia == null && nullToAbsent
          ? const Value.absent()
          : Value(frequencia),
      duracao: duracao == null && nullToAbsent
          ? const Value.absent()
          : Value(duracao),
      observacoes: observacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoes),
    );
  }

  factory ReceituarioItemTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReceituarioItemTableData(
      id: serializer.fromJson<int>(json['id']),
      receituarioId: serializer.fromJson<int>(json['receituarioId']),
      medicamento: serializer.fromJson<String>(json['medicamento']),
      dose: serializer.fromJson<String>(json['dose']),
      frequencia: serializer.fromJson<String?>(json['frequencia']),
      duracao: serializer.fromJson<String?>(json['duracao']),
      observacoes: serializer.fromJson<String?>(json['observacoes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'receituarioId': serializer.toJson<int>(receituarioId),
      'medicamento': serializer.toJson<String>(medicamento),
      'dose': serializer.toJson<String>(dose),
      'frequencia': serializer.toJson<String?>(frequencia),
      'duracao': serializer.toJson<String?>(duracao),
      'observacoes': serializer.toJson<String?>(observacoes),
    };
  }

  ReceituarioItemTableData copyWith({
    int? id,
    int? receituarioId,
    String? medicamento,
    String? dose,
    Value<String?> frequencia = const Value.absent(),
    Value<String?> duracao = const Value.absent(),
    Value<String?> observacoes = const Value.absent(),
  }) => ReceituarioItemTableData(
    id: id ?? this.id,
    receituarioId: receituarioId ?? this.receituarioId,
    medicamento: medicamento ?? this.medicamento,
    dose: dose ?? this.dose,
    frequencia: frequencia.present ? frequencia.value : this.frequencia,
    duracao: duracao.present ? duracao.value : this.duracao,
    observacoes: observacoes.present ? observacoes.value : this.observacoes,
  );
  ReceituarioItemTableData copyWithCompanion(
    ReceituarioItemTableCompanion data,
  ) {
    return ReceituarioItemTableData(
      id: data.id.present ? data.id.value : this.id,
      receituarioId: data.receituarioId.present
          ? data.receituarioId.value
          : this.receituarioId,
      medicamento: data.medicamento.present
          ? data.medicamento.value
          : this.medicamento,
      dose: data.dose.present ? data.dose.value : this.dose,
      frequencia: data.frequencia.present
          ? data.frequencia.value
          : this.frequencia,
      duracao: data.duracao.present ? data.duracao.value : this.duracao,
      observacoes: data.observacoes.present
          ? data.observacoes.value
          : this.observacoes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReceituarioItemTableData(')
          ..write('id: $id, ')
          ..write('receituarioId: $receituarioId, ')
          ..write('medicamento: $medicamento, ')
          ..write('dose: $dose, ')
          ..write('frequencia: $frequencia, ')
          ..write('duracao: $duracao, ')
          ..write('observacoes: $observacoes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    receituarioId,
    medicamento,
    dose,
    frequencia,
    duracao,
    observacoes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReceituarioItemTableData &&
          other.id == this.id &&
          other.receituarioId == this.receituarioId &&
          other.medicamento == this.medicamento &&
          other.dose == this.dose &&
          other.frequencia == this.frequencia &&
          other.duracao == this.duracao &&
          other.observacoes == this.observacoes);
}

class ReceituarioItemTableCompanion
    extends UpdateCompanion<ReceituarioItemTableData> {
  final Value<int> id;
  final Value<int> receituarioId;
  final Value<String> medicamento;
  final Value<String> dose;
  final Value<String?> frequencia;
  final Value<String?> duracao;
  final Value<String?> observacoes;
  const ReceituarioItemTableCompanion({
    this.id = const Value.absent(),
    this.receituarioId = const Value.absent(),
    this.medicamento = const Value.absent(),
    this.dose = const Value.absent(),
    this.frequencia = const Value.absent(),
    this.duracao = const Value.absent(),
    this.observacoes = const Value.absent(),
  });
  ReceituarioItemTableCompanion.insert({
    this.id = const Value.absent(),
    required int receituarioId,
    required String medicamento,
    required String dose,
    this.frequencia = const Value.absent(),
    this.duracao = const Value.absent(),
    this.observacoes = const Value.absent(),
  }) : receituarioId = Value(receituarioId),
       medicamento = Value(medicamento),
       dose = Value(dose);
  static Insertable<ReceituarioItemTableData> custom({
    Expression<int>? id,
    Expression<int>? receituarioId,
    Expression<String>? medicamento,
    Expression<String>? dose,
    Expression<String>? frequencia,
    Expression<String>? duracao,
    Expression<String>? observacoes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (receituarioId != null) 'receituario_id': receituarioId,
      if (medicamento != null) 'medicamento': medicamento,
      if (dose != null) 'dose': dose,
      if (frequencia != null) 'frequencia': frequencia,
      if (duracao != null) 'duracao': duracao,
      if (observacoes != null) 'observacoes': observacoes,
    });
  }

  ReceituarioItemTableCompanion copyWith({
    Value<int>? id,
    Value<int>? receituarioId,
    Value<String>? medicamento,
    Value<String>? dose,
    Value<String?>? frequencia,
    Value<String?>? duracao,
    Value<String?>? observacoes,
  }) {
    return ReceituarioItemTableCompanion(
      id: id ?? this.id,
      receituarioId: receituarioId ?? this.receituarioId,
      medicamento: medicamento ?? this.medicamento,
      dose: dose ?? this.dose,
      frequencia: frequencia ?? this.frequencia,
      duracao: duracao ?? this.duracao,
      observacoes: observacoes ?? this.observacoes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (receituarioId.present) {
      map['receituario_id'] = Variable<int>(receituarioId.value);
    }
    if (medicamento.present) {
      map['medicamento'] = Variable<String>(medicamento.value);
    }
    if (dose.present) {
      map['dose'] = Variable<String>(dose.value);
    }
    if (frequencia.present) {
      map['frequencia'] = Variable<String>(frequencia.value);
    }
    if (duracao.present) {
      map['duracao'] = Variable<String>(duracao.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReceituarioItemTableCompanion(')
          ..write('id: $id, ')
          ..write('receituarioId: $receituarioId, ')
          ..write('medicamento: $medicamento, ')
          ..write('dose: $dose, ')
          ..write('frequencia: $frequencia, ')
          ..write('duracao: $duracao, ')
          ..write('observacoes: $observacoes')
          ..write(')'))
        .toString();
  }
}

class $TemplateReceituarioTableTable extends TemplateReceituarioTable
    with
        TableInfo<
          $TemplateReceituarioTableTable,
          TemplateReceituarioTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplateReceituarioTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _viaAdministracaoMeta = const VerificationMeta(
    'viaAdministracao',
  );
  @override
  late final GeneratedColumn<String> viaAdministracao = GeneratedColumn<String>(
    'via_administracao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacoesMeta = const VerificationMeta(
    'observacoes',
  );
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    viaAdministracao,
    observacoes,
    criadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'templates_receituario';
  @override
  VerificationContext validateIntegrity(
    Insertable<TemplateReceituarioTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('via_administracao')) {
      context.handle(
        _viaAdministracaoMeta,
        viaAdministracao.isAcceptableOrUnknown(
          data['via_administracao']!,
          _viaAdministracaoMeta,
        ),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(
        _observacoesMeta,
        observacoes.isAcceptableOrUnknown(
          data['observacoes']!,
          _observacoesMeta,
        ),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TemplateReceituarioTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TemplateReceituarioTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      viaAdministracao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}via_administracao'],
      ),
      observacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes'],
      ),
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
    );
  }

  @override
  $TemplateReceituarioTableTable createAlias(String alias) {
    return $TemplateReceituarioTableTable(attachedDatabase, alias);
  }
}

class TemplateReceituarioTableData extends DataClass
    implements Insertable<TemplateReceituarioTableData> {
  final int id;
  final String nome;
  final String? viaAdministracao;
  final String? observacoes;
  final DateTime criadoEm;
  const TemplateReceituarioTableData({
    required this.id,
    required this.nome,
    this.viaAdministracao,
    this.observacoes,
    required this.criadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || viaAdministracao != null) {
      map['via_administracao'] = Variable<String>(viaAdministracao);
    }
    if (!nullToAbsent || observacoes != null) {
      map['observacoes'] = Variable<String>(observacoes);
    }
    map['criado_em'] = Variable<DateTime>(criadoEm);
    return map;
  }

  TemplateReceituarioTableCompanion toCompanion(bool nullToAbsent) {
    return TemplateReceituarioTableCompanion(
      id: Value(id),
      nome: Value(nome),
      viaAdministracao: viaAdministracao == null && nullToAbsent
          ? const Value.absent()
          : Value(viaAdministracao),
      observacoes: observacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoes),
      criadoEm: Value(criadoEm),
    );
  }

  factory TemplateReceituarioTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TemplateReceituarioTableData(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      viaAdministracao: serializer.fromJson<String?>(json['viaAdministracao']),
      observacoes: serializer.fromJson<String?>(json['observacoes']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'viaAdministracao': serializer.toJson<String?>(viaAdministracao),
      'observacoes': serializer.toJson<String?>(observacoes),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
    };
  }

  TemplateReceituarioTableData copyWith({
    int? id,
    String? nome,
    Value<String?> viaAdministracao = const Value.absent(),
    Value<String?> observacoes = const Value.absent(),
    DateTime? criadoEm,
  }) => TemplateReceituarioTableData(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    viaAdministracao: viaAdministracao.present
        ? viaAdministracao.value
        : this.viaAdministracao,
    observacoes: observacoes.present ? observacoes.value : this.observacoes,
    criadoEm: criadoEm ?? this.criadoEm,
  );
  TemplateReceituarioTableData copyWithCompanion(
    TemplateReceituarioTableCompanion data,
  ) {
    return TemplateReceituarioTableData(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      viaAdministracao: data.viaAdministracao.present
          ? data.viaAdministracao.value
          : this.viaAdministracao,
      observacoes: data.observacoes.present
          ? data.observacoes.value
          : this.observacoes,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TemplateReceituarioTableData(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('viaAdministracao: $viaAdministracao, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nome, viaAdministracao, observacoes, criadoEm);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TemplateReceituarioTableData &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.viaAdministracao == this.viaAdministracao &&
          other.observacoes == this.observacoes &&
          other.criadoEm == this.criadoEm);
}

class TemplateReceituarioTableCompanion
    extends UpdateCompanion<TemplateReceituarioTableData> {
  final Value<int> id;
  final Value<String> nome;
  final Value<String?> viaAdministracao;
  final Value<String?> observacoes;
  final Value<DateTime> criadoEm;
  const TemplateReceituarioTableCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.viaAdministracao = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  });
  TemplateReceituarioTableCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    this.viaAdministracao = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  }) : nome = Value(nome);
  static Insertable<TemplateReceituarioTableData> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? viaAdministracao,
    Expression<String>? observacoes,
    Expression<DateTime>? criadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (viaAdministracao != null) 'via_administracao': viaAdministracao,
      if (observacoes != null) 'observacoes': observacoes,
      if (criadoEm != null) 'criado_em': criadoEm,
    });
  }

  TemplateReceituarioTableCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<String?>? viaAdministracao,
    Value<String?>? observacoes,
    Value<DateTime>? criadoEm,
  }) {
    return TemplateReceituarioTableCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      viaAdministracao: viaAdministracao ?? this.viaAdministracao,
      observacoes: observacoes ?? this.observacoes,
      criadoEm: criadoEm ?? this.criadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (viaAdministracao.present) {
      map['via_administracao'] = Variable<String>(viaAdministracao.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplateReceituarioTableCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('viaAdministracao: $viaAdministracao, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }
}

class $TemplateReceituarioItemTableTable extends TemplateReceituarioItemTable
    with
        TableInfo<
          $TemplateReceituarioItemTableTable,
          TemplateReceituarioItemTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplateReceituarioItemTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<int> templateId = GeneratedColumn<int>(
    'template_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES templates_receituario (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _medicamentoMeta = const VerificationMeta(
    'medicamento',
  );
  @override
  late final GeneratedColumn<String> medicamento = GeneratedColumn<String>(
    'medicamento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doseMeta = const VerificationMeta('dose');
  @override
  late final GeneratedColumn<String> dose = GeneratedColumn<String>(
    'dose',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequenciaMeta = const VerificationMeta(
    'frequencia',
  );
  @override
  late final GeneratedColumn<String> frequencia = GeneratedColumn<String>(
    'frequencia',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _duracaoMeta = const VerificationMeta(
    'duracao',
  );
  @override
  late final GeneratedColumn<String> duracao = GeneratedColumn<String>(
    'duracao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacoesMeta = const VerificationMeta(
    'observacoes',
  );
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    templateId,
    medicamento,
    dose,
    frequencia,
    duracao,
    observacoes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'templates_receituario_itens';
  @override
  VerificationContext validateIntegrity(
    Insertable<TemplateReceituarioItemTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    } else if (isInserting) {
      context.missing(_templateIdMeta);
    }
    if (data.containsKey('medicamento')) {
      context.handle(
        _medicamentoMeta,
        medicamento.isAcceptableOrUnknown(
          data['medicamento']!,
          _medicamentoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicamentoMeta);
    }
    if (data.containsKey('dose')) {
      context.handle(
        _doseMeta,
        dose.isAcceptableOrUnknown(data['dose']!, _doseMeta),
      );
    } else if (isInserting) {
      context.missing(_doseMeta);
    }
    if (data.containsKey('frequencia')) {
      context.handle(
        _frequenciaMeta,
        frequencia.isAcceptableOrUnknown(data['frequencia']!, _frequenciaMeta),
      );
    }
    if (data.containsKey('duracao')) {
      context.handle(
        _duracaoMeta,
        duracao.isAcceptableOrUnknown(data['duracao']!, _duracaoMeta),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(
        _observacoesMeta,
        observacoes.isAcceptableOrUnknown(
          data['observacoes']!,
          _observacoesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TemplateReceituarioItemTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TemplateReceituarioItemTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}template_id'],
      )!,
      medicamento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medicamento'],
      )!,
      dose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dose'],
      )!,
      frequencia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequencia'],
      ),
      duracao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}duracao'],
      ),
      observacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes'],
      ),
    );
  }

  @override
  $TemplateReceituarioItemTableTable createAlias(String alias) {
    return $TemplateReceituarioItemTableTable(attachedDatabase, alias);
  }
}

class TemplateReceituarioItemTableData extends DataClass
    implements Insertable<TemplateReceituarioItemTableData> {
  final int id;
  final int templateId;
  final String medicamento;
  final String dose;
  final String? frequencia;
  final String? duracao;
  final String? observacoes;
  const TemplateReceituarioItemTableData({
    required this.id,
    required this.templateId,
    required this.medicamento,
    required this.dose,
    this.frequencia,
    this.duracao,
    this.observacoes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['template_id'] = Variable<int>(templateId);
    map['medicamento'] = Variable<String>(medicamento);
    map['dose'] = Variable<String>(dose);
    if (!nullToAbsent || frequencia != null) {
      map['frequencia'] = Variable<String>(frequencia);
    }
    if (!nullToAbsent || duracao != null) {
      map['duracao'] = Variable<String>(duracao);
    }
    if (!nullToAbsent || observacoes != null) {
      map['observacoes'] = Variable<String>(observacoes);
    }
    return map;
  }

  TemplateReceituarioItemTableCompanion toCompanion(bool nullToAbsent) {
    return TemplateReceituarioItemTableCompanion(
      id: Value(id),
      templateId: Value(templateId),
      medicamento: Value(medicamento),
      dose: Value(dose),
      frequencia: frequencia == null && nullToAbsent
          ? const Value.absent()
          : Value(frequencia),
      duracao: duracao == null && nullToAbsent
          ? const Value.absent()
          : Value(duracao),
      observacoes: observacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoes),
    );
  }

  factory TemplateReceituarioItemTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TemplateReceituarioItemTableData(
      id: serializer.fromJson<int>(json['id']),
      templateId: serializer.fromJson<int>(json['templateId']),
      medicamento: serializer.fromJson<String>(json['medicamento']),
      dose: serializer.fromJson<String>(json['dose']),
      frequencia: serializer.fromJson<String?>(json['frequencia']),
      duracao: serializer.fromJson<String?>(json['duracao']),
      observacoes: serializer.fromJson<String?>(json['observacoes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'templateId': serializer.toJson<int>(templateId),
      'medicamento': serializer.toJson<String>(medicamento),
      'dose': serializer.toJson<String>(dose),
      'frequencia': serializer.toJson<String?>(frequencia),
      'duracao': serializer.toJson<String?>(duracao),
      'observacoes': serializer.toJson<String?>(observacoes),
    };
  }

  TemplateReceituarioItemTableData copyWith({
    int? id,
    int? templateId,
    String? medicamento,
    String? dose,
    Value<String?> frequencia = const Value.absent(),
    Value<String?> duracao = const Value.absent(),
    Value<String?> observacoes = const Value.absent(),
  }) => TemplateReceituarioItemTableData(
    id: id ?? this.id,
    templateId: templateId ?? this.templateId,
    medicamento: medicamento ?? this.medicamento,
    dose: dose ?? this.dose,
    frequencia: frequencia.present ? frequencia.value : this.frequencia,
    duracao: duracao.present ? duracao.value : this.duracao,
    observacoes: observacoes.present ? observacoes.value : this.observacoes,
  );
  TemplateReceituarioItemTableData copyWithCompanion(
    TemplateReceituarioItemTableCompanion data,
  ) {
    return TemplateReceituarioItemTableData(
      id: data.id.present ? data.id.value : this.id,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      medicamento: data.medicamento.present
          ? data.medicamento.value
          : this.medicamento,
      dose: data.dose.present ? data.dose.value : this.dose,
      frequencia: data.frequencia.present
          ? data.frequencia.value
          : this.frequencia,
      duracao: data.duracao.present ? data.duracao.value : this.duracao,
      observacoes: data.observacoes.present
          ? data.observacoes.value
          : this.observacoes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TemplateReceituarioItemTableData(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('medicamento: $medicamento, ')
          ..write('dose: $dose, ')
          ..write('frequencia: $frequencia, ')
          ..write('duracao: $duracao, ')
          ..write('observacoes: $observacoes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    templateId,
    medicamento,
    dose,
    frequencia,
    duracao,
    observacoes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TemplateReceituarioItemTableData &&
          other.id == this.id &&
          other.templateId == this.templateId &&
          other.medicamento == this.medicamento &&
          other.dose == this.dose &&
          other.frequencia == this.frequencia &&
          other.duracao == this.duracao &&
          other.observacoes == this.observacoes);
}

class TemplateReceituarioItemTableCompanion
    extends UpdateCompanion<TemplateReceituarioItemTableData> {
  final Value<int> id;
  final Value<int> templateId;
  final Value<String> medicamento;
  final Value<String> dose;
  final Value<String?> frequencia;
  final Value<String?> duracao;
  final Value<String?> observacoes;
  const TemplateReceituarioItemTableCompanion({
    this.id = const Value.absent(),
    this.templateId = const Value.absent(),
    this.medicamento = const Value.absent(),
    this.dose = const Value.absent(),
    this.frequencia = const Value.absent(),
    this.duracao = const Value.absent(),
    this.observacoes = const Value.absent(),
  });
  TemplateReceituarioItemTableCompanion.insert({
    this.id = const Value.absent(),
    required int templateId,
    required String medicamento,
    required String dose,
    this.frequencia = const Value.absent(),
    this.duracao = const Value.absent(),
    this.observacoes = const Value.absent(),
  }) : templateId = Value(templateId),
       medicamento = Value(medicamento),
       dose = Value(dose);
  static Insertable<TemplateReceituarioItemTableData> custom({
    Expression<int>? id,
    Expression<int>? templateId,
    Expression<String>? medicamento,
    Expression<String>? dose,
    Expression<String>? frequencia,
    Expression<String>? duracao,
    Expression<String>? observacoes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateId != null) 'template_id': templateId,
      if (medicamento != null) 'medicamento': medicamento,
      if (dose != null) 'dose': dose,
      if (frequencia != null) 'frequencia': frequencia,
      if (duracao != null) 'duracao': duracao,
      if (observacoes != null) 'observacoes': observacoes,
    });
  }

  TemplateReceituarioItemTableCompanion copyWith({
    Value<int>? id,
    Value<int>? templateId,
    Value<String>? medicamento,
    Value<String>? dose,
    Value<String?>? frequencia,
    Value<String?>? duracao,
    Value<String?>? observacoes,
  }) {
    return TemplateReceituarioItemTableCompanion(
      id: id ?? this.id,
      templateId: templateId ?? this.templateId,
      medicamento: medicamento ?? this.medicamento,
      dose: dose ?? this.dose,
      frequencia: frequencia ?? this.frequencia,
      duracao: duracao ?? this.duracao,
      observacoes: observacoes ?? this.observacoes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<int>(templateId.value);
    }
    if (medicamento.present) {
      map['medicamento'] = Variable<String>(medicamento.value);
    }
    if (dose.present) {
      map['dose'] = Variable<String>(dose.value);
    }
    if (frequencia.present) {
      map['frequencia'] = Variable<String>(frequencia.value);
    }
    if (duracao.present) {
      map['duracao'] = Variable<String>(duracao.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplateReceituarioItemTableCompanion(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('medicamento: $medicamento, ')
          ..write('dose: $dose, ')
          ..write('frequencia: $frequencia, ')
          ..write('duracao: $duracao, ')
          ..write('observacoes: $observacoes')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClientesTableTable clientesTable = $ClientesTableTable(this);
  late final $PetsTableTable petsTable = $PetsTableTable(this);
  late final $AgendamentosTableTable agendamentosTable =
      $AgendamentosTableTable(this);
  late final $ProntuariosTableTable prontuariosTable = $ProntuariosTableTable(
    this,
  );
  late final $MedicamentosTableTable medicamentosTable =
      $MedicamentosTableTable(this);
  late final $ExamesTableTable examesTable = $ExamesTableTable(this);
  late final $ReceituarioTableTable receituarioTable = $ReceituarioTableTable(
    this,
  );
  late final $ReceituarioItemTableTable receituarioItemTable =
      $ReceituarioItemTableTable(this);
  late final $TemplateReceituarioTableTable templateReceituarioTable =
      $TemplateReceituarioTableTable(this);
  late final $TemplateReceituarioItemTableTable templateReceituarioItemTable =
      $TemplateReceituarioItemTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    clientesTable,
    petsTable,
    agendamentosTable,
    prontuariosTable,
    medicamentosTable,
    examesTable,
    receituarioTable,
    receituarioItemTable,
    templateReceituarioTable,
    templateReceituarioItemTable,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'clientes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pets', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'clientes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('agendamentos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'pets',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('agendamentos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'pets',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('prontuarios', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'prontuarios',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('exames', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'prontuarios',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('receituario', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'receituario',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('receituario_itens', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'templates_receituario',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('templates_receituario_itens', kind: UpdateKind.delete),
      ],
    ),
  ]);
}

typedef $$ClientesTableTableCreateCompanionBuilder =
    ClientesTableCompanion Function({
      Value<int> id,
      required String nome,
      required String telefone,
      required String bairro,
      Value<String> cidade,
      Value<String?> endereco,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });
typedef $$ClientesTableTableUpdateCompanionBuilder =
    ClientesTableCompanion Function({
      Value<int> id,
      Value<String> nome,
      Value<String> telefone,
      Value<String> bairro,
      Value<String> cidade,
      Value<String?> endereco,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });

final class $$ClientesTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $ClientesTableTable, ClientesTableData> {
  $$ClientesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PetsTableTable, List<PetsTableData>>
  _petsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.petsTable,
    aliasName: $_aliasNameGenerator(
      db.clientesTable.id,
      db.petsTable.clienteId,
    ),
  );

  $$PetsTableTableProcessedTableManager get petsTableRefs {
    final manager = $$PetsTableTableTableManager(
      $_db,
      $_db.petsTable,
    ).filter((f) => f.clienteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_petsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $AgendamentosTableTable,
    List<AgendamentosTableData>
  >
  _agendamentosTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.agendamentosTable,
        aliasName: $_aliasNameGenerator(
          db.clientesTable.id,
          db.agendamentosTable.clienteId,
        ),
      );

  $$AgendamentosTableTableProcessedTableManager get agendamentosTableRefs {
    final manager = $$AgendamentosTableTableTableManager(
      $_db,
      $_db.agendamentosTable,
    ).filter((f) => f.clienteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _agendamentosTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClientesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ClientesTableTable> {
  $$ClientesTableTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bairro => $composableBuilder(
    column: $table.bairro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cidade => $composableBuilder(
    column: $table.cidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endereco => $composableBuilder(
    column: $table.endereco,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> petsTableRefs(
    Expression<bool> Function($$PetsTableTableFilterComposer f) f,
  ) {
    final $$PetsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.petsTable,
      getReferencedColumn: (t) => t.clienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableTableFilterComposer(
            $db: $db,
            $table: $db.petsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> agendamentosTableRefs(
    Expression<bool> Function($$AgendamentosTableTableFilterComposer f) f,
  ) {
    final $$AgendamentosTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.agendamentosTable,
      getReferencedColumn: (t) => t.clienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableTableFilterComposer(
            $db: $db,
            $table: $db.agendamentosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClientesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientesTableTable> {
  $$ClientesTableTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bairro => $composableBuilder(
    column: $table.bairro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cidade => $composableBuilder(
    column: $table.cidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endereco => $composableBuilder(
    column: $table.endereco,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientesTableTable> {
  $$ClientesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => column);

  GeneratedColumn<String> get bairro =>
      $composableBuilder(column: $table.bairro, builder: (column) => column);

  GeneratedColumn<String> get cidade =>
      $composableBuilder(column: $table.cidade, builder: (column) => column);

  GeneratedColumn<String> get endereco =>
      $composableBuilder(column: $table.endereco, builder: (column) => column);

  GeneratedColumn<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  Expression<T> petsTableRefs<T extends Object>(
    Expression<T> Function($$PetsTableTableAnnotationComposer a) f,
  ) {
    final $$PetsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.petsTable,
      getReferencedColumn: (t) => t.clienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.petsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> agendamentosTableRefs<T extends Object>(
    Expression<T> Function($$AgendamentosTableTableAnnotationComposer a) f,
  ) {
    final $$AgendamentosTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.agendamentosTable,
          getReferencedColumn: (t) => t.clienteId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AgendamentosTableTableAnnotationComposer(
                $db: $db,
                $table: $db.agendamentosTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ClientesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientesTableTable,
          ClientesTableData,
          $$ClientesTableTableFilterComposer,
          $$ClientesTableTableOrderingComposer,
          $$ClientesTableTableAnnotationComposer,
          $$ClientesTableTableCreateCompanionBuilder,
          $$ClientesTableTableUpdateCompanionBuilder,
          (ClientesTableData, $$ClientesTableTableReferences),
          ClientesTableData,
          PrefetchHooks Function({
            bool petsTableRefs,
            bool agendamentosTableRefs,
          })
        > {
  $$ClientesTableTableTableManager(_$AppDatabase db, $ClientesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> telefone = const Value.absent(),
                Value<String> bairro = const Value.absent(),
                Value<String> cidade = const Value.absent(),
                Value<String?> endereco = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => ClientesTableCompanion(
                id: id,
                nome: nome,
                telefone: telefone,
                bairro: bairro,
                cidade: cidade,
                endereco: endereco,
                observacoes: observacoes,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                required String telefone,
                required String bairro,
                Value<String> cidade = const Value.absent(),
                Value<String?> endereco = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => ClientesTableCompanion.insert(
                id: id,
                nome: nome,
                telefone: telefone,
                bairro: bairro,
                cidade: cidade,
                endereco: endereco,
                observacoes: observacoes,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ClientesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({petsTableRefs = false, agendamentosTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (petsTableRefs) db.petsTable,
                    if (agendamentosTableRefs) db.agendamentosTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (petsTableRefs)
                        await $_getPrefetchedData<
                          ClientesTableData,
                          $ClientesTableTable,
                          PetsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ClientesTableTableReferences
                              ._petsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClientesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).petsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.clienteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (agendamentosTableRefs)
                        await $_getPrefetchedData<
                          ClientesTableData,
                          $ClientesTableTable,
                          AgendamentosTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ClientesTableTableReferences
                              ._agendamentosTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClientesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).agendamentosTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.clienteId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ClientesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientesTableTable,
      ClientesTableData,
      $$ClientesTableTableFilterComposer,
      $$ClientesTableTableOrderingComposer,
      $$ClientesTableTableAnnotationComposer,
      $$ClientesTableTableCreateCompanionBuilder,
      $$ClientesTableTableUpdateCompanionBuilder,
      (ClientesTableData, $$ClientesTableTableReferences),
      ClientesTableData,
      PrefetchHooks Function({bool petsTableRefs, bool agendamentosTableRefs})
    >;
typedef $$PetsTableTableCreateCompanionBuilder =
    PetsTableCompanion Function({
      Value<int> id,
      required int clienteId,
      required String nome,
      required String especie,
      Value<String?> raca,
      Value<double?> peso,
      Value<String?> sexo,
      Value<bool> castrado,
      Value<DateTime?> dataNascimento,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
    });
typedef $$PetsTableTableUpdateCompanionBuilder =
    PetsTableCompanion Function({
      Value<int> id,
      Value<int> clienteId,
      Value<String> nome,
      Value<String> especie,
      Value<String?> raca,
      Value<double?> peso,
      Value<String?> sexo,
      Value<bool> castrado,
      Value<DateTime?> dataNascimento,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
    });

final class $$PetsTableTableReferences
    extends BaseReferences<_$AppDatabase, $PetsTableTable, PetsTableData> {
  $$PetsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClientesTableTable _clienteIdTable(_$AppDatabase db) =>
      db.clientesTable.createAlias(
        $_aliasNameGenerator(db.petsTable.clienteId, db.clientesTable.id),
      );

  $$ClientesTableTableProcessedTableManager get clienteId {
    final $_column = $_itemColumn<int>('cliente_id')!;

    final manager = $$ClientesTableTableTableManager(
      $_db,
      $_db.clientesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $AgendamentosTableTable,
    List<AgendamentosTableData>
  >
  _agendamentosTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.agendamentosTable,
        aliasName: $_aliasNameGenerator(
          db.petsTable.id,
          db.agendamentosTable.petId,
        ),
      );

  $$AgendamentosTableTableProcessedTableManager get agendamentosTableRefs {
    final manager = $$AgendamentosTableTableTableManager(
      $_db,
      $_db.agendamentosTable,
    ).filter((f) => f.petId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _agendamentosTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProntuariosTableTable, List<ProntuariosTableData>>
  _prontuariosTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.prontuariosTable,
    aliasName: $_aliasNameGenerator(db.petsTable.id, db.prontuariosTable.petId),
  );

  $$ProntuariosTableTableProcessedTableManager get prontuariosTableRefs {
    final manager = $$ProntuariosTableTableTableManager(
      $_db,
      $_db.prontuariosTable,
    ).filter((f) => f.petId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _prontuariosTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PetsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PetsTableTable> {
  $$PetsTableTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get especie => $composableBuilder(
    column: $table.especie,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get raca => $composableBuilder(
    column: $table.raca,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peso => $composableBuilder(
    column: $table.peso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sexo => $composableBuilder(
    column: $table.sexo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get castrado => $composableBuilder(
    column: $table.castrado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataNascimento => $composableBuilder(
    column: $table.dataNascimento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  $$ClientesTableTableFilterComposer get clienteId {
    final $$ClientesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableTableFilterComposer(
            $db: $db,
            $table: $db.clientesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> agendamentosTableRefs(
    Expression<bool> Function($$AgendamentosTableTableFilterComposer f) f,
  ) {
    final $$AgendamentosTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.agendamentosTable,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableTableFilterComposer(
            $db: $db,
            $table: $db.agendamentosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> prontuariosTableRefs(
    Expression<bool> Function($$ProntuariosTableTableFilterComposer f) f,
  ) {
    final $$ProntuariosTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.prontuariosTable,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProntuariosTableTableFilterComposer(
            $db: $db,
            $table: $db.prontuariosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PetsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PetsTableTable> {
  $$PetsTableTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get especie => $composableBuilder(
    column: $table.especie,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get raca => $composableBuilder(
    column: $table.raca,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peso => $composableBuilder(
    column: $table.peso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sexo => $composableBuilder(
    column: $table.sexo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get castrado => $composableBuilder(
    column: $table.castrado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataNascimento => $composableBuilder(
    column: $table.dataNascimento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClientesTableTableOrderingComposer get clienteId {
    final $$ClientesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableTableOrderingComposer(
            $db: $db,
            $table: $db.clientesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PetsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PetsTableTable> {
  $$PetsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get especie =>
      $composableBuilder(column: $table.especie, builder: (column) => column);

  GeneratedColumn<String> get raca =>
      $composableBuilder(column: $table.raca, builder: (column) => column);

  GeneratedColumn<double> get peso =>
      $composableBuilder(column: $table.peso, builder: (column) => column);

  GeneratedColumn<String> get sexo =>
      $composableBuilder(column: $table.sexo, builder: (column) => column);

  GeneratedColumn<bool> get castrado =>
      $composableBuilder(column: $table.castrado, builder: (column) => column);

  GeneratedColumn<DateTime> get dataNascimento => $composableBuilder(
    column: $table.dataNascimento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  $$ClientesTableTableAnnotationComposer get clienteId {
    final $$ClientesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.clientesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> agendamentosTableRefs<T extends Object>(
    Expression<T> Function($$AgendamentosTableTableAnnotationComposer a) f,
  ) {
    final $$AgendamentosTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.agendamentosTable,
          getReferencedColumn: (t) => t.petId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AgendamentosTableTableAnnotationComposer(
                $db: $db,
                $table: $db.agendamentosTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> prontuariosTableRefs<T extends Object>(
    Expression<T> Function($$ProntuariosTableTableAnnotationComposer a) f,
  ) {
    final $$ProntuariosTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.prontuariosTable,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProntuariosTableTableAnnotationComposer(
            $db: $db,
            $table: $db.prontuariosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PetsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PetsTableTable,
          PetsTableData,
          $$PetsTableTableFilterComposer,
          $$PetsTableTableOrderingComposer,
          $$PetsTableTableAnnotationComposer,
          $$PetsTableTableCreateCompanionBuilder,
          $$PetsTableTableUpdateCompanionBuilder,
          (PetsTableData, $$PetsTableTableReferences),
          PetsTableData,
          PrefetchHooks Function({
            bool clienteId,
            bool agendamentosTableRefs,
            bool prontuariosTableRefs,
          })
        > {
  $$PetsTableTableTableManager(_$AppDatabase db, $PetsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PetsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PetsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PetsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> clienteId = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> especie = const Value.absent(),
                Value<String?> raca = const Value.absent(),
                Value<double?> peso = const Value.absent(),
                Value<String?> sexo = const Value.absent(),
                Value<bool> castrado = const Value.absent(),
                Value<DateTime?> dataNascimento = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => PetsTableCompanion(
                id: id,
                clienteId: clienteId,
                nome: nome,
                especie: especie,
                raca: raca,
                peso: peso,
                sexo: sexo,
                castrado: castrado,
                dataNascimento: dataNascimento,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int clienteId,
                required String nome,
                required String especie,
                Value<String?> raca = const Value.absent(),
                Value<double?> peso = const Value.absent(),
                Value<String?> sexo = const Value.absent(),
                Value<bool> castrado = const Value.absent(),
                Value<DateTime?> dataNascimento = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => PetsTableCompanion.insert(
                id: id,
                clienteId: clienteId,
                nome: nome,
                especie: especie,
                raca: raca,
                peso: peso,
                sexo: sexo,
                castrado: castrado,
                dataNascimento: dataNascimento,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PetsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                clienteId = false,
                agendamentosTableRefs = false,
                prontuariosTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (agendamentosTableRefs) db.agendamentosTable,
                    if (prontuariosTableRefs) db.prontuariosTable,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (clienteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.clienteId,
                                    referencedTable: $$PetsTableTableReferences
                                        ._clienteIdTable(db),
                                    referencedColumn: $$PetsTableTableReferences
                                        ._clienteIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (agendamentosTableRefs)
                        await $_getPrefetchedData<
                          PetsTableData,
                          $PetsTableTable,
                          AgendamentosTableData
                        >(
                          currentTable: table,
                          referencedTable: $$PetsTableTableReferences
                              ._agendamentosTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PetsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).agendamentosTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.petId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (prontuariosTableRefs)
                        await $_getPrefetchedData<
                          PetsTableData,
                          $PetsTableTable,
                          ProntuariosTableData
                        >(
                          currentTable: table,
                          referencedTable: $$PetsTableTableReferences
                              ._prontuariosTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PetsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).prontuariosTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.petId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PetsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PetsTableTable,
      PetsTableData,
      $$PetsTableTableFilterComposer,
      $$PetsTableTableOrderingComposer,
      $$PetsTableTableAnnotationComposer,
      $$PetsTableTableCreateCompanionBuilder,
      $$PetsTableTableUpdateCompanionBuilder,
      (PetsTableData, $$PetsTableTableReferences),
      PetsTableData,
      PrefetchHooks Function({
        bool clienteId,
        bool agendamentosTableRefs,
        bool prontuariosTableRefs,
      })
    >;
typedef $$AgendamentosTableTableCreateCompanionBuilder =
    AgendamentosTableCompanion Function({
      Value<int> id,
      required int clienteId,
      required int petId,
      required DateTime dataHora,
      required String bairro,
      Value<String?> endereco,
      Value<String> status,
      Value<String?> motivoConsulta,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
    });
typedef $$AgendamentosTableTableUpdateCompanionBuilder =
    AgendamentosTableCompanion Function({
      Value<int> id,
      Value<int> clienteId,
      Value<int> petId,
      Value<DateTime> dataHora,
      Value<String> bairro,
      Value<String?> endereco,
      Value<String> status,
      Value<String?> motivoConsulta,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
    });

final class $$AgendamentosTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AgendamentosTableTable,
          AgendamentosTableData
        > {
  $$AgendamentosTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClientesTableTable _clienteIdTable(_$AppDatabase db) =>
      db.clientesTable.createAlias(
        $_aliasNameGenerator(
          db.agendamentosTable.clienteId,
          db.clientesTable.id,
        ),
      );

  $$ClientesTableTableProcessedTableManager get clienteId {
    final $_column = $_itemColumn<int>('cliente_id')!;

    final manager = $$ClientesTableTableTableManager(
      $_db,
      $_db.clientesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PetsTableTable _petIdTable(_$AppDatabase db) =>
      db.petsTable.createAlias(
        $_aliasNameGenerator(db.agendamentosTable.petId, db.petsTable.id),
      );

  $$PetsTableTableProcessedTableManager get petId {
    final $_column = $_itemColumn<int>('pet_id')!;

    final manager = $$PetsTableTableTableManager(
      $_db,
      $_db.petsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_petIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ProntuariosTableTable, List<ProntuariosTableData>>
  _prontuariosTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.prontuariosTable,
    aliasName: $_aliasNameGenerator(
      db.agendamentosTable.id,
      db.prontuariosTable.agendamentoId,
    ),
  );

  $$ProntuariosTableTableProcessedTableManager get prontuariosTableRefs {
    final manager = $$ProntuariosTableTableTableManager(
      $_db,
      $_db.prontuariosTable,
    ).filter((f) => f.agendamentoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _prontuariosTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AgendamentosTableTableFilterComposer
    extends Composer<_$AppDatabase, $AgendamentosTableTable> {
  $$AgendamentosTableTableFilterComposer({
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

  ColumnFilters<DateTime> get dataHora => $composableBuilder(
    column: $table.dataHora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bairro => $composableBuilder(
    column: $table.bairro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endereco => $composableBuilder(
    column: $table.endereco,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivoConsulta => $composableBuilder(
    column: $table.motivoConsulta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  $$ClientesTableTableFilterComposer get clienteId {
    final $$ClientesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableTableFilterComposer(
            $db: $db,
            $table: $db.clientesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PetsTableTableFilterComposer get petId {
    final $$PetsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.petsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableTableFilterComposer(
            $db: $db,
            $table: $db.petsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> prontuariosTableRefs(
    Expression<bool> Function($$ProntuariosTableTableFilterComposer f) f,
  ) {
    final $$ProntuariosTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.prontuariosTable,
      getReferencedColumn: (t) => t.agendamentoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProntuariosTableTableFilterComposer(
            $db: $db,
            $table: $db.prontuariosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AgendamentosTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AgendamentosTableTable> {
  $$AgendamentosTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get dataHora => $composableBuilder(
    column: $table.dataHora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bairro => $composableBuilder(
    column: $table.bairro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endereco => $composableBuilder(
    column: $table.endereco,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivoConsulta => $composableBuilder(
    column: $table.motivoConsulta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClientesTableTableOrderingComposer get clienteId {
    final $$ClientesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableTableOrderingComposer(
            $db: $db,
            $table: $db.clientesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PetsTableTableOrderingComposer get petId {
    final $$PetsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.petsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableTableOrderingComposer(
            $db: $db,
            $table: $db.petsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AgendamentosTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AgendamentosTableTable> {
  $$AgendamentosTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get dataHora =>
      $composableBuilder(column: $table.dataHora, builder: (column) => column);

  GeneratedColumn<String> get bairro =>
      $composableBuilder(column: $table.bairro, builder: (column) => column);

  GeneratedColumn<String> get endereco =>
      $composableBuilder(column: $table.endereco, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get motivoConsulta => $composableBuilder(
    column: $table.motivoConsulta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  $$ClientesTableTableAnnotationComposer get clienteId {
    final $$ClientesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.clientesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PetsTableTableAnnotationComposer get petId {
    final $$PetsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.petsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.petsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> prontuariosTableRefs<T extends Object>(
    Expression<T> Function($$ProntuariosTableTableAnnotationComposer a) f,
  ) {
    final $$ProntuariosTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.prontuariosTable,
      getReferencedColumn: (t) => t.agendamentoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProntuariosTableTableAnnotationComposer(
            $db: $db,
            $table: $db.prontuariosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AgendamentosTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AgendamentosTableTable,
          AgendamentosTableData,
          $$AgendamentosTableTableFilterComposer,
          $$AgendamentosTableTableOrderingComposer,
          $$AgendamentosTableTableAnnotationComposer,
          $$AgendamentosTableTableCreateCompanionBuilder,
          $$AgendamentosTableTableUpdateCompanionBuilder,
          (AgendamentosTableData, $$AgendamentosTableTableReferences),
          AgendamentosTableData,
          PrefetchHooks Function({
            bool clienteId,
            bool petId,
            bool prontuariosTableRefs,
          })
        > {
  $$AgendamentosTableTableTableManager(
    _$AppDatabase db,
    $AgendamentosTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AgendamentosTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AgendamentosTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AgendamentosTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> clienteId = const Value.absent(),
                Value<int> petId = const Value.absent(),
                Value<DateTime> dataHora = const Value.absent(),
                Value<String> bairro = const Value.absent(),
                Value<String?> endereco = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> motivoConsulta = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => AgendamentosTableCompanion(
                id: id,
                clienteId: clienteId,
                petId: petId,
                dataHora: dataHora,
                bairro: bairro,
                endereco: endereco,
                status: status,
                motivoConsulta: motivoConsulta,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int clienteId,
                required int petId,
                required DateTime dataHora,
                required String bairro,
                Value<String?> endereco = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> motivoConsulta = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => AgendamentosTableCompanion.insert(
                id: id,
                clienteId: clienteId,
                petId: petId,
                dataHora: dataHora,
                bairro: bairro,
                endereco: endereco,
                status: status,
                motivoConsulta: motivoConsulta,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AgendamentosTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                clienteId = false,
                petId = false,
                prontuariosTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (prontuariosTableRefs) db.prontuariosTable,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (clienteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.clienteId,
                                    referencedTable:
                                        $$AgendamentosTableTableReferences
                                            ._clienteIdTable(db),
                                    referencedColumn:
                                        $$AgendamentosTableTableReferences
                                            ._clienteIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (petId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.petId,
                                    referencedTable:
                                        $$AgendamentosTableTableReferences
                                            ._petIdTable(db),
                                    referencedColumn:
                                        $$AgendamentosTableTableReferences
                                            ._petIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (prontuariosTableRefs)
                        await $_getPrefetchedData<
                          AgendamentosTableData,
                          $AgendamentosTableTable,
                          ProntuariosTableData
                        >(
                          currentTable: table,
                          referencedTable: $$AgendamentosTableTableReferences
                              ._prontuariosTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AgendamentosTableTableReferences(
                                db,
                                table,
                                p0,
                              ).prontuariosTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.agendamentoId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AgendamentosTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AgendamentosTableTable,
      AgendamentosTableData,
      $$AgendamentosTableTableFilterComposer,
      $$AgendamentosTableTableOrderingComposer,
      $$AgendamentosTableTableAnnotationComposer,
      $$AgendamentosTableTableCreateCompanionBuilder,
      $$AgendamentosTableTableUpdateCompanionBuilder,
      (AgendamentosTableData, $$AgendamentosTableTableReferences),
      AgendamentosTableData,
      PrefetchHooks Function({
        bool clienteId,
        bool petId,
        bool prontuariosTableRefs,
      })
    >;
typedef $$ProntuariosTableTableCreateCompanionBuilder =
    ProntuariosTableCompanion Function({
      Value<int> id,
      required int petId,
      Value<int?> agendamentoId,
      required DateTime dataConsulta,
      required String queixaPrincipal,
      Value<bool?> vacinacaoEmDia,
      Value<bool?> vermifugacaoEmDia,
      Value<String?> medicamentosEmUso,
      Value<String?> doencasAnteriores,
      Value<String?> sintomas,
      Value<bool?> alimentacaoNormal,
      Value<bool?> aguaNormal,
      Value<String?> fezes,
      Value<double?> temperatura,
      Value<String?> mucosas,
      Value<String?> achados,
      Value<String?> hipoteseDiagnostica,
      Value<String?> medicamentosPrescritos,
      Value<String?> examesSolicitados,
      Value<int?> retornoEmDias,
      Value<String?> observacoes,
      Value<double?> peso,
      Value<String?> vacinasAplicadas,
      Value<DateTime> criadoEm,
    });
typedef $$ProntuariosTableTableUpdateCompanionBuilder =
    ProntuariosTableCompanion Function({
      Value<int> id,
      Value<int> petId,
      Value<int?> agendamentoId,
      Value<DateTime> dataConsulta,
      Value<String> queixaPrincipal,
      Value<bool?> vacinacaoEmDia,
      Value<bool?> vermifugacaoEmDia,
      Value<String?> medicamentosEmUso,
      Value<String?> doencasAnteriores,
      Value<String?> sintomas,
      Value<bool?> alimentacaoNormal,
      Value<bool?> aguaNormal,
      Value<String?> fezes,
      Value<double?> temperatura,
      Value<String?> mucosas,
      Value<String?> achados,
      Value<String?> hipoteseDiagnostica,
      Value<String?> medicamentosPrescritos,
      Value<String?> examesSolicitados,
      Value<int?> retornoEmDias,
      Value<String?> observacoes,
      Value<double?> peso,
      Value<String?> vacinasAplicadas,
      Value<DateTime> criadoEm,
    });

final class $$ProntuariosTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProntuariosTableTable,
          ProntuariosTableData
        > {
  $$ProntuariosTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PetsTableTable _petIdTable(_$AppDatabase db) =>
      db.petsTable.createAlias(
        $_aliasNameGenerator(db.prontuariosTable.petId, db.petsTable.id),
      );

  $$PetsTableTableProcessedTableManager get petId {
    final $_column = $_itemColumn<int>('pet_id')!;

    final manager = $$PetsTableTableTableManager(
      $_db,
      $_db.petsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_petIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AgendamentosTableTable _agendamentoIdTable(_$AppDatabase db) =>
      db.agendamentosTable.createAlias(
        $_aliasNameGenerator(
          db.prontuariosTable.agendamentoId,
          db.agendamentosTable.id,
        ),
      );

  $$AgendamentosTableTableProcessedTableManager? get agendamentoId {
    final $_column = $_itemColumn<int>('agendamento_id');
    if ($_column == null) return null;
    final manager = $$AgendamentosTableTableTableManager(
      $_db,
      $_db.agendamentosTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_agendamentoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ExamesTableTable, List<ExamesTableData>>
  _examesTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.examesTable,
    aliasName: $_aliasNameGenerator(
      db.prontuariosTable.id,
      db.examesTable.prontuarioId,
    ),
  );

  $$ExamesTableTableProcessedTableManager get examesTableRefs {
    final manager = $$ExamesTableTableTableManager(
      $_db,
      $_db.examesTable,
    ).filter((f) => f.prontuarioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_examesTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReceituarioTableTable, List<ReceituarioTableData>>
  _receituarioTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.receituarioTable,
    aliasName: $_aliasNameGenerator(
      db.prontuariosTable.id,
      db.receituarioTable.prontuarioId,
    ),
  );

  $$ReceituarioTableTableProcessedTableManager get receituarioTableRefs {
    final manager = $$ReceituarioTableTableTableManager(
      $_db,
      $_db.receituarioTable,
    ).filter((f) => f.prontuarioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _receituarioTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProntuariosTableTableFilterComposer
    extends Composer<_$AppDatabase, $ProntuariosTableTable> {
  $$ProntuariosTableTableFilterComposer({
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

  ColumnFilters<DateTime> get dataConsulta => $composableBuilder(
    column: $table.dataConsulta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get queixaPrincipal => $composableBuilder(
    column: $table.queixaPrincipal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get vacinacaoEmDia => $composableBuilder(
    column: $table.vacinacaoEmDia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get vermifugacaoEmDia => $composableBuilder(
    column: $table.vermifugacaoEmDia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicamentosEmUso => $composableBuilder(
    column: $table.medicamentosEmUso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get doencasAnteriores => $composableBuilder(
    column: $table.doencasAnteriores,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sintomas => $composableBuilder(
    column: $table.sintomas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get alimentacaoNormal => $composableBuilder(
    column: $table.alimentacaoNormal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get aguaNormal => $composableBuilder(
    column: $table.aguaNormal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fezes => $composableBuilder(
    column: $table.fezes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get temperatura => $composableBuilder(
    column: $table.temperatura,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mucosas => $composableBuilder(
    column: $table.mucosas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get achados => $composableBuilder(
    column: $table.achados,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hipoteseDiagnostica => $composableBuilder(
    column: $table.hipoteseDiagnostica,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicamentosPrescritos => $composableBuilder(
    column: $table.medicamentosPrescritos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get examesSolicitados => $composableBuilder(
    column: $table.examesSolicitados,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retornoEmDias => $composableBuilder(
    column: $table.retornoEmDias,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peso => $composableBuilder(
    column: $table.peso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vacinasAplicadas => $composableBuilder(
    column: $table.vacinasAplicadas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  $$PetsTableTableFilterComposer get petId {
    final $$PetsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.petsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableTableFilterComposer(
            $db: $db,
            $table: $db.petsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AgendamentosTableTableFilterComposer get agendamentoId {
    final $$AgendamentosTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.agendamentoId,
      referencedTable: $db.agendamentosTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableTableFilterComposer(
            $db: $db,
            $table: $db.agendamentosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> examesTableRefs(
    Expression<bool> Function($$ExamesTableTableFilterComposer f) f,
  ) {
    final $$ExamesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examesTable,
      getReferencedColumn: (t) => t.prontuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamesTableTableFilterComposer(
            $db: $db,
            $table: $db.examesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> receituarioTableRefs(
    Expression<bool> Function($$ReceituarioTableTableFilterComposer f) f,
  ) {
    final $$ReceituarioTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.receituarioTable,
      getReferencedColumn: (t) => t.prontuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceituarioTableTableFilterComposer(
            $db: $db,
            $table: $db.receituarioTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProntuariosTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ProntuariosTableTable> {
  $$ProntuariosTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get dataConsulta => $composableBuilder(
    column: $table.dataConsulta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get queixaPrincipal => $composableBuilder(
    column: $table.queixaPrincipal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get vacinacaoEmDia => $composableBuilder(
    column: $table.vacinacaoEmDia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get vermifugacaoEmDia => $composableBuilder(
    column: $table.vermifugacaoEmDia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicamentosEmUso => $composableBuilder(
    column: $table.medicamentosEmUso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get doencasAnteriores => $composableBuilder(
    column: $table.doencasAnteriores,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sintomas => $composableBuilder(
    column: $table.sintomas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get alimentacaoNormal => $composableBuilder(
    column: $table.alimentacaoNormal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get aguaNormal => $composableBuilder(
    column: $table.aguaNormal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fezes => $composableBuilder(
    column: $table.fezes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get temperatura => $composableBuilder(
    column: $table.temperatura,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mucosas => $composableBuilder(
    column: $table.mucosas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get achados => $composableBuilder(
    column: $table.achados,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hipoteseDiagnostica => $composableBuilder(
    column: $table.hipoteseDiagnostica,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicamentosPrescritos => $composableBuilder(
    column: $table.medicamentosPrescritos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get examesSolicitados => $composableBuilder(
    column: $table.examesSolicitados,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retornoEmDias => $composableBuilder(
    column: $table.retornoEmDias,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peso => $composableBuilder(
    column: $table.peso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vacinasAplicadas => $composableBuilder(
    column: $table.vacinasAplicadas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  $$PetsTableTableOrderingComposer get petId {
    final $$PetsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.petsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableTableOrderingComposer(
            $db: $db,
            $table: $db.petsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AgendamentosTableTableOrderingComposer get agendamentoId {
    final $$AgendamentosTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.agendamentoId,
      referencedTable: $db.agendamentosTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgendamentosTableTableOrderingComposer(
            $db: $db,
            $table: $db.agendamentosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProntuariosTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProntuariosTableTable> {
  $$ProntuariosTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get dataConsulta => $composableBuilder(
    column: $table.dataConsulta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get queixaPrincipal => $composableBuilder(
    column: $table.queixaPrincipal,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get vacinacaoEmDia => $composableBuilder(
    column: $table.vacinacaoEmDia,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get vermifugacaoEmDia => $composableBuilder(
    column: $table.vermifugacaoEmDia,
    builder: (column) => column,
  );

  GeneratedColumn<String> get medicamentosEmUso => $composableBuilder(
    column: $table.medicamentosEmUso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get doencasAnteriores => $composableBuilder(
    column: $table.doencasAnteriores,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sintomas =>
      $composableBuilder(column: $table.sintomas, builder: (column) => column);

  GeneratedColumn<bool> get alimentacaoNormal => $composableBuilder(
    column: $table.alimentacaoNormal,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get aguaNormal => $composableBuilder(
    column: $table.aguaNormal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fezes =>
      $composableBuilder(column: $table.fezes, builder: (column) => column);

  GeneratedColumn<double> get temperatura => $composableBuilder(
    column: $table.temperatura,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mucosas =>
      $composableBuilder(column: $table.mucosas, builder: (column) => column);

  GeneratedColumn<String> get achados =>
      $composableBuilder(column: $table.achados, builder: (column) => column);

  GeneratedColumn<String> get hipoteseDiagnostica => $composableBuilder(
    column: $table.hipoteseDiagnostica,
    builder: (column) => column,
  );

  GeneratedColumn<String> get medicamentosPrescritos => $composableBuilder(
    column: $table.medicamentosPrescritos,
    builder: (column) => column,
  );

  GeneratedColumn<String> get examesSolicitados => $composableBuilder(
    column: $table.examesSolicitados,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retornoEmDias => $composableBuilder(
    column: $table.retornoEmDias,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get peso =>
      $composableBuilder(column: $table.peso, builder: (column) => column);

  GeneratedColumn<String> get vacinasAplicadas => $composableBuilder(
    column: $table.vacinasAplicadas,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  $$PetsTableTableAnnotationComposer get petId {
    final $$PetsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.petsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.petsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AgendamentosTableTableAnnotationComposer get agendamentoId {
    final $$AgendamentosTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.agendamentoId,
          referencedTable: $db.agendamentosTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AgendamentosTableTableAnnotationComposer(
                $db: $db,
                $table: $db.agendamentosTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> examesTableRefs<T extends Object>(
    Expression<T> Function($$ExamesTableTableAnnotationComposer a) f,
  ) {
    final $$ExamesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examesTable,
      getReferencedColumn: (t) => t.prontuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.examesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> receituarioTableRefs<T extends Object>(
    Expression<T> Function($$ReceituarioTableTableAnnotationComposer a) f,
  ) {
    final $$ReceituarioTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.receituarioTable,
      getReferencedColumn: (t) => t.prontuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceituarioTableTableAnnotationComposer(
            $db: $db,
            $table: $db.receituarioTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProntuariosTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProntuariosTableTable,
          ProntuariosTableData,
          $$ProntuariosTableTableFilterComposer,
          $$ProntuariosTableTableOrderingComposer,
          $$ProntuariosTableTableAnnotationComposer,
          $$ProntuariosTableTableCreateCompanionBuilder,
          $$ProntuariosTableTableUpdateCompanionBuilder,
          (ProntuariosTableData, $$ProntuariosTableTableReferences),
          ProntuariosTableData,
          PrefetchHooks Function({
            bool petId,
            bool agendamentoId,
            bool examesTableRefs,
            bool receituarioTableRefs,
          })
        > {
  $$ProntuariosTableTableTableManager(
    _$AppDatabase db,
    $ProntuariosTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProntuariosTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProntuariosTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProntuariosTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> petId = const Value.absent(),
                Value<int?> agendamentoId = const Value.absent(),
                Value<DateTime> dataConsulta = const Value.absent(),
                Value<String> queixaPrincipal = const Value.absent(),
                Value<bool?> vacinacaoEmDia = const Value.absent(),
                Value<bool?> vermifugacaoEmDia = const Value.absent(),
                Value<String?> medicamentosEmUso = const Value.absent(),
                Value<String?> doencasAnteriores = const Value.absent(),
                Value<String?> sintomas = const Value.absent(),
                Value<bool?> alimentacaoNormal = const Value.absent(),
                Value<bool?> aguaNormal = const Value.absent(),
                Value<String?> fezes = const Value.absent(),
                Value<double?> temperatura = const Value.absent(),
                Value<String?> mucosas = const Value.absent(),
                Value<String?> achados = const Value.absent(),
                Value<String?> hipoteseDiagnostica = const Value.absent(),
                Value<String?> medicamentosPrescritos = const Value.absent(),
                Value<String?> examesSolicitados = const Value.absent(),
                Value<int?> retornoEmDias = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<double?> peso = const Value.absent(),
                Value<String?> vacinasAplicadas = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => ProntuariosTableCompanion(
                id: id,
                petId: petId,
                agendamentoId: agendamentoId,
                dataConsulta: dataConsulta,
                queixaPrincipal: queixaPrincipal,
                vacinacaoEmDia: vacinacaoEmDia,
                vermifugacaoEmDia: vermifugacaoEmDia,
                medicamentosEmUso: medicamentosEmUso,
                doencasAnteriores: doencasAnteriores,
                sintomas: sintomas,
                alimentacaoNormal: alimentacaoNormal,
                aguaNormal: aguaNormal,
                fezes: fezes,
                temperatura: temperatura,
                mucosas: mucosas,
                achados: achados,
                hipoteseDiagnostica: hipoteseDiagnostica,
                medicamentosPrescritos: medicamentosPrescritos,
                examesSolicitados: examesSolicitados,
                retornoEmDias: retornoEmDias,
                observacoes: observacoes,
                peso: peso,
                vacinasAplicadas: vacinasAplicadas,
                criadoEm: criadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int petId,
                Value<int?> agendamentoId = const Value.absent(),
                required DateTime dataConsulta,
                required String queixaPrincipal,
                Value<bool?> vacinacaoEmDia = const Value.absent(),
                Value<bool?> vermifugacaoEmDia = const Value.absent(),
                Value<String?> medicamentosEmUso = const Value.absent(),
                Value<String?> doencasAnteriores = const Value.absent(),
                Value<String?> sintomas = const Value.absent(),
                Value<bool?> alimentacaoNormal = const Value.absent(),
                Value<bool?> aguaNormal = const Value.absent(),
                Value<String?> fezes = const Value.absent(),
                Value<double?> temperatura = const Value.absent(),
                Value<String?> mucosas = const Value.absent(),
                Value<String?> achados = const Value.absent(),
                Value<String?> hipoteseDiagnostica = const Value.absent(),
                Value<String?> medicamentosPrescritos = const Value.absent(),
                Value<String?> examesSolicitados = const Value.absent(),
                Value<int?> retornoEmDias = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<double?> peso = const Value.absent(),
                Value<String?> vacinasAplicadas = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => ProntuariosTableCompanion.insert(
                id: id,
                petId: petId,
                agendamentoId: agendamentoId,
                dataConsulta: dataConsulta,
                queixaPrincipal: queixaPrincipal,
                vacinacaoEmDia: vacinacaoEmDia,
                vermifugacaoEmDia: vermifugacaoEmDia,
                medicamentosEmUso: medicamentosEmUso,
                doencasAnteriores: doencasAnteriores,
                sintomas: sintomas,
                alimentacaoNormal: alimentacaoNormal,
                aguaNormal: aguaNormal,
                fezes: fezes,
                temperatura: temperatura,
                mucosas: mucosas,
                achados: achados,
                hipoteseDiagnostica: hipoteseDiagnostica,
                medicamentosPrescritos: medicamentosPrescritos,
                examesSolicitados: examesSolicitados,
                retornoEmDias: retornoEmDias,
                observacoes: observacoes,
                peso: peso,
                vacinasAplicadas: vacinasAplicadas,
                criadoEm: criadoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProntuariosTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                petId = false,
                agendamentoId = false,
                examesTableRefs = false,
                receituarioTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (examesTableRefs) db.examesTable,
                    if (receituarioTableRefs) db.receituarioTable,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (petId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.petId,
                                    referencedTable:
                                        $$ProntuariosTableTableReferences
                                            ._petIdTable(db),
                                    referencedColumn:
                                        $$ProntuariosTableTableReferences
                                            ._petIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (agendamentoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.agendamentoId,
                                    referencedTable:
                                        $$ProntuariosTableTableReferences
                                            ._agendamentoIdTable(db),
                                    referencedColumn:
                                        $$ProntuariosTableTableReferences
                                            ._agendamentoIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (examesTableRefs)
                        await $_getPrefetchedData<
                          ProntuariosTableData,
                          $ProntuariosTableTable,
                          ExamesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ProntuariosTableTableReferences
                              ._examesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProntuariosTableTableReferences(
                                db,
                                table,
                                p0,
                              ).examesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.prontuarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (receituarioTableRefs)
                        await $_getPrefetchedData<
                          ProntuariosTableData,
                          $ProntuariosTableTable,
                          ReceituarioTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ProntuariosTableTableReferences
                              ._receituarioTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProntuariosTableTableReferences(
                                db,
                                table,
                                p0,
                              ).receituarioTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.prontuarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProntuariosTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProntuariosTableTable,
      ProntuariosTableData,
      $$ProntuariosTableTableFilterComposer,
      $$ProntuariosTableTableOrderingComposer,
      $$ProntuariosTableTableAnnotationComposer,
      $$ProntuariosTableTableCreateCompanionBuilder,
      $$ProntuariosTableTableUpdateCompanionBuilder,
      (ProntuariosTableData, $$ProntuariosTableTableReferences),
      ProntuariosTableData,
      PrefetchHooks Function({
        bool petId,
        bool agendamentoId,
        bool examesTableRefs,
        bool receituarioTableRefs,
      })
    >;
typedef $$MedicamentosTableTableCreateCompanionBuilder =
    MedicamentosTableCompanion Function({
      Value<int> id,
      required String nome,
      Value<String?> nomeGenerico,
      Value<String?> classe,
      required String especie,
      required String dosagem,
      required String viaAdministracao,
      Value<String?> frequencia,
      Value<String?> contraindicacoes,
      Value<String?> observacoes,
      Value<DateTime> atualizadoEm,
    });
typedef $$MedicamentosTableTableUpdateCompanionBuilder =
    MedicamentosTableCompanion Function({
      Value<int> id,
      Value<String> nome,
      Value<String?> nomeGenerico,
      Value<String?> classe,
      Value<String> especie,
      Value<String> dosagem,
      Value<String> viaAdministracao,
      Value<String?> frequencia,
      Value<String?> contraindicacoes,
      Value<String?> observacoes,
      Value<DateTime> atualizadoEm,
    });

class $$MedicamentosTableTableFilterComposer
    extends Composer<_$AppDatabase, $MedicamentosTableTable> {
  $$MedicamentosTableTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nomeGenerico => $composableBuilder(
    column: $table.nomeGenerico,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get classe => $composableBuilder(
    column: $table.classe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get especie => $composableBuilder(
    column: $table.especie,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosagem => $composableBuilder(
    column: $table.dosagem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get viaAdministracao => $composableBuilder(
    column: $table.viaAdministracao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contraindicacoes => $composableBuilder(
    column: $table.contraindicacoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MedicamentosTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicamentosTableTable> {
  $$MedicamentosTableTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nomeGenerico => $composableBuilder(
    column: $table.nomeGenerico,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get classe => $composableBuilder(
    column: $table.classe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get especie => $composableBuilder(
    column: $table.especie,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosagem => $composableBuilder(
    column: $table.dosagem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get viaAdministracao => $composableBuilder(
    column: $table.viaAdministracao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contraindicacoes => $composableBuilder(
    column: $table.contraindicacoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicamentosTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicamentosTableTable> {
  $$MedicamentosTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get nomeGenerico => $composableBuilder(
    column: $table.nomeGenerico,
    builder: (column) => column,
  );

  GeneratedColumn<String> get classe =>
      $composableBuilder(column: $table.classe, builder: (column) => column);

  GeneratedColumn<String> get especie =>
      $composableBuilder(column: $table.especie, builder: (column) => column);

  GeneratedColumn<String> get dosagem =>
      $composableBuilder(column: $table.dosagem, builder: (column) => column);

  GeneratedColumn<String> get viaAdministracao => $composableBuilder(
    column: $table.viaAdministracao,
    builder: (column) => column,
  );

  GeneratedColumn<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contraindicacoes => $composableBuilder(
    column: $table.contraindicacoes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );
}

class $$MedicamentosTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicamentosTableTable,
          MedicamentosTableData,
          $$MedicamentosTableTableFilterComposer,
          $$MedicamentosTableTableOrderingComposer,
          $$MedicamentosTableTableAnnotationComposer,
          $$MedicamentosTableTableCreateCompanionBuilder,
          $$MedicamentosTableTableUpdateCompanionBuilder,
          (
            MedicamentosTableData,
            BaseReferences<
              _$AppDatabase,
              $MedicamentosTableTable,
              MedicamentosTableData
            >,
          ),
          MedicamentosTableData,
          PrefetchHooks Function()
        > {
  $$MedicamentosTableTableTableManager(
    _$AppDatabase db,
    $MedicamentosTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicamentosTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicamentosTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicamentosTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String?> nomeGenerico = const Value.absent(),
                Value<String?> classe = const Value.absent(),
                Value<String> especie = const Value.absent(),
                Value<String> dosagem = const Value.absent(),
                Value<String> viaAdministracao = const Value.absent(),
                Value<String?> frequencia = const Value.absent(),
                Value<String?> contraindicacoes = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => MedicamentosTableCompanion(
                id: id,
                nome: nome,
                nomeGenerico: nomeGenerico,
                classe: classe,
                especie: especie,
                dosagem: dosagem,
                viaAdministracao: viaAdministracao,
                frequencia: frequencia,
                contraindicacoes: contraindicacoes,
                observacoes: observacoes,
                atualizadoEm: atualizadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                Value<String?> nomeGenerico = const Value.absent(),
                Value<String?> classe = const Value.absent(),
                required String especie,
                required String dosagem,
                required String viaAdministracao,
                Value<String?> frequencia = const Value.absent(),
                Value<String?> contraindicacoes = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => MedicamentosTableCompanion.insert(
                id: id,
                nome: nome,
                nomeGenerico: nomeGenerico,
                classe: classe,
                especie: especie,
                dosagem: dosagem,
                viaAdministracao: viaAdministracao,
                frequencia: frequencia,
                contraindicacoes: contraindicacoes,
                observacoes: observacoes,
                atualizadoEm: atualizadoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MedicamentosTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicamentosTableTable,
      MedicamentosTableData,
      $$MedicamentosTableTableFilterComposer,
      $$MedicamentosTableTableOrderingComposer,
      $$MedicamentosTableTableAnnotationComposer,
      $$MedicamentosTableTableCreateCompanionBuilder,
      $$MedicamentosTableTableUpdateCompanionBuilder,
      (
        MedicamentosTableData,
        BaseReferences<
          _$AppDatabase,
          $MedicamentosTableTable,
          MedicamentosTableData
        >,
      ),
      MedicamentosTableData,
      PrefetchHooks Function()
    >;
typedef $$ExamesTableTableCreateCompanionBuilder =
    ExamesTableCompanion Function({
      Value<int> id,
      required int prontuarioId,
      required String tipo,
      Value<DateTime?> dataRealizacao,
      Value<String?> caminhoArquivo,
      Value<String?> tipoArquivo,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
    });
typedef $$ExamesTableTableUpdateCompanionBuilder =
    ExamesTableCompanion Function({
      Value<int> id,
      Value<int> prontuarioId,
      Value<String> tipo,
      Value<DateTime?> dataRealizacao,
      Value<String?> caminhoArquivo,
      Value<String?> tipoArquivo,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
    });

final class $$ExamesTableTableReferences
    extends BaseReferences<_$AppDatabase, $ExamesTableTable, ExamesTableData> {
  $$ExamesTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProntuariosTableTable _prontuarioIdTable(_$AppDatabase db) =>
      db.prontuariosTable.createAlias(
        $_aliasNameGenerator(
          db.examesTable.prontuarioId,
          db.prontuariosTable.id,
        ),
      );

  $$ProntuariosTableTableProcessedTableManager get prontuarioId {
    final $_column = $_itemColumn<int>('prontuario_id')!;

    final manager = $$ProntuariosTableTableTableManager(
      $_db,
      $_db.prontuariosTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_prontuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExamesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ExamesTableTable> {
  $$ExamesTableTableFilterComposer({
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

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataRealizacao => $composableBuilder(
    column: $table.dataRealizacao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caminhoArquivo => $composableBuilder(
    column: $table.caminhoArquivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoArquivo => $composableBuilder(
    column: $table.tipoArquivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  $$ProntuariosTableTableFilterComposer get prontuarioId {
    final $$ProntuariosTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.prontuarioId,
      referencedTable: $db.prontuariosTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProntuariosTableTableFilterComposer(
            $db: $db,
            $table: $db.prontuariosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ExamesTableTable> {
  $$ExamesTableTableOrderingComposer({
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

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataRealizacao => $composableBuilder(
    column: $table.dataRealizacao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caminhoArquivo => $composableBuilder(
    column: $table.caminhoArquivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoArquivo => $composableBuilder(
    column: $table.tipoArquivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProntuariosTableTableOrderingComposer get prontuarioId {
    final $$ProntuariosTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.prontuarioId,
      referencedTable: $db.prontuariosTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProntuariosTableTableOrderingComposer(
            $db: $db,
            $table: $db.prontuariosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExamesTableTable> {
  $$ExamesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<DateTime> get dataRealizacao => $composableBuilder(
    column: $table.dataRealizacao,
    builder: (column) => column,
  );

  GeneratedColumn<String> get caminhoArquivo => $composableBuilder(
    column: $table.caminhoArquivo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoArquivo => $composableBuilder(
    column: $table.tipoArquivo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  $$ProntuariosTableTableAnnotationComposer get prontuarioId {
    final $$ProntuariosTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.prontuarioId,
      referencedTable: $db.prontuariosTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProntuariosTableTableAnnotationComposer(
            $db: $db,
            $table: $db.prontuariosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExamesTableTable,
          ExamesTableData,
          $$ExamesTableTableFilterComposer,
          $$ExamesTableTableOrderingComposer,
          $$ExamesTableTableAnnotationComposer,
          $$ExamesTableTableCreateCompanionBuilder,
          $$ExamesTableTableUpdateCompanionBuilder,
          (ExamesTableData, $$ExamesTableTableReferences),
          ExamesTableData,
          PrefetchHooks Function({bool prontuarioId})
        > {
  $$ExamesTableTableTableManager(_$AppDatabase db, $ExamesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExamesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExamesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExamesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> prontuarioId = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<DateTime?> dataRealizacao = const Value.absent(),
                Value<String?> caminhoArquivo = const Value.absent(),
                Value<String?> tipoArquivo = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => ExamesTableCompanion(
                id: id,
                prontuarioId: prontuarioId,
                tipo: tipo,
                dataRealizacao: dataRealizacao,
                caminhoArquivo: caminhoArquivo,
                tipoArquivo: tipoArquivo,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int prontuarioId,
                required String tipo,
                Value<DateTime?> dataRealizacao = const Value.absent(),
                Value<String?> caminhoArquivo = const Value.absent(),
                Value<String?> tipoArquivo = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => ExamesTableCompanion.insert(
                id: id,
                prontuarioId: prontuarioId,
                tipo: tipo,
                dataRealizacao: dataRealizacao,
                caminhoArquivo: caminhoArquivo,
                tipoArquivo: tipoArquivo,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExamesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({prontuarioId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (prontuarioId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.prontuarioId,
                                referencedTable: $$ExamesTableTableReferences
                                    ._prontuarioIdTable(db),
                                referencedColumn: $$ExamesTableTableReferences
                                    ._prontuarioIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ExamesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExamesTableTable,
      ExamesTableData,
      $$ExamesTableTableFilterComposer,
      $$ExamesTableTableOrderingComposer,
      $$ExamesTableTableAnnotationComposer,
      $$ExamesTableTableCreateCompanionBuilder,
      $$ExamesTableTableUpdateCompanionBuilder,
      (ExamesTableData, $$ExamesTableTableReferences),
      ExamesTableData,
      PrefetchHooks Function({bool prontuarioId})
    >;
typedef $$ReceituarioTableTableCreateCompanionBuilder =
    ReceituarioTableCompanion Function({
      Value<int> id,
      required int prontuarioId,
      Value<String?> viaAdministracao,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
    });
typedef $$ReceituarioTableTableUpdateCompanionBuilder =
    ReceituarioTableCompanion Function({
      Value<int> id,
      Value<int> prontuarioId,
      Value<String?> viaAdministracao,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
    });

final class $$ReceituarioTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ReceituarioTableTable,
          ReceituarioTableData
        > {
  $$ReceituarioTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProntuariosTableTable _prontuarioIdTable(_$AppDatabase db) =>
      db.prontuariosTable.createAlias(
        $_aliasNameGenerator(
          db.receituarioTable.prontuarioId,
          db.prontuariosTable.id,
        ),
      );

  $$ProntuariosTableTableProcessedTableManager get prontuarioId {
    final $_column = $_itemColumn<int>('prontuario_id')!;

    final manager = $$ProntuariosTableTableTableManager(
      $_db,
      $_db.prontuariosTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_prontuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ReceituarioItemTableTable,
    List<ReceituarioItemTableData>
  >
  _receituarioItemTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.receituarioItemTable,
        aliasName: $_aliasNameGenerator(
          db.receituarioTable.id,
          db.receituarioItemTable.receituarioId,
        ),
      );

  $$ReceituarioItemTableTableProcessedTableManager
  get receituarioItemTableRefs {
    final manager = $$ReceituarioItemTableTableTableManager(
      $_db,
      $_db.receituarioItemTable,
    ).filter((f) => f.receituarioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _receituarioItemTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ReceituarioTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReceituarioTableTable> {
  $$ReceituarioTableTableFilterComposer({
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

  ColumnFilters<String> get viaAdministracao => $composableBuilder(
    column: $table.viaAdministracao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  $$ProntuariosTableTableFilterComposer get prontuarioId {
    final $$ProntuariosTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.prontuarioId,
      referencedTable: $db.prontuariosTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProntuariosTableTableFilterComposer(
            $db: $db,
            $table: $db.prontuariosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> receituarioItemTableRefs(
    Expression<bool> Function($$ReceituarioItemTableTableFilterComposer f) f,
  ) {
    final $$ReceituarioItemTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.receituarioItemTable,
      getReferencedColumn: (t) => t.receituarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceituarioItemTableTableFilterComposer(
            $db: $db,
            $table: $db.receituarioItemTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ReceituarioTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReceituarioTableTable> {
  $$ReceituarioTableTableOrderingComposer({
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

  ColumnOrderings<String> get viaAdministracao => $composableBuilder(
    column: $table.viaAdministracao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProntuariosTableTableOrderingComposer get prontuarioId {
    final $$ProntuariosTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.prontuarioId,
      referencedTable: $db.prontuariosTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProntuariosTableTableOrderingComposer(
            $db: $db,
            $table: $db.prontuariosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReceituarioTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReceituarioTableTable> {
  $$ReceituarioTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get viaAdministracao => $composableBuilder(
    column: $table.viaAdministracao,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  $$ProntuariosTableTableAnnotationComposer get prontuarioId {
    final $$ProntuariosTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.prontuarioId,
      referencedTable: $db.prontuariosTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProntuariosTableTableAnnotationComposer(
            $db: $db,
            $table: $db.prontuariosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> receituarioItemTableRefs<T extends Object>(
    Expression<T> Function($$ReceituarioItemTableTableAnnotationComposer a) f,
  ) {
    final $$ReceituarioItemTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.receituarioItemTable,
          getReferencedColumn: (t) => t.receituarioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReceituarioItemTableTableAnnotationComposer(
                $db: $db,
                $table: $db.receituarioItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ReceituarioTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReceituarioTableTable,
          ReceituarioTableData,
          $$ReceituarioTableTableFilterComposer,
          $$ReceituarioTableTableOrderingComposer,
          $$ReceituarioTableTableAnnotationComposer,
          $$ReceituarioTableTableCreateCompanionBuilder,
          $$ReceituarioTableTableUpdateCompanionBuilder,
          (ReceituarioTableData, $$ReceituarioTableTableReferences),
          ReceituarioTableData,
          PrefetchHooks Function({
            bool prontuarioId,
            bool receituarioItemTableRefs,
          })
        > {
  $$ReceituarioTableTableTableManager(
    _$AppDatabase db,
    $ReceituarioTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReceituarioTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReceituarioTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReceituarioTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> prontuarioId = const Value.absent(),
                Value<String?> viaAdministracao = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => ReceituarioTableCompanion(
                id: id,
                prontuarioId: prontuarioId,
                viaAdministracao: viaAdministracao,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int prontuarioId,
                Value<String?> viaAdministracao = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => ReceituarioTableCompanion.insert(
                id: id,
                prontuarioId: prontuarioId,
                viaAdministracao: viaAdministracao,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReceituarioTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({prontuarioId = false, receituarioItemTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (receituarioItemTableRefs) db.receituarioItemTable,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (prontuarioId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.prontuarioId,
                                    referencedTable:
                                        $$ReceituarioTableTableReferences
                                            ._prontuarioIdTable(db),
                                    referencedColumn:
                                        $$ReceituarioTableTableReferences
                                            ._prontuarioIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (receituarioItemTableRefs)
                        await $_getPrefetchedData<
                          ReceituarioTableData,
                          $ReceituarioTableTable,
                          ReceituarioItemTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ReceituarioTableTableReferences
                              ._receituarioItemTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ReceituarioTableTableReferences(
                                db,
                                table,
                                p0,
                              ).receituarioItemTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.receituarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ReceituarioTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReceituarioTableTable,
      ReceituarioTableData,
      $$ReceituarioTableTableFilterComposer,
      $$ReceituarioTableTableOrderingComposer,
      $$ReceituarioTableTableAnnotationComposer,
      $$ReceituarioTableTableCreateCompanionBuilder,
      $$ReceituarioTableTableUpdateCompanionBuilder,
      (ReceituarioTableData, $$ReceituarioTableTableReferences),
      ReceituarioTableData,
      PrefetchHooks Function({bool prontuarioId, bool receituarioItemTableRefs})
    >;
typedef $$ReceituarioItemTableTableCreateCompanionBuilder =
    ReceituarioItemTableCompanion Function({
      Value<int> id,
      required int receituarioId,
      required String medicamento,
      required String dose,
      Value<String?> frequencia,
      Value<String?> duracao,
      Value<String?> observacoes,
    });
typedef $$ReceituarioItemTableTableUpdateCompanionBuilder =
    ReceituarioItemTableCompanion Function({
      Value<int> id,
      Value<int> receituarioId,
      Value<String> medicamento,
      Value<String> dose,
      Value<String?> frequencia,
      Value<String?> duracao,
      Value<String?> observacoes,
    });

final class $$ReceituarioItemTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ReceituarioItemTableTable,
          ReceituarioItemTableData
        > {
  $$ReceituarioItemTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ReceituarioTableTable _receituarioIdTable(_$AppDatabase db) =>
      db.receituarioTable.createAlias(
        $_aliasNameGenerator(
          db.receituarioItemTable.receituarioId,
          db.receituarioTable.id,
        ),
      );

  $$ReceituarioTableTableProcessedTableManager get receituarioId {
    final $_column = $_itemColumn<int>('receituario_id')!;

    final manager = $$ReceituarioTableTableTableManager(
      $_db,
      $_db.receituarioTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_receituarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReceituarioItemTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReceituarioItemTableTable> {
  $$ReceituarioItemTableTableFilterComposer({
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

  ColumnFilters<String> get medicamento => $composableBuilder(
    column: $table.medicamento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get duracao => $composableBuilder(
    column: $table.duracao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnFilters(column),
  );

  $$ReceituarioTableTableFilterComposer get receituarioId {
    final $$ReceituarioTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receituarioId,
      referencedTable: $db.receituarioTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceituarioTableTableFilterComposer(
            $db: $db,
            $table: $db.receituarioTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReceituarioItemTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReceituarioItemTableTable> {
  $$ReceituarioItemTableTableOrderingComposer({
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

  ColumnOrderings<String> get medicamento => $composableBuilder(
    column: $table.medicamento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get duracao => $composableBuilder(
    column: $table.duracao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnOrderings(column),
  );

  $$ReceituarioTableTableOrderingComposer get receituarioId {
    final $$ReceituarioTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receituarioId,
      referencedTable: $db.receituarioTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceituarioTableTableOrderingComposer(
            $db: $db,
            $table: $db.receituarioTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReceituarioItemTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReceituarioItemTableTable> {
  $$ReceituarioItemTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get medicamento => $composableBuilder(
    column: $table.medicamento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dose =>
      $composableBuilder(column: $table.dose, builder: (column) => column);

  GeneratedColumn<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => column,
  );

  GeneratedColumn<String> get duracao =>
      $composableBuilder(column: $table.duracao, builder: (column) => column);

  GeneratedColumn<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => column,
  );

  $$ReceituarioTableTableAnnotationComposer get receituarioId {
    final $$ReceituarioTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receituarioId,
      referencedTable: $db.receituarioTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceituarioTableTableAnnotationComposer(
            $db: $db,
            $table: $db.receituarioTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReceituarioItemTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReceituarioItemTableTable,
          ReceituarioItemTableData,
          $$ReceituarioItemTableTableFilterComposer,
          $$ReceituarioItemTableTableOrderingComposer,
          $$ReceituarioItemTableTableAnnotationComposer,
          $$ReceituarioItemTableTableCreateCompanionBuilder,
          $$ReceituarioItemTableTableUpdateCompanionBuilder,
          (ReceituarioItemTableData, $$ReceituarioItemTableTableReferences),
          ReceituarioItemTableData,
          PrefetchHooks Function({bool receituarioId})
        > {
  $$ReceituarioItemTableTableTableManager(
    _$AppDatabase db,
    $ReceituarioItemTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReceituarioItemTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReceituarioItemTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ReceituarioItemTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> receituarioId = const Value.absent(),
                Value<String> medicamento = const Value.absent(),
                Value<String> dose = const Value.absent(),
                Value<String?> frequencia = const Value.absent(),
                Value<String?> duracao = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
              }) => ReceituarioItemTableCompanion(
                id: id,
                receituarioId: receituarioId,
                medicamento: medicamento,
                dose: dose,
                frequencia: frequencia,
                duracao: duracao,
                observacoes: observacoes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int receituarioId,
                required String medicamento,
                required String dose,
                Value<String?> frequencia = const Value.absent(),
                Value<String?> duracao = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
              }) => ReceituarioItemTableCompanion.insert(
                id: id,
                receituarioId: receituarioId,
                medicamento: medicamento,
                dose: dose,
                frequencia: frequencia,
                duracao: duracao,
                observacoes: observacoes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReceituarioItemTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({receituarioId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (receituarioId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.receituarioId,
                                referencedTable:
                                    $$ReceituarioItemTableTableReferences
                                        ._receituarioIdTable(db),
                                referencedColumn:
                                    $$ReceituarioItemTableTableReferences
                                        ._receituarioIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReceituarioItemTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReceituarioItemTableTable,
      ReceituarioItemTableData,
      $$ReceituarioItemTableTableFilterComposer,
      $$ReceituarioItemTableTableOrderingComposer,
      $$ReceituarioItemTableTableAnnotationComposer,
      $$ReceituarioItemTableTableCreateCompanionBuilder,
      $$ReceituarioItemTableTableUpdateCompanionBuilder,
      (ReceituarioItemTableData, $$ReceituarioItemTableTableReferences),
      ReceituarioItemTableData,
      PrefetchHooks Function({bool receituarioId})
    >;
typedef $$TemplateReceituarioTableTableCreateCompanionBuilder =
    TemplateReceituarioTableCompanion Function({
      Value<int> id,
      required String nome,
      Value<String?> viaAdministracao,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
    });
typedef $$TemplateReceituarioTableTableUpdateCompanionBuilder =
    TemplateReceituarioTableCompanion Function({
      Value<int> id,
      Value<String> nome,
      Value<String?> viaAdministracao,
      Value<String?> observacoes,
      Value<DateTime> criadoEm,
    });

final class $$TemplateReceituarioTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TemplateReceituarioTableTable,
          TemplateReceituarioTableData
        > {
  $$TemplateReceituarioTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $TemplateReceituarioItemTableTable,
    List<TemplateReceituarioItemTableData>
  >
  _templateReceituarioItemTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.templateReceituarioItemTable,
        aliasName: $_aliasNameGenerator(
          db.templateReceituarioTable.id,
          db.templateReceituarioItemTable.templateId,
        ),
      );

  $$TemplateReceituarioItemTableTableProcessedTableManager
  get templateReceituarioItemTableRefs {
    final manager = $$TemplateReceituarioItemTableTableTableManager(
      $_db,
      $_db.templateReceituarioItemTable,
    ).filter((f) => f.templateId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _templateReceituarioItemTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TemplateReceituarioTableTableFilterComposer
    extends Composer<_$AppDatabase, $TemplateReceituarioTableTable> {
  $$TemplateReceituarioTableTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get viaAdministracao => $composableBuilder(
    column: $table.viaAdministracao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> templateReceituarioItemTableRefs(
    Expression<bool> Function(
      $$TemplateReceituarioItemTableTableFilterComposer f,
    )
    f,
  ) {
    final $$TemplateReceituarioItemTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.templateReceituarioItemTable,
          getReferencedColumn: (t) => t.templateId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateReceituarioItemTableTableFilterComposer(
                $db: $db,
                $table: $db.templateReceituarioItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TemplateReceituarioTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TemplateReceituarioTableTable> {
  $$TemplateReceituarioTableTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get viaAdministracao => $composableBuilder(
    column: $table.viaAdministracao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TemplateReceituarioTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemplateReceituarioTableTable> {
  $$TemplateReceituarioTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get viaAdministracao => $composableBuilder(
    column: $table.viaAdministracao,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  Expression<T> templateReceituarioItemTableRefs<T extends Object>(
    Expression<T> Function(
      $$TemplateReceituarioItemTableTableAnnotationComposer a,
    )
    f,
  ) {
    final $$TemplateReceituarioItemTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.templateReceituarioItemTable,
          getReferencedColumn: (t) => t.templateId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateReceituarioItemTableTableAnnotationComposer(
                $db: $db,
                $table: $db.templateReceituarioItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TemplateReceituarioTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TemplateReceituarioTableTable,
          TemplateReceituarioTableData,
          $$TemplateReceituarioTableTableFilterComposer,
          $$TemplateReceituarioTableTableOrderingComposer,
          $$TemplateReceituarioTableTableAnnotationComposer,
          $$TemplateReceituarioTableTableCreateCompanionBuilder,
          $$TemplateReceituarioTableTableUpdateCompanionBuilder,
          (
            TemplateReceituarioTableData,
            $$TemplateReceituarioTableTableReferences,
          ),
          TemplateReceituarioTableData,
          PrefetchHooks Function({bool templateReceituarioItemTableRefs})
        > {
  $$TemplateReceituarioTableTableTableManager(
    _$AppDatabase db,
    $TemplateReceituarioTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplateReceituarioTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TemplateReceituarioTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TemplateReceituarioTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String?> viaAdministracao = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => TemplateReceituarioTableCompanion(
                id: id,
                nome: nome,
                viaAdministracao: viaAdministracao,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                Value<String?> viaAdministracao = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => TemplateReceituarioTableCompanion.insert(
                id: id,
                nome: nome,
                viaAdministracao: viaAdministracao,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TemplateReceituarioTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({templateReceituarioItemTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (templateReceituarioItemTableRefs)
                  db.templateReceituarioItemTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (templateReceituarioItemTableRefs)
                    await $_getPrefetchedData<
                      TemplateReceituarioTableData,
                      $TemplateReceituarioTableTable,
                      TemplateReceituarioItemTableData
                    >(
                      currentTable: table,
                      referencedTable: $$TemplateReceituarioTableTableReferences
                          ._templateReceituarioItemTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TemplateReceituarioTableTableReferences(
                            db,
                            table,
                            p0,
                          ).templateReceituarioItemTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.templateId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TemplateReceituarioTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TemplateReceituarioTableTable,
      TemplateReceituarioTableData,
      $$TemplateReceituarioTableTableFilterComposer,
      $$TemplateReceituarioTableTableOrderingComposer,
      $$TemplateReceituarioTableTableAnnotationComposer,
      $$TemplateReceituarioTableTableCreateCompanionBuilder,
      $$TemplateReceituarioTableTableUpdateCompanionBuilder,
      (TemplateReceituarioTableData, $$TemplateReceituarioTableTableReferences),
      TemplateReceituarioTableData,
      PrefetchHooks Function({bool templateReceituarioItemTableRefs})
    >;
typedef $$TemplateReceituarioItemTableTableCreateCompanionBuilder =
    TemplateReceituarioItemTableCompanion Function({
      Value<int> id,
      required int templateId,
      required String medicamento,
      required String dose,
      Value<String?> frequencia,
      Value<String?> duracao,
      Value<String?> observacoes,
    });
typedef $$TemplateReceituarioItemTableTableUpdateCompanionBuilder =
    TemplateReceituarioItemTableCompanion Function({
      Value<int> id,
      Value<int> templateId,
      Value<String> medicamento,
      Value<String> dose,
      Value<String?> frequencia,
      Value<String?> duracao,
      Value<String?> observacoes,
    });

final class $$TemplateReceituarioItemTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TemplateReceituarioItemTableTable,
          TemplateReceituarioItemTableData
        > {
  $$TemplateReceituarioItemTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TemplateReceituarioTableTable _templateIdTable(_$AppDatabase db) =>
      db.templateReceituarioTable.createAlias(
        $_aliasNameGenerator(
          db.templateReceituarioItemTable.templateId,
          db.templateReceituarioTable.id,
        ),
      );

  $$TemplateReceituarioTableTableProcessedTableManager get templateId {
    final $_column = $_itemColumn<int>('template_id')!;

    final manager = $$TemplateReceituarioTableTableTableManager(
      $_db,
      $_db.templateReceituarioTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TemplateReceituarioItemTableTableFilterComposer
    extends Composer<_$AppDatabase, $TemplateReceituarioItemTableTable> {
  $$TemplateReceituarioItemTableTableFilterComposer({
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

  ColumnFilters<String> get medicamento => $composableBuilder(
    column: $table.medicamento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get duracao => $composableBuilder(
    column: $table.duracao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnFilters(column),
  );

  $$TemplateReceituarioTableTableFilterComposer get templateId {
    final $$TemplateReceituarioTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.templateId,
          referencedTable: $db.templateReceituarioTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateReceituarioTableTableFilterComposer(
                $db: $db,
                $table: $db.templateReceituarioTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TemplateReceituarioItemTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TemplateReceituarioItemTableTable> {
  $$TemplateReceituarioItemTableTableOrderingComposer({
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

  ColumnOrderings<String> get medicamento => $composableBuilder(
    column: $table.medicamento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get duracao => $composableBuilder(
    column: $table.duracao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnOrderings(column),
  );

  $$TemplateReceituarioTableTableOrderingComposer get templateId {
    final $$TemplateReceituarioTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.templateId,
          referencedTable: $db.templateReceituarioTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateReceituarioTableTableOrderingComposer(
                $db: $db,
                $table: $db.templateReceituarioTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TemplateReceituarioItemTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemplateReceituarioItemTableTable> {
  $$TemplateReceituarioItemTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get medicamento => $composableBuilder(
    column: $table.medicamento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dose =>
      $composableBuilder(column: $table.dose, builder: (column) => column);

  GeneratedColumn<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => column,
  );

  GeneratedColumn<String> get duracao =>
      $composableBuilder(column: $table.duracao, builder: (column) => column);

  GeneratedColumn<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => column,
  );

  $$TemplateReceituarioTableTableAnnotationComposer get templateId {
    final $$TemplateReceituarioTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.templateId,
          referencedTable: $db.templateReceituarioTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateReceituarioTableTableAnnotationComposer(
                $db: $db,
                $table: $db.templateReceituarioTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TemplateReceituarioItemTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TemplateReceituarioItemTableTable,
          TemplateReceituarioItemTableData,
          $$TemplateReceituarioItemTableTableFilterComposer,
          $$TemplateReceituarioItemTableTableOrderingComposer,
          $$TemplateReceituarioItemTableTableAnnotationComposer,
          $$TemplateReceituarioItemTableTableCreateCompanionBuilder,
          $$TemplateReceituarioItemTableTableUpdateCompanionBuilder,
          (
            TemplateReceituarioItemTableData,
            $$TemplateReceituarioItemTableTableReferences,
          ),
          TemplateReceituarioItemTableData,
          PrefetchHooks Function({bool templateId})
        > {
  $$TemplateReceituarioItemTableTableTableManager(
    _$AppDatabase db,
    $TemplateReceituarioItemTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplateReceituarioItemTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TemplateReceituarioItemTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TemplateReceituarioItemTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> templateId = const Value.absent(),
                Value<String> medicamento = const Value.absent(),
                Value<String> dose = const Value.absent(),
                Value<String?> frequencia = const Value.absent(),
                Value<String?> duracao = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
              }) => TemplateReceituarioItemTableCompanion(
                id: id,
                templateId: templateId,
                medicamento: medicamento,
                dose: dose,
                frequencia: frequencia,
                duracao: duracao,
                observacoes: observacoes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int templateId,
                required String medicamento,
                required String dose,
                Value<String?> frequencia = const Value.absent(),
                Value<String?> duracao = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
              }) => TemplateReceituarioItemTableCompanion.insert(
                id: id,
                templateId: templateId,
                medicamento: medicamento,
                dose: dose,
                frequencia: frequencia,
                duracao: duracao,
                observacoes: observacoes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TemplateReceituarioItemTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({templateId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (templateId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.templateId,
                                referencedTable:
                                    $$TemplateReceituarioItemTableTableReferences
                                        ._templateIdTable(db),
                                referencedColumn:
                                    $$TemplateReceituarioItemTableTableReferences
                                        ._templateIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TemplateReceituarioItemTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TemplateReceituarioItemTableTable,
      TemplateReceituarioItemTableData,
      $$TemplateReceituarioItemTableTableFilterComposer,
      $$TemplateReceituarioItemTableTableOrderingComposer,
      $$TemplateReceituarioItemTableTableAnnotationComposer,
      $$TemplateReceituarioItemTableTableCreateCompanionBuilder,
      $$TemplateReceituarioItemTableTableUpdateCompanionBuilder,
      (
        TemplateReceituarioItemTableData,
        $$TemplateReceituarioItemTableTableReferences,
      ),
      TemplateReceituarioItemTableData,
      PrefetchHooks Function({bool templateId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClientesTableTableTableManager get clientesTable =>
      $$ClientesTableTableTableManager(_db, _db.clientesTable);
  $$PetsTableTableTableManager get petsTable =>
      $$PetsTableTableTableManager(_db, _db.petsTable);
  $$AgendamentosTableTableTableManager get agendamentosTable =>
      $$AgendamentosTableTableTableManager(_db, _db.agendamentosTable);
  $$ProntuariosTableTableTableManager get prontuariosTable =>
      $$ProntuariosTableTableTableManager(_db, _db.prontuariosTable);
  $$MedicamentosTableTableTableManager get medicamentosTable =>
      $$MedicamentosTableTableTableManager(_db, _db.medicamentosTable);
  $$ExamesTableTableTableManager get examesTable =>
      $$ExamesTableTableTableManager(_db, _db.examesTable);
  $$ReceituarioTableTableTableManager get receituarioTable =>
      $$ReceituarioTableTableTableManager(_db, _db.receituarioTable);
  $$ReceituarioItemTableTableTableManager get receituarioItemTable =>
      $$ReceituarioItemTableTableTableManager(_db, _db.receituarioItemTable);
  $$TemplateReceituarioTableTableTableManager get templateReceituarioTable =>
      $$TemplateReceituarioTableTableTableManager(
        _db,
        _db.templateReceituarioTable,
      );
  $$TemplateReceituarioItemTableTableTableManager
  get templateReceituarioItemTable =>
      $$TemplateReceituarioItemTableTableTableManager(
        _db,
        _db.templateReceituarioItemTable,
      );
}
