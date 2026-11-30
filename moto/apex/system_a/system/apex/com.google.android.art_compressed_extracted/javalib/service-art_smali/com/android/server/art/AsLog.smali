.class public abstract Lcom/android/server/art/AsLog;
.super Ljava/lang/Object;
.source "AsLog.java"


# direct methods
.method public static d(Ljava/lang/String;)V
    .registers 2

    .line 51
    invoke-static {}, Lcom/android/server/art/AsLog;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static e(Ljava/lang/String;)V
    .registers 2

    .line 75
    invoke-static {}, Lcom/android/server/art/AsLog;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 79
    invoke-static {}, Lcom/android/server/art/AsLog;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static getTag()Ljava/lang/String;
    .registers 1

    .line 39
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/GlobalInjector;->isPreReboot()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "ArtServicePreReboot"

    return-object v0

    :cond_d
    const-string v0, "ArtService"

    return-object v0
.end method

.method public static i(Ljava/lang/String;)V
    .registers 2

    .line 59
    invoke-static {}, Lcom/android/server/art/AsLog;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static w(Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-static {}, Lcom/android/server/art/AsLog;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 71
    invoke-static {}, Lcom/android/server/art/AsLog;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static wtf(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 87
    invoke-static {}, Lcom/android/server/art/AsLog;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0, p1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
