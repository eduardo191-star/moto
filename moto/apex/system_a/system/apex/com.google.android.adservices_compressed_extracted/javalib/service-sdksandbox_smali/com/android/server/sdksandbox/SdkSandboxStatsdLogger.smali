.class Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;
.super Ljava/lang/Object;
.source "SdkSandboxStatsdLogger.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SdkSandboxStatsdLogger"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private convertToStatsLogMethodCode(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_25

    const/4 p0, 0x3

    if-eq p1, p0, :cond_25

    packed-switch p1, :pswitch_data_26

    const/4 p0, 0x0

    return p0

    :pswitch_b
    const/16 p0, 0xe

    return p0

    :pswitch_e
    const/16 p0, 0xd

    return p0

    :pswitch_11
    const/16 p0, 0xc

    return p0

    :pswitch_14
    const/16 p0, 0xb

    return p0

    :pswitch_17
    const/16 p0, 0xa

    return p0

    :pswitch_1a
    const/16 p0, 0x9

    return p0

    :pswitch_1d
    const/16 p0, 0x8

    return p0

    :pswitch_20
    const/4 p0, 0x7

    return p0

    :pswitch_22
    const/4 p0, 0x6

    return p0

    :pswitch_24
    const/4 p0, 0x5

    :cond_25
    return p0

    :pswitch_data_26
    .packed-switch 0x5
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
    .end packed-switch
.end method

.method private convertToStatsLogResultCode(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_12

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/4 p0, 0x6

    return p0

    :pswitch_7
    const/4 p0, 0x5

    return p0

    :pswitch_9
    const/4 p0, 0x4

    return p0

    :pswitch_b
    const/4 p0, 0x3

    return p0

    :pswitch_d
    const/4 p0, 0x2

    return p0

    :pswitch_f
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_12
    .packed-switch 0x1
        :pswitch_f
        :pswitch_d
        :pswitch_b
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private logSandboxApiLatencyForStage(IIZIII)V
    .registers 14

    const/4 p0, -0x1

    if-eq p2, p0, :cond_e

    const/16 v0, 0x1e8

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    .line 195
    invoke-static/range {v0 .. v6}, Lcom/android/sdksandbox/service/stats/SdkSandboxStatsLog;->write(IIIZIII)V

    :cond_e
    return-void
.end method


# virtual methods
.method public logSandboxActivityApiLatency(IIII)V
    .registers 11

    const/16 v0, 0x2df

    const/4 v5, -0x1

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 212
    invoke-static/range {v0 .. v5}, Lcom/android/sdksandbox/service/stats/SdkSandboxStatsLog;->write(IIIIII)V

    return-void
.end method

.method public logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 10

    .line 52
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getMethod()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->convertToStatsLogMethodCode(I)I

    move-result v2

    if-nez v2, :cond_12

    .line 54
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->TAG:Ljava/lang/String;

    const-string p1, "Not logging sandbox API latency for unspecified method"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 57
    :cond_12
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getResultCode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->convertToStatsLogResultCode(I)I

    move-result v7

    .line 58
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    .line 62
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getAppToSystemServerLatency()I

    move-result v3

    .line 63
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->isSuccessfulAtAppToSystemServer()Z

    move-result v4

    const/4 v5, 0x1

    move-object v1, p0

    .line 60
    invoke-direct/range {v1 .. v7}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxApiLatencyForStage(IIZIII)V

    .line 69
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getSystemServerAppToSandboxLatency()I

    move-result v3

    .line 70
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->isSuccessfulAtSystemServerAppToSandbox()Z

    move-result v4

    const/4 v5, 0x2

    .line 67
    invoke-direct/range {v1 .. v7}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxApiLatencyForStage(IIZIII)V

    .line 76
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getLoadSandboxLatency()I

    move-result v3

    .line 77
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->isSuccessfulAtLoadSandbox()Z

    move-result v4

    const/4 v5, 0x3

    .line 74
    invoke-direct/range {v1 .. v7}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxApiLatencyForStage(IIZIII)V

    .line 83
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getSystemServerToSandboxLatency()I

    move-result v3

    .line 84
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->isSuccessfulAtSystemServerToSandbox()Z

    move-result v4

    const/4 v5, 0x4

    .line 81
    invoke-direct/range {v1 .. v7}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxApiLatencyForStage(IIZIII)V

    .line 90
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getSandboxLatency()I

    move-result v3

    .line 91
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->isSuccessfulAtSandbox()Z

    move-result v4

    const/4 v5, 0x5

    .line 88
    invoke-direct/range {v1 .. v7}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxApiLatencyForStage(IIZIII)V

    .line 97
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getSdkLatency()I

    move-result v3

    .line 98
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->isSuccessfulAtSdk()Z

    move-result v4

    const/4 v5, 0x6

    .line 95
    invoke-direct/range {v1 .. v7}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxApiLatencyForStage(IIZIII)V

    .line 104
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getSandboxToSystemServerLatency()I

    move-result v3

    .line 105
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->isSuccessfulAtSandboxToSystemServer()Z

    move-result v4

    const/4 v5, 0x7

    .line 102
    invoke-direct/range {v1 .. v7}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxApiLatencyForStage(IIZIII)V

    .line 111
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getSystemServerSandboxToAppLatency()I

    move-result v3

    .line 112
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->isSuccessfulAtSystemServerSandboxToApp()Z

    move-result v4

    const/16 v5, 0x8

    .line 109
    invoke-direct/range {v1 .. v7}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxApiLatencyForStage(IIZIII)V

    .line 118
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getSystemServerToAppLatency()I

    move-result v3

    .line 119
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->isSuccessfulAtSystemServerToApp()Z

    move-result v4

    const/16 v5, 0x9

    .line 116
    invoke-direct/range {v1 .. v7}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxApiLatencyForStage(IIZIII)V

    const/4 p0, 0x1

    if-ne v2, p0, :cond_9b

    .line 126
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getLoadSandboxLatency()I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_9b

    const/16 p0, 0xb

    :goto_99
    move v5, p0

    goto :goto_9e

    :cond_9b
    const/16 p0, 0xa

    goto :goto_99

    .line 131
    :goto_9e
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->getTotalCallLatency()I

    move-result v3

    .line 132
    invoke-virtual {p1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->isTotalCallSuccessful()Z

    move-result v4

    .line 129
    invoke-direct/range {v1 .. v7}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;->logSandboxApiLatencyForStage(IIZIII)V

    return-void
.end method
