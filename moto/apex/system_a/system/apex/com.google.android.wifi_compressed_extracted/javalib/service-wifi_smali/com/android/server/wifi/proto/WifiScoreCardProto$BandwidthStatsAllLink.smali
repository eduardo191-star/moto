.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final RX_FIELD_NUMBER:I = 0x2

.field public static final TX_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private rx_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

.field private tx_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;


# direct methods
.method static bridge synthetic -$$Nest$msetRx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->setRx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->setTx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 7214
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;-><init>()V

    .line 7217
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    .line 7218
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 6778
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;
    .registers 1

    .line 7223
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;
    .registers 1

    .line 6994
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;

    return-object v0
.end method

.method private setRx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)V
    .registers 2

    .line 6882
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6883
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->rx_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    .line 6884
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->bitField0_:I

    return-void
.end method

.method private setTx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)V
    .registers 2

    .line 6814
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6815
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->tx_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    .line 6816
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 7163
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_52

    .line 7207
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 7200
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 7185
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 7187
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    monitor-enter p1

    .line 7188
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 7190
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 7193
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 7195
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

    .line 7182
    :pswitch_2f
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    return-object p0

    .line 7171
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "tx_"

    const-string p2, "rx_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 7176
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u1009\u0001"

    .line 7179
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 7168
    :pswitch_45
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 7165
    :pswitch_4b
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;-><init>()V

    return-object p0

    nop

    :pswitch_data_52
    .packed-switch 0x1
        :pswitch_4b
        :pswitch_45
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getRx()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;
    .registers 1

    .line 6871
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->rx_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getTx()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;
    .registers 1

    .line 6803
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->tx_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public hasRx()Z
    .registers 1

    .line 6860
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->bitField0_:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasTx()Z
    .registers 2

    .line 6792
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method
