.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

.field public static final LEVEL_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;


# instance fields
.field private level_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;


# direct methods
.method static bridge synthetic -$$Nest$maddLevel(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->addLevel(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 7624
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;-><init>()V

    .line 7627
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    .line 7628
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 7264
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 7265
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->level_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addLevel(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;)V
    .registers 2

    .line 7327
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7328
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->ensureLevelIsMutable()V

    .line 7329
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->level_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureLevelIsMutable()V
    .registers 3

    .line 7305
    iget-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->level_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    .line 7306
    invoke-interface {v0}, Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 7308
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;)Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->level_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;
    .registers 1

    .line 7633
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel$Builder;
    .registers 1

    .line 7441
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel$Builder;

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 7575
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_50

    .line 7617
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 7610
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 7595
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 7597
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    monitor-enter p1

    .line 7598
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 7600
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 7603
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 7605
    :cond_2a
    :goto_2a
    monitor-exit p1

    return-object p0

    :goto_2c
    monitor-exit p1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_28

    throw p0

    :cond_2e
    return-object p0

    .line 7592
    :pswitch_2f
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    return-object p0

    .line 7583
    :pswitch_32
    const-string p0, "level_"

    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 7587
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 7589
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 7580
    :pswitch_43
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 7577
    :pswitch_49
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;-><init>()V

    return-object p0

    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_49
        :pswitch_43
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getLevel(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;
    .registers 2

    .line 7295
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->level_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    return-object p0
.end method

.method public getLevelCount()I
    .registers 1

    .line 7288
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->level_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
