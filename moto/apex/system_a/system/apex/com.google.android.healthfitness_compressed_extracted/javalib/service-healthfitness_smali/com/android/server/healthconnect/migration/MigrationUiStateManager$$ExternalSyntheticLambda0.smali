.class public final synthetic Lcom/android/server/healthconnect/migration/MigrationUiStateManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/migration/MigrationStateManager$StateChangedListener;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/migration/MigrationUiStateManager;


# virtual methods
.method public final onChanged(I)V
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/migration/MigrationUiStateManager;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->getHealthConnectMigrationUiState()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mMigrationNotificationSender:Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;

    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 10
    .line 11
    const/4 v1, 0x3

    .line 12
    if-eq p1, v1, :cond_49

    .line 13
    .line 14
    const/4 v2, 0x7

    .line 15
    if-eq p1, v2, :cond_45

    .line 16
    .line 17
    iget-object p1, v0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;->mContext:Landroid/content/Context;

    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    const-class p1, Landroid/app/NotificationManager;

    .line 25
    .line 26
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    check-cast p0, Landroid/app/NotificationManager;

    .line 31
    .line 32
    const-string p1, "HealthConnectNS"

    .line 33
    .line 34
    if-eqz p0, :cond_3f

    .line 35
    .line 36
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 37
    .line 38
    .line 39
    move-result-wide v0

    .line 40
    :try_start_27
    const-string v2, "HealthConnectTag"

    .line 41
    .line 42
    const/16 v3, 0x2694

    .line 43
    .line 44
    invoke-virtual {p0, v2, v3}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V
    :try_end_2e
    .catchall {:try_start_27 .. :try_end_2e} :catchall_32

    .line 45
    .line 46
    .line 47
    :goto_2e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 48
    .line 49
    .line 50
    goto :goto_39

    .line 51
    :catchall_32
    move-exception p0

    .line 52
    :try_start_33
    const-string v2, "Unable to cancel system notification"

    .line 53
    .line 54
    invoke-static {p1, v2, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_38
    .catchall {:try_start_33 .. :try_end_38} :catchall_3a

    .line 55
    .line 56
    .line 57
    goto :goto_2e

    .line 58
    :goto_39
    return-void

    .line 59
    :catchall_3a
    move-exception p0

    .line 60
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 61
    .line 62
    .line 63
    throw p0

    .line 64
    :cond_3f
    const-string p0, "Unable to get NotificationManager service for user"

    .line 65
    .line 66
    invoke-static {p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :cond_45
    invoke-virtual {v0, v1, p0}, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;->sendNotification(ILandroid/os/UserHandle;)V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :cond_49
    const/4 p1, 0x5

    .line 75
    invoke-virtual {v0, p1, p0}, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;->sendNotification(ILandroid/os/UserHandle;)V

    .line 76
    .line 77
    .line 78
    return-void
.end method
