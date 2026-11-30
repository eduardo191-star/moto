.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final COUNT_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final VALUE_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private count_:I

.field private value_:J


# direct methods
.method static bridge synthetic -$$Nest$msetCount(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->setCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetValue(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->setValue(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 8055
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;-><init>()V

    .line 8058
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    .line 8059
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 7693
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;
    .registers 1

    .line 7873
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;

    return-object v0
.end method

.method private setCount(I)V
    .registers 3

    .line 7781
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->bitField0_:I

    .line 7782
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->count_:I

    return-void
.end method

.method private setValue(J)V
    .registers 4

    .line 7731
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->bitField0_:I

    .line 7732
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->value_:J

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 8004
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_52

    .line 8048
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 8041
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 8026
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 8028
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    monitor-enter p1

    .line 8029
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 8031
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 8034
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 8036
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

    .line 8023
    :pswitch_2f
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    return-object p0

    .line 8012
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "value_"

    const-string p2, "count_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 8017
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1003\u0000\u0002\u100b\u0001"

    .line 8020
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 8009
    :pswitch_45
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 8006
    :pswitch_4b
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;-><init>()V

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

.method public getCount()I
    .registers 1

    .line 7770
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->count_:I

    return p0
.end method

.method public getValue()J
    .registers 3

    .line 7720
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->value_:J

    return-wide v0
.end method

.method public hasCount()Z
    .registers 1

    .line 7758
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasValue()Z
    .registers 2

    .line 7708
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method
