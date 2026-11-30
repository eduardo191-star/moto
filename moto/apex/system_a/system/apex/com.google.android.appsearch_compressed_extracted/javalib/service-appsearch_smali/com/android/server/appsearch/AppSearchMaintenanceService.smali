.class public Lcom/android/server/appsearch/AppSearchMaintenanceService;
.super Landroid/app/job/JobService;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final synthetic $r8$clinit:I

.field private static final EXECUTOR:Ljava/util/concurrent/Executor;


# instance fields
.field private final mSignalsLocked:Landroid/util/SparseArray;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sput-object v0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->EXECUTOR:Ljava/util/concurrent/Executor;

    .line 6
    .line 7
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/SparseArray;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 10
    .line 11
    return-void
.end method

.method public static cancelFullyPersistJobIfScheduled(Landroid/content/Context;I)V
    .registers 4

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    const v0, 0x1b7de30d

    .line 5
    .line 6
    .line 7
    add-int/2addr v0, p1

    .line 8
    const-class v1, Landroid/app/job/JobScheduler;

    .line 9
    .line 10
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Landroid/app/job/JobScheduler;

    .line 15
    .line 16
    invoke-virtual {p0, v0}, Landroid/app/job/JobScheduler;->getPendingJob(I)Landroid/app/job/JobInfo;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    if-eqz v1, :cond_37

    .line 21
    .line 22
    invoke-virtual {p0, v0}, Landroid/app/job/JobScheduler;->cancel(I)V

    .line 23
    .line 24
    .line 25
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 26
    .line 27
    if-eqz p0, :cond_37

    .line 28
    .line 29
    new-instance p0, Ljava/lang/StringBuilder;

    .line 30
    .line 31
    const-string v1, "Canceled job "

    .line 32
    .line 33
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    const-string v0, " for user "

    .line 40
    .line 41
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    const-string p1, "AppSearchMaintenanceSer"

    .line 52
    .line 53
    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    :cond_37
    return-void
.end method

.method static scheduleFullyPersistJob(Landroid/content/Context;IJ)V
    .registers 9

    .line 1
    const-class v0, Landroid/app/job/JobScheduler;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroid/app/job/JobScheduler;

    .line 8
    .line 9
    new-instance v1, Landroid/os/PersistableBundle;

    .line 10
    .line 11
    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    .line 12
    .line 13
    .line 14
    const-string v2, "user_id"

    .line 15
    .line 16
    invoke-virtual {v1, v2, p1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    new-instance v2, Landroid/app/job/JobInfo$Builder;

    .line 20
    .line 21
    const v3, 0x1b7de30d

    .line 22
    .line 23
    .line 24
    add-int/2addr p1, v3

    .line 25
    new-instance v3, Landroid/content/ComponentName;

    .line 26
    .line 27
    const-class v4, Lcom/android/server/appsearch/AppSearchMaintenanceService;

    .line 28
    .line 29
    invoke-direct {v3, p0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 30
    .line 31
    .line 32
    invoke-direct {v2, p1, v3}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v2, p2, p3}, Landroid/app/job/JobInfo$Builder;->setPeriodic(J)Landroid/app/job/JobInfo$Builder;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {p0, v1}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    const/4 p1, 0x1

    .line 44
    invoke-virtual {p0, p1}, Landroid/app/job/JobInfo$Builder;->setPersisted(Z)Landroid/app/job/JobInfo$Builder;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    invoke-virtual {p0, p1}, Landroid/app/job/JobInfo$Builder;->setRequiresBatteryNotLow(Z)Landroid/app/job/JobInfo$Builder;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    invoke-virtual {p0, p1}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    invoke-virtual {p0, p1}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    invoke-virtual {p0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-virtual {v0, p0}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    .line 65
    .line 66
    .line 67
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 68
    .line 69
    if-eqz p0, :cond_4d

    .line 70
    .line 71
    const-string p0, "AppSearchMaintenanceSer"

    .line 72
    .line 73
    const-string p1, "Scheduling the daily AppSearch full persist job"

    .line 74
    .line 75
    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    .line 77
    .line 78
    :cond_4d
    return-void
.end method


# virtual methods
.method protected doFullyPersistJobForUser(Landroid/content/Context;Landroid/app/job/JobParameters;ILandroid/os/CancellationSignal;)Z
    .registers 16

    .line 1
    const/4 v1, 0x1

    .line 2
    const/4 v2, 0x0

    .line 3
    :try_start_2
    const-class v0, Lcom/android/server/appsearch/AppSearchManagerService$LocalService;

    .line 4
    .line 5
    invoke-static {v0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Lcom/android/server/appsearch/AppSearchManagerService$LocalService;

    .line 10
    .line 11
    if-nez v0, :cond_34

    .line 12
    .line 13
    const-string v0, "AppSearchMaintenanceSer"

    .line 14
    .line 15
    const-string v3, "Background job failed to trigger Full persist because AppSearchManagerService.LocalService is not available."

    .line 16
    .line 17
    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    invoke-static {p1, p3}, Lcom/android/server/appsearch/AppSearchMaintenanceService;->cancelFullyPersistJobIfScheduled(Landroid/content/Context;I)V
    :try_end_16
    .catchall {:try_start_2 .. :try_end_16} :catchall_31

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0, p2, v2}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 24
    .line 25
    .line 26
    iget-object p1, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    iget-object p2, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 30
    .line 31
    invoke-virtual {p2, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p2

    .line 35
    if-ne p4, p2, :cond_2d

    .line 36
    .line 37
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 38
    .line 39
    invoke-virtual {p0, p3}, Landroid/util/SparseArray;->remove(I)V

    .line 40
    .line 41
    .line 42
    goto :goto_2d

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    move-object p0, v0

    .line 45
    goto :goto_2f

    .line 46
    :cond_2d
    :goto_2d
    monitor-exit p1

    .line 47
    return v2

    .line 48
    :goto_2f
    monitor-exit p1
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_2a

    .line 49
    throw p0

    .line 50
    :catchall_31
    move-exception v0

    .line 51
    move-object p1, v0

    .line 52
    goto :goto_68

    .line 53
    :cond_34
    :try_start_34
    invoke-static {p3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 54
    .line 55
    .line 56
    move-result-object v6

    .line 57
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$LocalService;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 58
    .line 59
    sget-object v7, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->FULL:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 60
    .line 61
    invoke-static {v3}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    check-cast p1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 66
    .line 67
    invoke-virtual {p1}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedPersistDelayMillis()J

    .line 68
    .line 69
    .line 70
    move-result-wide v8

    .line 71
    const/4 v10, 0x1

    .line 72
    const/4 v4, 0x0

    .line 73
    const/16 v5, 0x2a

    .line 74
    .line 75
    invoke-static/range {v3 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mmaybeSchedulePersistToDisk(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V
    :try_end_4d
    .catchall {:try_start_34 .. :try_end_4d} :catchall_31

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0, p2, v2}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 79
    .line 80
    .line 81
    iget-object p1, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 82
    .line 83
    monitor-enter p1

    .line 84
    :try_start_53
    iget-object p2, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 85
    .line 86
    invoke-virtual {p2, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object p2

    .line 90
    if-ne p4, p2, :cond_64

    .line 91
    .line 92
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 93
    .line 94
    invoke-virtual {p0, p3}, Landroid/util/SparseArray;->remove(I)V

    .line 95
    .line 96
    .line 97
    goto :goto_64

    .line 98
    :catchall_61
    move-exception v0

    .line 99
    move-object p0, v0

    .line 100
    goto :goto_66

    .line 101
    :cond_64
    :goto_64
    monitor-exit p1

    .line 102
    return v1

    .line 103
    :goto_66
    monitor-exit p1
    :try_end_67
    .catchall {:try_start_53 .. :try_end_67} :catchall_61

    .line 104
    throw p0

    .line 105
    :goto_68
    :try_start_68
    const-string v0, "AppSearchMaintenanceSer"

    .line 106
    .line 107
    const-string v3, "Run Daily optimize job failed."

    .line 108
    .line 109
    invoke-static {v0, v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 110
    .line 111
    .line 112
    invoke-virtual {p0, p2, v1}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V
    :try_end_72
    .catchall {:try_start_68 .. :try_end_72} :catchall_8d

    .line 113
    .line 114
    .line 115
    invoke-virtual {p0, p2, v2}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 116
    .line 117
    .line 118
    iget-object p1, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 119
    .line 120
    monitor-enter p1

    .line 121
    :try_start_78
    iget-object p2, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 122
    .line 123
    invoke-virtual {p2, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object p2

    .line 127
    if-ne p4, p2, :cond_89

    .line 128
    .line 129
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 130
    .line 131
    invoke-virtual {p0, p3}, Landroid/util/SparseArray;->remove(I)V

    .line 132
    .line 133
    .line 134
    goto :goto_89

    .line 135
    :catchall_86
    move-exception v0

    .line 136
    move-object p0, v0

    .line 137
    goto :goto_8b

    .line 138
    :cond_89
    :goto_89
    monitor-exit p1

    .line 139
    return v2

    .line 140
    :goto_8b
    monitor-exit p1
    :try_end_8c
    .catchall {:try_start_78 .. :try_end_8c} :catchall_86

    .line 141
    throw p0

    .line 142
    :catchall_8d
    move-exception v0

    .line 143
    move-object p1, v0

    .line 144
    invoke-virtual {p0, p2, v2}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 145
    .line 146
    .line 147
    iget-object p2, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 148
    .line 149
    monitor-enter p2

    .line 150
    :try_start_95
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 151
    .line 152
    invoke-virtual {v0, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object v0

    .line 156
    if-ne p4, v0, :cond_a6

    .line 157
    .line 158
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 159
    .line 160
    invoke-virtual {p0, p3}, Landroid/util/SparseArray;->remove(I)V

    .line 161
    .line 162
    .line 163
    goto :goto_a6

    .line 164
    :catchall_a3
    move-exception v0

    .line 165
    move-object p0, v0

    .line 166
    goto :goto_a8

    .line 167
    :cond_a6
    :goto_a6
    monitor-exit p2
    :try_end_a7
    .catchall {:try_start_95 .. :try_end_a7} :catchall_a3

    .line 168
    throw p1

    .line 169
    :goto_a8
    :try_start_a8
    monitor-exit p2
    :try_end_a9
    .catchall {:try_start_a8 .. :try_end_a9} :catchall_a3

    .line 170
    throw p0
.end method

.method public final onStartJob(Landroid/app/job/JobParameters;)Z
    .registers 9

    .line 1
    const-string v0, "Old maintenance job still running for user "

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    :try_start_3
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    const-string v3, "user_id"

    .line 9
    .line 10
    const/4 v4, -0x1

    .line 11
    invoke-virtual {v2, v3, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-ne v2, v4, :cond_11

    .line 16
    .line 17
    return v1

    .line 18
    :cond_11
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 19
    .line 20
    monitor-enter v3
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_14} :catch_57

    .line 21
    :try_start_14
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 22
    .line 23
    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    check-cast v4, Landroid/os/CancellationSignal;

    .line 28
    .line 29
    if-eqz v4, :cond_35

    .line 30
    .line 31
    const-string v5, "AppSearchMaintenanceSer"

    .line 32
    .line 33
    new-instance v6, Ljava/lang/StringBuilder;

    .line 34
    .line 35
    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    .line 47
    .line 48
    invoke-virtual {v4}, Landroid/os/CancellationSignal;->cancel()V

    .line 49
    .line 50
    .line 51
    goto :goto_35

    .line 52
    :catchall_33
    move-exception p0

    .line 53
    goto :goto_59

    .line 54
    :cond_35
    :goto_35
    new-instance v0, Landroid/os/CancellationSignal;

    .line 55
    .line 56
    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    .line 57
    .line 58
    .line 59
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 60
    .line 61
    invoke-virtual {v4, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    monitor-exit v3
    :try_end_40
    .catchall {:try_start_14 .. :try_end_40} :catchall_33

    .line 65
    :try_start_40
    sget-object v3, Lcom/android/server/appsearch/AppSearchMaintenanceService;->EXECUTOR:Ljava/util/concurrent/Executor;

    .line 66
    .line 67
    new-instance v4, Lcom/android/server/appsearch/AppSearchMaintenanceService$$ExternalSyntheticLambda0;

    .line 68
    .line 69
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 70
    .line 71
    .line 72
    iput-object p0, v4, Lcom/android/server/appsearch/AppSearchMaintenanceService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/AppSearchMaintenanceService;

    .line 73
    .line 74
    iput-object p1, v4, Lcom/android/server/appsearch/AppSearchMaintenanceService$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    .line 75
    .line 76
    iput v2, v4, Lcom/android/server/appsearch/AppSearchMaintenanceService$$ExternalSyntheticLambda0;->f$2:I

    .line 77
    .line 78
    iput-object v0, v4, Lcom/android/server/appsearch/AppSearchMaintenanceService$$ExternalSyntheticLambda0;->f$3:Landroid/os/CancellationSignal;

    .line 79
    .line 80
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 81
    .line 82
    .line 83
    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_55
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_55} :catch_57

    .line 84
    .line 85
    .line 86
    const/4 p0, 0x1

    .line 87
    return p0

    .line 88
    :catch_57
    move-exception p0

    .line 89
    goto :goto_5b

    .line 90
    :goto_59
    :try_start_59
    monitor-exit v3
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_33

    .line 91
    :try_start_5a
    throw p0
    :try_end_5b
    .catch Ljava/lang/RuntimeException; {:try_start_5a .. :try_end_5b} :catch_57

    .line 92
    :goto_5b
    const-string p1, "AppSearchMaintenanceSer"

    .line 93
    .line 94
    const-string v0, "AppSearchMaintenanceService.onStartJob() failed "

    .line 95
    .line 96
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    .line 98
    .line 99
    return v1
.end method

.method public final onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 7

    .line 1
    const-string v0, "AppSearch maintenance job is stopped; id="

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    :try_start_3
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    const-string v3, "user_id"

    .line 9
    .line 10
    const/4 v4, -0x1

    .line 11
    invoke-virtual {v2, v3, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-ne v2, v4, :cond_11

    .line 16
    .line 17
    return v1

    .line 18
    :cond_11
    sget-boolean v3, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 19
    .line 20
    if-eqz v3, :cond_39

    .line 21
    .line 22
    const-string v3, "AppSearchMaintenanceSer"

    .line 23
    .line 24
    new-instance v4, Ljava/lang/StringBuilder;

    .line 25
    .line 26
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getJobId()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string v0, ", reason="

    .line 37
    .line 38
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getStopReason()I

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    .line 54
    .line 55
    goto :goto_39

    .line 56
    :catch_37
    move-exception p0

    .line 57
    goto :goto_5e

    .line 58
    :cond_39
    :goto_39
    iget-object p1, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 59
    .line 60
    monitor-enter p1
    :try_end_3c
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3c} :catch_37

    .line 61
    :try_start_3c
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 62
    .line 63
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    check-cast v0, Landroid/os/CancellationSignal;

    .line 68
    .line 69
    if-eqz v0, :cond_53

    .line 70
    .line 71
    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 72
    .line 73
    .line 74
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService;->mSignalsLocked:Landroid/util/SparseArray;

    .line 75
    .line 76
    invoke-virtual {p0, v2}, Landroid/util/SparseArray;->remove(I)V

    .line 77
    .line 78
    .line 79
    const/4 p0, 0x1

    .line 80
    monitor-exit p1

    .line 81
    return p0

    .line 82
    :catchall_51
    move-exception p0

    .line 83
    goto :goto_5c

    .line 84
    :cond_53
    monitor-exit p1
    :try_end_54
    .catchall {:try_start_3c .. :try_end_54} :catchall_51

    .line 85
    :try_start_54
    const-string p0, "AppSearchMaintenanceSer"

    .line 86
    .line 87
    const-string p1, "JobScheduler stopped an update that wasn\'t happening..."

    .line 88
    .line 89
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5b
    .catch Ljava/lang/RuntimeException; {:try_start_54 .. :try_end_5b} :catch_37

    .line 90
    .line 91
    .line 92
    return v1

    .line 93
    :goto_5c
    :try_start_5c
    monitor-exit p1
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_51

    .line 94
    :try_start_5d
    throw p0
    :try_end_5e
    .catch Ljava/lang/RuntimeException; {:try_start_5d .. :try_end_5e} :catch_37

    .line 95
    :goto_5e
    const-string p1, "AppSearchMaintenanceSer"

    .line 96
    .line 97
    const-string v0, "AppSearchMaintenanceService.onStopJob() failed "

    .line 98
    .line 99
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 100
    .line 101
    .line 102
    return v1
.end method
