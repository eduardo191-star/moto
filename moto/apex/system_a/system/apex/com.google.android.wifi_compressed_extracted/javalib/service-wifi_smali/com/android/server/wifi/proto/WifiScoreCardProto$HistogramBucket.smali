.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

.field public static final LOW_FIELD_NUMBER:I = 0x1

.field public static final NUMBER_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;


# instance fields
.field private bitField0_:I

.field private low_:J

.field private number_:J


# direct methods
.method static bridge synthetic -$$Nest$msetLow(Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->setLow(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumber(Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->setNumber(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 6204
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;-><init>()V

    .line 6207
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    .line 6208
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 5826
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;
    .registers 1

    .line 6014
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;

    return-object v0
.end method

.method private setLow(J)V
    .registers 4

    .line 5870
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->bitField0_:I

    .line 5871
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->low_:J

    return-void
.end method

.method private setNumber(J)V
    .registers 4

    .line 5922
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->bitField0_:I

    .line 5923
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->number_:J

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 6153
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_52

    .line 6197
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 6190
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 6175
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 6177
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    monitor-enter p1

    .line 6178
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 6180
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 6183
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 6185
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

    .line 6172
    :pswitch_2f
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    return-object p0

    .line 6161
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "low_"

    const-string p2, "number_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 6166
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1010\u0000\u0002\u1002\u0001"

    .line 6169
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 6158
    :pswitch_45
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 6155
    :pswitch_4b
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;-><init>()V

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

.method public getLow()J
    .registers 3

    .line 5857
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->low_:J

    return-wide v0
.end method

.method public getNumber()J
    .registers 3

    .line 5911
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->number_:J

    return-wide v0
.end method
