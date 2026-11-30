.class public Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;
.super Ljava/lang/Object;
.source "AnrManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/anr/AnrManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AnrDumpManager"
.end annotation


# instance fields
.field public mDumpList:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/mediatek/server/anr/AnrManagerService;


# direct methods
.method public constructor <init>(Lcom/mediatek/server/anr/AnrManagerService;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/server/anr/AnrManagerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1096
    iput-object p1, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1097
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    return-void
.end method

.method private isDumpable(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;)Z
    .registers 5
    .param p1, "dumpRecord"    # Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;

    .line 1145
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    monitor-enter v0

    .line 1146
    if-eqz p1, :cond_1c

    :try_start_5
    iget-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    iget v2, p1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppPid:I

    .line 1147
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 1148
    invoke-static {p1}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->-$$Nest$misValid(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 1149
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 1151
    :cond_1c
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 1153
    :catchall_1f
    move-exception v1

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_5 .. :try_end_21} :catchall_1f

    throw v1
.end method

.method static synthetic lambda$dumpAnrDebugInfoLocked$0(Lcom/android/internal/os/anr/AnrLatencyTracker;ZZLcom/android/server/am/ProcessRecord;)Ljava/util/ArrayList;
    .registers 11
    .param p0, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .param p1, "isSilentANR"    # Z
    .param p2, "onlyDumpSelf"    # Z
    .param p3, "mApp"    # Lcom/android/server/am/ProcessRecord;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1348
    invoke-virtual {p0}, Lcom/android/internal/os/anr/AnrLatencyTracker;->nativePidCollectionStarted()V

    .line 1351
    const/4 v0, 0x0

    .line 1352
    .local v0, "nativeProcs":[Ljava/lang/String;
    if-nez p1, :cond_e

    if-eqz p2, :cond_9

    goto :goto_e

    .line 1360
    :cond_9
    invoke-static {}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$sfgetNATIVE_STACKS_OF_INTEREST()[Ljava/lang/String;

    move-result-object v0

    goto :goto_30

    .line 1353
    :cond_e
    :goto_e
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_f
    invoke-static {}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$sfgetNATIVE_STACKS_OF_INTEREST()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_2f

    .line 1354
    invoke-static {}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$sfgetNATIVE_STACKS_OF_INTEREST()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v1

    iget-object v3, p3, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 1355
    iget-object v2, p3, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    .line 1356
    goto :goto_2f

    .line 1353
    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .end local v1    # "i":I
    :cond_2f
    :goto_2f
    nop

    .line 1363
    :goto_30
    if-nez v0, :cond_34

    .line 1364
    const/4 v1, 0x0

    goto :goto_38

    :cond_34
    invoke-static {v0}, Landroid/os/Process;->getPidsForCommands([Ljava/lang/String;)[I

    move-result-object v1

    .line 1365
    .local v1, "pids":[I
    :goto_38
    const/4 v2, 0x0

    .line 1367
    .local v2, "nativePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-eqz v1, :cond_52

    .line 1368
    new-instance v3, Ljava/util/ArrayList;

    array-length v4, v1

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    move-object v2, v3

    .line 1369
    array-length v3, v1

    const/4 v4, 0x0

    :goto_44
    if-ge v4, v3, :cond_52

    aget v5, v1, v4

    .line 1370
    .local v5, "i":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1369
    .end local v5    # "i":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_44

    .line 1373
    :cond_52
    invoke-virtual {p0}, Lcom/android/internal/os/anr/AnrLatencyTracker;->nativePidCollectionEnded()V

    .line 1374
    return-object v2
.end method


# virtual methods
.method public cancelDump(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;)V
    .registers 5
    .param p1, "dumpRecord"    # Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;

    .line 1100
    if-eqz p1, :cond_23

    iget v0, p1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppPid:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    goto :goto_23

    .line 1104
    :cond_8
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    monitor-enter v0

    .line 1105
    :try_start_b
    iget-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    iget v2, p1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppPid:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;

    .line 1106
    .local v1, "value":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    if-eqz v1, :cond_1e

    .line 1107
    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mIsCancelled:Z

    .line 1109
    .end local v1    # "value":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    :cond_1e
    monitor-exit v0

    .line 1110
    return-void

    .line 1109
    :catchall_20
    move-exception v1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_b .. :try_end_22} :catchall_20

    throw v1

    .line 1101
    :cond_23
    :goto_23
    return-void
.end method

.method public dumpAnrDebugInfo(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;ZZLjava/lang/String;Ljava/util/concurrent/ExecutorService;Lcom/android/internal/os/anr/AnrLatencyTracker;Lcom/android/server/am/ProcessRecord;Ljava/util/concurrent/Future;Ljava/lang/String;Ljava/util/concurrent/Future;)V
    .registers 15
    .param p1, "dumpRecord"    # Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .param p2, "onlyDumpSelf"    # Z
    .param p3, "isSilentANR"    # Z
    .param p4, "criticalEventLog"    # Ljava/lang/String;
    .param p5, "auxiliaryTaskExecutor"    # Ljava/util/concurrent/ExecutorService;
    .param p6, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .param p7, "mApp"    # Lcom/android/server/am/ProcessRecord;
    .param p9, "memoryHeaders"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;",
            "ZZ",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/ExecutorService;",
            "Lcom/android/internal/os/anr/AnrLatencyTracker;",
            "Lcom/android/server/am/ProcessRecord;",
            "Ljava/util/concurrent/Future<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Future<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 1159
    .local p8, "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .local p10, "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dumpAnrDebugInfo begin: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", onlyDumpSelf = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", isSilentANR = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "AnrManager"

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1161
    if-nez p1, :cond_2f

    .line 1162
    return-void

    .line 1166
    :cond_2f
    :try_start_2f
    invoke-direct {p0, p1}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->isDumpable(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;)Z

    move-result v0

    if-nez v0, :cond_4c

    .line 1167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dumpAnrDebugInfo dump stopped: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1168
    return-void

    .line 1170
    :cond_4c
    invoke-virtual/range {p0 .. p10}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->dumpAnrDebugInfoLocked(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;ZZLjava/lang/String;Ljava/util/concurrent/ExecutorService;Lcom/android/internal/os/anr/AnrLatencyTracker;Lcom/android/server/am/ProcessRecord;Ljava/util/concurrent/Future;Ljava/lang/String;Ljava/util/concurrent/Future;)V
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_4f} :catch_50

    .line 1173
    goto :goto_54

    .line 1171
    :catch_50
    move-exception v0

    .line 1172
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1174
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dumpAnrDebugInfo end: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " , isSilentANR = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1176
    return-void
.end method

.method protected dumpAnrDebugInfoLocked(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;ZZLjava/lang/String;Ljava/util/concurrent/ExecutorService;Lcom/android/internal/os/anr/AnrLatencyTracker;Lcom/android/server/am/ProcessRecord;Ljava/util/concurrent/Future;Ljava/lang/String;Ljava/util/concurrent/Future;)V
    .registers 42
    .param p1, "dumpRecord"    # Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .param p2, "onlyDumpSelf"    # Z
    .param p3, "isSilentANR"    # Z
    .param p4, "criticalEventLog"    # Ljava/lang/String;
    .param p5, "auxiliaryTaskExecutor"    # Ljava/util/concurrent/ExecutorService;
    .param p6, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .param p7, "mApp"    # Lcom/android/server/am/ProcessRecord;
    .param p9, "memoryHeaders"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;",
            "ZZ",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/ExecutorService;",
            "Lcom/android/internal/os/anr/AnrLatencyTracker;",
            "Lcom/android/server/am/ProcessRecord;",
            "Ljava/util/concurrent/Future<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Future<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1181
    .local p8, "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .local p10, "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    monitor-enter p1

    .line 1182
    :try_start_9
    const-string v0, "AnrManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dumpAnrDebugInfoLocked: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", onlyDumpSelf = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isSilentANR = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1184
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->isDumpable(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 1185
    monitor-exit p1

    return-void

    .line 1188
    :cond_3d
    iget v0, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppPid:I

    move v5, v0

    .line 1189
    .local v5, "appPid":I
    iget v0, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppUid:I

    move v6, v0

    .line 1190
    .local v6, "uid":I
    iget v0, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppUserid:I

    move v7, v0

    .line 1191
    .local v7, "userId":I
    iget v0, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mParentAppPid:I

    move v8, v0

    .line 1192
    .local v8, "parentAppPid":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v15, v0

    .line 1193
    .local v15, "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    new-instance v0, Landroid/util/SparseBooleanArray;

    const/16 v9, 0x14

    invoke-direct {v0, v9}, Landroid/util/SparseBooleanArray;-><init>(I)V

    move-object v14, v0

    .line 1194
    .local v14, "lastPids":Landroid/util/SparseBooleanArray;
    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmService(Lcom/mediatek/server/anr/AnrManagerService;)Lcom/android/server/am/ActivityManagerService;

    move-result-object v0

    .line 1195
    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v0

    move-object v11, v0

    .line 1206
    .local v11, "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1209
    const/4 v10, 0x1

    if-nez v3, :cond_163

    if-nez v4, :cond_163

    .line 1210
    move v0, v5

    .line 1211
    .local v0, "parentPid":I
    if-lez v8, :cond_72

    move v0, v8

    :cond_72
    move v9, v0

    .line 1212
    .end local v0    # "parentPid":I
    .local v9, "parentPid":I
    if-eq v9, v5, :cond_7c

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1213
    :cond_7c
    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmAmsPid(Lcom/mediatek/server/anr/AnrManagerService;)I

    move-result v0

    if-eq v0, v5, :cond_99

    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmAmsPid(Lcom/mediatek/server/anr/AnrManagerService;)I

    move-result v0

    if-eq v0, v9, :cond_99

    .line 1214
    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmAmsPid(Lcom/mediatek/server/anr/AnrManagerService;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1217
    :cond_99
    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmService(Lcom/mediatek/server/anr/AnrManagerService;)Lcom/android/server/am/ActivityManagerService;

    move-result-object v12

    monitor-enter v12
    :try_end_a0
    .catchall {:try_start_9 .. :try_end_a0} :catchall_428

    .line 1218
    :try_start_a0
    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmProcessListField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;

    move-result-object v0

    iget-object v13, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v13}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmService(Lcom/mediatek/server/anr/AnrManagerService;)Lcom/android/server/am/ActivityManagerService;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/ProcessList;

    .line 1219
    .local v0, "mProcessList":Lcom/android/server/am/ProcessList;
    iget-object v13, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v13}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmLruProcessesField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;

    move-result-object v13

    .line 1220
    invoke-virtual {v13, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/ArrayList;

    .line 1222
    .local v13, "mLruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v16

    add-int/lit8 v16, v16, -0x1

    move/from16 v10, v16

    .local v10, "i":I
    :goto_c6
    if-ltz v10, :cond_152

    .line 1223
    invoke-virtual {v13, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lcom/android/server/am/ProcessRecord;
    :try_end_ce
    .catchall {:try_start_a0 .. :try_end_ce} :catchall_15a

    move-object/from16 v18, v16

    .line 1224
    .local v18, "r":Lcom/android/server/am/ProcessRecord;
    move-object/from16 v16, v0

    move-object/from16 v0, v18

    .end local v18    # "r":Lcom/android/server/am/ProcessRecord;
    .local v0, "r":Lcom/android/server/am/ProcessRecord;
    .local v16, "mProcessList":Lcom/android/server/am/ProcessList;
    if-eqz v0, :cond_144

    move/from16 v21, v8

    .end local v8    # "parentAppPid":I
    .local v21, "parentAppPid":I
    :try_start_d8
    iget-object v8, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v8}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmThreadField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;

    move-result-object v8

    .line 1225
    invoke-virtual {v8, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/IApplicationThread;

    if-eqz v8, :cond_13d

    .line 1226
    iget-object v8, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v8}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmPidField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8
    :try_end_f6
    .catchall {:try_start_d8 .. :try_end_f6} :catchall_140

    .line 1227
    .local v8, "pid":I
    if-lez v8, :cond_13a

    if-eq v8, v5, :cond_13a

    if-eq v8, v9, :cond_13a

    move/from16 v18, v9

    .end local v9    # "parentPid":I
    .local v18, "parentPid":I
    :try_start_fe
    iget-object v9, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v9}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmAmsPid(Lcom/mediatek/server/anr/AnrManagerService;)I

    move-result v9

    if-eq v8, v9, :cond_148

    .line 1229
    iget-object v9, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v9}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmPersistentField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-eqz v9, :cond_120

    .line 1230
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_148

    .line 1231
    :cond_120
    iget-object v9, v0, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    invoke-virtual {v9}, Lcom/android/server/am/ProcessServiceRecord;->isTreatedLikeActivity()Z

    move-result v9

    if-eqz v9, :cond_130

    .line 1232
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_148

    .line 1234
    :cond_130
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    invoke-virtual {v14, v8, v9}, Landroid/util/SparseBooleanArray;->put(IZ)V

    goto :goto_148

    .line 1227
    .end local v18    # "parentPid":I
    .restart local v9    # "parentPid":I
    :cond_13a
    move/from16 v18, v9

    .end local v9    # "parentPid":I
    .restart local v18    # "parentPid":I
    goto :goto_148

    .line 1225
    .end local v8    # "pid":I
    .end local v18    # "parentPid":I
    .restart local v9    # "parentPid":I
    :cond_13d
    move/from16 v18, v9

    .end local v9    # "parentPid":I
    .restart local v18    # "parentPid":I
    goto :goto_148

    .line 1239
    .end local v0    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v10    # "i":I
    .end local v13    # "mLruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v16    # "mProcessList":Lcom/android/server/am/ProcessList;
    .end local v18    # "parentPid":I
    .restart local v9    # "parentPid":I
    :catchall_140
    move-exception v0

    move/from16 v18, v9

    .end local v9    # "parentPid":I
    .restart local v18    # "parentPid":I
    goto :goto_15f

    .line 1224
    .end local v18    # "parentPid":I
    .end local v21    # "parentAppPid":I
    .restart local v0    # "r":Lcom/android/server/am/ProcessRecord;
    .local v8, "parentAppPid":I
    .restart local v9    # "parentPid":I
    .restart local v10    # "i":I
    .restart local v13    # "mLruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v16    # "mProcessList":Lcom/android/server/am/ProcessList;
    :cond_144
    move/from16 v21, v8

    move/from16 v18, v9

    .line 1222
    .end local v0    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v8    # "parentAppPid":I
    .end local v9    # "parentPid":I
    .restart local v18    # "parentPid":I
    .restart local v21    # "parentAppPid":I
    :cond_148
    :goto_148
    add-int/lit8 v10, v10, -0x1

    move-object/from16 v0, v16

    move/from16 v9, v18

    move/from16 v8, v21

    goto/16 :goto_c6

    .end local v16    # "mProcessList":Lcom/android/server/am/ProcessList;
    .end local v18    # "parentPid":I
    .end local v21    # "parentAppPid":I
    .local v0, "mProcessList":Lcom/android/server/am/ProcessList;
    .restart local v8    # "parentAppPid":I
    .restart local v9    # "parentPid":I
    :cond_152
    move-object/from16 v16, v0

    move/from16 v21, v8

    move/from16 v18, v9

    .line 1239
    .end local v0    # "mProcessList":Lcom/android/server/am/ProcessList;
    .end local v8    # "parentAppPid":I
    .end local v9    # "parentPid":I
    .end local v10    # "i":I
    .end local v13    # "mLruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v18    # "parentPid":I
    .restart local v21    # "parentAppPid":I
    monitor-exit v12

    goto :goto_165

    .end local v18    # "parentPid":I
    .end local v21    # "parentAppPid":I
    .restart local v8    # "parentAppPid":I
    .restart local v9    # "parentPid":I
    :catchall_15a
    move-exception v0

    move/from16 v21, v8

    move/from16 v18, v9

    .end local v8    # "parentAppPid":I
    .end local v9    # "parentPid":I
    .restart local v18    # "parentPid":I
    .restart local v21    # "parentAppPid":I
    :goto_15f
    monitor-exit v12
    :try_end_160
    .catchall {:try_start_fe .. :try_end_160} :catchall_161

    .end local p0    # "this":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;
    .end local p1    # "dumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .end local p2    # "onlyDumpSelf":Z
    .end local p3    # "isSilentANR":Z
    .end local p4    # "criticalEventLog":Ljava/lang/String;
    .end local p5    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .end local p6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local p7    # "mApp":Lcom/android/server/am/ProcessRecord;
    .end local p8    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .end local p9    # "memoryHeaders":Ljava/lang/String;
    .end local p10    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    :try_start_160
    throw v0

    .restart local p0    # "this":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;
    .restart local p1    # "dumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .restart local p2    # "onlyDumpSelf":Z
    .restart local p3    # "isSilentANR":Z
    .restart local p4    # "criticalEventLog":Ljava/lang/String;
    .restart local p5    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .restart local p6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local p7    # "mApp":Lcom/android/server/am/ProcessRecord;
    .restart local p8    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .restart local p9    # "memoryHeaders":Ljava/lang/String;
    .restart local p10    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    :catchall_161
    move-exception v0

    goto :goto_15f

    .line 1209
    .end local v18    # "parentPid":I
    .end local v21    # "parentAppPid":I
    .restart local v8    # "parentAppPid":I
    :cond_163
    move/from16 v21, v8

    .line 1258
    .end local v8    # "parentAppPid":I
    .restart local v21    # "parentAppPid":I
    :goto_165
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v0

    .line 1259
    .local v8, "remotePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, -0x1

    if-eq v5, v0, :cond_171

    .line 1260
    invoke-static {v5, v8, v14}, Lcom/mediatek/server/anr/AnrManagerService$BinderWatchdog;->-$$Nest$smsetTransactionTimeoutPids(ILjava/util/ArrayList;Landroid/util/SparseBooleanArray;)V

    .line 1264
    :cond_171
    iget-object v9, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAnnotation:Ljava/lang/String;

    move-object v10, v9

    .line 1267
    .local v10, "annotation":Ljava/lang/String;
    iget-object v9, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v9, :cond_1f9

    iget-object v9, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v9, v9, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    if-eqz v9, :cond_1f9

    .line 1268
    iget-object v9, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v9, v9, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 1269
    invoke-virtual {v11, v9, v6, v7}, Landroid/content/pm/PackageManagerInternal;->getIncrementalStatesInfo(Ljava/lang/String;II)Landroid/content/pm/IncrementalStatesInfo;

    move-result-object v9

    .line 1271
    .local v9, "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    if-eqz v9, :cond_191

    .line 1272
    iget-object v13, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-virtual {v9}, Landroid/content/pm/IncrementalStatesInfo;->getProgress()F

    move-result v0

    invoke-static {v13, v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fputloadingProgress(Lcom/mediatek/server/anr/AnrManagerService;F)V

    .line 1274
    :cond_191
    iget-object v0, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v0}, Landroid/content/pm/ApplicationInfo;->getCodePath()Ljava/lang/String;

    move-result-object v0

    .line 1275
    .local v0, "codePath":Ljava/lang/String;
    invoke-static {v0}, Landroid/os/incremental/IncrementalManager;->isIncrementalPath(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_1f6

    .line 1277
    const-string v13, "AnrManager"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v22, v5

    .end local v5    # "appPid":I
    .local v22, "appPid":I
    const-string v5, "App crashed on incremental package "

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v12, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v12, v12, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, " which is "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v12, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v12}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetloadingProgress(Lcom/mediatek/server/anr/AnrManagerService;)F

    move-result v12

    const/high16 v18, 0x42c80000    # 100.0f

    mul-float v12, v12, v18

    float-to-int v12, v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, "% loaded."

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v13, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1280
    const-string v5, "incremental"

    invoke-static {v5}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v5

    .line 1282
    .local v5, "incrementalService":Landroid/os/IBinder;
    if-eqz v5, :cond_1f3

    .line 1283
    new-instance v12, Landroid/os/incremental/IncrementalManager;

    .line 1284
    invoke-static {v5}, Landroid/os/incremental/IIncrementalService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/incremental/IIncrementalService;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/os/incremental/IncrementalManager;-><init>(Landroid/os/incremental/IIncrementalService;)V

    .line 1285
    .local v12, "incrementalManager":Landroid/os/incremental/IncrementalManager;
    iget-object v13, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    move-object/from16 v19, v5

    .end local v5    # "incrementalService":Landroid/os/IBinder;
    .local v19, "incrementalService":Landroid/os/IBinder;
    invoke-virtual {v12, v0}, Landroid/os/incremental/IncrementalManager;->getMetrics(Ljava/lang/String;)Landroid/os/incremental/IncrementalMetrics;

    move-result-object v5

    invoke-static {v13, v5}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fputincrementalMetrics(Lcom/mediatek/server/anr/AnrManagerService;Landroid/os/incremental/IncrementalMetrics;)V

    goto :goto_1fb

    .line 1282
    .end local v12    # "incrementalManager":Landroid/os/incremental/IncrementalManager;
    .end local v19    # "incrementalService":Landroid/os/IBinder;
    .restart local v5    # "incrementalService":Landroid/os/IBinder;
    :cond_1f3
    move-object/from16 v19, v5

    .end local v5    # "incrementalService":Landroid/os/IBinder;
    .restart local v19    # "incrementalService":Landroid/os/IBinder;
    goto :goto_1fb

    .line 1275
    .end local v19    # "incrementalService":Landroid/os/IBinder;
    .end local v22    # "appPid":I
    .local v5, "appPid":I
    :cond_1f6
    move/from16 v22, v5

    .end local v5    # "appPid":I
    .restart local v22    # "appPid":I
    goto :goto_1fb

    .line 1267
    .end local v0    # "codePath":Ljava/lang/String;
    .end local v9    # "incrementalStatesInfo":Landroid/content/pm/IncrementalStatesInfo;
    .end local v22    # "appPid":I
    .restart local v5    # "appPid":I
    :cond_1f9
    move/from16 v22, v5

    .line 1291
    .end local v5    # "appPid":I
    .restart local v22    # "appPid":I
    :goto_1fb
    iget-object v0, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mInfo:Ljava/lang/StringBuilder;

    move-object v5, v0

    .line 1292
    .local v5, "info":Ljava/lang/StringBuilder;
    const/4 v9, 0x0

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1293
    const-string v0, "ANR in "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v12, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mProcessName:Ljava/lang/String;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1294
    iget-object v0, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mShortComponentName:Ljava/lang/String;

    if-eqz v0, :cond_222

    .line 1295
    const-string v0, " ("

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v12, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mShortComponentName:Ljava/lang/String;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, ")"

    .line 1296
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1298
    :cond_222
    const-string v0, ", time="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v12, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAnrTime:J

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1299
    const-string v0, "\n"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1300
    if-eqz v10, :cond_243

    .line 1301
    const-string v0, "Reason: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, "\n"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1303
    :cond_243
    iget v0, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mParentAppPid:I

    const/4 v12, -0x1

    if-eq v0, v12, :cond_25f

    iget v0, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mParentAppPid:I

    iget v12, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppPid:I

    if-eq v0, v12, :cond_25f

    .line 1305
    const-string v0, "Parent: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v12, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mParentShortComponentName:Ljava/lang/String;

    .line 1306
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, "\n"

    .line 1307
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1310
    :cond_25f
    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetincrementalMetrics(Lcom/mediatek/server/anr/AnrManagerService;)Landroid/os/incremental/IncrementalMetrics;

    move-result-object v0

    if-eqz v0, :cond_280

    .line 1312
    const-string v0, "Package is "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v12, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v12}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetloadingProgress(Lcom/mediatek/server/anr/AnrManagerService;)F

    move-result v12

    const/high16 v13, 0x42c80000    # 100.0f

    mul-float/2addr v12, v13

    float-to-int v12, v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, "% loaded.\n"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1321
    :cond_280
    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmService(Lcom/mediatek/server/anr/AnrManagerService;)Lcom/android/server/am/ActivityManagerService;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mActivityTaskManager:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v12, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v12}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetaInfo(Lcom/mediatek/server/anr/AnrManagerService;)Landroid/content/pm/ApplicationInfo;

    move-result-object v12

    invoke-virtual {v0, v12}, Lcom/android/server/wm/ActivityTaskManagerService;->getAnrController(Landroid/content/pm/ApplicationInfo;)Landroid/app/AnrController;

    move-result-object v0

    move-object v13, v0

    .line 1323
    .local v13, "anrController":Landroid/app/AnrController;
    if-eqz v13, :cond_2e0

    .line 1324
    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetaInfo(Lcom/mediatek/server/anr/AnrManagerService;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 1325
    .local v0, "packageName":Ljava/lang/String;
    iget-object v12, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v12}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetaInfo(Lcom/mediatek/server/anr/AnrManagerService;)Landroid/content/pm/ApplicationInfo;

    move-result-object v12

    iget v12, v12, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1326
    .local v12, "aInfo_uid":I
    iget-object v9, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    move/from16 v23, v6

    move/from16 v24, v7

    .end local v6    # "uid":I
    .end local v7    # "userId":I
    .local v23, "uid":I
    .local v24, "userId":I
    invoke-interface {v13, v0, v12}, Landroid/app/AnrController;->getAnrDelayMillis(Ljava/lang/String;I)J

    move-result-wide v6

    invoke-static {v9, v6, v7}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fputanrDialogDelayMs(Lcom/mediatek/server/anr/AnrManagerService;J)V

    .line 1329
    invoke-interface {v13, v0, v12}, Landroid/app/AnrController;->onAnrDelayStarted(Ljava/lang/String;I)V

    .line 1330
    const-string v6, "AnrManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ANR delay of "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    move-object/from16 v25, v8

    .end local v8    # "remotePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v25, "remotePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-static {v9}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetanrDialogDelayMs(Lcom/mediatek/server/anr/AnrManagerService;)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "ms started for "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2e6

    .line 1323
    .end local v0    # "packageName":Ljava/lang/String;
    .end local v12    # "aInfo_uid":I
    .end local v23    # "uid":I
    .end local v24    # "userId":I
    .end local v25    # "remotePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v6    # "uid":I
    .restart local v7    # "userId":I
    .restart local v8    # "remotePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_2e0
    move/from16 v23, v6

    move/from16 v24, v7

    move-object/from16 v25, v8

    .line 1333
    .end local v6    # "uid":I
    .end local v7    # "userId":I
    .end local v8    # "remotePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v23    # "uid":I
    .restart local v24    # "userId":I
    .restart local v25    # "remotePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :goto_2e6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v6, v0

    .line 1334
    .local v6, "report":Ljava/lang/StringBuilder;
    invoke-virtual/range {p6 .. p6}, Lcom/android/internal/os/anr/AnrLatencyTracker;->currentPsiStateCalled()V

    .line 1335
    invoke-static {}, Lcom/android/server/ResourcePressureUtil;->currentPsiState()Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    .line 1336
    .local v7, "currentPsiState":Ljava/lang/String;
    invoke-virtual/range {p6 .. p6}, Lcom/android/internal/os/anr/AnrLatencyTracker;->currentPsiStateReturned()V

    .line 1337
    invoke-static {}, Lcom/android/server/ResourcePressureUtil;->currentPsiState()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1338
    new-instance v0, Lcom/android/internal/os/ProcessCpuTracker;

    const/4 v8, 0x1

    invoke-direct {v0, v8}, Lcom/android/internal/os/ProcessCpuTracker;-><init>(Z)V

    move-object v9, v0

    .line 1340
    .local v9, "processStats":Lcom/android/internal/os/ProcessCpuTracker;
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->isDumpable(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;)Z

    move-result v0

    if-nez v0, :cond_30d

    .line 1341
    monitor-exit p1

    return-void

    .line 1345
    :cond_30d
    new-instance v0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager$$ExternalSyntheticLambda0;
    :try_end_30f
    .catchall {:try_start_160 .. :try_end_30f} :catchall_428

    move-object/from16 v12, p6

    move-object/from16 v8, p7

    :try_start_313
    invoke-direct {v0, v12, v4, v3, v8}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/os/anr/AnrLatencyTracker;ZZLcom/android/server/am/ProcessRecord;)V

    .line 1346
    move-object/from16 v3, p5

    invoke-interface {v3, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    move-object v12, v0

    .line 1378
    .local v12, "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    move-object/from16 v26, v13

    .end local v13    # "anrController":Landroid/app/AnrController;
    .local v26, "anrController":Landroid/app/AnrController;
    move-object v13, v0

    .line 1381
    .local v13, "tracesFileException":Ljava/io/StringWriter;
    const-string v0, "AnrManager"

    const-string v3, "dumpStackTraces begin!"

    invoke-static {v0, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1382
    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    .line 1383
    const/4 v3, 0x0

    if-eqz v4, :cond_334

    move-object/from16 v18, v3

    goto :goto_336

    :cond_334
    move-object/from16 v18, v9

    .line 1384
    :goto_336
    if-eqz v4, :cond_339

    goto :goto_33a

    :cond_339
    move-object v3, v14

    :goto_33a
    iget-object v4, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v4}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetfirstPidEndOffset(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v4

    .line 1382
    move-object/from16 v28, v7

    move-object/from16 v27, v9

    const/4 v7, 0x0

    .end local v7    # "currentPsiState":Ljava/lang/String;
    .end local v9    # "processStats":Lcom/android/internal/os/ProcessCpuTracker;
    .local v27, "processStats":Lcom/android/internal/os/ProcessCpuTracker;
    .local v28, "currentPsiState":Ljava/lang/String;
    move-object v9, v15

    move-object/from16 v29, v10

    .end local v10    # "annotation":Ljava/lang/String;
    .local v29, "annotation":Ljava/lang/String;
    move-object/from16 v10, v18

    move-object/from16 v30, v11

    .end local v11    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .local v30, "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    move-object v11, v3

    move-object v3, v14

    .end local v14    # "lastPids":Landroid/util/SparseBooleanArray;
    .local v3, "lastPids":Landroid/util/SparseBooleanArray;
    move-object v14, v4

    move-object v4, v15

    .end local v15    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v4, "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    move-object/from16 v15, v29

    move-object/from16 v16, p4

    move-object/from16 v17, p9

    move-object/from16 v18, p5

    move-object/from16 v19, p10

    move-object/from16 v20, p6

    invoke-static/range {v9 .. v20}, Lcom/android/server/am/StackTracesDumpHelper;->dumpStackTraces(Ljava/util/ArrayList;Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Ljava/util/concurrent/Future;Ljava/io/StringWriter;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Future;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/io/File;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fputmTracesFile(Lcom/mediatek/server/anr/AnrManagerService;Ljava/io/File;)V

    .line 1387
    const-string v0, "AnrManager"

    const-string v9, "dumpStackTraces end!"

    invoke-static {v0, v9}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1389
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->isDumpable(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;)Z

    move-result v0

    if-nez v0, :cond_372

    .line 1390
    monitor-exit p1

    return-void

    .line 1393
    :cond_372
    const/4 v9, 0x0

    .line 1394
    .local v9, "cpuInfo":Ljava/lang/String;
    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmProcessCpuTrackerField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;

    move-result-object v0

    iget-object v10, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v10}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmService(Lcom/mediatek/server/anr/AnrManagerService;)Lcom/android/server/am/ActivityManagerService;

    move-result-object v10

    iget-object v10, v10, Lcom/android/server/am/ActivityManagerService;->mAppProfiler:Lcom/android/server/am/AppProfiler;

    .line 1395
    invoke-virtual {v0, v10}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/os/ProcessCpuTracker;

    move-object v10, v0

    .line 1396
    .local v10, "mProcessCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    monitor-enter v10
    :try_end_389
    .catchall {:try_start_313 .. :try_end_389} :catchall_42d

    .line 1397
    :try_start_389
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-virtual {v11}, Lcom/mediatek/server/anr/AnrManagerService;->getAndroidTime()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v14, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAnrTime:J

    .line 1398
    invoke-virtual {v10, v14, v15}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentState(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 1399
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mCpuInfo:Ljava/lang/String;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mCpuInfo:Ljava/lang/String;

    .line 1400
    monitor-exit v10
    :try_end_3bd
    .catchall {:try_start_389 .. :try_end_3bd} :catchall_421

    .line 1402
    :try_start_3bd
    invoke-interface/range {p8 .. p8}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_3c0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3bd .. :try_end_3c0} :catch_3cc
    .catch Ljava/lang/InterruptedException; {:try_start_3bd .. :try_end_3c0} :catch_3c1
    .catchall {:try_start_3bd .. :try_end_3c0} :catchall_42d

    .line 1407
    goto :goto_3db

    .line 1405
    :catch_3c1
    move-exception v0

    move-object v11, v0

    move-object v0, v11

    .line 1406
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_3c4
    const-string v11, "AnrManager"

    const-string v14, "Interrupted while updating the CPU stats"

    invoke-static {v11, v14, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3db

    .line 1403
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catch_3cc
    move-exception v0

    move-object v11, v0

    move-object v0, v11

    .line 1404
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    const-string v11, "AnrManager"

    const-string v14, "Failed to update the CPU stats"

    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v15

    invoke-static {v11, v14, v15}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1407
    nop

    .line 1408
    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    :goto_3db
    iget-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v0}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmUpdateCpuStatsNow(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v11, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v11}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmService(Lcom/mediatek/server/anr/AnrManagerService;)Lcom/android/server/am/ActivityManagerService;

    move-result-object v11

    new-array v7, v7, [Ljava/lang/Object;

    invoke-virtual {v0, v11, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1409
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1410
    invoke-virtual/range {v27 .. v27}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentLoad()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1411
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1412
    invoke-virtual {v13}, Ljava/io/StringWriter;->getBuffer()Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/StringBuffer;)Ljava/lang/StringBuilder;

    .line 1413
    iget-wide v14, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAnrTime:J

    move-object/from16 v7, v27

    .end local v27    # "processStats":Lcom/android/internal/os/ProcessCpuTracker;
    .local v7, "processStats":Lcom/android/internal/os/ProcessCpuTracker;
    invoke-virtual {v7, v14, v15}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentState(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1415
    const-string v0, "AnrManager"

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1417
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->isDumpable(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;)Z

    move-result v0

    if-nez v0, :cond_41c

    .line 1418
    monitor-exit p1

    return-void

    .line 1421
    :cond_41c
    const/4 v11, 0x1

    iput-boolean v11, v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mIsCompleted:Z

    .line 1422
    .end local v3    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v4    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v5    # "info":Ljava/lang/StringBuilder;
    .end local v6    # "report":Ljava/lang/StringBuilder;
    .end local v7    # "processStats":Lcom/android/internal/os/ProcessCpuTracker;
    .end local v9    # "cpuInfo":Ljava/lang/String;
    .end local v10    # "mProcessCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .end local v12    # "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .end local v13    # "tracesFileException":Ljava/io/StringWriter;
    .end local v21    # "parentAppPid":I
    .end local v22    # "appPid":I
    .end local v23    # "uid":I
    .end local v24    # "userId":I
    .end local v25    # "remotePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v26    # "anrController":Landroid/app/AnrController;
    .end local v28    # "currentPsiState":Ljava/lang/String;
    .end local v29    # "annotation":Ljava/lang/String;
    .end local v30    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    monitor-exit p1
    :try_end_420
    .catchall {:try_start_3c4 .. :try_end_420} :catchall_42d

    .line 1423
    return-void

    .line 1400
    .restart local v3    # "lastPids":Landroid/util/SparseBooleanArray;
    .restart local v4    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v5    # "info":Ljava/lang/StringBuilder;
    .restart local v6    # "report":Ljava/lang/StringBuilder;
    .restart local v9    # "cpuInfo":Ljava/lang/String;
    .restart local v10    # "mProcessCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .restart local v12    # "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .restart local v13    # "tracesFileException":Ljava/io/StringWriter;
    .restart local v21    # "parentAppPid":I
    .restart local v22    # "appPid":I
    .restart local v23    # "uid":I
    .restart local v24    # "userId":I
    .restart local v25    # "remotePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v26    # "anrController":Landroid/app/AnrController;
    .restart local v27    # "processStats":Lcom/android/internal/os/ProcessCpuTracker;
    .restart local v28    # "currentPsiState":Ljava/lang/String;
    .restart local v29    # "annotation":Ljava/lang/String;
    .restart local v30    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    :catchall_421
    move-exception v0

    move-object/from16 v7, v27

    .end local v27    # "processStats":Lcom/android/internal/os/ProcessCpuTracker;
    .restart local v7    # "processStats":Lcom/android/internal/os/ProcessCpuTracker;
    :goto_424
    :try_start_424
    monitor-exit v10
    :try_end_425
    .catchall {:try_start_424 .. :try_end_425} :catchall_426

    .end local p0    # "this":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;
    .end local p1    # "dumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .end local p2    # "onlyDumpSelf":Z
    .end local p3    # "isSilentANR":Z
    .end local p4    # "criticalEventLog":Ljava/lang/String;
    .end local p5    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .end local p6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local p7    # "mApp":Lcom/android/server/am/ProcessRecord;
    .end local p8    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .end local p9    # "memoryHeaders":Ljava/lang/String;
    .end local p10    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    :try_start_425
    throw v0

    .restart local p0    # "this":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;
    .restart local p1    # "dumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .restart local p2    # "onlyDumpSelf":Z
    .restart local p3    # "isSilentANR":Z
    .restart local p4    # "criticalEventLog":Ljava/lang/String;
    .restart local p5    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .restart local p6    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local p7    # "mApp":Lcom/android/server/am/ProcessRecord;
    .restart local p8    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .restart local p9    # "memoryHeaders":Ljava/lang/String;
    .restart local p10    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    :catchall_426
    move-exception v0

    goto :goto_424

    .line 1422
    .end local v3    # "lastPids":Landroid/util/SparseBooleanArray;
    .end local v4    # "firstPids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v5    # "info":Ljava/lang/StringBuilder;
    .end local v6    # "report":Ljava/lang/StringBuilder;
    .end local v7    # "processStats":Lcom/android/internal/os/ProcessCpuTracker;
    .end local v9    # "cpuInfo":Ljava/lang/String;
    .end local v10    # "mProcessCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .end local v12    # "nativePidsFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/util/ArrayList<Ljava/lang/Integer;>;>;"
    .end local v13    # "tracesFileException":Ljava/io/StringWriter;
    .end local v21    # "parentAppPid":I
    .end local v22    # "appPid":I
    .end local v23    # "uid":I
    .end local v24    # "userId":I
    .end local v25    # "remotePids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v26    # "anrController":Landroid/app/AnrController;
    .end local v28    # "currentPsiState":Ljava/lang/String;
    .end local v29    # "annotation":Ljava/lang/String;
    .end local v30    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    :catchall_428
    move-exception v0

    move-object/from16 v8, p7

    :goto_42b
    monitor-exit p1
    :try_end_42c
    .catchall {:try_start_425 .. :try_end_42c} :catchall_42d

    throw v0

    :catchall_42d
    move-exception v0

    goto :goto_42b
.end method

.method public removeDumpRecord(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;)V
    .registers 5
    .param p1, "dumpRecord"    # Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;

    .line 1113
    if-eqz p1, :cond_1e

    iget v0, p1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppPid:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    goto :goto_1e

    .line 1117
    :cond_8
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    monitor-enter v0

    .line 1118
    :try_start_b
    iget-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    iget v2, p1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppPid:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;

    .line 1119
    monitor-exit v0

    .line 1120
    return-void

    .line 1119
    :catchall_1b
    move-exception v1

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_b .. :try_end_1d} :catchall_1b

    throw v1

    .line 1114
    :cond_1e
    :goto_1e
    return-void
.end method

.method public startAsyncDump(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;Z)V
    .registers 11
    .param p1, "dumpRecord"    # Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .param p2, "isSilentANR"    # Z

    .line 1123
    const-string v0, "AnrManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startAsyncDump: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", isSilentANR = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1124
    if-eqz p1, :cond_6f

    iget v0, p1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppPid:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2a

    goto :goto_6f

    .line 1128
    :cond_2a
    iget v0, p1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mAppPid:I

    .line 1129
    .local v0, "appPid":I
    iget-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    monitor-enter v1

    .line 1130
    :try_start_2f
    iget-object v2, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 1131
    monitor-exit v1

    return-void

    .line 1134
    :cond_3d
    iget-object v2, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1136
    iget-object v2, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v2}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmAnrHandler(Lcom/mediatek/server/anr/AnrManagerService;)Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

    move-result-object v2

    const/16 v3, 0x3eb

    invoke-virtual {v2, v3, p1}, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 1138
    .local v2, "msg":Landroid/os/Message;
    if-eqz p2, :cond_56

    const/4 v3, 0x1

    goto :goto_57

    :cond_56
    const/4 v3, 0x0

    :goto_57
    iput v3, v2, Landroid/os/Message;->arg1:I

    .line 1139
    iget-object v3, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-static {v3}, Lcom/mediatek/server/anr/AnrManagerService;->-$$Nest$fgetmAnrHandler(Lcom/mediatek/server/anr/AnrManagerService;)Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

    move-result-object v3

    .line 1140
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x1f4

    add-long/2addr v4, v6

    .line 1139
    invoke-virtual {v3, v2, v4, v5}, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 1141
    nop

    .end local v2    # "msg":Landroid/os/Message;
    monitor-exit v1

    .line 1142
    return-void

    .line 1141
    :catchall_6c
    move-exception v2

    monitor-exit v1
    :try_end_6e
    .catchall {:try_start_2f .. :try_end_6e} :catchall_6c

    throw v2

    .line 1125
    .end local v0    # "appPid":I
    :cond_6f
    :goto_6f
    return-void
.end method
