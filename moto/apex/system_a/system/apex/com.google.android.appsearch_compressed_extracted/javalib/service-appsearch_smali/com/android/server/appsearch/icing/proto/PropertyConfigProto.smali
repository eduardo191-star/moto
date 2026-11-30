.class public final Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final CARDINALITY_FIELD_NUMBER:I = 0x4

.field public static final DATA_TYPE_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

.field public static final DESCRIPTION_FIELD_NUMBER:I = 0x9

.field public static final DOCUMENT_INDEXING_CONFIG_FIELD_NUMBER:I = 0x6

.field public static final EMBEDDING_INDEXING_CONFIG_FIELD_NUMBER:I = 0xa

.field public static final INTEGER_INDEXING_CONFIG_FIELD_NUMBER:I = 0x7

.field public static final JOINABLE_CONFIG_FIELD_NUMBER:I = 0x8

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PROPERTY_NAME_FIELD_NUMBER:I = 0x1

.field public static final SCHEMA_TYPE_FIELD_NUMBER:I = 0x3

.field public static final SCORABLE_TYPE_FIELD_NUMBER:I = 0xb

.field public static final STRING_INDEXING_CONFIG_FIELD_NUMBER:I = 0x5


# instance fields
.field private bitField0_:I

.field private cardinality_:I

.field private dataType_:I

.field private description_:Ljava/lang/String;

.field private documentIndexingConfig_:Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;

.field private embeddingIndexingConfig_:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;

.field private integerIndexingConfig_:Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;

.field private joinableConfig_:Lcom/android/server/appsearch/icing/proto/JoinableConfig;

.field private propertyName_:Ljava/lang/String;

.field private schemaType_:Ljava/lang/String;

.field private scorableType_:I

.field private stringIndexingConfig_:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;


# direct methods
.method public static bridge synthetic -$$Nest$msetCardinality(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->setCardinality(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetDataType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->setDataType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetDescription(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->setDescription(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetDocumentIndexingConfig(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->setDocumentIndexingConfig(Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEmbeddingIndexingConfig(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->setEmbeddingIndexingConfig(Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetIntegerIndexingConfig(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->setIntegerIndexingConfig(Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetJoinableConfig(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/JoinableConfig;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->setJoinableConfig(Lcom/android/server/appsearch/icing/proto/JoinableConfig;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetPropertyName(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->setPropertyName(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetSchemaType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->setSchemaType(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetScorableType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->setScorableType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetStringIndexingConfig(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->setStringIndexingConfig(Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->propertyName_:Ljava/lang/String;

    .line 7
    .line 8
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->description_:Ljava/lang/String;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->schemaType_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setCardinality(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->cardinality_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x10

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setDataType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->dataType_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x4

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setDescription(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x2

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->description_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method private setDocumentIndexingConfig(Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->documentIndexingConfig_:Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x40

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setEmbeddingIndexingConfig(Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->embeddingIndexingConfig_:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit16 p1, p1, 0x200

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setIntegerIndexingConfig(Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->integerIndexingConfig_:Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit16 p1, p1, 0x80

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setJoinableConfig(Lcom/android/server/appsearch/icing/proto/JoinableConfig;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->joinableConfig_:Lcom/android/server/appsearch/icing/proto/JoinableConfig;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit16 p1, p1, 0x100

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setPropertyName(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x1

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->propertyName_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method private setSchemaType(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x8

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->schemaType_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method private setScorableType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->scorableType_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit16 p1, p1, 0x400

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setStringIndexingConfig(Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->stringIndexingConfig_:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x20

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 18

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_6f

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    if-eq v0, v1, :cond_44

    .line 9
    .line 10
    const/4 v1, 0x3

    .line 11
    if-eq v0, v1, :cond_3e

    .line 12
    .line 13
    const/4 v1, 0x4

    .line 14
    if-eq v0, v1, :cond_36

    .line 15
    .line 16
    const/4 v1, 0x5

    .line 17
    if-eq v0, v1, :cond_33

    .line 18
    .line 19
    const/4 v1, 0x6

    .line 20
    if-ne v0, v1, :cond_31

    .line 21
    .line 22
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_30

    .line 25
    .line 26
    const-class v1, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez v0, :cond_2c

    .line 32
    .line 33
    new-instance v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v2, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 36
    .line 37
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2c

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    goto :goto_2e

    .line 45
    :cond_2c
    :goto_2c
    monitor-exit v1

    .line 46
    return-object v0

    .line 47
    :goto_2e
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_1c .. :try_end_2f} :catchall_2a

    .line 48
    throw v0

    .line 49
    :cond_30
    return-object v0

    .line 50
    :cond_31
    const/4 v0, 0x0

    .line 51
    throw v0

    .line 52
    :cond_33
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 53
    .line 54
    return-object v0

    .line 55
    :cond_36
    new-instance v0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Builder;

    .line 56
    .line 57
    sget-object v1, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 58
    .line 59
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_3e
    new-instance v0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 64
    .line 65
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object v0

    .line 69
    :cond_44
    const-string v1, "bitField0_"

    .line 70
    .line 71
    const-string v2, "propertyName_"

    .line 72
    .line 73
    const-string v3, "dataType_"

    .line 74
    .line 75
    sget-object v4, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code$CodeVerifier;

    .line 76
    .line 77
    const-string v5, "schemaType_"

    .line 78
    .line 79
    const-string v6, "cardinality_"

    .line 80
    .line 81
    sget-object v7, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code$CodeVerifier;->INSTANCE$1:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code$CodeVerifier;

    .line 82
    .line 83
    const-string v8, "stringIndexingConfig_"

    .line 84
    .line 85
    const-string v9, "documentIndexingConfig_"

    .line 86
    .line 87
    const-string v10, "integerIndexingConfig_"

    .line 88
    .line 89
    const-string v11, "joinableConfig_"

    .line 90
    .line 91
    const-string v12, "description_"

    .line 92
    .line 93
    const-string v13, "embeddingIndexingConfig_"

    .line 94
    .line 95
    const-string v14, "scorableType_"

    .line 96
    .line 97
    sget-object v15, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code$CodeVerifier;->INSTANCE$2:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code$CodeVerifier;

    .line 98
    .line 99
    filled-new-array/range {v1 .. v15}, [Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    const-string v1, "\u0001\u000b\u0000\u0001\u0001\u000b\u000b\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u180c\u0002\u0003\u1008\u0003\u0004\u180c\u0004\u0005\u1009\u0005\u0006\u1009\u0006\u0007\u1009\u0007\u0008\u1009\u0008\t\u1008\u0001\n\u1009\t\u000b\u180c\n"

    .line 104
    .line 105
    sget-object v2, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 106
    .line 107
    invoke-static {v2, v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    return-object v0

    .line 112
    :cond_6f
    const/4 v0, 0x1

    .line 113
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    return-object v0
.end method

.method public getCardinality()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->cardinality_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getDataType()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->dataType_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->description_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getDocumentIndexingConfig()Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->documentIndexingConfig_:Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getEmbeddingIndexingConfig()Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->embeddingIndexingConfig_:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getIntegerIndexingConfig()Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->integerIndexingConfig_:Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getJoinableConfig()Lcom/android/server/appsearch/icing/proto/JoinableConfig;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->joinableConfig_:Lcom/android/server/appsearch/icing/proto/JoinableConfig;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/JoinableConfig;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/JoinableConfig;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getPropertyName()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->propertyName_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSchemaType()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->schemaType_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getScorableType()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->scorableType_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getStringIndexingConfig()Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->stringIndexingConfig_:Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public hasCardinality()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x10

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

.method public hasDataType()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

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

.method public hasDescription()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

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

.method public hasDocumentIndexingConfig()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x40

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

.method public hasEmbeddingIndexingConfig()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x200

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

.method public hasIntegerIndexingConfig()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x80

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

.method public hasJoinableConfig()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x100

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

.method public hasPropertyName()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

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

.method public hasSchemaType()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x8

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

.method public hasScorableType()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x400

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

.method public hasStringIndexingConfig()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x20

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
