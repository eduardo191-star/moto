.class public final Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "NetworkNsdReported.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    }
.end annotation


# static fields
.field public static final CACHED_SERVICE_EXPIRED_COUNT_FIELD_NUMBER:I = 0x12

.field public static final CLIENT_ID_FIELD_NUMBER:I = 0x2

.field public static final CONFLICT_AFTER_PROBING_COUNT_FIELD_NUMBER:I = 0xf

.field public static final CONFLICT_DURING_PROBING_COUNT_FIELD_NUMBER:I = 0xe

.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

.field public static final EVENT_DURATION_MILLISEC_FIELD_NUMBER:I = 0x6

.field public static final FOUND_CALLBACK_COUNT_FIELD_NUMBER:I = 0x9

.field public static final FOUND_SERVICE_COUNT_FIELD_NUMBER:I = 0x8

.field public static final IS_KNOWN_SERVICE_FIELD_NUMBER:I = 0x4

.field public static final IS_LEGACY_FIELD_NUMBER:I = 0x1

.field public static final LOST_CALLBACK_COUNT_FIELD_NUMBER:I = 0xa

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final QUERY_RESULT_FIELD_NUMBER:I = 0x7

.field public static final RANDOM_NUMBER_FIELD_NUMBER:I = 0x10

.field public static final REPLIED_REQUESTS_COUNT_FIELD_NUMBER:I = 0xb

.field public static final SENT_PACKET_COUNT_FIELD_NUMBER:I = 0xd

.field public static final SENT_QUERY_COUNT_FIELD_NUMBER:I = 0xc

.field public static final TRANSACTION_ID_FIELD_NUMBER:I = 0x3

.field public static final TYPE_FIELD_NUMBER:I = 0x5

.field public static final UID_FIELD_NUMBER:I = 0x11


# instance fields
.field private bitField0_:I

.field private cachedServiceExpiredCount_:I

.field private clientId_:I

.field private conflictAfterProbingCount_:I

.field private conflictDuringProbingCount_:I

.field private eventDurationMillisec_:J

.field private foundCallbackCount_:I

.field private foundServiceCount_:I

.field private isKnownService_:Z

.field private isLegacy_:Z

.field private lostCallbackCount_:I

.field private queryResult_:I

.field private randomNumber_:I

.field private repliedRequestsCount_:I

.field private sentPacketCount_:I

.field private sentQueryCount_:I

.field private transactionId_:I

.field private type_:I

.field private uid_:I


# direct methods
.method static bridge synthetic -$$Nest$msetCachedServiceExpiredCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setCachedServiceExpiredCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetClientId(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setClientId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetConflictAfterProbingCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setConflictAfterProbingCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetConflictDuringProbingCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setConflictDuringProbingCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetEventDurationMillisec(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setEventDurationMillisec(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetFoundCallbackCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setFoundCallbackCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetFoundServiceCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setFoundServiceCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetIsKnownService(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setIsKnownService(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetIsLegacy(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setIsLegacy(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetLostCallbackCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setLostCallbackCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetQueryResult(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetRandomNumber(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setRandomNumber(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetRepliedRequestsCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setRepliedRequestsCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSentPacketCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setSentPacketCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSentQueryCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setSentQueryCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTransactionId(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setTransactionId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetType(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUid(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->setUid(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2090
    new-instance v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;-><init>()V

    .line 2093
    sput-object v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    .line 2094
    const-class v1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 1

    .line 1027
    sget-object v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    return-object v0
.end method

.method private setCachedServiceExpiredCount(I)V
    .registers 4

    .line 931
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    const/high16 v1, 0x20000

    or-int/2addr v0, v1

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 932
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->cachedServiceExpiredCount_:I

    return-void
.end method

.method private setClientId(I)V
    .registers 3

    .line 113
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 114
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->clientId_:I

    return-void
.end method

.method private setConflictAfterProbingCount(I)V
    .registers 3

    .line 769
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit16 v0, v0, 0x4000

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 770
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->conflictAfterProbingCount_:I

    return-void
.end method

.method private setConflictDuringProbingCount(I)V
    .registers 3

    .line 719
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit16 v0, v0, 0x2000

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 720
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->conflictDuringProbingCount_:I

    return-void
.end method

.method private setEventDurationMillisec(J)V
    .registers 4

    .line 318
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 319
    iput-wide p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->eventDurationMillisec_:J

    return-void
.end method

.method private setFoundCallbackCount(I)V
    .registers 3

    .line 469
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit16 v0, v0, 0x100

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 470
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->foundCallbackCount_:I

    return-void
.end method

.method private setFoundServiceCount(I)V
    .registers 3

    .line 419
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 420
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->foundServiceCount_:I

    return-void
.end method

.method private setIsKnownService(Z)V
    .registers 3

    .line 217
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 218
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->isKnownService_:Z

    return-void
.end method

.method private setIsLegacy(Z)V
    .registers 3

    .line 63
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 64
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->isLegacy_:Z

    return-void
.end method

.method private setLostCallbackCount(I)V
    .registers 3

    .line 519
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit16 v0, v0, 0x200

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 520
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->lostCallbackCount_:I

    return-void
.end method

.method private setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)V
    .registers 2

    .line 369
    invoke-virtual {p1}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->getNumber()I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->queryResult_:I

    .line 370
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit8 p1, p1, 0x40

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    return-void
.end method

.method private setRandomNumber(I)V
    .registers 4

    .line 819
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    const v1, 0x8000

    or-int/2addr v0, v1

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 820
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->randomNumber_:I

    return-void
.end method

.method private setRepliedRequestsCount(I)V
    .registers 3

    .line 569
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit16 v0, v0, 0x400

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 570
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->repliedRequestsCount_:I

    return-void
.end method

.method private setSentPacketCount(I)V
    .registers 3

    .line 669
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit16 v0, v0, 0x1000

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 670
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->sentPacketCount_:I

    return-void
.end method

.method private setSentQueryCount(I)V
    .registers 3

    .line 619
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit16 v0, v0, 0x800

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 620
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->sentQueryCount_:I

    return-void
.end method

.method private setTransactionId(I)V
    .registers 3

    .line 166
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 167
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->transactionId_:I

    return-void
.end method

.method private setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)V
    .registers 2

    .line 268
    invoke-virtual {p1}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->getNumber()I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->type_:I

    .line 269
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    or-int/lit8 p1, p1, 0x10

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    return-void
.end method

.method private setUid(I)V
    .registers 4

    .line 869
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    const/high16 v1, 0x10000

    or-int/2addr v0, v1

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->bitField0_:I

    .line 870
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->uid_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 27

    .line 2018
    sget-object v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_7a

    .line 2083
    throw v1

    :pswitch_d
    const/4 v0, 0x1

    .line 2076
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 2061
    :pswitch_13
    sget-object v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez v0, :cond_2e

    .line 2063
    const-class v1, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    monitor-enter v1

    .line 2064
    :try_start_1a
    sget-object v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez v0, :cond_2a

    .line 2066
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v2, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-direct {v0, v2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 2069
    sput-object v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception v0

    goto :goto_2c

    .line 2071
    :cond_2a
    :goto_2a
    monitor-exit v1

    return-object v0

    :goto_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_28

    throw v0

    :cond_2e
    return-object v0

    .line 2058
    :pswitch_2f
    sget-object v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    return-object v0

    .line 2026
    :pswitch_32
    const-string v2, "bitField0_"

    const-string v3, "isLegacy_"

    const-string v4, "clientId_"

    const-string v5, "transactionId_"

    const-string v6, "isKnownService_"

    const-string v7, "type_"

    .line 2033
    invoke-static {}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->internalGetVerifier()Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v8

    const-string v9, "eventDurationMillisec_"

    const-string v10, "queryResult_"

    .line 2036
    invoke-static {}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->internalGetVerifier()Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v11

    const-string v12, "foundServiceCount_"

    const-string v13, "foundCallbackCount_"

    const-string v14, "lostCallbackCount_"

    const-string v15, "repliedRequestsCount_"

    const-string v16, "sentQueryCount_"

    const-string v17, "sentPacketCount_"

    const-string v18, "conflictDuringProbingCount_"

    const-string v19, "conflictAfterProbingCount_"

    const-string v20, "randomNumber_"

    const-string v21, "uid_"

    const-string v22, "cachedServiceExpiredCount_"

    filled-new-array/range {v2 .. v22}, [Ljava/lang/Object;

    move-result-object v0

    .line 2049
    const-string v1, "\u0001\u0012\u0000\u0001\u0001\u0012\u0012\u0000\u0000\u0000\u0001\u1007\u0000\u0002\u1004\u0001\u0003\u1004\u0002\u0004\u1007\u0003\u0005\u180c\u0004\u0006\u1002\u0005\u0007\u180c\u0006\u0008\u1004\u0007\t\u1004\u0008\n\u1004\t\u000b\u1004\n\u000c\u1004\u000b\r\u1004\u000c\u000e\u1004\r\u000f\u1004\u000e\u0010\u1004\u000f\u0011\u1004\u0010\u0012\u1004\u0011"

    .line 2055
    sget-object v2, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v2, v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 2023
    :pswitch_6d
    new-instance v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported-IA;)V

    return-object v0

    .line 2020
    :pswitch_73
    new-instance v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;-><init>()V

    return-object v0

    nop

    :pswitch_data_7a
    .packed-switch 0x1
        :pswitch_73
        :pswitch_6d
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getCachedServiceExpiredCount()I
    .registers 1

    .line 916
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->cachedServiceExpiredCount_:I

    return p0
.end method

.method public getClientId()I
    .registers 1

    .line 102
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->clientId_:I

    return p0
.end method

.method public getConflictAfterProbingCount()I
    .registers 1

    .line 758
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->conflictAfterProbingCount_:I

    return p0
.end method

.method public getConflictDuringProbingCount()I
    .registers 1

    .line 708
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->conflictDuringProbingCount_:I

    return p0
.end method

.method public getEventDurationMillisec()J
    .registers 3

    .line 307
    iget-wide v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->eventDurationMillisec_:J

    return-wide v0
.end method

.method public getFoundCallbackCount()I
    .registers 1

    .line 458
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->foundCallbackCount_:I

    return p0
.end method

.method public getFoundServiceCount()I
    .registers 1

    .line 408
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->foundServiceCount_:I

    return p0
.end method

.method public getIsKnownService()Z
    .registers 1

    .line 206
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->isKnownService_:Z

    return p0
.end method

.method public getIsLegacy()Z
    .registers 1

    .line 52
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->isLegacy_:Z

    return p0
.end method

.method public getLostCallbackCount()I
    .registers 1

    .line 508
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->lostCallbackCount_:I

    return p0
.end method

.method public getQueryResult()Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;
    .registers 1

    .line 357
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->queryResult_:I

    invoke-static {p0}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->forNumber(I)Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    move-result-object p0

    if-nez p0, :cond_a

    .line 358
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    :cond_a
    return-object p0
.end method

.method public getRandomNumber()I
    .registers 1

    .line 808
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->randomNumber_:I

    return p0
.end method

.method public getRepliedRequestsCount()I
    .registers 1

    .line 558
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->repliedRequestsCount_:I

    return p0
.end method

.method public getSentPacketCount()I
    .registers 1

    .line 658
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->sentPacketCount_:I

    return p0
.end method

.method public getSentQueryCount()I
    .registers 1

    .line 608
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->sentQueryCount_:I

    return p0
.end method

.method public getTransactionId()I
    .registers 1

    .line 154
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->transactionId_:I

    return p0
.end method

.method public getType()Landroid/net/connectivity/android/stats/connectivity/NsdEventType;
    .registers 1

    .line 256
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->type_:I

    invoke-static {p0}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->forNumber(I)Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    move-result-object p0

    if-nez p0, :cond_a

    .line 257
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    :cond_a
    return-object p0
.end method

.method public getUid()I
    .registers 1

    .line 858
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->uid_:I

    return p0
.end method
