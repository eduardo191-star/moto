.class public final Lcom/android/server/broadcastradio/RadioServiceUserController;
.super Ljava/lang/Object;
.source "RadioServiceUserController.java"


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "RadioServiceUserController class is noninstantiable"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getCurrentUser()I
    .registers 4

    .line 51
    const/16 v0, -0x2710

    .line 52
    .local v0, "userId":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 54
    .local v1, "identity":J
    :try_start_6
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v3
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_a} :catch_14
    .catchall {:try_start_6 .. :try_end_a} :catchall_f

    move v0, v3

    .line 58
    :goto_b
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 59
    goto :goto_16

    .line 58
    :catchall_f
    move-exception v3

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 59
    throw v3

    .line 55
    :catch_14
    move-exception v3

    goto :goto_b

    .line 60
    :goto_16
    return v0
.end method

.method public static isCurrentOrSystemUser()Z
    .registers 2

    .line 41
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    .line 42
    .local v0, "callingUser":I
    invoke-static {}, Lcom/android/server/broadcastradio/RadioServiceUserController;->getCurrentUser()I

    move-result v1

    if-eq v0, v1, :cond_10

    if-nez v0, :cond_11

    :cond_10
    goto :goto_13

    :cond_11
    const/4 v1, 0x0

    goto :goto_14

    :goto_13
    const/4 v1, 0x1

    :goto_14
    return v1
.end method
