.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final BANDWIDTH_STATS_ALL_FIELD_NUMBER:I = 0x7

.field public static final BSSID_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

.field public static final EVENT_STATS_FIELD_NUMBER:I = 0x4

.field public static final ID_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final SECURITY_TYPE_FIELD_NUMBER:I = 0x6


# instance fields
.field private bandwidthStatsAll_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

.field private bitField0_:I

.field private bssid_:Lcom/android/wifi/x/com/google/protobuf/ByteString;

.field private eventStats_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

.field private id_:I

.field private securityType_:I


# direct methods
.method static bridge synthetic -$$Nest$maddEventStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->addEventStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->setBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;Lcom/android/wifi/x/com/google/protobuf/ByteString;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->setBssid(Lcom/android/wifi/x/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetId(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->setId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSecurityType(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->setSecurityType(Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 3440
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;-><init>()V

    .line 3443
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    .line 3444
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 2529
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 2530
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/ByteString;->EMPTY:Lcom/android/wifi/x/com/google/protobuf/ByteString;

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bssid_:Lcom/android/wifi/x/com/google/protobuf/ByteString;

    .line 2531
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->eventStats_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addEventStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;)V
    .registers 2

    .line 2774
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2775
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->ensureEventStatsIsMutable()V

    .line 2776
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->eventStats_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureEventStatsIsMutable()V
    .registers 3

    .line 2744
    iget-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->eventStats_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    .line 2745
    invoke-interface {v0}, Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 2747
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;)Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->eventStats_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;
    .registers 1

    .line 2972
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;

    return-object v0
.end method

.method public static parseFrom([B)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;
    .registers 2

    .line 2923
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-static {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;[B)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    return-object p0
.end method

.method private setBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)V
    .registers 2

    .line 2860
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2861
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bandwidthStatsAll_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    .line 2862
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bitField0_:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bitField0_:I

    return-void
.end method

.method private setBssid(Lcom/android/wifi/x/com/google/protobuf/ByteString;)V
    .registers 3

    .line 2619
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2620
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bitField0_:I

    .line 2621
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bssid_:Lcom/android/wifi/x/com/google/protobuf/ByteString;

    return-void
.end method

.method private setId(I)V
    .registers 3

    .line 2569
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bitField0_:I

    .line 2570
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->id_:I

    return-void
.end method

.method private setSecurityType(Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;)V
    .registers 2

    .line 2671
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->getNumber()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->securityType_:I

    .line 2672
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bitField0_:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    .line 3384
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5e

    .line 3433
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 3426
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 3411
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 3413
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    monitor-enter p1

    .line 3414
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 3416
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 3419
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 3421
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

    .line 3408
    :pswitch_30
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    return-object p0

    .line 3392
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "id_"

    const-string v2, "bssid_"

    const-string v3, "eventStats_"

    const-class v4, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    const-string v5, "securityType_"

    .line 3399
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->internalGetVerifier()Lcom/android/wifi/x/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v6

    const-string v7, "bandwidthStatsAll_"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 3402
    const-string p1, "\u0001\u0005\u0000\u0001\u0001\u0007\u0005\u0000\u0001\u0000\u0001\u1004\u0000\u0002\u100a\u0001\u0004\u001b\u0006\u180c\u0002\u0007\u1009\u0003"

    .line 3405
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 3389
    :pswitch_52
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 3386
    :pswitch_58
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;-><init>()V

    return-object p0

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_58
        :pswitch_52
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getBandwidthStatsAll()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;
    .registers 1

    .line 2849
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bandwidthStatsAll_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getBssid()Lcom/android/wifi/x/com/google/protobuf/ByteString;
    .registers 1

    .line 2608
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bssid_:Lcom/android/wifi/x/com/google/protobuf/ByteString;

    return-object p0
.end method

.method public getEventStatsList()Ljava/util/List;
    .registers 1

    .line 2697
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->eventStats_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getId()I
    .registers 1

    .line 2558
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->id_:I

    return p0
.end method

.method public getSecurityType()Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;
    .registers 1

    .line 2659
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->securityType_:I

    invoke-static {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->forNumber(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    move-result-object p0

    if-nez p0, :cond_a

    .line 2660
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->OPEN:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    :cond_a
    return-object p0
.end method

.method public hasBandwidthStatsAll()Z
    .registers 1

    .line 2838
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bitField0_:I

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasId()Z
    .registers 2

    .line 2546
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public hasSecurityType()Z
    .registers 1

    .line 2647
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->bitField0_:I

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
