.class Lcom/android/server/cpu/CpuMonitorService$1;
.super Lcom/android/server/cpu/CpuMonitorInternal;
.source "CpuMonitorService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/cpu/CpuMonitorService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/cpu/CpuMonitorService;


# direct methods
.method constructor <init>(Lcom/android/server/cpu/CpuMonitorService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/cpu/CpuMonitorService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 105
    iput-object p1, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-direct {p0}, Lcom/android/server/cpu/CpuMonitorInternal;-><init>()V

    return-void
.end method


# virtual methods
.method public addCpuAvailabilityCallback(Ljava/util/concurrent/Executor;Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;)V
    .registers 11
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "config"    # Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;
    .param p3, "callback"    # Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;

    .line 109
    const-string v0, "Callback must be non-null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 110
    const-string v0, "Config must be non-null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 112
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-static {v0}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$fgetmLock(Lcom/android/server/cpu/CpuMonitorService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 115
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_12
    :try_start_12
    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-static {v2}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$fgetmAvailabilityCallbackInfosByCallbacksByCpuset(Lcom/android/server/cpu/CpuMonitorService;)Landroid/util/SparseArrayMap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/SparseArrayMap;->numMaps()I

    move-result v2

    if-ge v1, v2, :cond_47

    .line 116
    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-static {v2}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$fgetmAvailabilityCallbackInfosByCallbacksByCpuset(Lcom/android/server/cpu/CpuMonitorService;)Landroid/util/SparseArrayMap;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/SparseArrayMap;->keyAt(I)I

    move-result v2

    .line 117
    .local v2, "cpuset":I
    iget-object v3, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-static {v3}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$fgetmAvailabilityCallbackInfosByCallbacksByCpuset(Lcom/android/server/cpu/CpuMonitorService;)Landroid/util/SparseArrayMap;

    move-result-object v3

    invoke-virtual {v3, v2, p3}, Landroid/util/SparseArrayMap;->delete(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;

    .line 119
    .local v3, "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    if-eqz v3, :cond_44

    .line 120
    sget-object v4, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v5, "Overwriting the existing %s"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_44

    .line 124
    .end local v1    # "i":I
    .end local v2    # "cpuset":I
    .end local v3    # "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    :catchall_42
    move-exception v1

    goto :goto_64

    .line 115
    .restart local v1    # "i":I
    .restart local v3    # "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    :cond_44
    :goto_44
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .end local v3    # "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    :cond_47
    nop

    .line 123
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-static {v1, p2, p3, p1}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$mnewCallbackInfoLocked(Lcom/android/server/cpu/CpuMonitorService;Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;Ljava/util/concurrent/Executor;)Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;

    move-result-object v1

    .line 124
    .local v1, "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_12 .. :try_end_4f} :catchall_42

    .line 125
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-static {v0, v1}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$masyncNotifyMonitoringIntervalChangeToClient(Lcom/android/server/cpu/CpuMonitorService;Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V

    .line 126
    sget-boolean v0, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v0, :cond_63

    .line 127
    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v2, "Successfully added %s"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 129
    :cond_63
    return-void

    .line 124
    .end local v1    # "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    :goto_64
    :try_start_64
    monitor-exit v0
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_42

    throw v1
.end method

.method public removeCpuAvailabilityCallback(Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;)V
    .registers 9
    .param p1, "callback"    # Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;

    .line 133
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-static {v0}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$fgetmLock(Lcom/android/server/cpu/CpuMonitorService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 134
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    :try_start_8
    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-static {v2}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$fgetmAvailabilityCallbackInfosByCallbacksByCpuset(Lcom/android/server/cpu/CpuMonitorService;)Landroid/util/SparseArrayMap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/SparseArrayMap;->numMaps()I

    move-result v2

    if-ge v1, v2, :cond_49

    .line 135
    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-static {v2}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$fgetmAvailabilityCallbackInfosByCallbacksByCpuset(Lcom/android/server/cpu/CpuMonitorService;)Landroid/util/SparseArrayMap;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/SparseArrayMap;->keyAt(I)I

    move-result v2

    .line 136
    .local v2, "cpuset":I
    iget-object v3, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-static {v3}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$fgetmAvailabilityCallbackInfosByCallbacksByCpuset(Lcom/android/server/cpu/CpuMonitorService;)Landroid/util/SparseArrayMap;

    move-result-object v3

    .line 137
    invoke-virtual {v3, v2, p1}, Landroid/util/SparseArrayMap;->delete(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;

    .line 138
    .local v3, "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    if-eqz v3, :cond_45

    .line 139
    sget-boolean v4, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v4, :cond_3e

    .line 140
    sget-object v4, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v5, "Successfully removed %s"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3e

    .line 148
    .end local v1    # "i":I
    .end local v2    # "cpuset":I
    .end local v3    # "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    :catchall_3c
    move-exception v1

    goto :goto_53

    .line 142
    .restart local v1    # "i":I
    .restart local v2    # "cpuset":I
    .restart local v3    # "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    :cond_3e
    :goto_3e
    iget-object v4, p0, Lcom/android/server/cpu/CpuMonitorService$1;->this$0:Lcom/android/server/cpu/CpuMonitorService;

    invoke-static {v4}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$mcheckAndStopMonitoringLocked(Lcom/android/server/cpu/CpuMonitorService;)V

    .line 143
    monitor-exit v0

    return-void

    .line 138
    :cond_45
    nop

    .line 134
    .end local v2    # "cpuset":I
    .end local v3    # "callbackInfo":Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_49
    nop

    .line 146
    .end local v1    # "i":I
    sget-object v1, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v2, "CpuAvailabilityCallback was not previously added. Ignoring the remove request"

    invoke-static {v1, v2}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    monitor-exit v0

    .line 149
    return-void

    .line 148
    :goto_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_8 .. :try_end_54} :catchall_3c

    throw v1
.end method
