.class public final Lcom/android/server/healthconnect/permission/HealthConnectPermissionsChangedListener;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Landroid/content/pm/PackageManager$OnPermissionsChangedListener;


# instance fields
.field public mContext:Landroid/content/Context;

.field public mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;


# virtual methods
.method public final onPermissionsChanged(I)V
    .registers 6

    .line 1
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionsChangedListener;->mContext:Landroid/content/Context;

    .line 6
    .line 7
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionsChangedListener;->mContext:Landroid/content/Context;

    .line 16
    .line 17
    const/4 v3, 0x0

    .line 18
    if-eqz v1, :cond_14

    .line 19
    .line 20
    goto :goto_18

    .line 21
    :cond_14
    invoke-virtual {v2, v0, v3}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    :goto_18
    const-class v1, Landroid/os/UserManager;

    .line 26
    .line 27
    invoke-virtual {v2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    check-cast v1, Landroid/os/UserManager;

    .line 32
    .line 33
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v1}, Landroid/os/UserManager;->isProfile()Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-eqz v1, :cond_2a

    .line 41
    .line 42
    return-void

    .line 43
    :cond_2a
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionsChangedListener;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 44
    .line 45
    invoke-virtual {p0, v0, p1, v3}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->updateFirstGrantTimesFromPermissionState(Landroid/os/UserHandle;IZ)V

    .line 46
    .line 47
    .line 48
    return-void
.end method
