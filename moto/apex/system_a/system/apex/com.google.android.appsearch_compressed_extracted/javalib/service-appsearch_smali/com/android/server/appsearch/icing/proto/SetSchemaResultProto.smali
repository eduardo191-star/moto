.class public final Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

.field public static final DELETED_DOCUMENT_COUNT_FIELD_NUMBER:I = 0x9

.field public static final DELETED_SCHEMA_TYPES_FIELD_NUMBER:I = 0x2

.field public static final FULLY_COMPATIBLE_CHANGED_SCHEMA_TYPES_FIELD_NUMBER:I = 0x5

.field public static final GET_VM_LATENCY_MS_FIELD_NUMBER:I = 0xa

.field public static final HAS_EMBEDDING_INDEX_RESTORED_FIELD_NUMBER:I = 0xf

.field public static final HAS_INTEGER_INDEX_RESTORED_FIELD_NUMBER:I = 0xe

.field public static final HAS_QUALIFIED_ID_JOIN_INDEX_RESTORED_FIELD_NUMBER:I = 0x10

.field public static final HAS_TERM_INDEX_RESTORED_FIELD_NUMBER:I = 0xd

.field public static final INCOMPATIBLE_SCHEMA_TYPES_FIELD_NUMBER:I = 0x3

.field public static final INDEX_INCOMPATIBLE_CHANGED_SCHEMA_TYPES_FIELD_NUMBER:I = 0x6

.field public static final JOIN_INCOMPATIBLE_CHANGED_SCHEMA_TYPES_FIELD_NUMBER:I = 0x8

.field public static final LATENCY_MS_FIELD_NUMBER:I = 0x7

.field public static final NEEDS_PERSIST_TYPE_FIELD_NUMBER:I = 0x11

.field public static final NEW_SCHEMA_TYPES_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SCORABLE_PROPERTY_INCOMPATIBLE_CHANGED_SCHEMA_TYPES_FIELD_NUMBER:I = 0xb

.field public static final SET_SCHEMA_STATS_FIELD_NUMBER:I = 0xc

.field public static final STATUS_FIELD_NUMBER:I = 0x1

.field public static final VM_BINDER_TRANSACTION_LATENCY_START_TIME_MS_FIELD_NUMBER:I = 0x12


# instance fields
.field private bitField0_:I

.field private deletedDocumentCount_:I

.field private deletedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private fullyCompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private getVmLatencyMs_:I

.field private hasEmbeddingIndexRestored_:Z

.field private hasIntegerIndexRestored_:Z

.field private hasQualifiedIdJoinIndexRestored_:Z

.field private hasTermIndexRestored_:Z

.field private incompatibleSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private indexIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private joinIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private latencyMs_:I

.field private needsPersistType_:I

.field private newSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private scorablePropertyIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private setSchemaStats_:Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;

.field private status_:Lcom/android/server/appsearch/icing/proto/StatusProto;

.field private vmBinderTransactionLatencyStartTimeMs_:J


# direct methods
.method public static bridge synthetic -$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->setGetVmLatencyMs(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->setStatus(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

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
    sget-object v0, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->deletedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->incompatibleSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 11
    .line 12
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->fullyCompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 13
    .line 14
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->indexIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->joinIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 17
    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->scorablePropertyIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method public static parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
    .registers 3

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 2
    .line 3
    invoke-static {v0, p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;[BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 8
    .line 9
    return-object p0
.end method

.method private setDeletedDocumentCount(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->deletedDocumentCount_:I

    .line 8
    .line 9
    return-void
.end method

.method private setGetVmLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getVmLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setHasEmbeddingIndexRestored(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->hasEmbeddingIndexRestored_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setHasIntegerIndexRestored(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->hasIntegerIndexRestored_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setHasQualifiedIdJoinIndexRestored(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->hasQualifiedIdJoinIndexRestored_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setHasTermIndexRestored(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->hasTermIndexRestored_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->latencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNeedsPersistType(Lcom/android/server/appsearch/icing/proto/PersistType$Code;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->needsPersistType_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit16 p1, p1, 0x200

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setSetSchemaStats(Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->setSchemaStats_:Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x10

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setStatus(Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->status_:Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x1

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setVmBinderTransactionLatencyStartTimeMs(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x400

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->vmBinderTransactionLatencyStartTimeMs_:J

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 24

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_79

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_30

    .line 25
    .line 26
    const-class v1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez v0, :cond_2c

    .line 32
    .line 33
    new-instance v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v2, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 36
    .line 37
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 53
    .line 54
    return-object v0

    .line 55
    :cond_36
    new-instance v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 56
    .line 57
    sget-object v1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 58
    .line 59
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_3e
    new-instance v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 64
    .line 65
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object v0

    .line 69
    :cond_44
    const-string v2, "bitField0_"

    .line 70
    .line 71
    const-string v3, "status_"

    .line 72
    .line 73
    const-string v4, "deletedSchemaTypes_"

    .line 74
    .line 75
    const-string v5, "incompatibleSchemaTypes_"

    .line 76
    .line 77
    const-string v6, "newSchemaTypes_"

    .line 78
    .line 79
    const-string v7, "fullyCompatibleChangedSchemaTypes_"

    .line 80
    .line 81
    const-string v8, "indexIncompatibleChangedSchemaTypes_"

    .line 82
    .line 83
    const-string v9, "latencyMs_"

    .line 84
    .line 85
    const-string v10, "joinIncompatibleChangedSchemaTypes_"

    .line 86
    .line 87
    const-string v11, "deletedDocumentCount_"

    .line 88
    .line 89
    const-string v12, "getVmLatencyMs_"

    .line 90
    .line 91
    const-string v13, "scorablePropertyIncompatibleChangedSchemaTypes_"

    .line 92
    .line 93
    const-string v14, "setSchemaStats_"

    .line 94
    .line 95
    const-string v15, "hasTermIndexRestored_"

    .line 96
    .line 97
    const-string v16, "hasIntegerIndexRestored_"

    .line 98
    .line 99
    const-string v17, "hasEmbeddingIndexRestored_"

    .line 100
    .line 101
    const-string v18, "hasQualifiedIdJoinIndexRestored_"

    .line 102
    .line 103
    const-string v19, "needsPersistType_"

    .line 104
    .line 105
    sget-object v20, Lcom/android/server/appsearch/icing/proto/PersistType$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/PersistType$Code$CodeVerifier;

    .line 106
    .line 107
    const-string v21, "vmBinderTransactionLatencyStartTimeMs_"

    .line 108
    .line 109
    filled-new-array/range {v2 .. v21}, [Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    const-string v1, "\u0001\u0012\u0000\u0001\u0001\u0012\u0012\u0000\u0007\u0000\u0001\u1009\u0000\u0002\u001a\u0003\u001a\u0004\u001a\u0005\u001a\u0006\u001a\u0007\u1004\u0001\u0008\u001a\t\u1004\u0002\n\u1004\u0003\u000b\u001a\u000c\u1009\u0004\r\u1007\u0005\u000e\u1007\u0006\u000f\u1007\u0007\u0010\u1007\u0008\u0011\u180c\t\u0012\u1002\n"

    .line 114
    .line 115
    sget-object v2, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 116
    .line 117
    invoke-static {v2, v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    return-object v0

    .line 122
    :cond_79
    const/4 v0, 0x1

    .line 123
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    return-object v0
.end method

.method public getDeletedDocumentCount()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->deletedDocumentCount_:I

    .line 2
    .line 3
    return p0
.end method

.method public final getDeletedSchemaTypes(I)Ljava/lang/String;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->deletedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/String;

    .line 8
    .line 9
    return-object p0
.end method

.method public getDeletedSchemaTypesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->deletedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getDeletedSchemaTypesList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->deletedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getFullyCompatibleChangedSchemaTypesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->fullyCompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getFullyCompatibleChangedSchemaTypesList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->fullyCompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getGetVmLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getVmLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getHasEmbeddingIndexRestored()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->hasEmbeddingIndexRestored_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getHasIntegerIndexRestored()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->hasIntegerIndexRestored_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getHasQualifiedIdJoinIndexRestored()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->hasQualifiedIdJoinIndexRestored_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getHasTermIndexRestored()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->hasTermIndexRestored_:Z

    .line 2
    .line 3
    return p0
.end method

.method public final getIncompatibleSchemaTypes(I)Ljava/lang/String;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->incompatibleSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/String;

    .line 8
    .line 9
    return-object p0
.end method

.method public getIncompatibleSchemaTypesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->incompatibleSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getIncompatibleSchemaTypesList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->incompatibleSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getIndexIncompatibleChangedSchemaTypesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->indexIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getIndexIncompatibleChangedSchemaTypesList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->indexIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getJoinIncompatibleChangedSchemaTypesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->joinIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getJoinIncompatibleChangedSchemaTypesList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->joinIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getLatencyMs()I
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->latencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNeedsPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->needsPersistType_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getNewSchemaTypesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getNewSchemaTypesList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getScorablePropertyIncompatibleChangedSchemaTypesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->scorablePropertyIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getScorablePropertyIncompatibleChangedSchemaTypesList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->scorablePropertyIncompatibleChangedSchemaTypes_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSetSchemaStats()Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->setSchemaStats_:Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->status_:Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getVmBinderTransactionLatencyStartTimeMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->vmBinderTransactionLatencyStartTimeMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public hasDeletedDocumentCount()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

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

.method public hasGetVmLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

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

.method public hasHasEmbeddingIndexRestored()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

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

.method public hasHasIntegerIndexRestored()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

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

.method public hasHasQualifiedIdJoinIndexRestored()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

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

.method public hasHasTermIndexRestored()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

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

.method public hasLatencyMs()Z
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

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

.method public hasNeedsPersistType()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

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

.method public hasSetSchemaStats()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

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

.method public hasStatus()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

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

.method public hasVmBinderTransactionLatencyStartTimeMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->bitField0_:I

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
