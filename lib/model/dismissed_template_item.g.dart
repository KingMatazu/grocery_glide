// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dismissed_template_item.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetDismissedTemplateItemCollection on Isar {
  IsarCollection<DismissedTemplateItem> get dismissedTemplateItems =>
      this.collection();
}

const DismissedTemplateItemSchema = CollectionSchema(
  name: r'DismissedTemplateItem',
  id: 7998532036739801851,
  properties: {
    r'createdAt': PropertySchema(
      id: 0,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'itemNameKey': PropertySchema(
      id: 1,
      name: r'itemNameKey',
      type: IsarType.string,
    ),
    r'monthKey': PropertySchema(
      id: 2,
      name: r'monthKey',
      type: IsarType.string,
    ),
    r'ownerUid': PropertySchema(
      id: 3,
      name: r'ownerUid',
      type: IsarType.string,
    ),
  },

  estimateSize: _dismissedTemplateItemEstimateSize,
  serialize: _dismissedTemplateItemSerialize,
  deserialize: _dismissedTemplateItemDeserialize,
  deserializeProp: _dismissedTemplateItemDeserializeProp,
  idName: r'id',
  indexes: {
    r'ownerUid': IndexSchema(
      id: -8016718989707307851,
      name: r'ownerUid',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'ownerUid',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'monthKey': IndexSchema(
      id: -6349924167704926890,
      name: r'monthKey',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'monthKey',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'itemNameKey': IndexSchema(
      id: -5817448262209106750,
      name: r'itemNameKey',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'itemNameKey',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _dismissedTemplateItemGetId,
  getLinks: _dismissedTemplateItemGetLinks,
  attach: _dismissedTemplateItemAttach,
  version: '3.3.2',
);

int _dismissedTemplateItemEstimateSize(
  DismissedTemplateItem object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.itemNameKey.length * 3;
  bytesCount += 3 + object.monthKey.length * 3;
  bytesCount += 3 + object.ownerUid.length * 3;
  return bytesCount;
}

void _dismissedTemplateItemSerialize(
  DismissedTemplateItem object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.createdAt);
  writer.writeString(offsets[1], object.itemNameKey);
  writer.writeString(offsets[2], object.monthKey);
  writer.writeString(offsets[3], object.ownerUid);
}

DismissedTemplateItem _dismissedTemplateItemDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DismissedTemplateItem();
  object.createdAt = reader.readDateTime(offsets[0]);
  object.id = id;
  object.itemNameKey = reader.readString(offsets[1]);
  object.monthKey = reader.readString(offsets[2]);
  object.ownerUid = reader.readString(offsets[3]);
  return object;
}

P _dismissedTemplateItemDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _dismissedTemplateItemGetId(DismissedTemplateItem object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _dismissedTemplateItemGetLinks(
  DismissedTemplateItem object,
) {
  return [];
}

void _dismissedTemplateItemAttach(
  IsarCollection<dynamic> col,
  Id id,
  DismissedTemplateItem object,
) {
  object.id = id;
}

extension DismissedTemplateItemQueryWhereSort
    on QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QWhere> {
  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhere>
  anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension DismissedTemplateItemQueryWhere
    on
        QueryBuilder<
          DismissedTemplateItem,
          DismissedTemplateItem,
          QWhereClause
        > {
  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhereClause>
  idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhereClause>
  ownerUidEqualTo(String ownerUid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'ownerUid', value: [ownerUid]),
      );
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhereClause>
  ownerUidNotEqualTo(String ownerUid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'ownerUid',
                lower: [],
                upper: [ownerUid],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'ownerUid',
                lower: [ownerUid],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'ownerUid',
                lower: [ownerUid],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'ownerUid',
                lower: [],
                upper: [ownerUid],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhereClause>
  monthKeyEqualTo(String monthKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'monthKey', value: [monthKey]),
      );
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhereClause>
  monthKeyNotEqualTo(String monthKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'monthKey',
                lower: [],
                upper: [monthKey],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'monthKey',
                lower: [monthKey],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'monthKey',
                lower: [monthKey],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'monthKey',
                lower: [],
                upper: [monthKey],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhereClause>
  itemNameKeyEqualTo(String itemNameKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'itemNameKey',
          value: [itemNameKey],
        ),
      );
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterWhereClause>
  itemNameKeyNotEqualTo(String itemNameKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'itemNameKey',
                lower: [],
                upper: [itemNameKey],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'itemNameKey',
                lower: [itemNameKey],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'itemNameKey',
                lower: [itemNameKey],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'itemNameKey',
                lower: [],
                upper: [itemNameKey],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension DismissedTemplateItemQueryFilter
    on
        QueryBuilder<
          DismissedTemplateItem,
          DismissedTemplateItem,
          QFilterCondition
        > {
  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  itemNameKeyEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'itemNameKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  itemNameKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'itemNameKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  itemNameKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'itemNameKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  itemNameKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'itemNameKey',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  itemNameKeyStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'itemNameKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  itemNameKeyEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'itemNameKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  itemNameKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'itemNameKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  itemNameKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'itemNameKey',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  itemNameKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'itemNameKey', value: ''),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  itemNameKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'itemNameKey', value: ''),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  monthKeyEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'monthKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  monthKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'monthKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  monthKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'monthKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  monthKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'monthKey',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  monthKeyStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'monthKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  monthKeyEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'monthKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  monthKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'monthKey',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  monthKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'monthKey',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  monthKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'monthKey', value: ''),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  monthKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'monthKey', value: ''),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  ownerUidEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'ownerUid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  ownerUidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'ownerUid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  ownerUidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'ownerUid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  ownerUidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'ownerUid',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  ownerUidStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'ownerUid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  ownerUidEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'ownerUid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  ownerUidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'ownerUid',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  ownerUidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'ownerUid',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  ownerUidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'ownerUid', value: ''),
      );
    });
  }

  QueryBuilder<
    DismissedTemplateItem,
    DismissedTemplateItem,
    QAfterFilterCondition
  >
  ownerUidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'ownerUid', value: ''),
      );
    });
  }
}

extension DismissedTemplateItemQueryObject
    on
        QueryBuilder<
          DismissedTemplateItem,
          DismissedTemplateItem,
          QFilterCondition
        > {}

extension DismissedTemplateItemQueryLinks
    on
        QueryBuilder<
          DismissedTemplateItem,
          DismissedTemplateItem,
          QFilterCondition
        > {}

extension DismissedTemplateItemQuerySortBy
    on QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QSortBy> {
  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  sortByItemNameKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemNameKey', Sort.asc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  sortByItemNameKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemNameKey', Sort.desc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  sortByMonthKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'monthKey', Sort.asc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  sortByMonthKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'monthKey', Sort.desc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  sortByOwnerUid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ownerUid', Sort.asc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  sortByOwnerUidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ownerUid', Sort.desc);
    });
  }
}

extension DismissedTemplateItemQuerySortThenBy
    on QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QSortThenBy> {
  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  thenByItemNameKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemNameKey', Sort.asc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  thenByItemNameKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemNameKey', Sort.desc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  thenByMonthKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'monthKey', Sort.asc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  thenByMonthKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'monthKey', Sort.desc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  thenByOwnerUid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ownerUid', Sort.asc);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QAfterSortBy>
  thenByOwnerUidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ownerUid', Sort.desc);
    });
  }
}

extension DismissedTemplateItemQueryWhereDistinct
    on QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QDistinct> {
  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QDistinct>
  distinctByItemNameKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'itemNameKey', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QDistinct>
  distinctByMonthKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'monthKey', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DismissedTemplateItem, DismissedTemplateItem, QDistinct>
  distinctByOwnerUid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ownerUid', caseSensitive: caseSensitive);
    });
  }
}

extension DismissedTemplateItemQueryProperty
    on
        QueryBuilder<
          DismissedTemplateItem,
          DismissedTemplateItem,
          QQueryProperty
        > {
  QueryBuilder<DismissedTemplateItem, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<DismissedTemplateItem, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<DismissedTemplateItem, String, QQueryOperations>
  itemNameKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'itemNameKey');
    });
  }

  QueryBuilder<DismissedTemplateItem, String, QQueryOperations>
  monthKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'monthKey');
    });
  }

  QueryBuilder<DismissedTemplateItem, String, QQueryOperations>
  ownerUidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ownerUid');
    });
  }
}
