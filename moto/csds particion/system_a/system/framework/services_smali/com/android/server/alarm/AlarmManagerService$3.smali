.class Lcom/android/server/alarm/AlarmManagerService$3;
.super Lcom/android/internal/app/IAppOpsCallback$Stub;
.source "AlarmManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/alarm/AlarmManagerService;->onBootPhase(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/alarm/AlarmManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/alarm/AlarmManagerService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/alarm/AlarmManagerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2032
    iput-object p1, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-direct {p0}, Lcom/android/internal/app/IAppOpsCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public opChanged(IILjava/lang/String;Ljava/lang/String;)V
    .registers 15
    .param p1, "op"    # I
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "persistentDeviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2036
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 2037
    .local v0, "userId":I
    const/16 v1, 0x6b

    if-ne p1, v1, :cond_c8

    .line 2038
    invoke-static {p3, v0}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$smisExactAlarmChangeEnabled(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_10

    goto/16 :goto_c8

    .line 2041
    :cond_10
    iget-object v2, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-virtual {v2, p3, p2}, Lcom/android/server/alarm/AlarmManagerService;->hasUseExactAlarmInternal(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2042
    return-void

    .line 2044
    :cond_19
    iget-object v2, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v2, v2, Lcom/android/server/alarm/AlarmManagerService;->mExactAlarmCandidates:Ljava/util/Set;

    invoke-static {p2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    .line 2046
    return-void

    .line 2049
    :cond_2c
    iget-object v2, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v2, v2, Lcom/android/server/alarm/AlarmManagerService;->mAppOps:Landroid/app/AppOpsManager;

    invoke-virtual {v2, v1, p2, p3}, Landroid/app/AppOpsManager;->checkOpNoThrow(IILjava/lang/String;)I

    move-result v2

    .line 2053
    .local v2, "newMode":I
    iget-object v3, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v3, v3, Lcom/android/server/alarm/AlarmManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 2054
    :try_start_39
    iget-object v4, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v4, v4, Lcom/android/server/alarm/AlarmManagerService;->mLastOpScheduleExactAlarm:Landroid/util/SparseIntArray;

    invoke-virtual {v4, p2}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v4

    .line 2055
    .local v4, "index":I
    if-gez v4, :cond_52

    .line 2056
    invoke-static {v1}, Landroid/app/AppOpsManager;->opToDefaultMode(I)I

    move-result v1

    .line 2058
    .local v1, "oldMode":I
    iget-object v5, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v5, v5, Lcom/android/server/alarm/AlarmManagerService;->mLastOpScheduleExactAlarm:Landroid/util/SparseIntArray;

    invoke-virtual {v5, p2, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_61

    .line 2063
    .end local v1    # "oldMode":I
    .end local v4    # "index":I
    :catchall_4f
    move-exception v1

    goto/16 :goto_c6

    .line 2060
    .restart local v4    # "index":I
    :cond_52
    iget-object v1, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v1, v1, Lcom/android/server/alarm/AlarmManagerService;->mLastOpScheduleExactAlarm:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v4}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    .line 2061
    .restart local v1    # "oldMode":I
    iget-object v5, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v5, v5, Lcom/android/server/alarm/AlarmManagerService;->mLastOpScheduleExactAlarm:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v4, v2}, Landroid/util/SparseIntArray;->setValueAt(II)V

    .line 2063
    .end local v4    # "index":I
    :goto_61
    monitor-exit v3
    :try_end_62
    .catchall {:try_start_39 .. :try_end_62} :catchall_4f

    .line 2064
    if-ne v1, v2, :cond_65

    .line 2065
    return-void

    .line 2067
    :cond_65
    iget-object v3, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    .line 2068
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    .line 2067
    invoke-static {v3, p3, v4}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$misScheduleExactAlarmDeniedByDefault(Lcom/android/server/alarm/AlarmManagerService;Ljava/lang/String;I)Z

    move-result v3

    .line 2073
    .local v3, "deniedByDefault":Z
    const/4 v4, 0x3

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v3, :cond_9a

    .line 2074
    iget-object v7, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-virtual {v7}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "android.permission.SCHEDULE_EXACT_ALARM"

    const/4 v9, -0x1

    invoke-virtual {v7, v8, v9, p2}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v7

    if-nez v7, :cond_85

    move v7, v5

    goto :goto_86

    :cond_85
    move v7, v6

    .line 2077
    .local v7, "permissionState":Z
    :goto_86
    if-ne v1, v4, :cond_8a

    .line 2078
    move v8, v7

    goto :goto_8f

    .line 2079
    :cond_8a
    if-nez v1, :cond_8e

    move v8, v5

    goto :goto_8f

    :cond_8e
    move v8, v6

    :goto_8f
    nop

    .line 2080
    .local v8, "hadPermission":Z
    if-ne v2, v4, :cond_94

    .line 2081
    move v5, v7

    goto :goto_98

    .line 2082
    :cond_94
    if-nez v2, :cond_97

    goto :goto_98

    :cond_97
    move v5, v6

    :goto_98
    move v4, v5

    .line 2083
    .end local v7    # "permissionState":Z
    .local v4, "hasPermission":Z
    goto :goto_aa

    .line 2084
    .end local v4    # "hasPermission":Z
    .end local v8    # "hadPermission":Z
    :cond_9a
    if-eq v1, v4, :cond_9e

    if-nez v1, :cond_9f

    :cond_9e
    goto :goto_a1

    :cond_9f
    move v7, v6

    goto :goto_a2

    :goto_a1
    move v7, v5

    :goto_a2
    move v8, v7

    .line 2086
    .restart local v8    # "hadPermission":Z
    if-eq v2, v4, :cond_a7

    if-nez v2, :cond_a8

    :cond_a7
    goto :goto_a9

    :cond_a8
    move v5, v6

    :goto_a9
    move v4, v5

    .line 2090
    .restart local v4    # "hasPermission":Z
    :goto_aa
    if-eqz v8, :cond_bc

    if-nez v4, :cond_bc

    .line 2091
    iget-object v5, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v5, v5, Lcom/android/server/alarm/AlarmManagerService;->mHandler:Lcom/android/server/alarm/AlarmManagerService$AlarmHandler;

    const/16 v7, 0x8

    invoke-virtual {v5, v7, p2, v6, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    .line 2092
    invoke-virtual {v5}, Landroid/os/Message;->sendToTarget()V

    goto :goto_c5

    .line 2093
    :cond_bc
    if-nez v8, :cond_c5

    if-eqz v4, :cond_c5

    .line 2094
    iget-object v5, p0, Lcom/android/server/alarm/AlarmManagerService$3;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-static {v5, p3, v0}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$msendScheduleExactAlarmPermissionStateChangedBroadcast(Lcom/android/server/alarm/AlarmManagerService;Ljava/lang/String;I)V

    .line 2097
    :cond_c5
    :goto_c5
    return-void

    .line 2063
    .end local v1    # "oldMode":I
    .end local v3    # "deniedByDefault":Z
    .end local v4    # "hasPermission":Z
    .end local v8    # "hadPermission":Z
    :goto_c6
    :try_start_c6
    monitor-exit v3
    :try_end_c7
    .catchall {:try_start_c6 .. :try_end_c7} :catchall_4f

    throw v1

    .line 2039
    .end local v2    # "newMode":I
    :cond_c8
    :goto_c8
    return-void
.end method
