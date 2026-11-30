.class public Lcom/mediatek/server/anr/AnrManager;
.super Ljava/lang/Object;
.source "AnrManager.java"


# static fields
.field public static final EVENT_BOOT_COMPLETED:I = 0x2329


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public AddAnrManagerService()V
    .registers 1

    .line 53
    return-void
.end method

.method public delayMessage(Landroid/os/Handler;Landroid/os/Message;II)Z
    .registers 6
    .param p1, "mHandler"    # Landroid/os/Handler;
    .param p2, "msg"    # Landroid/os/Message;
    .param p3, "msgId"    # I
    .param p4, "time"    # I

    .line 57
    const/4 v0, 0x0

    return v0
.end method

.method public isAnrDeferrable()Z
    .registers 2

    .line 55
    const/4 v0, 0x0

    return v0
.end method

.method public removeBroadcastMonitorMessage()V
    .registers 1

    .line 62
    return-void
.end method

.method public removeServiceMonitorMessage()V
    .registers 1

    .line 64
    return-void
.end method

.method public sendBroadcastMonitorMessage(JJ)V
    .registers 5
    .param p1, "timeoutTime"    # J
    .param p3, "timeoutPeriod"    # J

    .line 61
    return-void
.end method

.method public sendServiceMonitorMessage()V
    .registers 1

    .line 63
    return-void
.end method

.method public startAnrDump(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessErrorStateRecord;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Lcom/android/server/am/ProcessRecord;ZLjava/lang/String;ZJZLjava/util/UUID;Ljava/lang/String;Ljava/util/concurrent/ExecutorService;Lcom/android/internal/os/anr/AnrLatencyTracker;Ljava/lang/String;Ljava/util/concurrent/Future;ZLjava/util/concurrent/Future;)Z
    .registers 22
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "processESR"    # Lcom/android/server/am/ProcessErrorStateRecord;
    .param p3, "activityShortComponentName"    # Ljava/lang/String;
    .param p4, "apInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p5, "parentShortComponentName"    # Ljava/lang/String;
    .param p6, "parentProcess"    # Lcom/android/server/am/ProcessRecord;
    .param p7, "aboveSystem"    # Z
    .param p8, "annotation"    # Ljava/lang/String;
    .param p9, "showBackground"    # Z
    .param p10, "anrTime"    # J
    .param p12, "onlyDumpSelf"    # Z
    .param p13, "uuid"    # Ljava/util/UUID;
    .param p14, "criticalEventLog"    # Ljava/lang/String;
    .param p15, "auxiliaryTaskExecutor"    # Ljava/util/concurrent/ExecutorService;
    .param p16, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .param p17, "memoryHeaders"    # Ljava/lang/String;
    .param p19, "isContinuousAnr"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/am/ActivityManagerService;",
            "Lcom/android/server/am/ProcessErrorStateRecord;",
            "Ljava/lang/String;",
            "Landroid/content/pm/ApplicationInfo;",
            "Ljava/lang/String;",
            "Lcom/android/server/am/ProcessRecord;",
            "Z",
            "Ljava/lang/String;",
            "ZJZ",
            "Ljava/util/UUID;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/ExecutorService;",
            "Lcom/android/internal/os/anr/AnrLatencyTracker;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Future<",
            "*>;Z",
            "Ljava/util/concurrent/Future<",
            "Ljava/io/File;",
            ">;)Z"
        }
    .end annotation

    .line 70
    .local p18, "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .local p20, "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    const/4 v0, 0x0

    return v0
.end method

.method public startAnrManagerService(I)V
    .registers 2
    .param p1, "pid"    # I

    .line 54
    return-void
.end method

.method public writeEvent(I)V
    .registers 2
    .param p1, "event"    # I

    .line 59
    return-void
.end method
