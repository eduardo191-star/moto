.class public final Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final ADDITIONAL_ADVANCED_SCORING_EXPRESSIONS_FIELD_NUMBER:I = 0x5

.field public static final ADVANCED_SCORING_EXPRESSION_FIELD_NUMBER:I = 0x4

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

.field public static final ORDER_BY_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final RANK_BY_FIELD_NUMBER:I = 0x1

.field public static final SCHEMA_TYPE_ALIAS_MAP_PROTOS_FIELD_NUMBER:I = 0x6

.field public static final SCORING_FEATURE_TYPES_ENABLED_FIELD_NUMBER:I = 0x7

.field public static final TYPE_PROPERTY_WEIGHTS_FIELD_NUMBER:I = 0x3

.field private static final scoringFeatureTypesEnabled_converter_:Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter$IntConverter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter$IntConverter;"
        }
    .end annotation
.end field


# instance fields
.field private additionalAdvancedScoringExpressions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private advancedScoringExpression_:Ljava/lang/String;

.field private bitField0_:I

.field private orderBy_:I

.field private rankBy_:I

.field private schemaTypeAliasMapProtos_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private scoringFeatureTypesEnabledMemoizedSerializedSize:I

.field private scoringFeatureTypesEnabled_:Lcom/android/server/appsearch/protobuf/Internal$IntList;

.field private typePropertyWeights_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method public static -$$Nest$maddAllAdditionalAdvancedScoringExpressions(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Ljava/lang/Iterable;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->additionalAdvancedScoringExpressions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 5
    .line 6
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 7
    .line 8
    if-nez v1, :cond_10

    .line 9
    .line 10
    const/4 v1, 0x2

    .line 11
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->additionalAdvancedScoringExpressions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 16
    .line 17
    :cond_10
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->additionalAdvancedScoringExpressions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 18
    .line 19
    invoke-static {p1, p0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public static -$$Nest$maddSchemaTypeAliasMapProtos(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->schemaTypeAliasMapProtos_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->schemaTypeAliasMapProtos_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->schemaTypeAliasMapProtos_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static -$$Nest$maddScoringFeatureTypesEnabled(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;)V
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->scoringFeatureTypesEnabled_:Lcom/android/server/appsearch/protobuf/Internal$IntList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_18

    .line 12
    .line 13
    check-cast v0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 14
    .line 15
    iget v1, v0, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 16
    .line 17
    mul-int/lit8 v1, v1, 0x2

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/protobuf/IntArrayList;->mutableCopyWithCapacity(I)Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->scoringFeatureTypesEnabled_:Lcom/android/server/appsearch/protobuf/Internal$IntList;

    .line 24
    .line 25
    :cond_18
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->scoringFeatureTypesEnabled_:Lcom/android/server/appsearch/protobuf/Internal$IntList;

    .line 26
    .line 27
    sget-object v0, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;->SCORABLE_PROPERTY_RANKING:Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 28
    .line 29
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;->getNumber()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    check-cast p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 34
    .line 35
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/IntArrayList;->addInt(I)V

    .line 36
    .line 37
    .line 38
    return-void
.end method

.method public static -$$Nest$maddTypePropertyWeights(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->typePropertyWeights_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->typePropertyWeights_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->typePropertyWeights_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetAdvancedScoringExpression(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->setAdvancedScoringExpression(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetOrderBy(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->setOrderBy(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetRankBy(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->setRankBy(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->scoringFeatureTypesEnabled_converter_:Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter$IntConverter;

    .line 7
    .line 8
    new-instance v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 9
    .line 10
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 14
    .line 15
    const-class v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 16
    .line 17
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->typePropertyWeights_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    const-string v1, ""

    .line 9
    .line 10
    iput-object v1, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->advancedScoringExpression_:Ljava/lang/String;

    .line 11
    .line 12
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->additionalAdvancedScoringExpressions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 13
    .line 14
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->schemaTypeAliasMapProtos_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    sget-object v0, Lcom/android/server/appsearch/protobuf/IntArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 17
    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->scoringFeatureTypesEnabled_:Lcom/android/server/appsearch/protobuf/Internal$IntList;

    .line 19
    .line 20
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setAdvancedScoringExpression(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x4

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->advancedScoringExpression_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method private setOrderBy(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->orderBy_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x2

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setRankBy(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->rankBy_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x1

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 15

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_6c

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    if-eq p0, p1, :cond_45

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    if-eq p0, p1, :cond_3f

    .line 12
    .line 13
    const/4 p1, 0x4

    .line 14
    if-eq p0, p1, :cond_37

    .line 15
    .line 16
    const/4 p1, 0x5

    .line 17
    if-eq p0, p1, :cond_34

    .line 18
    .line 19
    const/4 p1, 0x6

    .line 20
    if-ne p0, p1, :cond_32

    .line 21
    .line 22
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2d

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    move-object p0, v0

    .line 45
    goto :goto_2f

    .line 46
    :cond_2d
    :goto_2d
    monitor-exit p1

    .line 47
    return-object p0

    .line 48
    :goto_2f
    monitor-exit p1
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_2a

    .line 49
    throw p0

    .line 50
    :cond_31
    return-object p0

    .line 51
    :cond_32
    const/4 p0, 0x0

    .line 52
    throw p0

    .line 53
    :cond_34
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;-><init>()V

    .line 67
    .line 68
    .line 69
    return-object p0

    .line 70
    :cond_45
    const-string v0, "bitField0_"

    .line 71
    .line 72
    const-string v1, "rankBy_"

    .line 73
    .line 74
    sget-object v2, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;->INSTANCE$1:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;

    .line 75
    .line 76
    const-string v3, "orderBy_"

    .line 77
    .line 78
    sget-object v4, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;

    .line 79
    .line 80
    const-string v5, "typePropertyWeights_"

    .line 81
    .line 82
    const-class v6, Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;

    .line 83
    .line 84
    const-string v7, "advancedScoringExpression_"

    .line 85
    .line 86
    const-string v8, "additionalAdvancedScoringExpressions_"

    .line 87
    .line 88
    const-string v9, "schemaTypeAliasMapProtos_"

    .line 89
    .line 90
    const-class v10, Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;

    .line 91
    .line 92
    const-string v11, "scoringFeatureTypesEnabled_"

    .line 93
    .line 94
    sget-object v12, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType$ScoringFeatureTypeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringFeatureType$ScoringFeatureTypeVerifier;

    .line 95
    .line 96
    filled-new-array/range {v0 .. v12}, [Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    const-string p1, "\u0001\u0007\u0000\u0001\u0001\u0007\u0007\u0000\u0004\u0000\u0001\u180c\u0000\u0002\u180c\u0001\u0003\u001b\u0004\u1008\u0002\u0005\u001a\u0006\u001b\u0007\u082c"

    .line 101
    .line 102
    sget-object v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 103
    .line 104
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    return-object p0

    .line 109
    :cond_6c
    const/4 p0, 0x1

    .line 110
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    return-object p0
.end method

.method public getAdditionalAdvancedScoringExpressionsCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->additionalAdvancedScoringExpressions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getAdditionalAdvancedScoringExpressionsList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->additionalAdvancedScoringExpressions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getAdvancedScoringExpression()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->advancedScoringExpression_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getOrderBy()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->orderBy_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;->DESC:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getRankBy()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->rankBy_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->NONE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getSchemaTypeAliasMapProtosCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->schemaTypeAliasMapProtos_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getSchemaTypeAliasMapProtosList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->schemaTypeAliasMapProtos_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSchemaTypeAliasMapProtosOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->schemaTypeAliasMapProtos_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getScoringFeatureTypesEnabledCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->scoringFeatureTypesEnabled_:Lcom/android/server/appsearch/protobuf/Internal$IntList;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/IntArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public getScoringFeatureTypesEnabledList()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->scoringFeatureTypesEnabled_:Lcom/android/server/appsearch/protobuf/Internal$IntList;

    .line 4
    .line 5
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->scoringFeatureTypesEnabled_converter_:Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter$IntConverter;

    .line 6
    .line 7
    invoke-direct {v0, p0, v1}, Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter;-><init>(Lcom/android/server/appsearch/protobuf/Internal$IntList;Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter$IntConverter;)V

    .line 8
    .line 9
    .line 10
    return-object v0
.end method

.method public getTypePropertyWeightsCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->typePropertyWeights_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getTypePropertyWeightsList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->typePropertyWeights_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getTypePropertyWeightsOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->typePropertyWeights_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public hasAdvancedScoringExpression()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x4

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasOrderBy()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x2

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasRankBy()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->bitField0_:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    and-int/2addr p0, v0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return v0

    .line 8
    :cond_7
    const/4 p0, 0x0

    .line 9
    return p0
.end method
