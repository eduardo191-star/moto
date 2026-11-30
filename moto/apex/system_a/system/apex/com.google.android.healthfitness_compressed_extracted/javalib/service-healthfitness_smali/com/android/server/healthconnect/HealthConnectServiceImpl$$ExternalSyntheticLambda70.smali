.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public final synthetic f$1:Landroid/os/UserHandle;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/healthconnect/HealthConnectServiceImpl;Landroid/os/UserHandle;I)V
    .registers 4

    .line 1
    iput p3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;->$r8$classId:I

    .line 2
    .line 3
    iput-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 4
    .line 5
    iput-object p2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;->f$1:Landroid/os/UserHandle;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_40

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;->f$1:Landroid/os/UserHandle;

    .line 9
    .line 10
    :try_start_9
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 11
    .line 12
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 13
    .line 14
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mExportManager:Lcom/android/server/healthconnect/exportimport/ExportManager;

    .line 15
    .line 16
    invoke-static {p0, v1, v2, v0}, Lcom/android/server/healthconnect/exportimport/ExportImportJobs;->schedulePeriodicExportJob(Landroid/os/UserHandle;Landroid/content/Context;Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;Lcom/android/server/healthconnect/exportimport/ExportManager;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_12} :catch_13

    .line 17
    .line 18
    .line 19
    goto :goto_1b

    .line 20
    :catch_13
    move-exception p0

    .line 21
    const-string v0, "HealthConnectService"

    .line 22
    .line 23
    const-string v1, "Failed to schedule periodic export job."

    .line 24
    .line 25
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 26
    .line 27
    .line 28
    :goto_1b
    return-void

    .line 29
    :pswitch_1c
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 30
    .line 31
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;->f$1:Landroid/os/UserHandle;

    .line 32
    .line 33
    :try_start_20
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 42
    .line 43
    const-string v4, "android.permission.MANAGE_HEALTH_DATA"

    .line 44
    .line 45
    const/4 v5, 0x0

    .line 46
    invoke-virtual {v3, v4, v2, v1, v5}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 47
    .line 48
    .line 49
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mExportManager:Lcom/android/server/healthconnect/exportimport/ExportManager;

    .line 50
    .line 51
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/exportimport/ExportManager;->runExport(Landroid/os/UserHandle;)Z
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_35} :catch_36

    .line 52
    .line 53
    .line 54
    goto :goto_3e

    .line 55
    :catch_36
    move-exception p0

    .line 56
    const-string v0, "HealthConnectService"

    .line 57
    .line 58
    const-string v1, "Failed to trigger a one time immediate export."

    .line 59
    .line 60
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 61
    .line 62
    .line 63
    :goto_3e
    return-void

    .line 64
    nop

    .line 65
    :pswitch_data_40
    .packed-switch 0x0
        :pswitch_1c
    .end packed-switch
.end method
