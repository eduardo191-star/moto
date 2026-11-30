.class public final Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;
.super Landroid/app/job/JobService;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/healthconnect/backuprestore/BackupRestore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BackupRestoreJobService"
.end annotation


# static fields
.field private static volatile sBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;


# direct methods
.method public static synthetic $r8$lambda$xtk4GmTGKiS28U01W8QKj2pdd1E(Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;Landroid/app/job/JobParameters;)V
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;->sBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->handleJob(Landroid/os/PersistableBundle;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    invoke-virtual {p0, p1, v0}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static setCurrentBackupRestore(Lcom/android/server/healthconnect/backuprestore/BackupRestore;)V
    .registers 1

    .line 1
    sput-object p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;->sBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 2
    .line 3
    return-void
.end method


# virtual methods
.method public final onStartJob(Landroid/app/job/JobParameters;)Z
    .registers 6

    .line 1
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "user_id"

    .line 6
    .line 7
    const/4 v2, -0x1

    .line 8
    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    sget-object v1, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;->sBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 13
    .line 14
    iget-object v1, v1, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 15
    .line 16
    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    const/4 v2, 0x0

    .line 21
    const-string v3, "HealthConnectBackupRestore"

    .line 22
    .line 23
    if-eq v0, v1, :cond_33

    .line 24
    .line 25
    const-string p0, "Got onStartJob for non active user: "

    .line 26
    .line 27
    const-string p1, ", but the current active user is: "

    .line 28
    .line 29
    invoke-static {v0, p0, p1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService$$ExternalSyntheticOutline0;->m(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    sget-object p1, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;->sBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 34
    .line 35
    iget-object p1, p1, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 36
    .line 37
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    invoke-static {v3, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    return v2

    .line 52
    :cond_33
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    const-string v1, "job_name"

    .line 57
    .line 58
    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    if-nez v0, :cond_45

    .line 63
    .line 64
    const-string p0, "Got onStartJob for a nameless job"

    .line 65
    .line 66
    invoke-static {v3, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    .line 68
    .line 69
    return v2

    .line 70
    :cond_45
    sget-object v0, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;->sBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 71
    .line 72
    iget-object v0, v0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 73
    .line 74
    new-instance v1, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService$$ExternalSyntheticLambda1;

    .line 75
    .line 76
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 77
    .line 78
    .line 79
    iput-object p0, v1, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;

    .line 80
    .line 81
    iput-object p1, v1, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService$$ExternalSyntheticLambda1;->f$1:Landroid/app/job/JobParameters;

    .line 82
    .line 83
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 87
    .line 88
    .line 89
    const/4 p0, 0x1

    .line 90
    return p0
.end method

.method public final onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 2

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method
