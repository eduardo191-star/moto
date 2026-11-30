.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

.field public static final ELAPSED_MS_FIELD_NUMBER:I = 0x5

.field public static final EVENT_FIELD_NUMBER:I = 0x1

.field public static final FREQUENCY_FIELD_NUMBER:I = 0x2

.field public static final LINKSPEED_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final RSSI_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private elapsedMs_:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

.field private event_:I

.field private frequency_:I

.field private linkspeed_:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

.field private rssi_:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;


# direct methods
.method static bridge synthetic -$$Nest$msetElapsedMs(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->setElapsedMs(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetEvent(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->setEvent(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetFrequency(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->setFrequency(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetLinkspeed(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->setLinkspeed(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetRssi(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->setRssi(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 4363
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;-><init>()V

    .line 4366
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    .line 4367
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 3572
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 v0, 0x1

    .line 3573
    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->event_:I

    return-void
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;
    .registers 1

    .line 3958
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;

    return-object v0
.end method

.method private setElapsedMs(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V
    .registers 2

    .line 3846
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3847
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->elapsedMs_:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    .line 3848
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    or-int/lit8 p1, p1, 0x10

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    return-void
.end method

.method private setEvent(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;)V
    .registers 2

    .line 3612
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->getNumber()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->event_:I

    .line 3613
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    return-void
.end method

.method private setFrequency(I)V
    .registers 3

    .line 3662
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    .line 3663
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->frequency_:I

    return-void
.end method

.method private setLinkspeed(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V
    .registers 2

    .line 3778
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3779
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->linkspeed_:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    .line 3780
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    return-void
.end method

.method private setRssi(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V
    .registers 2

    .line 3710
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3711
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->rssi_:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    .line 3712
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 4308
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5c

    .line 4356
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 4349
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 4334
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 4336
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    monitor-enter p1

    .line 4337
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 4339
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 4342
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 4344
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

    .line 4331
    :pswitch_30
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    return-object p0

    .line 4316
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "event_"

    .line 4319
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->internalGetVerifier()Lcom/android/wifi/x/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v2

    const-string v3, "frequency_"

    const-string v4, "rssi_"

    const-string v5, "linkspeed_"

    const-string v6, "elapsedMs_"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 4325
    const-string p1, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001\u180c\u0000\u0002\u1004\u0001\u0003\u1009\u0002\u0004\u1009\u0003\u0005\u1009\u0004"

    .line 4328
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 4313
    :pswitch_50
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 4310
    :pswitch_56
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;-><init>()V

    return-object p0

    :pswitch_data_5c
    .packed-switch 0x1
        :pswitch_56
        :pswitch_50
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getElapsedMs()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;
    .registers 1

    .line 3835
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->elapsedMs_:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getEvent()Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;
    .registers 1

    .line 3600
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->event_:I

    invoke-static {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->forNumber(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    move-result-object p0

    if-nez p0, :cond_a

    .line 3601
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SIGNAL_POLL:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    :cond_a
    return-object p0
.end method

.method public getFrequency()I
    .registers 1

    .line 3651
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->frequency_:I

    return p0
.end method

.method public getLinkspeed()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;
    .registers 1

    .line 3767
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->linkspeed_:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getRssi()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;
    .registers 1

    .line 3699
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->rssi_:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public hasElapsedMs()Z
    .registers 1

    .line 3824
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasRssi()Z
    .registers 1

    .line 3688
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->bitField0_:I

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
