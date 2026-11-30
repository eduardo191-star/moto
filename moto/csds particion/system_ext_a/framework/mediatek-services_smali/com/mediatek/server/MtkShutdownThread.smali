.class public Lcom/mediatek/server/MtkShutdownThread;
.super Lcom/android/server/power/ShutdownThread;
.source "MtkShutdownThread.java"


# static fields
.field private static final BACKLIGHT_STATE_POLL_SLEEP_MSEC:I = 0x32

.field public static final BLIGHT_OFF_THREAD_PROPERTY:Ljava/lang/String; = "sys.shutdown.BlightOffThread"

.field private static BlightOffThread:Z = false

.field private static final MAX_BLIGHT_OFF_DELAY_TIME:I = 0x1388

.field private static final MAX_BLIGHT_OFF_POLL_TIME:I = 0x3e8

.field private static TAG:Ljava/lang/String;

.field private static mBlightOff:Z

.field private static mDelayDim:Ljava/lang/Runnable;

.field private static reboot:Z

.field private static sPowerManager:Landroid/os/PowerManager;


# instance fields
.field private sHandler:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/mediatek/server/MtkShutdownThread;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smsetBacklightOff()V
    .registers 0

    invoke-static {}, Lcom/mediatek/server/MtkShutdownThread;->setBacklightOff()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 61
    const-string v0, "MtkShutdownThread"

    sput-object v0, Lcom/mediatek/server/MtkShutdownThread;->TAG:Ljava/lang/String;

    .line 62
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/server/MtkShutdownThread;->BlightOffThread:Z

    .line 69
    sput-boolean v0, Lcom/mediatek/server/MtkShutdownThread;->mBlightOff:Z

    .line 70
    sput-boolean v0, Lcom/mediatek/server/MtkShutdownThread;->reboot:Z

    .line 122
    new-instance v0, Lcom/mediatek/server/MtkShutdownThread$1;

    invoke-direct {v0}, Lcom/mediatek/server/MtkShutdownThread$1;-><init>()V

    sput-object v0, Lcom/mediatek/server/MtkShutdownThread;->mDelayDim:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 74
    invoke-direct {p0}, Lcom/android/server/power/ShutdownThread;-><init>()V

    .line 75
    return-void
.end method

.method private static setBacklightOff()V
    .registers 5

    .line 109
    sget-boolean v0, Lcom/mediatek/server/MtkShutdownThread;->mBlightOff:Z

    if-eqz v0, :cond_5

    .line 110
    return-void

    .line 112
    :cond_5
    sget-object v0, Lcom/mediatek/server/MtkShutdownThread;->sPowerManager:Landroid/os/PowerManager;

    if-nez v0, :cond_11

    .line 113
    sget-object v0, Lcom/mediatek/server/MtkShutdownThread;->TAG:Ljava/lang/String;

    const-string v1, "check PowerManager: PowerManager service is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    return-void

    .line 116
    :cond_11
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/server/MtkShutdownThread;->mBlightOff:Z

    .line 117
    sget-object v0, Lcom/mediatek/server/MtkShutdownThread;->TAG:Ljava/lang/String;

    const-string v1, "setBacklightBrightness: Off"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    sget-object v0, Lcom/mediatek/server/MtkShutdownThread;->sPowerManager:Landroid/os/PowerManager;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/os/PowerManager;->goToSleep(JII)V

    .line 120
    return-void
.end method


# virtual methods
.method protected mLowLevelShutdownSeq(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 102
    const-string v0, "sys.shutdown_delay"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 103
    sget-object v0, Lcom/mediatek/server/MtkShutdownThread;->TAG:Ljava/lang/String;

    const-string v1, "Delay Shutdown 5s"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    const-wide/16 v0, 0x1388

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 106
    :cond_15
    return-void
.end method

.method protected mShutdownSeqFinish(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 94
    sget-boolean v0, Lcom/mediatek/server/MtkShutdownThread;->reboot:Z

    if-nez v0, :cond_7

    .line 95
    invoke-static {}, Lcom/mediatek/server/MtkShutdownThread;->setBacklightOff()V

    .line 97
    :cond_7
    return-void
.end method

.method protected mStartShutdownSeq(Landroid/content/Context;Z)Z
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "isReboot"    # Z

    .line 79
    sput-boolean p2, Lcom/mediatek/server/MtkShutdownThread;->reboot:Z

    .line 80
    const-string v0, "power"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    sput-object v0, Lcom/mediatek/server/MtkShutdownThread;->sPowerManager:Landroid/os/PowerManager;

    .line 81
    const-string v0, "sys.shutdown.BlightOffThread"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/server/MtkShutdownThread;->BlightOffThread:Z

    .line 83
    sget-boolean v0, Lcom/mediatek/server/MtkShutdownThread;->BlightOffThread:Z

    if-eqz v0, :cond_29

    .line 84
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mediatek/server/MtkShutdownThread;->sHandler:Landroid/os/Handler;

    .line 85
    iget-object v0, p0, Lcom/mediatek/server/MtkShutdownThread;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/mediatek/server/MtkShutdownThread;->mDelayDim:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 87
    :cond_29
    const/4 v0, 0x1

    return v0
.end method
