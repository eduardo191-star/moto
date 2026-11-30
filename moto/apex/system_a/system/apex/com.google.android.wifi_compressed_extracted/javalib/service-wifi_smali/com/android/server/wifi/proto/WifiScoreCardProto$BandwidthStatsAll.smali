.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final STATS_2G_FIELD_NUMBER:I = 0x1

.field public static final STATS_ABOVE_2G_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private stats2G_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

.field private statsAbove2G_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;


# direct methods
.method static bridge synthetic -$$Nest$msetStats2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->setStats2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetStatsAbove2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->setStatsAbove2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 6709
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;-><init>()V

    .line 6712
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    .line 6713
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 6273
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;
    .registers 1

    .line 6718
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;
    .registers 1

    .line 6489
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;

    return-object v0
.end method

.method private setStats2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)V
    .registers 2

    .line 6309
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6310
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->stats2G_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    .line 6311
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->bitField0_:I

    return-void
.end method

.method private setStatsAbove2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)V
    .registers 2

    .line 6377
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6378
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->statsAbove2G_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    .line 6379
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 6658
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_52

    .line 6702
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 6695
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 6680
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 6682
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    monitor-enter p1

    .line 6683
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 6685
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 6688
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 6690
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

    .line 6677
    :pswitch_2f
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    return-object p0

    .line 6666
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "stats2G_"

    const-string p2, "statsAbove2G_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 6671
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u1009\u0001"

    .line 6674
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 6663
    :pswitch_45
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 6660
    :pswitch_4b
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;-><init>()V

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

.method public getStats2G()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;
    .registers 1

    .line 6298
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->stats2G_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getStatsAbove2G()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;
    .registers 1

    .line 6366
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->statsAbove2G_:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public hasStats2G()Z
    .registers 2

    .line 6287
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public hasStatsAbove2G()Z
    .registers 1

    .line 6355
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->bitField0_:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
