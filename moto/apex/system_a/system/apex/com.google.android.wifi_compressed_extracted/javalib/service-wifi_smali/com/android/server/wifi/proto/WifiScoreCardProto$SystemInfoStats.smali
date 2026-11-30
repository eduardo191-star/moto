.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final CURR_SOFTWARE_BUILD_INFO_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

.field public static final LAST_SCAN_TIME_MS_FIELD_NUMBER:I = 0x3

.field public static final NUM_BSSID_LAST_SCAN_2G_FIELD_NUMBER:I = 0x4

.field public static final NUM_BSSID_LAST_SCAN_ABOVE_2G_FIELD_NUMBER:I = 0x5

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final PREV_SOFTWARE_BUILD_INFO_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private currSoftwareBuildInfo_:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

.field private lastScanTimeMs_:J

.field private numBssidLastScan2G_:I

.field private numBssidLastScanAbove2G_:I

.field private prevSoftwareBuildInfo_:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;


# direct methods
.method static bridge synthetic -$$Nest$msetCurrSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->setCurrSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetLastScanTimeMs(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->setLastScanTimeMs(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumBssidLastScan2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->setNumBssidLastScan2G(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumBssidLastScanAbove2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->setNumBssidLastScanAbove2G(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPrevSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->setPrevSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 8926
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;-><init>()V

    .line 8929
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    .line 8930
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 8181
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;
    .registers 1

    .line 8547
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;

    return-object v0
.end method

.method public static parseFrom([B)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;
    .registers 2

    .line 8498
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-static {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;[B)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    return-object p0
.end method

.method private setCurrSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)V
    .registers 2

    .line 8217
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8218
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->currSoftwareBuildInfo_:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    .line 8219
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    return-void
.end method

.method private setLastScanTimeMs(J)V
    .registers 4

    .line 8355
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    .line 8356
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->lastScanTimeMs_:J

    return-void
.end method

.method private setNumBssidLastScan2G(I)V
    .registers 3

    .line 8405
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    .line 8406
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->numBssidLastScan2G_:I

    return-void
.end method

.method private setNumBssidLastScanAbove2G(I)V
    .registers 3

    .line 8455
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    .line 8456
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->numBssidLastScanAbove2G_:I

    return-void
.end method

.method private setPrevSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)V
    .registers 2

    .line 8285
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8286
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->prevSoftwareBuildInfo_:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    .line 8287
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 8872
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 8919
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 8912
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 8897
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 8899
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    monitor-enter p1

    .line 8900
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 8902
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 8905
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 8907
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

    .line 8894
    :pswitch_30
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    return-object p0

    .line 8880
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "currSoftwareBuildInfo_"

    const-string v2, "prevSoftwareBuildInfo_"

    const-string v3, "lastScanTimeMs_"

    const-string v4, "numBssidLastScan2G_"

    const-string v5, "numBssidLastScanAbove2G_"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 8888
    const-string p1, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u1009\u0001\u0003\u1002\u0002\u0004\u1004\u0003\u0005\u1004\u0004"

    .line 8891
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 8877
    :pswitch_4c
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 8874
    :pswitch_52
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;-><init>()V

    return-object p0

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_52
        :pswitch_4c
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getCurrSoftwareBuildInfo()Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;
    .registers 1

    .line 8206
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->currSoftwareBuildInfo_:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getLastScanTimeMs()J
    .registers 3

    .line 8344
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->lastScanTimeMs_:J

    return-wide v0
.end method

.method public getNumBssidLastScan2G()I
    .registers 1

    .line 8394
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->numBssidLastScan2G_:I

    return p0
.end method

.method public getNumBssidLastScanAbove2G()I
    .registers 1

    .line 8444
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->numBssidLastScanAbove2G_:I

    return p0
.end method

.method public getPrevSoftwareBuildInfo()Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;
    .registers 1

    .line 8274
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->prevSoftwareBuildInfo_:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    if-nez p0, :cond_8

    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public hasCurrSoftwareBuildInfo()Z
    .registers 2

    .line 8195
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public hasLastScanTimeMs()Z
    .registers 1

    .line 8332
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasNumBssidLastScan2G()Z
    .registers 1

    .line 8382
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasNumBssidLastScanAbove2G()Z
    .registers 1

    .line 8432
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasPrevSoftwareBuildInfo()Z
    .registers 1

    .line 8263
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
