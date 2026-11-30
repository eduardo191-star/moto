.class public final Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "DailykeepaliveInfoReported.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;
    }
.end annotation


# static fields
.field public static final AUTOMATIC_KEEPALIVE_REQUESTS_FIELD_NUMBER:I = 0x4

.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

.field public static final DISTINCT_USER_COUNT_FIELD_NUMBER:I = 0x5

.field public static final DURATION_PER_NUM_OF_KEEPALIVE_FIELD_NUMBER:I = 0x1

.field public static final KEEPALIVE_LIFETIME_PER_CARRIER_FIELD_NUMBER:I = 0x2

.field public static final KEEPALIVE_REQUESTS_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final UID_FIELD_NUMBER:I = 0x6


# instance fields
.field private automaticKeepaliveRequests_:I

.field private bitField0_:I

.field private distinctUserCount_:I

.field private durationPerNumOfKeepalive_:Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;

.field private keepaliveLifetimePerCarrier_:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

.field private keepaliveRequests_:I

.field private uid_:Landroid/net/connectivity/com/google/protobuf/Internal$IntList;


# direct methods
.method static bridge synthetic -$$Nest$maddAllUid(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;Ljava/lang/Iterable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->addAllUid(Ljava/lang/Iterable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAutomaticKeepaliveRequests(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->setAutomaticKeepaliveRequests(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDistinctUserCount(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->setDistinctUserCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDurationPerNumOfKeepalive(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->setDurationPerNumOfKeepalive(Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetKeepaliveLifetimePerCarrier(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->setKeepaliveLifetimePerCarrier(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetKeepaliveRequests(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->setKeepaliveRequests(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 986
    new-instance v0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;-><init>()V

    .line 989
    sput-object v0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    .line 990
    const-class v1, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 25
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 26
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->emptyIntList()Landroid/net/connectivity/com/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->uid_:Landroid/net/connectivity/com/google/protobuf/Internal$IntList;

    return-void
.end method

.method private addAllUid(Ljava/lang/Iterable;)V
    .registers 2

    .line 403
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->ensureUidIsMutable()V

    .line 404
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->uid_:Landroid/net/connectivity/com/google/protobuf/Internal$IntList;

    invoke-static {p1, p0}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    return-void
.end method

.method private ensureUidIsMutable()V
    .registers 3

    .line 361
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->uid_:Landroid/net/connectivity/com/google/protobuf/Internal$IntList;

    .line 362
    invoke-interface {v0}, Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 364
    invoke-static {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Landroid/net/connectivity/com/google/protobuf/Internal$IntList;)Landroid/net/connectivity/com/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->uid_:Landroid/net/connectivity/com/google/protobuf/Internal$IntList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;
    .registers 1

    .line 495
    sget-object v0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;

    return-object v0
.end method

.method private setAutomaticKeepaliveRequests(I)V
    .registers 3

    .line 255
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->bitField0_:I

    .line 256
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->automaticKeepaliveRequests_:I

    return-void
.end method

.method private setDistinctUserCount(I)V
    .registers 3

    .line 305
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->bitField0_:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->bitField0_:I

    .line 306
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->distinctUserCount_:I

    return-void
.end method

.method private setDurationPerNumOfKeepalive(Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;)V
    .registers 2

    .line 62
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 63
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->durationPerNumOfKeepalive_:Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;

    .line 64
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->bitField0_:I

    return-void
.end method

.method private setKeepaliveLifetimePerCarrier(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;)V
    .registers 2

    .line 133
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 134
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->keepaliveLifetimePerCarrier_:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    .line 135
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->bitField0_:I

    return-void
.end method

.method private setKeepaliveRequests(I)V
    .registers 3

    .line 205
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->bitField0_:I

    .line 206
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->keepaliveRequests_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 931
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5a

    .line 979
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 972
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 957
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 959
    const-class p1, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    monitor-enter p1

    .line 960
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 962
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 965
    sput-object p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 967
    :cond_2b
    :goto_2b
    monitor-exit p1

    return-object p0

    :goto_2d
    monitor-exit p1
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_28

    throw p0

    :cond_2f
    return-object p0

    .line 954
    :pswitch_30
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    return-object p0

    .line 939
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "durationPerNumOfKeepalive_"

    const-string v2, "keepaliveLifetimePerCarrier_"

    const-string v3, "keepaliveRequests_"

    const-string v4, "automaticKeepaliveRequests_"

    const-string v5, "distinctUserCount_"

    const-string v6, "uid_"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 948
    const-string p1, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0001\u0000\u0001\u1009\u0000\u0002\u1009\u0001\u0003\u1004\u0002\u0004\u1004\u0003\u0005\u1004\u0004\u0006\u0016"

    .line 951
    sget-object p2, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 936
    :pswitch_4e
    new-instance p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported-IA;)V

    return-object p0

    .line 933
    :pswitch_54
    new-instance p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;-><init>()V

    return-object p0

    :pswitch_data_5a
    .packed-switch 0x1
        :pswitch_54
        :pswitch_4e
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getAutomaticKeepaliveRequests()I
    .registers 1

    .line 244
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->automaticKeepaliveRequests_:I

    return p0
.end method

.method public getDistinctUserCount()I
    .registers 1

    .line 294
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->distinctUserCount_:I

    return p0
.end method

.method public getDurationPerNumOfKeepalive()Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;
    .registers 1

    .line 51
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->durationPerNumOfKeepalive_:Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;

    if-nez p0, :cond_8

    invoke-static {}, Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;->getDefaultInstance()Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getKeepaliveLifetimePerCarrier()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;
    .registers 1

    .line 121
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->keepaliveLifetimePerCarrier_:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    if-nez p0, :cond_8

    invoke-static {}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->getDefaultInstance()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getKeepaliveRequests()I
    .registers 1

    .line 194
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->keepaliveRequests_:I

    return p0
.end method

.method public getUidList()Ljava/util/List;
    .registers 1

    .line 333
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->uid_:Landroid/net/connectivity/com/google/protobuf/Internal$IntList;

    return-object p0
.end method
