.class public final Lcom/android/commands/sm/Sm;
.super Ljava/lang/Object;
.source "Sm.java"


# static fields
.field private static final ANDROID_VOLD_APP_DATA_ISOLATION_ENABLED_PROPERTY:Ljava/lang/String; = "persist.sys.vold_app_data_isolation_enabled"

.field private static final TAG:Ljava/lang/String; = "Sm"


# instance fields
.field private mArgs:[Ljava/lang/String;

.field private mCurArgData:Ljava/lang/String;

.field private mNextArg:I

.field mSm:Landroid/os/storage/IStorageManager;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .registers 6
    .param p0, "args"    # [Ljava/lang/String;

    .line 44
    const/4 v0, 0x0

    .line 46
    .local v0, "success":Z
    :try_start_1
    new-instance v1, Lcom/android/commands/sm/Sm;

    invoke-direct {v1}, Lcom/android/commands/sm/Sm;-><init>()V

    invoke-virtual {v1, p0}, Lcom/android/commands/sm/Sm;->run([Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_9} :catch_b

    .line 47
    const/4 v0, 0x1

    .line 55
    goto :goto_36

    .line 48
    :catch_b
    move-exception v1

    .line 49
    .local v1, "e":Ljava/lang/Exception;
    instance-of v2, v1, Ljava/lang/IllegalArgumentException;

    if-eqz v2, :cond_17

    .line 50
    invoke-static {}, Lcom/android/commands/sm/Sm;->showUsage()I

    .line 51
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    .line 53
    :cond_17
    const-string v2, "Sm"

    const-string v3, "Error"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 54
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 56
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_36
    xor-int/lit8 v1, v0, 0x1

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 57
    return-void
.end method

.method private nextArg()Ljava/lang/String;
    .registers 3

    .line 325
    iget v0, p0, Lcom/android/commands/sm/Sm;->mNextArg:I

    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mArgs:[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_9

    .line 326
    const/4 v0, 0x0

    return-object v0

    .line 328
    :cond_9
    iget-object v0, p0, Lcom/android/commands/sm/Sm;->mArgs:[Ljava/lang/String;

    iget v1, p0, Lcom/android/commands/sm/Sm;->mNextArg:I

    aget-object v0, v0, v1

    .line 329
    .local v0, "arg":Ljava/lang/String;
    iget v1, p0, Lcom/android/commands/sm/Sm;->mNextArg:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/commands/sm/Sm;->mNextArg:I

    .line 330
    return-object v0
.end method

.method private runStartCheckpoint()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 304
    const-string v0, "<num-retries> must be a positive integer"

    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v1

    .line 305
    .local v1, "numRetriesString":Ljava/lang/String;
    if-eqz v1, :cond_22

    .line 310
    :try_start_8
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_c
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_c} :catch_1b

    .line 313
    .local v2, "numRetries":I
    nop

    .line 314
    if-lez v2, :cond_15

    .line 317
    iget-object v0, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v0, v2}, Landroid/os/storage/IStorageManager;->startCheckpoint(I)V

    .line 318
    return-void

    .line 315
    :cond_15
    new-instance v3, Ljava/lang/IllegalArgumentException;

    invoke-direct {v3, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 311
    .end local v2    # "numRetries":I
    :catch_1b
    move-exception v2

    .line 312
    .local v2, "e":Ljava/lang/NumberFormatException;
    new-instance v3, Ljava/lang/IllegalArgumentException;

    invoke-direct {v3, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 306
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Expected <num-retries>"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private runSupportsCheckpoint()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 321
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1}, Landroid/os/storage/IStorageManager;->supportsCheckpoint()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Z)V

    .line 322
    return-void
.end method

.method private static showUsage()I
    .registers 3

    .line 334
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "usage: sm list-disks [adoptable]"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 335
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       sm list-volumes [public|private|emulated|stub|all]"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 336
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       sm has-adoptable"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 337
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       sm get-primary-storage-uuid"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 338
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       sm set-force-adoptable [on|off|default]"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 339
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       sm set-virtual-disk [true|false]"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 340
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 341
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "       sm partition DISK [public|private|mixed] [ratio]"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 342
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "       sm mount VOLUME"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 343
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "       sm unmount VOLUME"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 344
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "       sm format VOLUME"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 345
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "       sm benchmark VOLUME"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 346
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "       sm idle-maint [run|abort]"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 347
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "       sm fstrim"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 348
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 349
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "       sm forget [UUID|all]"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 350
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 351
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "       sm start-checkpoint <num-retries>"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 352
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 353
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "       sm supports-checkpoint"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 354
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 355
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "       sm unmount-app-data-dirs PACKAGE_NAME PID USER_ID"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 356
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 357
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public run([Ljava/lang/String;)V
    .registers 5
    .param p1, "args"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    array-length v0, p1

    const/4 v1, 0x1

    if-lt v0, v1, :cond_115

    .line 64
    const-string v0, "mount"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/os/storage/IStorageManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/storage/IStorageManager;

    move-result-object v2

    iput-object v2, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    .line 65
    iget-object v2, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    if-eqz v2, :cond_10d

    .line 69
    iput-object p1, p0, Lcom/android/commands/sm/Sm;->mArgs:[Ljava/lang/String;

    .line 70
    const/4 v2, 0x0

    aget-object v2, p1, v2

    .line 71
    .local v2, "op":Ljava/lang/String;
    iput v1, p0, Lcom/android/commands/sm/Sm;->mNextArg:I

    .line 73
    const-string v1, "list-disks"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 74
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runListDisks()V

    goto/16 :goto_106

    .line 75
    :cond_28
    const-string v1, "list-volumes"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 76
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runListVolumes()V

    goto/16 :goto_106

    .line 77
    :cond_35
    const-string v1, "has-adoptable"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    .line 78
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runHasAdoptable()V

    goto/16 :goto_106

    .line 79
    :cond_42
    const-string v1, "get-primary-storage-uuid"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 80
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runGetPrimaryStorageUuid()V

    goto/16 :goto_106

    .line 81
    :cond_4f
    const-string v1, "set-force-adoptable"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 82
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runSetForceAdoptable()V

    goto/16 :goto_106

    .line 83
    :cond_5c
    const-string v1, "set-sdcardfs"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_69

    .line 84
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runSetSdcardfs()V

    goto/16 :goto_106

    .line 85
    :cond_69
    const-string v1, "partition"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_76

    .line 86
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runPartition()V

    goto/16 :goto_106

    .line 87
    :cond_76
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_81

    .line 88
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runMount()V

    goto/16 :goto_106

    .line 89
    :cond_81
    const-string v0, "unmount"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8e

    .line 90
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runUnmount()V

    goto/16 :goto_106

    .line 91
    :cond_8e
    const-string v0, "format"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9b

    .line 92
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runFormat()V

    goto/16 :goto_106

    .line 93
    :cond_9b
    const-string v0, "benchmark"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a7

    .line 94
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runBenchmark()V

    goto :goto_106

    .line 95
    :cond_a7
    const-string v0, "forget"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b3

    .line 96
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runForget()V

    goto :goto_106

    .line 97
    :cond_b3
    const-string v0, "get-fbe-mode"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bf

    .line 98
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runGetFbeMode()V

    goto :goto_106

    .line 99
    :cond_bf
    const-string v0, "idle-maint"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cb

    .line 100
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runIdleMaint()V

    goto :goto_106

    .line 101
    :cond_cb
    const-string v0, "fstrim"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d7

    .line 102
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runFstrim()V

    goto :goto_106

    .line 103
    :cond_d7
    const-string v0, "set-virtual-disk"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e3

    .line 104
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runSetVirtualDisk()V

    goto :goto_106

    .line 105
    :cond_e3
    const-string v0, "start-checkpoint"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ef

    .line 106
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->runStartCheckpoint()V

    goto :goto_106

    .line 107
    :cond_ef
    const-string v0, "supports-checkpoint"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fb

    .line 108
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->runSupportsCheckpoint()V

    goto :goto_106

    .line 109
    :cond_fb
    const-string v0, "unmount-app-data-dirs"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_107

    .line 110
    invoke-virtual {p0}, Lcom/android/commands/sm/Sm;->runDisableAppDataIsolation()V

    .line 114
    :goto_106
    return-void

    .line 112
    :cond_107
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 66
    .end local v2    # "op":Ljava/lang/String;
    :cond_10d
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Failed to find running mount service"

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 61
    :cond_115
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public runBenchmark()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 231
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 232
    .local v0, "volId":Ljava/lang/String;
    new-instance v1, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 233
    .local v1, "result":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Landroid/os/PersistableBundle;>;"
    iget-object v2, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    new-instance v3, Lcom/android/commands/sm/Sm$1;

    invoke-direct {v3, p0, v1}, Lcom/android/commands/sm/Sm$1;-><init>(Lcom/android/commands/sm/Sm;Ljava/util/concurrent/CompletableFuture;)V

    invoke-interface {v2, v0, v3}, Landroid/os/storage/IStorageManager;->benchmark(Ljava/lang/String;Landroid/os/IVoldTaskListener;)V

    .line 246
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1}, Ljava/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 247
    return-void
.end method

.method public runDisableAppDataIsolation()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 250
    const-string v0, "persist.sys.vold_app_data_isolation_enabled"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_11

    .line 252
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "Storage app data isolation is not enabled."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 253
    return-void

    .line 255
    :cond_11
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 256
    .local v0, "pkgName":Ljava/lang/String;
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 257
    .local v1, "pid":I
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 258
    .local v2, "userId":I
    iget-object v3, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v3, v0, v1, v2}, Landroid/os/storage/IStorageManager;->disableAppDataIsolation(Ljava/lang/String;II)V

    .line 259
    return-void
.end method

.method public runForget()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 262
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 263
    .local v0, "fsUuid":Ljava/lang/String;
    const-string v1, "all"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 264
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1}, Landroid/os/storage/IStorageManager;->forgetAllVolumes()V

    goto :goto_17

    .line 266
    :cond_12
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1, v0}, Landroid/os/storage/IStorageManager;->forgetVolume(Ljava/lang/String;)V

    .line 268
    :goto_17
    return-void
.end method

.method public runFormat()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 226
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 227
    .local v0, "volId":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1, v0}, Landroid/os/storage/IStorageManager;->format(Ljava/lang/String;)V

    .line 228
    return-void
.end method

.method public runFstrim()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 271
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 272
    .local v0, "result":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Landroid/os/PersistableBundle;>;"
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    new-instance v2, Lcom/android/commands/sm/Sm$2;

    invoke-direct {v2, p0, v0}, Lcom/android/commands/sm/Sm$2;-><init>(Lcom/android/commands/sm/Sm;Ljava/util/concurrent/CompletableFuture;)V

    const/4 v3, 0x0

    invoke-interface {v1, v3, v2}, Landroid/os/storage/IStorageManager;->fstrim(ILandroid/os/IVoldTaskListener;)V

    .line 285
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 286
    return-void
.end method

.method public runGetFbeMode()V
    .registers 3

    .line 193
    invoke-static {}, Landroid/os/storage/StorageManager;->isFileEncrypted()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 194
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "native"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_15

    .line 196
    :cond_e
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "none"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 198
    :goto_15
    return-void
.end method

.method public runGetPrimaryStorageUuid()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 155
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1}, Landroid/os/storage/IStorageManager;->getPrimaryStorageUuid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 156
    return-void
.end method

.method public runHasAdoptable()V
    .registers 3

    .line 151
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {}, Landroid/os/storage/StorageManager;->hasAdoptable()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Z)V

    .line 152
    return-void
.end method

.method public runIdleMaint()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 295
    const-string v0, "run"

    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 296
    .local v0, "im_run":Z
    if-eqz v0, :cond_12

    .line 297
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1}, Landroid/os/storage/IStorageManager;->runIdleMaintenance()V

    goto :goto_17

    .line 299
    :cond_12
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1}, Landroid/os/storage/IStorageManager;->abortIdleMaintenance()V

    .line 301
    :goto_17
    return-void
.end method

.method public runListDisks()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 117
    const-string v0, "adoptable"

    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 118
    .local v0, "onlyAdoptable":Z
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1}, Landroid/os/storage/IStorageManager;->getDisks()[Landroid/os/storage/DiskInfo;

    move-result-object v1

    .line 119
    .local v1, "disks":[Landroid/os/storage/DiskInfo;
    array-length v2, v1

    const/4 v3, 0x0

    :goto_12
    if-ge v3, v2, :cond_2a

    aget-object v4, v1, v3

    .line 120
    .local v4, "disk":Landroid/os/storage/DiskInfo;
    if-eqz v0, :cond_1e

    invoke-virtual {v4}, Landroid/os/storage/DiskInfo;->isAdoptable()Z

    move-result v5

    if-eqz v5, :cond_27

    .line 121
    :cond_1e
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v4}, Landroid/os/storage/DiskInfo;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 119
    .end local v4    # "disk":Landroid/os/storage/DiskInfo;
    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 124
    :cond_2a
    return-void
.end method

.method public runListVolumes()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 127
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 129
    .local v0, "filter":Ljava/lang/String;
    const-string v1, "public"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 130
    const/4 v1, 0x0

    .local v1, "filterType":I
    goto :goto_2d

    .line 131
    .end local v1    # "filterType":I
    :cond_e
    const-string v1, "private"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 132
    const/4 v1, 0x1

    .restart local v1    # "filterType":I
    goto :goto_2d

    .line 133
    .end local v1    # "filterType":I
    :cond_18
    const-string v1, "emulated"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 134
    const/4 v1, 0x2

    .restart local v1    # "filterType":I
    goto :goto_2d

    .line 135
    .end local v1    # "filterType":I
    :cond_22
    const-string v1, "stub"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 136
    const/4 v1, 0x5

    .restart local v1    # "filterType":I
    goto :goto_2d

    .line 138
    .end local v1    # "filterType":I
    :cond_2c
    const/4 v1, -0x1

    .line 141
    .restart local v1    # "filterType":I
    :goto_2d
    iget-object v2, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Landroid/os/storage/IStorageManager;->getVolumes(I)[Landroid/os/storage/VolumeInfo;

    move-result-object v2

    .line 142
    .local v2, "vols":[Landroid/os/storage/VolumeInfo;
    array-length v4, v2

    :goto_35
    if-ge v3, v4, :cond_79

    aget-object v5, v2, v3

    .line 143
    .local v5, "vol":Landroid/os/storage/VolumeInfo;
    const/4 v6, -0x1

    if-eq v1, v6, :cond_42

    invoke-virtual {v5}, Landroid/os/storage/VolumeInfo;->getType()I

    move-result v6

    if-ne v1, v6, :cond_76

    .line 144
    :cond_42
    invoke-virtual {v5}, Landroid/os/storage/VolumeInfo;->getState()I

    move-result v6

    invoke-static {v6}, Landroid/os/storage/VolumeInfo;->getEnvironmentForState(I)Ljava/lang/String;

    move-result-object v6

    .line 145
    .local v6, "envState":Ljava/lang/String;
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Landroid/os/storage/VolumeInfo;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v5}, Landroid/os/storage/VolumeInfo;->getFsUuid()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 142
    .end local v5    # "vol":Landroid/os/storage/VolumeInfo;
    .end local v6    # "envState":Ljava/lang/String;
    :cond_76
    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    .line 148
    :cond_79
    return-void
.end method

.method public runMount()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 216
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 217
    .local v0, "volId":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1, v0}, Landroid/os/storage/IStorageManager;->mount(Ljava/lang/String;)V

    .line 218
    return-void
.end method

.method public runPartition()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 201
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 202
    .local v0, "diskId":Ljava/lang/String;
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v1

    .line 203
    .local v1, "type":Ljava/lang/String;
    const-string v2, "public"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 204
    iget-object v2, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v2, v0}, Landroid/os/storage/IStorageManager;->partitionPublic(Ljava/lang/String;)V

    goto :goto_3a

    .line 205
    :cond_16
    const-string v2, "private"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 206
    iget-object v2, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v2, v0}, Landroid/os/storage/IStorageManager;->partitionPrivate(Ljava/lang/String;)V

    goto :goto_3a

    .line 207
    :cond_24
    const-string v2, "mixed"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 208
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 209
    .local v2, "ratio":I
    iget-object v3, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v3, v0, v2}, Landroid/os/storage/IStorageManager;->partitionMixed(Ljava/lang/String;I)V

    .line 210
    .end local v2    # "ratio":I
    nop

    .line 213
    :goto_3a
    return-void

    .line 211
    :cond_3b
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unsupported partition type "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public runSetForceAdoptable()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 159
    const/4 v0, 0x3

    .line 161
    .local v0, "mask":I
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x3

    sparse-switch v2, :sswitch_data_5c

    :cond_10
    goto :goto_43

    :sswitch_11
    const-string v2, "default"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    move v1, v6

    goto :goto_44

    :sswitch_1b
    const-string v2, "false"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v1, 0x4

    goto :goto_44

    :sswitch_25
    const-string v2, "true"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    move v1, v5

    goto :goto_44

    :sswitch_2f
    const-string v2, "off"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    move v1, v4

    goto :goto_44

    :sswitch_39
    const-string v2, "on"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    move v1, v3

    goto :goto_44

    :goto_43
    const/4 v1, -0x1

    :goto_44
    packed-switch v1, :pswitch_data_72

    goto :goto_5a

    .line 171
    :pswitch_48
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1, v3, v6}, Landroid/os/storage/IStorageManager;->setDebugFlags(II)V

    goto :goto_5a

    .line 167
    :pswitch_4e
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1, v4, v6}, Landroid/os/storage/IStorageManager;->setDebugFlags(II)V

    .line 168
    goto :goto_5a

    .line 164
    :pswitch_54
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1, v5, v6}, Landroid/os/storage/IStorageManager;->setDebugFlags(II)V

    .line 165
    nop

    .line 174
    :goto_5a
    return-void

    nop

    :sswitch_data_5c
    .sparse-switch
        0xddf -> :sswitch_39
        0x1ad6f -> :sswitch_2f
        0x36758e -> :sswitch_25
        0x5cb1923 -> :sswitch_1b
        0x5c13d641 -> :sswitch_11
    .end sparse-switch

    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_54
        :pswitch_54
        :pswitch_4e
        :pswitch_48
        :pswitch_48
    .end packed-switch
.end method

.method public runSetSdcardfs()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 177
    const/16 v0, 0xc

    .line 179
    .local v0, "mask":I
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const/4 v3, 0x0

    sparse-switch v2, :sswitch_data_4a

    :cond_e
    goto :goto_2d

    :sswitch_f
    const-string v2, "default"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const/4 v1, 0x2

    goto :goto_2e

    :sswitch_19
    const-string v2, "off"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const/4 v1, 0x1

    goto :goto_2e

    :sswitch_23
    const-string v2, "on"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    move v1, v3

    goto :goto_2e

    :goto_2d
    const/4 v1, -0x1

    :goto_2e
    const/16 v2, 0xc

    packed-switch v1, :pswitch_data_58

    goto :goto_49

    .line 187
    :pswitch_34
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1, v3, v2}, Landroid/os/storage/IStorageManager;->setDebugFlags(II)V

    goto :goto_49

    .line 184
    :pswitch_3a
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    const/16 v3, 0x8

    invoke-interface {v1, v3, v2}, Landroid/os/storage/IStorageManager;->setDebugFlags(II)V

    .line 185
    goto :goto_49

    .line 181
    :pswitch_42
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    const/4 v3, 0x4

    invoke-interface {v1, v3, v2}, Landroid/os/storage/IStorageManager;->setDebugFlags(II)V

    .line 182
    nop

    .line 190
    :goto_49
    return-void

    :sswitch_data_4a
    .sparse-switch
        0xddf -> :sswitch_23
        0x1ad6f -> :sswitch_19
        0x5c13d641 -> :sswitch_f
    .end sparse-switch

    :pswitch_data_58
    .packed-switch 0x0
        :pswitch_42
        :pswitch_3a
        :pswitch_34
    .end packed-switch
.end method

.method public runSetVirtualDisk()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 289
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 290
    .local v0, "virtualDisk":Z
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    const/16 v2, 0x10

    if-eqz v0, :cond_10

    move v3, v2

    goto :goto_11

    :cond_10
    const/4 v3, 0x0

    :goto_11
    invoke-interface {v1, v3, v2}, Landroid/os/storage/IStorageManager;->setDebugFlags(II)V

    .line 292
    return-void
.end method

.method public runUnmount()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 221
    invoke-direct {p0}, Lcom/android/commands/sm/Sm;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 222
    .local v0, "volId":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/commands/sm/Sm;->mSm:Landroid/os/storage/IStorageManager;

    invoke-interface {v1, v0}, Landroid/os/storage/IStorageManager;->unmount(Ljava/lang/String;)V

    .line 223
    return-void
.end method
