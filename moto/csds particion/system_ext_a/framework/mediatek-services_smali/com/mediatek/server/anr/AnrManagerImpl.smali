.class public Lcom/mediatek/server/anr/AnrManagerImpl;
.super Lcom/mediatek/server/anr/AnrManager;
.source "AnrManagerImpl.java"


# instance fields
.field private mService:Lcom/mediatek/server/anr/AnrManagerService;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Lcom/mediatek/server/anr/AnrManager;-><init>()V

    .line 60
    invoke-static {}, Lcom/mediatek/server/anr/AnrManagerService;->getInstance()Lcom/mediatek/server/anr/AnrManagerService;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerImpl;->mService:Lcom/mediatek/server/anr/AnrManagerService;

    .line 61
    return-void
.end method


# virtual methods
.method public AddAnrManagerService()V
    .registers 4

    .line 65
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerImpl;->mService:Lcom/mediatek/server/anr/AnrManagerService;

    const/4 v1, 0x1

    const-string v2, "anrmanager"

    invoke-static {v2, v0, v1}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;Z)V

    .line 66
    return-void
.end method

.method public delayMessage(Landroid/os/Handler;Landroid/os/Message;II)Z
    .registers 8
    .param p1, "mHandler"    # Landroid/os/Handler;
    .param p2, "msg"    # Landroid/os/Message;
    .param p3, "msgId"    # I
    .param p4, "time"    # I

    .line 80
    invoke-virtual {p0}, Lcom/mediatek/server/anr/AnrManagerImpl;->isAnrDeferrable()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 81
    invoke-virtual {p1, p3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 82
    .local v0, "nmsg":Landroid/os/Message;
    iget-object v1, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 83
    int-to-long v1, p4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 84
    const/4 v1, 0x1

    return v1

    .line 86
    .end local v0    # "nmsg":Landroid/os/Message;
    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method public isAnrDeferrable()Z
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerImpl;->mService:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-virtual {v0}, Lcom/mediatek/server/anr/AnrManagerService;->isAnrDeferrable()Z

    move-result v0

    return v0
.end method

.method public removeBroadcastMonitorMessage()V
    .registers 2

    .line 102
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerImpl;->mService:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-virtual {v0}, Lcom/mediatek/server/anr/AnrManagerService;->removeBroadcastMonitorMessage()V

    .line 103
    return-void
.end method

.method public removeServiceMonitorMessage()V
    .registers 2

    .line 112
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerImpl;->mService:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-virtual {v0}, Lcom/mediatek/server/anr/AnrManagerService;->removeServiceMonitorMessage()V

    .line 113
    return-void
.end method

.method public sendBroadcastMonitorMessage(JJ)V
    .registers 6
    .param p1, "timeoutTime"    # J
    .param p3, "timeoutPeriod"    # J

    .line 97
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerImpl;->mService:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/mediatek/server/anr/AnrManagerService;->sendBroadcastMonitorMessage(JJ)V

    .line 98
    return-void
.end method

.method public sendServiceMonitorMessage()V
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerImpl;->mService:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-virtual {v0}, Lcom/mediatek/server/anr/AnrManagerService;->sendServiceMonitorMessage()V

    .line 108
    return-void
.end method

.method public startAnrDump(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessErrorStateRecord;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Lcom/android/server/am/ProcessRecord;ZLjava/lang/String;ZJZLjava/util/UUID;Ljava/lang/String;Ljava/util/concurrent/ExecutorService;Lcom/android/internal/os/anr/AnrLatencyTracker;Ljava/lang/String;Ljava/util/concurrent/Future;ZLjava/util/concurrent/Future;)Z
    .registers 44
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

    .line 123
    .local p18, "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .local p20, "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    move-object/from16 v1, p0

    :try_start_2
    iget-object v2, v1, Lcom/mediatek/server/anr/AnrManagerImpl;->mService:Lcom/mediatek/server/anr/AnrManagerService;

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move-wide/from16 v12, p10

    move/from16 v14, p12

    move-object/from16 v15, p13

    move-object/from16 v16, p14

    move-object/from16 v17, p15

    move-object/from16 v18, p16

    move-object/from16 v19, p17

    move-object/from16 v20, p18

    move/from16 v21, p19

    move-object/from16 v22, p20

    invoke-virtual/range {v2 .. v22}, Lcom/mediatek/server/anr/AnrManagerService;->startAnrDump(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessErrorStateRecord;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Lcom/android/server/am/ProcessRecord;ZLjava/lang/String;ZJZLjava/util/UUID;Ljava/lang/String;Ljava/util/concurrent/ExecutorService;Lcom/android/internal/os/anr/AnrLatencyTracker;Ljava/lang/String;Ljava/util/concurrent/Future;ZLjava/util/concurrent/Future;)Z

    move-result v0
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2e} :catch_2f

    return v0

    .line 127
    :catch_2f
    move-exception v0

    .line 128
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 129
    const/4 v2, 0x0

    return v2
.end method

.method public startAnrManagerService(I)V
    .registers 3
    .param p1, "pid"    # I

    .line 70
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerImpl;->mService:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-virtual {v0, p1}, Lcom/mediatek/server/anr/AnrManagerService;->startAnrManagerService(I)V

    .line 71
    return-void
.end method

.method public writeEvent(I)V
    .registers 3
    .param p1, "event"    # I

    .line 91
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerImpl;->mService:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-virtual {v0, p1}, Lcom/mediatek/server/anr/AnrManagerService;->writeEvent(I)V

    .line 92
    return-void
.end method
