.class Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;
.super Ljava/lang/Object;
.source "CertificateTransparencyLoggerImpl.java"

# interfaces
.implements Lcom/android/server/net/ct/CertificateTransparencyLogger;


# direct methods
.method public static synthetic $r8$lambda$8mRVMQ9Z8A8K5eNVfgIrHTpTPuU(Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;Lcom/android/server/net/ct/LogListUpdateStatus;)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;->lambda$logCTLogListUpdateStateChangedEvent$1(Lcom/android/server/net/ct/LogListUpdateStatus;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QWwG5eCVTEFwcOn_uIRZGaPkocM(Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;->lambda$logCTLogListUpdateStateChangedEvent$0(Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private downloadStatusToFailureReason(I)I
    .registers 3

    .line 0
    const/4 p0, 0x1

    const/4 v0, 0x3

    if-eq p1, p0, :cond_21

    const/4 p0, 0x2

    if-eq p1, p0, :cond_21

    if-eq p1, v0, :cond_1e

    const/16 v0, 0x3ea

    if-eq p1, v0, :cond_1c

    const/16 v0, 0x3f0

    if-eq p1, v0, :cond_1a

    packed-switch p1, :pswitch_data_22

    return p0

    :pswitch_15
    const/16 p0, 0x8

    return p0

    :pswitch_18
    const/4 p0, 0x5

    return p0

    :cond_1a
    const/4 p0, 0x6

    return p0

    :cond_1c
    :pswitch_1c
    const/4 p0, 0x4

    return p0

    :cond_1e
    const/16 p0, 0xb

    return p0

    :cond_21
    return v0

    :pswitch_data_22
    .packed-switch 0x3ec
        :pswitch_1c
        :pswitch_18
        :pswitch_15
    .end packed-switch
.end method

.method private synthetic lambda$logCTLogListUpdateStateChangedEvent$0(Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    .line 48
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;->downloadStatusToFailureReason(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$logCTLogListUpdateStateChangedEvent$1(Lcom/android/server/net/ct/LogListUpdateStatus;)Ljava/lang/Integer;
    .registers 2

    .line 49
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;->localEnumToStatsLogEnum(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private localEnumToStatsLogEnum(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)I
    .registers 2

    .line 98
    sget-object p0, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$1;->$SwitchMap$com$android$server$net$ct$CertificateTransparencyLogger$CTLogListUpdateState:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    packed-switch p0, :pswitch_data_2c

    const/4 p0, 0x2

    return p0

    :pswitch_d
    const/16 p0, 0xc

    return p0

    :pswitch_10
    const/16 p0, 0x12

    return p0

    :pswitch_13
    const/4 p0, 0x1

    return p0

    :pswitch_15
    const/16 p0, 0xa

    return p0

    :pswitch_18
    const/16 p0, 0x9

    return p0

    :pswitch_1b
    const/16 p0, 0xe

    return p0

    :pswitch_1e
    const/16 p0, 0xd

    return p0

    :pswitch_21
    const/16 p0, 0x10

    return p0

    :pswitch_24
    const/16 p0, 0x11

    return p0

    :pswitch_27
    const/16 p0, 0xf

    return p0

    :pswitch_2a
    const/4 p0, 0x4

    return p0

    :pswitch_data_2c
    .packed-switch 0x1
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_13
        :pswitch_10
        :pswitch_d
    .end packed-switch
.end method

.method private logCTLogListUpdateStateChangedEvent(IIILjava/lang/String;J)V
    .registers 7

    const/16 p0, 0x3cc

    .line 65
    invoke-static/range {p0 .. p6}, Lcom/android/server/net/ct/CertificateTransparencyStatsLog;->write(IIIILjava/lang/String;J)V

    return-void
.end method


# virtual methods
.method public logCTLogListUpdateStateChangedEvent(Lcom/android/server/net/ct/LogListUpdateStatus;)V
    .registers 10

    .line 47
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->downloadStatus()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;)V

    .line 48
    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;Lcom/android/server/net/ct/LogListUpdateStatus;)V

    .line 49
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 53
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->isSuccessful()Z

    move-result v0

    xor-int/lit8 v3, v0, 0x1

    .line 54
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->httpErrorStatusCode()I

    move-result v4

    .line 55
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->signature()Ljava/lang/String;

    move-result-object v5

    .line 56
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListUpdateStatus;->logListTimestamp()J

    move-result-wide v6

    move-object v1, p0

    .line 51
    invoke-direct/range {v1 .. v7}, Lcom/android/server/net/ct/CertificateTransparencyLoggerImpl;->logCTLogListUpdateStateChangedEvent(IIILjava/lang/String;J)V

    return-void
.end method
