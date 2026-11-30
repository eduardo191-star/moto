.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final BANDWIDTH_STATS_ALL_FIELD_NUMBER:I = 0x6

.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

.field public static final FREQUENCIES_FIELD_NUMBER:I = 0x5

.field public static final ID_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final RECENT_STATS_FIELD_NUMBER:I = 0x2

.field public static final STATS_CURR_BUILD_FIELD_NUMBER:I = 0x3

.field public static final STATS_PREV_BUILD_FIELD_NUMBER:I = 0x4


# instance fields
.field private bandwidthStatsAll_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

.field private bitField0_:I

.field private frequencies_:Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;

.field private id_:I

.field private recentStats_:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

.field private statsCurrBuild_:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

.field private statsPrevBuild_:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;


# direct methods
.method static bridge synthetic -$$Nest$maddAllFrequencies(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;Ljava/lang/Iterable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->addAllFrequencies(Ljava/lang/Iterable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->setBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetId(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->setId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetRecentStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->setRecentStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetStatsCurrBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->setStatsCurrBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetStatsPrevBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->setStatsPrevBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 10979
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;-><init>()V

    .line 10982
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    .line 10983
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 9963
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 9964
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->frequencies_:Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;

    return-void
.end method

.method private addAllFrequencies(Ljava/lang/Iterable;)V
    .registers 2

    .line 10304
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->ensureFrequenciesIsMutable()V

    .line 10305
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->frequencies_:Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;

    invoke-static {p1, p0}, Lcom/android/wifi/x/com/google/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    return-void
.end method

.method private ensureFrequenciesIsMutable()V
    .registers 3

    .line 10262
    iget-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->frequencies_:Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;

    .line 10263
    invoke-interface {v0}, Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 10265
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;)Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->frequencies_:Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;
    .registers 1

    .line 10464
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;

    return-object v0
.end method

.method public static parseFrom([B)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;
    .registers 2

    .line 10415
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-static {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;[B)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    return-object p0
.end method

.method private setBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)V
    .registers 2

    .line 10352
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10353
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bandwidthStatsAll_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    .line 10354
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    or-int/lit8 p1, p1, 0x10

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    return-void
.end method

.method private setId(I)V
    .registers 3

    .line 10002
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    .line 10003
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->id_:I

    return-void
.end method

.method private setRecentStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V
    .registers 2

    .line 10050
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10051
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->recentStats_:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    .line 10052
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    return-void
.end method

.method private setStatsCurrBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V
    .registers 2

    .line 10118
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10119
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->statsCurrBuild_:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    .line 10120
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    return-void
.end method

.method private setStatsPrevBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V
    .registers 2

    .line 10186
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10187
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->statsPrevBuild_:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    .line 10188
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 10924
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5a

    .line 10972
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 10965
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 10950
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 10952
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    monitor-enter p1

    .line 10953
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 10955
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 10958
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 10960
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

    .line 10947
    :pswitch_30
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    return-object p0

    .line 10932
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "id_"

    const-string v2, "recentStats_"

    const-string v3, "statsCurrBuild_"

    const-string v4, "statsPrevBuild_"

    const-string v5, "frequencies_"

    const-string v6, "bandwidthStatsAll_"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 10941
    const-string p1, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0001\u0000\u0001\u1004\u0000\u0002\u1009\u0001\u0003\u1009\u0002\u0004\u1009\u0003\u0005\u0016\u0006\u1009\u0004"

    .line 10944
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 10929
    :pswitch_4e
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 10926
    :pswitch_54
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;-><init>()V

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

.method public getBandwidthStatsAll()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;
    .registers 1

    .line 10341
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bandwidthStatsAll_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getFrequenciesList()Ljava/util/List;
    .registers 1

    .line 10234
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->frequencies_:Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;

    return-object p0
.end method

.method public getId()I
    .registers 1

    .line 9991
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->id_:I

    return p0
.end method

.method public getRecentStats()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;
    .registers 1

    .line 10039
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->recentStats_:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getStatsCurrBuild()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;
    .registers 1

    .line 10107
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->statsCurrBuild_:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getStatsPrevBuild()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;
    .registers 1

    .line 10175
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->statsPrevBuild_:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public hasBandwidthStatsAll()Z
    .registers 1

    .line 10330
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasId()Z
    .registers 2

    .line 9979
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public hasRecentStats()Z
    .registers 1

    .line 10028
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasStatsCurrBuild()Z
    .registers 1

    .line 10096
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasStatsPrevBuild()Z
    .registers 1

    .line 10164
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
