.class public final synthetic Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public synthetic f$0:Landroid/content/Context;

.field public synthetic f$1:Landroid/content/pm/PackageManager;


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda1;->f$1:Landroid/content/pm/PackageManager;

    .line 4
    .line 5
    check-cast p1, Ljava/lang/String;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    :try_start_7
    const-string v2, "android.permission.health.READ_STEPS"

    .line 9
    .line 10
    invoke-virtual {v0}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {p0, v2, p1, v0}, Landroid/content/pm/PackageManager;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)I

    .line 15
    .line 16
    .line 17
    move-result p0
    :try_end_11
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_11} :catch_1a

    .line 18
    and-int/lit8 p0, p0, 0x20

    .line 19
    .line 20
    const/4 p1, 0x1

    .line 21
    if-eqz p0, :cond_17

    .line 22
    .line 23
    move v1, p1

    .line 24
    :cond_17
    xor-int/lit8 p0, v1, 0x1

    .line 25
    .line 26
    return p0

    .line 27
    :catch_1a
    move-exception p0

    .line 28
    const-string p1, "HealthConnectTrackerManagerImpl"

    .line 29
    .line 30
    const-string v0, "Failed to obtain permission flags. Package likely uninstalled immediately after permission change."

    .line 31
    .line 32
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 33
    .line 34
    .line 35
    return v1
.end method
