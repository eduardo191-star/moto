.class public Lcom/android/commands/bmgr/Bmgr;
.super Ljava/lang/Object;
.source "Bmgr.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/commands/bmgr/Bmgr$BackupObserver;,
        Lcom/android/commands/bmgr/Bmgr$BackupMonitor;,
        Lcom/android/commands/bmgr/Bmgr$Monitor;,
        Lcom/android/commands/bmgr/Bmgr$InitObserver;,
        Lcom/android/commands/bmgr/Bmgr$RestoreObserver;,
        Lcom/android/commands/bmgr/Bmgr$Observer;
    }
.end annotation


# static fields
.field private static final BMGR_ERR_NO_RESTORESESSION_FOR_USER:Ljava/lang/String; = "Error: Could not get restore session for user "

.field private static final BMGR_NOT_ACTIVATED_FOR_USER:Ljava/lang/String; = "Error: Backup Manager is not activated for user "

.field private static final BMGR_NOT_RUNNING_ERR:Ljava/lang/String; = "Error: Could not access the Backup Manager.  Is the system running?"

.field private static final PM_NOT_RUNNING_ERR:Ljava/lang/String; = "Error: Could not access the Package Manager.  Is the system running?"

.field public static final TAG:Ljava/lang/String; = "Bmgr"

.field private static final TRANSPORT_NOT_RUNNING_ERR:Ljava/lang/String; = "Error: Could not access the backup transport.  Is the system running?"


# instance fields
.field private mArgs:[Ljava/lang/String;

.field private final mBmgr:Landroid/app/backup/IBackupManager;

.field private mNextArg:I

.field private mRestore:Landroid/app/backup/IRestoreSession;


# direct methods
.method static bridge synthetic -$$Nest$smconvertBackupStatusToString(I)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/android/commands/bmgr/Bmgr;->convertBackupStatusToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smeventCategoryToString(I)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/android/commands/bmgr/Bmgr;->eventCategoryToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smeventIdToString(I)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/android/commands/bmgr/Bmgr;->eventIdToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .registers 2

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    const-string v0, "backup"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/backup/IBackupManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/backup/IBackupManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    .line 87
    return-void
.end method

.method constructor <init>(Landroid/app/backup/IBackupManager;)V
    .registers 2
    .param p1, "bmgr"    # Landroid/app/backup/IBackupManager;

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    .line 83
    return-void
.end method

.method private activatedToString(Z)Ljava/lang/String;
    .registers 3
    .param p1, "activated"    # Z

    .line 268
    if-eqz p1, :cond_5

    const-string v0, "activated"

    goto :goto_7

    :cond_5
    const-string v0, "deactivated"

    :goto_7
    return-object v0
.end method

.method private backupNowAllPackages(IZI)V
    .registers 10
    .param p1, "userId"    # I
    .param p2, "nonIncrementalBackup"    # Z
    .param p3, "monitorState"    # I

    .line 457
    nop

    .line 458
    const-string v0, "package"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/content/pm/IPackageManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/pm/IPackageManager;

    move-result-object v0

    .line 459
    .local v0, "mPm":Landroid/content/pm/IPackageManager;
    const-string v1, "Error: Could not access the Package Manager.  Is the system running?"

    if-nez v0, :cond_15

    .line 460
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 461
    return-void

    .line 463
    :cond_15
    const/4 v2, 0x0

    .line 465
    .local v2, "installedPackages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageInfo;>;"
    const-wide/16 v3, 0x0

    :try_start_18
    invoke-interface {v0, v3, v4, p1}, Landroid/content/pm/IPackageManager;->getInstalledPackages(JI)Landroid/content/pm/ParceledListSlice;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_20} :catch_22

    move-object v2, v1

    .line 469
    goto :goto_31

    .line 466
    :catch_22
    move-exception v3

    .line 467
    .local v3, "e":Landroid/os/RemoteException;
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 468
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v4, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 470
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_31
    if-eqz v2, :cond_62

    .line 471
    nop

    .line 472
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lcom/android/commands/bmgr/Bmgr$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/commands/bmgr/Bmgr$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lcom/android/commands/bmgr/Bmgr$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/android/commands/bmgr/Bmgr$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 473
    .local v1, "packages":[Ljava/lang/String;
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    .line 475
    .local v3, "filteredPackages":[Ljava/lang/String;
    :try_start_4f
    iget-object v4, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v4, p1, v1}, Landroid/app/backup/IBackupManager;->filterAppsEligibleForBackupForUser(I[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4
    :try_end_55
    .catch Landroid/os/RemoteException; {:try_start_4f .. :try_end_55} :catch_57

    move-object v3, v4

    .line 478
    goto :goto_5b

    .line 476
    :catch_57
    move-exception v4

    .line 477
    .local v4, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v4}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 479
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_5b
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {p0, p1, v4, p2, p3}, Lcom/android/commands/bmgr/Bmgr;->backupNowPackages(ILjava/util/List;ZI)V

    .line 482
    .end local v1    # "packages":[Ljava/lang/String;
    .end local v3    # "filteredPackages":[Ljava/lang/String;
    :cond_62
    return-void
.end method

.method private backupNowPackages(ILjava/util/List;ZI)V
    .registers 12
    .param p1, "userId"    # I
    .param p3, "nonIncrementalBackup"    # Z
    .param p4, "monitorState"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;ZI)V"
        }
    .end annotation

    .line 487
    .local p2, "packages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    .line 488
    .local v0, "flags":I
    if-eqz p3, :cond_5

    .line 489
    or-int/lit8 v0, v0, 0x1

    .line 492
    :cond_5
    :try_start_5
    new-instance v4, Lcom/android/commands/bmgr/Bmgr$BackupObserver;

    const/4 v1, 0x0

    invoke-direct {v4, v1}, Lcom/android/commands/bmgr/Bmgr$BackupObserver;-><init>(Lcom/android/commands/bmgr/Bmgr$BackupObserver-IA;)V

    .line 494
    .local v4, "observer":Lcom/android/commands/bmgr/Bmgr$BackupObserver;
    if-eqz p4, :cond_1a

    .line 495
    new-instance v2, Lcom/android/commands/bmgr/Bmgr$BackupMonitor;

    const/4 v3, 0x2

    if-ne p4, v3, :cond_14

    const/4 v3, 0x1

    goto :goto_15

    :cond_14
    const/4 v3, 0x0

    :goto_15
    invoke-direct {v2, v3, v1}, Lcom/android/commands/bmgr/Bmgr$BackupMonitor;-><init>(ZLcom/android/commands/bmgr/Bmgr$BackupMonitor-IA;)V

    move-object v5, v2

    goto :goto_1b

    .line 496
    :cond_1a
    move-object v5, v1

    :goto_1b
    nop

    .line 497
    .local v5, "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    .line 499
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {p2, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, [Ljava/lang/String;

    .line 497
    move v2, p1

    move v6, v0

    invoke-interface/range {v1 .. v6}, Landroid/app/backup/IBackupManager;->requestBackupForUser(I[Ljava/lang/String;Landroid/app/backup/IBackupObserver;Landroid/app/backup/IBackupManagerMonitor;I)I

    move-result v1

    .line 503
    .local v1, "err":I
    if-nez v1, :cond_37

    .line 505
    invoke-virtual {v4}, Lcom/android/commands/bmgr/Bmgr$BackupObserver;->waitForCompletion()V

    goto :goto_3e

    .line 507
    :cond_37
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "Unable to run backup"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_3e} :catch_3f

    .line 511
    .end local v1    # "err":I
    .end local v4    # "observer":Lcom/android/commands/bmgr/Bmgr$BackupObserver;
    .end local v5    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    :goto_3e
    goto :goto_43

    .line 509
    :catch_3f
    move-exception v1

    .line 510
    .local v1, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 512
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_43
    return-void
.end method

.method private static convertBackupStatusToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "errorCode"    # I

    .line 432
    sparse-switch p0, :sswitch_data_1e

    .line 451
    const-string v0, "Unknown error"

    return-object v0

    .line 434
    :sswitch_6
    const-string v0, "Success"

    return-object v0

    .line 440
    :sswitch_9
    const-string v0, "Transport error"

    return-object v0

    .line 442
    :sswitch_c
    const-string v0, "Transport rejected package because it wasn\'t able to process it at the time"

    return-object v0

    .line 445
    :sswitch_f
    const-string v0, "Agent error"

    return-object v0

    .line 447
    :sswitch_12
    const-string v0, "Size quota exceeded"

    return-object v0

    .line 436
    :sswitch_15
    const-string v0, "Backup is not allowed"

    return-object v0

    .line 438
    :sswitch_18
    const-string v0, "Package not found"

    return-object v0

    .line 449
    :sswitch_1b
    const-string v0, "Backup cancelled"

    return-object v0

    :sswitch_data_1e
    .sparse-switch
        -0x7d3 -> :sswitch_1b
        -0x7d2 -> :sswitch_18
        -0x7d1 -> :sswitch_15
        -0x3ed -> :sswitch_12
        -0x3eb -> :sswitch_f
        -0x3ea -> :sswitch_c
        -0x3e8 -> :sswitch_9
        0x0 -> :sswitch_6
    .end sparse-switch
.end method

.method private doActivateService(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 928
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 929
    .local v0, "arg":Ljava/lang/String;
    if-nez v0, :cond_a

    .line 930
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 931
    return-void

    .line 935
    :cond_a
    :try_start_a
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 936
    .local v1, "activate":Z
    iget-object v2, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v2, p1, v1}, Landroid/app/backup/IBackupManager;->setBackupServiceActive(IZ)V

    .line 937
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Backup service now "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 939
    if-eqz v1, :cond_25

    const-string v4, "activated"

    goto :goto_27

    :cond_25
    const-string v4, "deactivated"

    :goto_27
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " for user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 937
    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_3c} :catch_3d

    .line 944
    .end local v1    # "activate":Z
    goto :goto_41

    .line 942
    :catch_3d
    move-exception v1

    .line 943
    .local v1, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 945
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_41
    return-void
.end method

.method private doActivated(I)V
    .registers 5
    .param p1, "userId"    # I

    .line 273
    :try_start_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Backup Manager currently "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    .line 274
    invoke-interface {v2, p1}, Landroid/app/backup/IBackupManager;->isBackupServiceActive(I)Z

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/commands/bmgr/Bmgr;->activatedToString(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 273
    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_22} :catch_23

    .line 277
    goto :goto_27

    .line 275
    :catch_23
    move-exception v0

    .line 276
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 279
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_27
    return-void
.end method

.method private doAutoRestore(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 248
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 249
    .local v0, "arg":Ljava/lang/String;
    if-nez v0, :cond_a

    .line 250
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 251
    return-void

    .line 255
    :cond_a
    :try_start_a
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 256
    .local v1, "enable":Z
    iget-object v2, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v2, v1}, Landroid/app/backup/IBackupManager;->setAutoRestore(Z)V

    .line 257
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Auto restore is now "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 259
    if-eqz v1, :cond_25

    const-string v4, "enabled"

    goto :goto_27

    :cond_25
    const-string v4, "disabled"

    :goto_27
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " for user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 257
    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_3c} :catch_3d

    .line 264
    .end local v1    # "enable":Z
    goto :goto_41

    .line 262
    :catch_3d
    move-exception v1

    .line 263
    .local v1, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 265
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_41
    return-void
.end method

.method private doBackup(I)V
    .registers 4
    .param p1, "userId"    # I

    .line 323
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 324
    .local v0, "pkg":Ljava/lang/String;
    if-nez v0, :cond_a

    .line 325
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 326
    return-void

    .line 330
    :cond_a
    :try_start_a
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v1, p1, v0}, Landroid/app/backup/IBackupManager;->dataChangedForUser(ILjava/lang/String;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_f} :catch_10

    .line 333
    goto :goto_14

    .line 331
    :catch_10
    move-exception v1

    .line 332
    .local v1, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 334
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_14
    return-void
.end method

.method private doBackupNow(I)V
    .registers 12
    .param p1, "userId"    # I

    .line 516
    const/4 v0, 0x0

    .line 517
    .local v0, "backupAll":Z
    const/4 v1, 0x0

    .line 518
    .local v1, "nonIncrementalBackup":Z
    const/4 v2, 0x0

    .line 519
    .local v2, "monitor":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 520
    .local v3, "allPkgs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_8
    :goto_8
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .local v5, "pkg":Ljava/lang/String;
    if-eqz v4, :cond_4b

    .line 521
    const-string v4, "--all"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    .line 522
    const/4 v0, 0x1

    goto :goto_8

    .line 523
    :cond_19
    const-string v4, "--non-incremental"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 524
    const/4 v1, 0x1

    goto :goto_8

    .line 525
    :cond_23
    const-string v4, "--incremental"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 526
    const/4 v1, 0x0

    goto :goto_8

    .line 527
    :cond_2d
    const-string v4, "--monitor"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_37

    .line 528
    const/4 v2, 0x1

    goto :goto_8

    .line 529
    :cond_37
    const-string v4, "--monitor-verbose"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_41

    .line 530
    const/4 v2, 0x2

    goto :goto_8

    .line 532
    :cond_41
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 533
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 537
    :cond_4b
    const-string v4, "non-"

    const-string v6, ""

    const-string v7, "Running "

    if-eqz v0, :cond_85

    .line 538
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-nez v8, :cond_7d

    .line 539
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz v1, :cond_67

    goto :goto_68

    :cond_67
    move-object v4, v6

    :goto_68
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "incremental backup for all packages."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 541
    invoke-direct {p0, p1, v1, v2}, Lcom/android/commands/bmgr/Bmgr;->backupNowAllPackages(IZI)V

    goto :goto_c4

    .line 543
    :cond_7d
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v6, "Provide only \'--all\' flag or list of packages."

    invoke-virtual {v4, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_c4

    .line 545
    :cond_85
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-lez v8, :cond_bd

    .line 546
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz v1, :cond_99

    goto :goto_9a

    :cond_99
    move-object v4, v6

    :goto_9a
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "incremental backup for "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 547
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " requested packages."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 546
    invoke-virtual {v8, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 548
    invoke-direct {p0, p1, v3, v1, v2}, Lcom/android/commands/bmgr/Bmgr;->backupNowPackages(ILjava/util/List;ZI)V

    goto :goto_c4

    .line 550
    :cond_bd
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v6, "Provide \'--all\' flag or list of packages."

    invoke-virtual {v4, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 552
    :goto_c4
    return-void
.end method

.method private doCancel(I)V
    .registers 5
    .param p1, "userId"    # I

    .line 555
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 556
    .local v0, "arg":Ljava/lang/String;
    const-string v1, "backups"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 558
    :try_start_c
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v1, p1}, Landroid/app/backup/IBackupManager;->cancelBackupsForUser(I)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_11} :catch_12

    .line 561
    goto :goto_16

    .line 559
    :catch_12
    move-exception v1

    .line 560
    .local v1, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 562
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_16
    return-void

    .line 565
    :cond_17
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "Unknown command."

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 566
    return-void
.end method

.method private doEnable(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 296
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 297
    .local v0, "arg":Ljava/lang/String;
    if-nez v0, :cond_a

    .line 298
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 299
    return-void

    .line 303
    :cond_a
    :try_start_a
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 304
    .local v1, "enable":Z
    iget-object v2, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v2, p1, v1}, Landroid/app/backup/IBackupManager;->setBackupEnabledForUser(IZ)V

    .line 305
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Backup Manager now "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->enableToString(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_2f
    .catch Ljava/lang/NumberFormatException; {:try_start_a .. :try_end_2f} :catch_35
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_2f} :catch_30

    .line 311
    .end local v1    # "enable":Z
    goto :goto_34

    .line 309
    :catch_30
    move-exception v1

    .line 310
    .local v1, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 312
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_34
    return-void

    .line 306
    :catch_35
    move-exception v1

    .line 307
    .local v1, "e":Ljava/lang/NumberFormatException;
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 308
    return-void
.end method

.method private doEnabled(I)V
    .registers 6
    .param p1, "userId"    # I

    .line 287
    :try_start_0
    iget-object v0, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v0, p1}, Landroid/app/backup/IBackupManager;->isBackupEnabledForUser(I)Z

    move-result v0

    .line 288
    .local v0, "isEnabled":Z
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Backup Manager currently "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 289
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->enableToString(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 288
    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_22} :catch_23

    .line 292
    .end local v0    # "isEnabled":Z
    goto :goto_27

    .line 290
    :catch_23
    move-exception v0

    .line 291
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 293
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_27
    return-void
.end method

.method private doFullTransportBackup(I)V
    .registers 6
    .param p1, "userId"    # I

    .line 337
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Performing full transport backup"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 340
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 341
    .local v0, "allPkgs":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_c
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .local v2, "pkg":Ljava/lang/String;
    if-eqz v1, :cond_17

    .line 342
    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 344
    :cond_17
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v1

    if-lez v1, :cond_33

    .line 346
    :try_start_1d
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    .line 347
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/util/ArraySet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 346
    invoke-interface {v1, p1, v3}, Landroid/app/backup/IBackupManager;->fullTransportBackupForUser(I[Ljava/lang/String;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_2e} :catch_2f

    .line 350
    goto :goto_33

    .line 348
    :catch_2f
    move-exception v1

    .line 349
    .local v1, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 352
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_33
    :goto_33
    return-void
.end method

.method private doInit(I)V
    .registers 8
    .param p1, "userId"    # I

    .line 664
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 666
    .local v0, "transports":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_5
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .local v2, "transport":Ljava/lang/String;
    if-eqz v1, :cond_10

    .line 667
    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 669
    :cond_10
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v1

    if-nez v1, :cond_1a

    .line 670
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 671
    return-void

    .line 674
    :cond_1a
    new-instance v1, Lcom/android/commands/bmgr/Bmgr$InitObserver;

    invoke-direct {v1, p0}, Lcom/android/commands/bmgr/Bmgr$InitObserver;-><init>(Lcom/android/commands/bmgr/Bmgr;)V

    .line 676
    .local v1, "observer":Lcom/android/commands/bmgr/Bmgr$InitObserver;
    :try_start_1f
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Initializing transports: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 677
    iget-object v3, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    .line 678
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/util/ArraySet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 677
    invoke-interface {v3, p1, v4, v1}, Landroid/app/backup/IBackupManager;->initializeTransportsForUser(I[Ljava/lang/String;Landroid/app/backup/IBackupObserver;)V

    .line 679
    const-wide/16 v3, 0x7530

    invoke-virtual {v1, v3, v4}, Lcom/android/commands/bmgr/Bmgr$InitObserver;->waitForCompletion(J)V

    .line 680
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Initialization result: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v1, Lcom/android/commands/bmgr/Bmgr$InitObserver;->result:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_67
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_67} :catch_68

    .line 683
    goto :goto_6c

    .line 681
    :catch_68
    move-exception v3

    .line 682
    .local v3, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v3}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 684
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_6c
    return-void
.end method

.method private doList(I)V
    .registers 6
    .param p1, "userId"    # I

    .line 687
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 688
    .local v0, "arg":Ljava/lang/String;
    const-string v1, "transports"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 689
    invoke-direct {p0, p1}, Lcom/android/commands/bmgr/Bmgr;->doListTransports(I)V

    .line 690
    return-void

    .line 695
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    const/4 v2, 0x0

    invoke-interface {v1, p1, v2, v2}, Landroid/app/backup/IBackupManager;->beginRestoreSessionForUser(ILjava/lang/String;Ljava/lang/String;)Landroid/app/backup/IRestoreSession;

    move-result-object v1

    iput-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mRestore:Landroid/app/backup/IRestoreSession;

    .line 696
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mRestore:Landroid/app/backup/IRestoreSession;

    if-nez v1, :cond_36

    .line 697
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error: Could not get restore session for user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 698
    return-void

    .line 701
    :cond_36
    const-string v1, "sets"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 702
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->doListRestoreSets()V

    .line 705
    :cond_41
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mRestore:Landroid/app/backup/IRestoreSession;

    invoke-interface {v1}, Landroid/app/backup/IRestoreSession;->endRestoreSession()V
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_46} :catch_47

    .line 708
    goto :goto_4b

    .line 706
    :catch_47
    move-exception v1

    .line 707
    .local v1, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 709
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_4b
    return-void
.end method

.method private doListRestoreSets()V
    .registers 5

    .line 740
    :try_start_0
    new-instance v0, Lcom/android/commands/bmgr/Bmgr$RestoreObserver;

    invoke-direct {v0, p0}, Lcom/android/commands/bmgr/Bmgr$RestoreObserver;-><init>(Lcom/android/commands/bmgr/Bmgr;)V

    .line 742
    .local v0, "observer":Lcom/android/commands/bmgr/Bmgr$RestoreObserver;
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mRestore:Landroid/app/backup/IRestoreSession;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/app/backup/IRestoreSession;->getAvailableRestoreSets(Landroid/app/backup/IRestoreObserver;Landroid/app/backup/IBackupManagerMonitor;)I

    move-result v1

    .line 743
    .local v1, "err":I
    if-eqz v1, :cond_16

    .line 744
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "Unable to request restore sets"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1e

    .line 746
    :cond_16
    invoke-virtual {v0}, Lcom/android/commands/bmgr/Bmgr$RestoreObserver;->waitForCompletion()V

    .line 747
    iget-object v2, v0, Lcom/android/commands/bmgr/Bmgr$RestoreObserver;->sets:[Landroid/app/backup/RestoreSet;

    invoke-direct {p0, v2}, Lcom/android/commands/bmgr/Bmgr;->printRestoreSets([Landroid/app/backup/RestoreSet;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1e} :catch_1f

    .line 752
    .end local v0    # "observer":Lcom/android/commands/bmgr/Bmgr$RestoreObserver;
    .end local v1    # "err":I
    :goto_1e
    goto :goto_30

    .line 749
    :catch_1f
    move-exception v0

    .line 750
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 751
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "Error: Could not access the backup transport.  Is the system running?"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 753
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_30
    return-void
.end method

.method private doListTransports(I)V
    .registers 11
    .param p1, "userId"    # I

    .line 712
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 715
    .local v0, "arg":Ljava/lang/String;
    :try_start_4
    const-string v1, "-c"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_25

    .line 716
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v1, p1}, Landroid/app/backup/IBackupManager;->listAllTransportComponentsForUser(I)[Landroid/content/ComponentName;

    move-result-object v1

    array-length v3, v1

    :goto_14
    if-ge v2, v3, :cond_24

    aget-object v4, v1, v2

    .line 717
    .local v4, "transport":Landroid/content/ComponentName;
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v4}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 716
    .end local v4    # "transport":Landroid/content/ComponentName;
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 719
    :cond_24
    return-void

    .line 722
    :cond_25
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v1, p1}, Landroid/app/backup/IBackupManager;->getCurrentTransportForUser(I)Ljava/lang/String;

    move-result-object v1

    .line 723
    .local v1, "current":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v3, p1}, Landroid/app/backup/IBackupManager;->listAllTransportsForUser(I)[Ljava/lang/String;

    move-result-object v3

    .line 724
    .local v3, "transports":[Ljava/lang/String;
    if-eqz v3, :cond_61

    array-length v4, v3

    if-nez v4, :cond_37

    goto :goto_61

    .line 729
    :cond_37
    array-length v4, v3

    :goto_38
    if-ge v2, v4, :cond_60

    aget-object v5, v3, v2

    .line 730
    .local v5, "t":Ljava/lang/String;
    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_45

    const-string v6, "  * "

    goto :goto_47

    :cond_45
    const-string v6, "    "

    .line 731
    .local v6, "pad":Ljava/lang/String;
    :goto_47
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 729
    .end local v5    # "t":Ljava/lang/String;
    .end local v6    # "pad":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_38

    .line 735
    .end local v1    # "current":Ljava/lang/String;
    .end local v3    # "transports":[Ljava/lang/String;
    :cond_60
    goto :goto_6d

    .line 725
    .restart local v1    # "current":Ljava/lang/String;
    .restart local v3    # "transports":[Ljava/lang/String;
    :cond_61
    :goto_61
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "No transports available."

    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_68
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_68} :catch_69

    .line 726
    return-void

    .line 733
    .end local v1    # "current":Ljava/lang/String;
    .end local v3    # "transports":[Ljava/lang/String;
    :catch_69
    move-exception v1

    .line 734
    .local v1, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 736
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_6d
    return-void
.end method

.method private doPrintAllowlist()V
    .registers 6

    .line 916
    :try_start_0
    iget-object v0, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v0}, Landroid/app/backup/IBackupManager;->getTransportWhitelist()[Ljava/lang/String;

    move-result-object v0

    .line 917
    .local v0, "whitelist":[Ljava/lang/String;
    if-eqz v0, :cond_16

    .line 918
    array-length v1, v0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_16

    aget-object v3, v0, v2

    .line 919
    .local v3, "transport":Ljava/lang/String;
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_13} :catch_17

    .line 918
    .end local v3    # "transport":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 924
    .end local v0    # "whitelist":[Ljava/lang/String;
    :cond_16
    goto :goto_1b

    .line 922
    :catch_17
    move-exception v0

    .line 923
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 925
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1b
    return-void
.end method

.method private doRestore(I)V
    .registers 11
    .param p1, "userId"    # I

    .line 814
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 815
    .local v0, "arg":Ljava/lang/String;
    if-nez v0, :cond_a

    .line 816
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 817
    return-void

    .line 820
    :cond_a
    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_57

    const-string v1, "android"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_57

    .line 825
    :cond_1b
    const/4 v1, 0x0

    .line 827
    .local v1, "monitor":I
    const/16 v2, 0x10

    :try_start_1e
    invoke-static {v0, v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v5

    .line 828
    .local v5, "token":J
    const/4 v2, 0x0

    .line 829
    .local v2, "filter":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    :goto_23
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    if-eqz v3, :cond_4a

    .line 830
    const-string v3, "--monitor"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34

    .line 831
    const/4 v1, 0x1

    goto :goto_23

    .line 832
    :cond_34
    const-string v3, "--monitor-verbose"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    .line 833
    const/4 v1, 0x2

    goto :goto_23

    .line 835
    :cond_3e
    if-nez v2, :cond_46

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    move-object v2, v3

    .line 836
    :cond_46
    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_23

    .line 840
    :cond_4a
    move-object v3, p0

    move v4, p1

    move-object v7, v2

    move v8, v1

    invoke-direct/range {v3 .. v8}, Lcom/android/commands/bmgr/Bmgr;->doRestoreAll(IJLjava/util/HashSet;I)V
    :try_end_51
    .catch Ljava/lang/NumberFormatException; {:try_start_1e .. :try_end_51} :catch_52

    .line 844
    .end local v1    # "monitor":I
    .end local v2    # "filter":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v5    # "token":J
    goto :goto_5a

    .line 841
    :catch_52
    move-exception v1

    .line 842
    .local v1, "e":Ljava/lang/NumberFormatException;
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 843
    return-void

    .line 822
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :cond_57
    :goto_57
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doRestorePackage(Ljava/lang/String;)V

    .line 846
    :goto_5a
    return-void
.end method

.method private doRestoreAll(IJLjava/util/HashSet;I)V
    .registers 26
    .param p1, "userId"    # I
    .param p2, "token"    # J
    .param p5, "monitorState"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IJ",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 855
    .local p4, "filter":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-wide/from16 v9, p2

    move-object/from16 v11, p4

    move/from16 v12, p5

    new-instance v0, Lcom/android/commands/bmgr/Bmgr$RestoreObserver;

    invoke-direct {v0, v1}, Lcom/android/commands/bmgr/Bmgr$RestoreObserver;-><init>(Lcom/android/commands/bmgr/Bmgr;)V

    move-object v13, v0

    .line 858
    .local v13, "observer":Lcom/android/commands/bmgr/Bmgr$RestoreObserver;
    const/4 v0, 0x0

    .line 859
    .local v0, "didRestore":Z
    :try_start_11
    iget-object v3, v1, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    const/4 v4, 0x0

    invoke-interface {v3, v2, v4, v4}, Landroid/app/backup/IBackupManager;->beginRestoreSessionForUser(ILjava/lang/String;Ljava/lang/String;)Landroid/app/backup/IRestoreSession;

    move-result-object v3

    iput-object v3, v1, Lcom/android/commands/bmgr/Bmgr;->mRestore:Landroid/app/backup/IRestoreSession;

    .line 860
    iget-object v3, v1, Lcom/android/commands/bmgr/Bmgr;->mRestore:Landroid/app/backup/IRestoreSession;

    if-nez v3, :cond_37

    .line 861
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: Could not get restore session for user "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 862
    return-void

    .line 864
    :cond_37
    const/4 v3, 0x0

    .line 866
    .local v3, "sets":[Landroid/app/backup/RestoreSet;
    if-eqz v12, :cond_47

    .line 867
    new-instance v5, Lcom/android/commands/bmgr/Bmgr$BackupMonitor;

    const/4 v6, 0x2

    if-ne v12, v6, :cond_41

    const/4 v6, 0x1

    goto :goto_42

    :cond_41
    const/4 v6, 0x0

    :goto_42
    invoke-direct {v5, v6, v4}, Lcom/android/commands/bmgr/Bmgr$BackupMonitor;-><init>(ZLcom/android/commands/bmgr/Bmgr$BackupMonitor-IA;)V

    move-object v4, v5

    goto :goto_48

    .line 868
    :cond_47
    nop

    :goto_48
    move-object v8, v4

    .line 869
    .local v8, "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    iget-object v4, v1, Lcom/android/commands/bmgr/Bmgr;->mRestore:Landroid/app/backup/IRestoreSession;

    invoke-interface {v4, v13, v8}, Landroid/app/backup/IRestoreSession;->getAvailableRestoreSets(Landroid/app/backup/IRestoreObserver;Landroid/app/backup/IBackupManagerMonitor;)I

    move-result v4

    move/from16 v16, v4

    .line 870
    .local v16, "err":I
    if-nez v16, :cond_cd

    .line 871
    invoke-virtual {v13}, Lcom/android/commands/bmgr/Bmgr$RestoreObserver;->waitForCompletion()V

    .line 872
    iget-object v4, v13, Lcom/android/commands/bmgr/Bmgr$RestoreObserver;->sets:[Landroid/app/backup/RestoreSet;

    move-object v7, v4

    .line 873
    .end local v3    # "sets":[Landroid/app/backup/RestoreSet;
    .local v7, "sets":[Landroid/app/backup/RestoreSet;
    if-eqz v7, :cond_c6

    .line 874
    array-length v3, v7

    const/4 v4, 0x0

    :goto_5d
    if-ge v4, v3, :cond_c1

    aget-object v5, v7, v4

    move-object v6, v5

    .line 875
    .local v6, "s":Landroid/app/backup/RestoreSet;
    iget-wide v14, v6, Landroid/app/backup/RestoreSet;->token:J

    cmp-long v5, v14, v9

    if-nez v5, :cond_b9

    .line 876
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Scheduling restore: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v6, Landroid/app/backup/RestoreSet;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 877
    if-nez v11, :cond_94

    .line 878
    iget-object v3, v1, Lcom/android/commands/bmgr/Bmgr;->mRestore:Landroid/app/backup/IRestoreSession;

    invoke-interface {v3, v9, v10, v13, v8}, Landroid/app/backup/IRestoreSession;->restoreAll(JLandroid/app/backup/IRestoreObserver;Landroid/app/backup/IBackupManagerMonitor;)I

    move-result v3

    if-nez v3, :cond_8e

    const/4 v14, 0x1

    goto :goto_8f

    :cond_8e
    const/4 v14, 0x0

    :goto_8f
    move v0, v14

    move-object v3, v7

    move-object/from16 v19, v8

    goto :goto_cf

    .line 880
    :cond_94
    invoke-virtual/range {p4 .. p4}, Ljava/util/HashSet;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    move-object v14, v3

    .line 881
    .local v14, "names":[Ljava/lang/String;
    invoke-virtual {v11, v14}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 882
    iget-object v3, v1, Lcom/android/commands/bmgr/Bmgr;->mRestore:Landroid/app/backup/IRestoreSession;

    move-wide/from16 v4, p2

    move-object v15, v6

    .end local v6    # "s":Landroid/app/backup/RestoreSet;
    .local v15, "s":Landroid/app/backup/RestoreSet;
    move-object v6, v13

    move-object/from16 v18, v7

    .end local v7    # "sets":[Landroid/app/backup/RestoreSet;
    .local v18, "sets":[Landroid/app/backup/RestoreSet;
    move-object v7, v14

    move-object/from16 v19, v8

    .end local v8    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    .local v19, "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    invoke-interface/range {v3 .. v8}, Landroid/app/backup/IRestoreSession;->restorePackages(JLandroid/app/backup/IRestoreObserver;[Ljava/lang/String;Landroid/app/backup/IBackupManagerMonitor;)I

    move-result v3

    if-nez v3, :cond_b2

    const/16 v17, 0x1

    goto :goto_b4

    :cond_b2
    const/16 v17, 0x0

    :goto_b4
    move/from16 v0, v17

    .line 885
    .end local v14    # "names":[Ljava/lang/String;
    move-object/from16 v3, v18

    goto :goto_cf

    .line 875
    .end local v15    # "s":Landroid/app/backup/RestoreSet;
    .end local v18    # "sets":[Landroid/app/backup/RestoreSet;
    .end local v19    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    .restart local v6    # "s":Landroid/app/backup/RestoreSet;
    .restart local v7    # "sets":[Landroid/app/backup/RestoreSet;
    .restart local v8    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    :cond_b9
    move-object v15, v6

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    .line 874
    .end local v6    # "s":Landroid/app/backup/RestoreSet;
    .end local v7    # "sets":[Landroid/app/backup/RestoreSet;
    .end local v8    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    .restart local v18    # "sets":[Landroid/app/backup/RestoreSet;
    .restart local v19    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    add-int/lit8 v4, v4, 0x1

    goto :goto_5d

    .end local v18    # "sets":[Landroid/app/backup/RestoreSet;
    .end local v19    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    .restart local v7    # "sets":[Landroid/app/backup/RestoreSet;
    .restart local v8    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    :cond_c1
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    .end local v7    # "sets":[Landroid/app/backup/RestoreSet;
    .end local v8    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    .restart local v18    # "sets":[Landroid/app/backup/RestoreSet;
    .restart local v19    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    goto :goto_ca

    .line 873
    .end local v18    # "sets":[Landroid/app/backup/RestoreSet;
    .end local v19    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    .restart local v7    # "sets":[Landroid/app/backup/RestoreSet;
    .restart local v8    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    :cond_c6
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    .line 890
    .end local v7    # "sets":[Landroid/app/backup/RestoreSet;
    .end local v8    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    .restart local v18    # "sets":[Landroid/app/backup/RestoreSet;
    .restart local v19    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    :goto_ca
    move-object/from16 v3, v18

    goto :goto_cf

    .line 870
    .end local v18    # "sets":[Landroid/app/backup/RestoreSet;
    .end local v19    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    .restart local v3    # "sets":[Landroid/app/backup/RestoreSet;
    .restart local v8    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    :cond_cd
    move-object/from16 v19, v8

    .line 890
    .end local v8    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    .restart local v19    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    :goto_cf
    if-nez v0, :cond_e9

    .line 891
    if-eqz v3, :cond_e2

    array-length v4, v3

    if-nez v4, :cond_d7

    goto :goto_e2

    .line 894
    :cond_d7
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "No matching restore set token.  Available sets:"

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 895
    invoke-direct {v1, v3}, Lcom/android/commands/bmgr/Bmgr;->printRestoreSets([Landroid/app/backup/RestoreSet;)V

    goto :goto_e9

    .line 892
    :cond_e2
    :goto_e2
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "No available restore sets; no restore performed"

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 901
    :cond_e9
    :goto_e9
    if-eqz v0, :cond_ee

    .line 902
    invoke-virtual {v13}, Lcom/android/commands/bmgr/Bmgr$RestoreObserver;->waitForCompletion()V

    .line 906
    :cond_ee
    iget-object v4, v1, Lcom/android/commands/bmgr/Bmgr;->mRestore:Landroid/app/backup/IRestoreSession;

    invoke-interface {v4}, Landroid/app/backup/IRestoreSession;->endRestoreSession()V

    .line 908
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "done"

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_fa
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_fa} :catch_fb

    .line 911
    .end local v0    # "didRestore":Z
    .end local v3    # "sets":[Landroid/app/backup/RestoreSet;
    .end local v16    # "err":I
    .end local v19    # "monitor":Lcom/android/commands/bmgr/Bmgr$BackupMonitor;
    goto :goto_ff

    .line 909
    :catch_fb
    move-exception v0

    .line 910
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {v1, v0}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 912
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_ff
    return-void
.end method

.method private doRestorePackage(Ljava/lang/String;)V
    .registers 4
    .param p1, "pkg"    # Ljava/lang/String;

    .line 849
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "The syntax \'restore <package>\' is no longer supported, please use "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 850
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "\'restore <token> <package>\'."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 851
    return-void
.end method

.method private doTransport(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 570
    :try_start_0
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 571
    .local v0, "which":Ljava/lang/String;
    if-nez v0, :cond_a

    .line 572
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 573
    return-void

    .line 576
    :cond_a
    const-string v1, "-c"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 577
    invoke-direct {p0, p1}, Lcom/android/commands/bmgr/Bmgr;->doTransportByComponent(I)V

    .line 578
    return-void

    .line 581
    :cond_16
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v1, p1, v0}, Landroid/app/backup/IBackupManager;->selectBackupTransportForUser(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 582
    .local v1, "old":Ljava/lang/String;
    if-nez v1, :cond_3d

    .line 583
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown transport \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' specified; no changes made."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_65

    .line 586
    :cond_3d
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Selected transport "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " (formerly "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_65
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_65} :catch_66

    .line 591
    .end local v0    # "which":Ljava/lang/String;
    .end local v1    # "old":Ljava/lang/String;
    :goto_65
    goto :goto_6a

    .line 589
    :catch_66
    move-exception v0

    .line 590
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 592
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_6a
    return-void
.end method

.method private doTransportByComponent(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 595
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 596
    .local v0, "which":Ljava/lang/String;
    if-nez v0, :cond_a

    .line 597
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 598
    return-void

    .line 601
    :cond_a
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 604
    .local v1, "latch":Ljava/util/concurrent/CountDownLatch;
    :try_start_10
    iget-object v2, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    .line 606
    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v3

    new-instance v4, Lcom/android/commands/bmgr/Bmgr$1;

    invoke-direct {v4, p0, v1}, Lcom/android/commands/bmgr/Bmgr$1;-><init>(Lcom/android/commands/bmgr/Bmgr;Ljava/util/concurrent/CountDownLatch;)V

    .line 604
    invoke-interface {v2, p1, v3, v4}, Landroid/app/backup/IBackupManager;->selectBackupTransportAsyncForUser(ILandroid/content/ComponentName;Landroid/app/backup/ISelectBackupTransportCallback;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1e} :catch_2c

    .line 623
    nop

    .line 626
    :try_start_1f
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_22
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_22} :catch_23

    .line 629
    goto :goto_2b

    .line 627
    :catch_23
    move-exception v2

    .line 628
    .local v2, "e":Ljava/lang/InterruptedException;
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "Operation interrupted."

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 630
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_2b
    return-void

    .line 620
    :catch_2c
    move-exception v2

    .line 621
    .local v2, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v2}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 622
    return-void
.end method

.method private doWipe(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 633
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 634
    .local v0, "transport":Ljava/lang/String;
    if-nez v0, :cond_a

    .line 635
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 636
    return-void

    .line 639
    :cond_a
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v1

    .line 640
    .local v1, "pkg":Ljava/lang/String;
    if-nez v1, :cond_14

    .line 641
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 642
    return-void

    .line 646
    :cond_14
    :try_start_14
    iget-object v2, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v2, p1, v0, v1}, Landroid/app/backup/IBackupManager;->clearBackupDataForUser(ILjava/lang/String;Ljava/lang/String;)V

    .line 647
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Wiped backup data for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " on "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_3b} :catch_3c

    .line 650
    goto :goto_40

    .line 648
    :catch_3c
    move-exception v2

    .line 649
    .local v2, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v2}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 651
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_40
    return-void
.end method

.method private enableToString(Z)Ljava/lang/String;
    .registers 3
    .param p1, "enabled"    # Z

    .line 282
    if-eqz p1, :cond_5

    const-string v0, "enabled"

    goto :goto_7

    :cond_5
    const-string v0, "disabled"

    :goto_7
    return-object v0
.end method

.method private static eventCategoryToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "eventCategory"    # I

    .line 1151
    packed-switch p0, :pswitch_data_10

    .line 1159
    const-string v0, "UNKNOWN_CATEGORY"

    return-object v0

    .line 1157
    :pswitch_6
    const-string v0, "BACKUP_MANAGER_POLICY"

    return-object v0

    .line 1155
    :pswitch_9
    const-string v0, "AGENT"

    return-object v0

    .line 1153
    :pswitch_c
    const-string v0, "TRANSPORT"

    return-object v0

    nop

    :pswitch_data_10
    .packed-switch 0x1
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private static eventIdToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "eventId"    # I

    .line 1164
    packed-switch p0, :pswitch_data_d2

    .line 1302
    :pswitch_3
    const-string v0, "UNKNOWN_ID"

    return-object v0

    .line 1300
    :pswitch_6
    const-string v0, "FAILED_TO_READ_DATA_FROM_TRANSPORT"

    return-object v0

    .line 1298
    :pswitch_9
    const-string v0, "AGENT_FAILURE_DURING_RESTORE"

    return-object v0

    .line 1296
    :pswitch_c
    const-string v0, "FAILED_TO_SEND_DATA_TO_AGENT_DURING_RESTORE"

    return-object v0

    .line 1294
    :pswitch_f
    const-string v0, "AGENT_CRASHED_BEFORE_RESTORE_DATA_IS_SEN"

    return-object v0

    .line 1292
    :pswitch_12
    const-string v0, "UNABLE_TO_CREATE_AGENT_FOR_RESTORE"

    return-object v0

    .line 1290
    :pswitch_15
    const-string v0, "RESTORE_DATA_DOES_NOT_BELONG_TO_PACKAGE"

    return-object v0

    .line 1288
    :pswitch_18
    const-string v0, "PACKAGE_ACCEPTED_FOR_RESTORE"

    return-object v0

    .line 1286
    :pswitch_1b
    const-string v0, "SKIP_RESTORE_AT_INSTALL"

    return-object v0

    .line 1284
    :pswitch_1e
    const-string v0, "RESTORE_AT_INSTALL_INVOKED"

    return-object v0

    .line 1282
    :pswitch_21
    const-string v0, "AGENT_FAILURE"

    return-object v0

    .line 1278
    :pswitch_24
    const-string v0, "RESTORE_COMPLETE"

    return-object v0

    .line 1280
    :pswitch_27
    const-string v0, "START_PACKAGE_RESTORE"

    return-object v0

    .line 1276
    :pswitch_2a
    const-string v0, "TRANSPORT_ERROR_FULL_RESTORE"

    return-object v0

    .line 1274
    :pswitch_2d
    const-string v0, "FULL_AGENT_ERROR"

    return-object v0

    .line 1272
    :pswitch_30
    const-string v0, "NO_FEEDER_THREAD"

    return-object v0

    .line 1270
    :pswitch_33
    const-string v0, "TRANSPORT_ERROR_KV_RESTORE"

    return-object v0

    .line 1268
    :pswitch_36
    const-string v0, "PACKAGE_RESTORE_FINISHED"

    return-object v0

    .line 1266
    :pswitch_39
    const-string v0, "KV_AGENT_ERROR"

    return-object v0

    .line 1264
    :pswitch_3c
    const-string v0, "NO_NEXT_RESTORE_TARGET"

    return-object v0

    .line 1262
    :pswitch_3f
    const-string v0, "FULL_RESTORE"

    return-object v0

    .line 1260
    :pswitch_42
    const-string v0, "KV_RESTORE"

    return-object v0

    .line 1258
    :pswitch_45
    const-string v0, "UNKNOWN_RESTORE_TYPE"

    return-object v0

    .line 1256
    :pswitch_48
    const-string v0, "CANNOT_GET_NEXT_PKG_NAME"

    return-object v0

    .line 1254
    :pswitch_4b
    const-string v0, "TRANSPORT_ERROR_DURING_START_RESTORE"

    return-object v0

    .line 1252
    :pswitch_4e
    const-string v0, "START_RESTORE_AT_INSTALL"

    return-object v0

    .line 1250
    :pswitch_51
    const-string v0, "START_SYSTEM_RESTORE"

    return-object v0

    .line 1248
    :pswitch_54
    const-string v0, "AGENT_LOGGING_RESULTS"

    return-object v0

    .line 1246
    :pswitch_57
    const-string v0, "TRANSPORT_IS_NULL"

    return-object v0

    .line 1244
    :pswitch_5a
    const-string v0, "NO_PACKAGES"

    return-object v0

    .line 1242
    :pswitch_5d
    const-string v0, "WIDGET_UNKNOWN_VERSION"

    return-object v0

    .line 1240
    :pswitch_60
    const-string v0, "WIDGET_METADATA_MISMATCH"

    return-object v0

    .line 1238
    :pswitch_63
    const-string v0, "CORRUPT_MANIFEST"

    return-object v0

    .line 1236
    :pswitch_66
    const-string v0, "FULL_RESTORE_TIMEOUT"

    return-object v0

    .line 1234
    :pswitch_69
    const-string v0, "UNKNOWN_VERSION"

    return-object v0

    .line 1232
    :pswitch_6c
    const-string v0, "EXPECTED_DIFFERENT_PACKAGE"

    return-object v0

    .line 1230
    :pswitch_6f
    const-string v0, "MISSING_SIGNATURE"

    return-object v0

    .line 1228
    :pswitch_72
    const-string v0, "CANNOT_RESTORE_WITHOUT_APK"

    return-object v0

    .line 1226
    :pswitch_75
    const-string v0, "APK_NOT_INSTALLED"

    return-object v0

    .line 1224
    :pswitch_78
    const-string v0, "FULL_RESTORE_ALLOW_BACKUP_FALSE"

    return-object v0

    .line 1222
    :pswitch_7b
    const-string v0, "SYSTEM_APP_NO_AGENT"

    return-object v0

    .line 1220
    :pswitch_7e
    const-string v0, "FULL_RESTORE_SIGNATURE_MISMATCH"

    return-object v0

    .line 1218
    :pswitch_81
    const-string v0, "VERSION_OF_BACKUP_OLDER"

    return-object v0

    .line 1216
    :pswitch_84
    const-string v0, "VERSIONS_MATCH"

    return-object v0

    .line 1214
    :pswitch_87
    const-string v0, "RESTORE_ANY_VERSION"

    return-object v0

    .line 1212
    :pswitch_8a
    const-string v0, "KEY_VALUE_RESTORE_TIMEOUT"

    return-object v0

    .line 1210
    :pswitch_8d
    const-string v0, "CANT_FIND_AGENT"

    return-object v0

    .line 1208
    :pswitch_90
    const-string v0, "SIGNATURE_MISMATCH"

    return-object v0

    .line 1206
    :pswitch_93
    const-string v0, "APP_HAS_NO_AGENT"

    return-object v0

    .line 1204
    :pswitch_96
    const-string v0, "RESTORE_VERSION_HIGHER"

    return-object v0

    .line 1202
    :pswitch_99
    const-string v0, "PACKAGE_NOT_PRESENT"

    return-object v0

    .line 1200
    :pswitch_9c
    const-string v0, "LOST_TRANSPORT"

    return-object v0

    .line 1198
    :pswitch_9f
    const-string v0, "PM_AGENT_HAS_NO_METADATA"

    return-object v0

    .line 1196
    :pswitch_a2
    const-string v0, "NO_PM_METADATA_RECEIVED"

    return-object v0

    .line 1194
    :pswitch_a5
    const-string v0, "NO_RESTORE_METADATA_AVAILABLE"

    return-object v0

    .line 1192
    :pswitch_a8
    const-string v0, "KEY_VALUE_BACKUP_CANCEL"

    return-object v0

    .line 1190
    :pswitch_ab
    const-string v0, "EXCEPTION_FULL_BACKUP"

    return-object v0

    .line 1188
    :pswitch_ae
    const-string v0, "QUOTA_HIT_PREFLIGHT"

    return-object v0

    .line 1186
    :pswitch_b1
    const-string v0, "ERROR_PREFLIGHT"

    return-object v0

    .line 1184
    :pswitch_b4
    const-string v0, "PACKAGE_TRANSPORT_NOT_PRESENT"

    return-object v0

    .line 1182
    :pswitch_b7
    const-string v0, "DEVICE_NOT_PROVISIONED"

    return-object v0

    .line 1180
    :pswitch_ba
    const-string v0, "BACKUP_DISABLED"

    return-object v0

    .line 1178
    :pswitch_bd
    const-string v0, "PACKAGE_NOT_FOUND"

    return-object v0

    .line 1176
    :pswitch_c0
    const-string v0, "PACKAGE_STOPPED"

    return-object v0

    .line 1174
    :pswitch_c3
    const-string v0, "PACKAGE_KEY_VALUE_PARTICIPANT"

    return-object v0

    .line 1172
    :pswitch_c6
    const-string v0, "PACKAGE_INELIGIBLE"

    return-object v0

    .line 1170
    :pswitch_c9
    const-string v0, "NO_DATA_TO_SEND"

    return-object v0

    .line 1168
    :pswitch_cc
    const-string v0, "ILLEGAL_KEY"

    return-object v0

    .line 1166
    :pswitch_cf
    const-string v0, "FULL_BACKUP_CANCEL"

    return-object v0

    :pswitch_data_d2
    .packed-switch 0x4
        :pswitch_cf
        :pswitch_cc
        :pswitch_3
        :pswitch_c9
        :pswitch_3
        :pswitch_c6
        :pswitch_c3
        :pswitch_c0
        :pswitch_bd
        :pswitch_ba
        :pswitch_b7
        :pswitch_b4
        :pswitch_b1
        :pswitch_3
        :pswitch_ae
        :pswitch_ab
        :pswitch_3
        :pswitch_a8
        :pswitch_a5
        :pswitch_a2
        :pswitch_9f
        :pswitch_9c
        :pswitch_99
        :pswitch_96
        :pswitch_93
        :pswitch_90
        :pswitch_8d
        :pswitch_8a
        :pswitch_3
        :pswitch_3
        :pswitch_87
        :pswitch_84
        :pswitch_81
        :pswitch_7e
        :pswitch_7b
        :pswitch_78
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
        :pswitch_3
        :pswitch_54
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private handleRemoteException(Landroid/os/RemoteException;)V
    .registers 4
    .param p1, "e"    # Landroid/os/RemoteException;

    .line 229
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 230
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "Error: Could not access the Backup Manager.  Is the system running?"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 231
    return-void
.end method

.method private isBackupActive(I)Z
    .registers 6
    .param p1, "userId"    # I

    .line 235
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v1, p1}, Landroid/app/backup/IBackupManager;->isBackupServiceActive(I)Z

    move-result v1

    if-nez v1, :cond_22

    .line 236
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error: Backup Manager is not activated for user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_21} :catch_25

    .line 237
    return v0

    .line 242
    :cond_22
    nop

    .line 244
    const/4 v0, 0x1

    return v0

    .line 239
    :catch_25
    move-exception v1

    .line 240
    .local v1, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 241
    return v0
.end method

.method static synthetic lambda$backupNowAllPackages$0(Landroid/content/pm/PackageInfo;)Ljava/lang/String;
    .registers 2
    .param p0, "p"    # Landroid/content/pm/PackageInfo;

    .line 472
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic lambda$backupNowAllPackages$1(I)[Ljava/lang/String;
    .registers 2
    .param p0, "x$0"    # I

    .line 472
    new-array v0, p0, [Ljava/lang/String;

    return-object v0
.end method

.method public static main([Ljava/lang/String;)V
    .registers 4
    .param p0, "args"    # [Ljava/lang/String;

    .line 91
    :try_start_0
    new-instance v0, Lcom/android/commands/bmgr/Bmgr;

    invoke-direct {v0}, Lcom/android/commands/bmgr/Bmgr;-><init>()V

    invoke-virtual {v0, p0}, Lcom/android/commands/bmgr/Bmgr;->run([Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    .line 95
    goto :goto_14

    .line 92
    :catch_9
    move-exception v0

    .line 93
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "Exception caught:"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 94
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 96
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_14
    return-void
.end method

.method private nextArg()Ljava/lang/String;
    .registers 3

    .line 948
    iget v0, p0, Lcom/android/commands/bmgr/Bmgr;->mNextArg:I

    iget-object v1, p0, Lcom/android/commands/bmgr/Bmgr;->mArgs:[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_9

    .line 949
    const/4 v0, 0x0

    return-object v0

    .line 951
    :cond_9
    iget-object v0, p0, Lcom/android/commands/bmgr/Bmgr;->mArgs:[Ljava/lang/String;

    iget v1, p0, Lcom/android/commands/bmgr/Bmgr;->mNextArg:I

    aget-object v0, v0, v1

    .line 952
    .local v0, "arg":Ljava/lang/String;
    iget v1, p0, Lcom/android/commands/bmgr/Bmgr;->mNextArg:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/commands/bmgr/Bmgr;->mNextArg:I

    .line 953
    return-object v0
.end method

.method private parseUserId()I
    .registers 3

    .line 957
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 958
    .local v0, "arg":Ljava/lang/String;
    const-string v1, "--user"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 959
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/os/UserHandle;->parseUserArg(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 961
    :cond_15
    iget v1, p0, Lcom/android/commands/bmgr/Bmgr;->mNextArg:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/android/commands/bmgr/Bmgr;->mNextArg:I

    .line 962
    const/4 v1, 0x0

    return v1
.end method

.method private printRestoreSets([Landroid/app/backup/RestoreSet;)V
    .registers 9
    .param p1, "sets"    # [Landroid/app/backup/RestoreSet;

    .line 756
    if-eqz p1, :cond_3a

    array-length v0, p1

    if-nez v0, :cond_6

    goto :goto_3a

    .line 760
    :cond_6
    array-length v0, p1

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_39

    aget-object v2, p1, v1

    .line 761
    .local v2, "s":Landroid/app/backup/RestoreSet;
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, v2, Landroid/app/backup/RestoreSet;->token:J

    invoke-static {v5, v6}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v2, Landroid/app/backup/RestoreSet;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 760
    .end local v2    # "s":Landroid/app/backup/RestoreSet;
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 763
    :cond_39
    return-void

    .line 757
    :cond_3a
    :goto_3a
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "No restore sets"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 758
    return-void
.end method

.method private setSchedulingEnabled(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 209
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 210
    .local v0, "arg":Ljava/lang/String;
    if-nez v0, :cond_a

    .line 211
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 212
    return-void

    .line 216
    :cond_a
    :try_start_a
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 217
    .local v1, "enable":Z
    iget-object v2, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v2, p1, v1}, Landroid/app/backup/IBackupManager;->setFrameworkSchedulingEnabledForUser(IZ)V

    .line 218
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Backup scheduling is now "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 220
    if-eqz v1, :cond_25

    const-string v4, "enabled"

    goto :goto_27

    :cond_25
    const-string v4, "disabled"

    :goto_27
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " for user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 218
    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_3c} :catch_3d

    .line 225
    .end local v1    # "enable":Z
    goto :goto_41

    .line 223
    :catch_3d
    move-exception v1

    .line 224
    .local v1, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v1}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 226
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_41
    return-void
.end method

.method private static showUsage()V
    .registers 6

    .line 967
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "usage: bmgr [--user <userId>] [backup|restore|list|transport|run]"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 968
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr backup PACKAGE"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 969
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr enable BOOL"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 970
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr enabled"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 971
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr list transports [-c]"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 972
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr list sets"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 973
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr transport WHICH|-c WHICH_COMPONENT"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 974
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr restore TOKEN [--monitor|--monitor-verbose]"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 975
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr restore TOKEN PACKAGE... [--monitor|--monitor-verbose]"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 976
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr run"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 977
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr wipe TRANSPORT PACKAGE"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 978
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr fullbackup PACKAGE..."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 979
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr backupnow [--monitor|--monitor-verbose] --all|PACKAGE..."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 980
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr cancel backups"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 981
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr init TRANSPORT..."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 982
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr activate BOOL"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 983
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr activated"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 984
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr autorestore BOOL"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 985
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "       bmgr scheduling BOOL"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 986
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 987
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'--user\' option specifies the user on which the operation is run."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 988
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "It must be the first argument before the operation."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 989
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The default value is 0 which is the system user."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 990
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 991
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'backup\' command schedules a backup pass for the named package."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 992
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "Note that the backup pass will effectively be a no-op if the package"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 993
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "does not actually have changed data to store."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 994
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 995
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'enable\' command enables or disables the entire backup mechanism."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 996
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "If the argument is \'true\' it will be enabled, otherwise it will be"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 997
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "disabled.  When disabled, neither backup or restore operations will"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 998
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "be performed."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 999
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1000
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'enabled\' command reports the current enabled/disabled state of"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1001
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "the backup mechanism."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1002
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1003
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'list transports\' command reports the names of the backup transports"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1004
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "BackupManager is currently bound to. These names can be passed as arguments"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1005
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "to the \'transport\' and \'wipe\' commands.  The currently active transport"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1006
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "is indicated with a \'*\' character. If -c flag is used, all available"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1007
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "transport components on the device are listed. These can be used with"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1008
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "the component variant of \'transport\' command."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1009
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1010
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'list sets\' command reports the token and name of each restore set"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1011
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "available to the device via the currently active transport."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1012
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1013
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'transport\' command designates the named transport as the currently"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1014
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "active one.  This setting is persistent across reboots. If -c flag is"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1015
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "specified, the following string is treated as a component name."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1016
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1017
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'restore\' command when given just a restore token initiates a full-system"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1018
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "restore operation from the currently active transport.  It will deliver"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1019
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "the restore set designated by the TOKEN argument to each application"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1020
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "that had contributed data to that restore set."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1021
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "    --monitor flag prints monitor events (important events and errors"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1022
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "              encountered during restore)."

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1023
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    --monitor-verbose flag prints monitor events with all keys."

    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1024
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1025
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "The \'restore\' command when given a token and one or more package names"

    invoke-virtual {v0, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1026
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "initiates a restore operation of just those given packages from the restore"

    invoke-virtual {v0, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1027
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "set designated by the TOKEN argument.  It is effectively the same as the"

    invoke-virtual {v0, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1028
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "\'restore\' operation supplying only a token, but applies a filter to the"

    invoke-virtual {v0, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1029
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "set of applications to be restored."

    invoke-virtual {v0, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1030
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1031
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1032
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1033
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1034
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "The \'run\' command causes any scheduled backup operation to be initiated"

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1035
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "immediately, without the usual waiting period for batching together"

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1036
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "data changes."

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1037
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1038
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "The \'wipe\' command causes all backed-up data for the given package to be"

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1039
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "erased from the given transport\'s storage.  The next backup operation"

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1040
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "that the given application performs will rewrite its entire data set."

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1041
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "Transport names to use here are those reported by \'list transports\'."

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1042
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1043
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "The \'fullbackup\' command induces a full-data stream backup for one or more"

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1044
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "packages.  The data is sent via the currently active transport."

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1045
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1046
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "The \'backupnow\' command runs an immediate backup for one or more packages."

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1047
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "    --all flag runs backup for all eligible packages."

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1048
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1049
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "              encountered during backup)."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1050
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1051
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "For each package it will run key/value or full data backup "

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1052
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "depending on the package\'s manifest declarations."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1053
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The data is sent via the currently active transport."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1054
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1055
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'cancel backups\' command cancels all running backups."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1056
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1057
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'init\' command initializes the given transports, wiping all data"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1058
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "from their backing data stores."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1059
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1060
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'activate\' command activates or deactivates the backup service."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1061
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "If the argument is \'true\' it will be activated, otherwise it will be"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1062
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "deactivated. When deactivated, the service will not be running and no"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1063
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "operations can be performed until activation."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1064
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1065
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'activated\' command reports the current activated/deactivated"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1066
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "state of the backup mechanism."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1067
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1068
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "The \'autorestore\' command enables or disables automatic restore when"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1069
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "a new package is installed."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1070
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1071
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "The \'scheduling\' command enables or disables backup scheduling in the"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1072
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "framework."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1073
    return-void
.end method


# virtual methods
.method doRun(I)V
    .registers 3
    .param p1, "userId"    # I

    .line 316
    :try_start_0
    iget-object v0, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    invoke-interface {v0, p1}, Landroid/app/backup/IBackupManager;->backupNowForUser(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 319
    goto :goto_a

    .line 317
    :catch_6
    move-exception v0

    .line 318
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 320
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_a
    return-void
.end method

.method public run([Ljava/lang/String;)V
    .registers 6
    .param p1, "args"    # [Ljava/lang/String;

    .line 99
    array-length v0, p1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_8

    .line 100
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 101
    return-void

    .line 104
    :cond_8
    iput-object p1, p0, Lcom/android/commands/bmgr/Bmgr;->mArgs:[Ljava/lang/String;

    .line 105
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/commands/bmgr/Bmgr;->mNextArg:I

    .line 106
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->parseUserId()I

    move-result v0

    .line 107
    .local v0, "userId":I
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->nextArg()Ljava/lang/String;

    move-result-object v1

    .line 108
    .local v1, "op":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Running "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " for user:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Bmgr"

    invoke-static {v3, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    iget-object v2, p0, Lcom/android/commands/bmgr/Bmgr;->mBmgr:Landroid/app/backup/IBackupManager;

    if-nez v2, :cond_43

    .line 111
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "Error: Could not access the Backup Manager.  Is the system running?"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 112
    return-void

    .line 115
    :cond_43
    const-string v2, "activate"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 116
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doActivateService(I)V

    .line 117
    return-void

    .line 120
    :cond_4f
    const-string v2, "activated"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5b

    .line 121
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doActivated(I)V

    .line 122
    return-void

    .line 125
    :cond_5b
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->isBackupActive(I)Z

    move-result v2

    if-nez v2, :cond_62

    .line 126
    return-void

    .line 129
    :cond_62
    const-string v2, "autorestore"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 130
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doAutoRestore(I)V

    .line 131
    return-void

    .line 134
    :cond_6e
    const-string v2, "enabled"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7a

    .line 135
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doEnabled(I)V

    .line 136
    return-void

    .line 139
    :cond_7a
    const-string v2, "enable"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_86

    .line 140
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doEnable(I)V

    .line 141
    return-void

    .line 144
    :cond_86
    const-string v2, "run"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_92

    .line 145
    invoke-virtual {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doRun(I)V

    .line 146
    return-void

    .line 149
    :cond_92
    const-string v2, "backup"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9e

    .line 150
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doBackup(I)V

    .line 151
    return-void

    .line 154
    :cond_9e
    const-string v2, "init"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_aa

    .line 155
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doInit(I)V

    .line 156
    return-void

    .line 159
    :cond_aa
    const-string v2, "list"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b6

    .line 160
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doList(I)V

    .line 161
    return-void

    .line 164
    :cond_b6
    const-string v2, "restore"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c2

    .line 165
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doRestore(I)V

    .line 166
    return-void

    .line 169
    :cond_c2
    const-string v2, "transport"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ce

    .line 170
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doTransport(I)V

    .line 171
    return-void

    .line 174
    :cond_ce
    const-string v2, "wipe"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_da

    .line 175
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doWipe(I)V

    .line 176
    return-void

    .line 179
    :cond_da
    const-string v2, "fullbackup"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e6

    .line 180
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doFullTransportBackup(I)V

    .line 181
    return-void

    .line 184
    :cond_e6
    const-string v2, "backupnow"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f2

    .line 185
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doBackupNow(I)V

    .line 186
    return-void

    .line 189
    :cond_f2
    const-string v2, "cancel"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_fe

    .line 190
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->doCancel(I)V

    .line 191
    return-void

    .line 194
    :cond_fe
    const-string v2, "whitelist"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10a

    .line 195
    invoke-direct {p0}, Lcom/android/commands/bmgr/Bmgr;->doPrintAllowlist()V

    .line 196
    return-void

    .line 199
    :cond_10a
    const-string v2, "scheduling"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_116

    .line 200
    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr;->setSchedulingEnabled(I)V

    .line 201
    return-void

    .line 204
    :cond_116
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "Unknown command"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 205
    invoke-static {}, Lcom/android/commands/bmgr/Bmgr;->showUsage()V

    .line 206
    return-void
.end method
