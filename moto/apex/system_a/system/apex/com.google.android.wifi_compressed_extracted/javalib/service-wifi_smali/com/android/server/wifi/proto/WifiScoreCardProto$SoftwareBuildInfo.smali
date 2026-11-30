.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

.field public static final OS_BUILD_VERSION_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final WIFI_DRIVER_VERSION_FIELD_NUMBER:I = 0x3

.field public static final WIFI_FIRMWARE_VERSION_FIELD_NUMBER:I = 0x4

.field public static final WIFI_STACK_VERSION_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private osBuildVersion_:Ljava/lang/String;

.field private wifiDriverVersion_:Ljava/lang/String;

.field private wifiFirmwareVersion_:Ljava/lang/String;

.field private wifiStackVersion_:J


# direct methods
.method static bridge synthetic -$$Nest$msetOsBuildVersion(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->setOsBuildVersion(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetWifiDriverVersion(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->setWifiDriverVersion(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetWifiFirmwareVersion(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->setWifiFirmwareVersion(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetWifiStackVersion(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->setWifiStackVersion(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 9808
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;-><init>()V

    .line 9811
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    .line 9812
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 9063
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 9064
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->osBuildVersion_:Ljava/lang/String;

    .line 9065
    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->wifiDriverVersion_:Ljava/lang/String;

    .line 9066
    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->wifiFirmwareVersion_:Ljava/lang/String;

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;
    .registers 1

    .line 9817
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;
    .registers 1

    .line 9433
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;

    return-object v0
.end method

.method private setOsBuildVersion(Ljava/lang/String;)V
    .registers 3

    .line 9119
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9120
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    .line 9121
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->osBuildVersion_:Ljava/lang/String;

    return-void
.end method

.method private setWifiDriverVersion(Ljava/lang/String;)V
    .registers 3

    .line 9248
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9249
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    .line 9250
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->wifiDriverVersion_:Ljava/lang/String;

    return-void
.end method

.method private setWifiFirmwareVersion(Ljava/lang/String;)V
    .registers 3

    .line 9327
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9328
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    .line 9329
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->wifiFirmwareVersion_:Ljava/lang/String;

    return-void
.end method

.method private setWifiStackVersion(J)V
    .registers 4

    .line 9183
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    .line 9184
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->wifiStackVersion_:J

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 9755
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 9801
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 9794
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 9779
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 9781
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    monitor-enter p1

    .line 9782
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 9784
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 9787
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 9789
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

    .line 9776
    :pswitch_2f
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    return-object p0

    .line 9763
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "osBuildVersion_"

    const-string p2, "wifiStackVersion_"

    const-string p3, "wifiDriverVersion_"

    const-string v0, "wifiFirmwareVersion_"

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 9770
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1002\u0001\u0003\u1008\u0002\u0004\u1008\u0003"

    .line 9773
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 9760
    :pswitch_49
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 9757
    :pswitch_4f
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;-><init>()V

    return-object p0

    nop

    :pswitch_data_56
    .packed-switch 0x1
        :pswitch_4f
        :pswitch_49
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getOsBuildVersion()Ljava/lang/String;
    .registers 1

    .line 9093
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->osBuildVersion_:Ljava/lang/String;

    return-object p0
.end method

.method public getWifiDriverVersion()Ljava/lang/String;
    .registers 1

    .line 9222
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->wifiDriverVersion_:Ljava/lang/String;

    return-object p0
.end method

.method public getWifiFirmwareVersion()Ljava/lang/String;
    .registers 1

    .line 9301
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->wifiFirmwareVersion_:Ljava/lang/String;

    return-object p0
.end method

.method public getWifiStackVersion()J
    .registers 3

    .line 9172
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->wifiStackVersion_:J

    return-wide v0
.end method

.method public hasOsBuildVersion()Z
    .registers 2

    .line 9081
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public hasWifiDriverVersion()Z
    .registers 1

    .line 9210
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasWifiFirmwareVersion()Z
    .registers 1

    .line 9289
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasWifiStackVersion()Z
    .registers 1

    .line 9160
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->bitField0_:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
