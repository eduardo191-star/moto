.class public abstract Landroid/net/connectivity/com/android/net/module/util/TimerFdUtils;
.super Ljava/lang/Object;
.source "TimerFdUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TimerFdUtils"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method static createTimerFileDescriptor()I
    .registers 3

    .line 33
    :try_start_0
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/CommonConnectivityJni;->createTimerFd()I

    move-result v0
    :try_end_4
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_4} :catch_5

    return v0

    :catch_5
    move-exception v0

    .line 35
    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/TimerFdUtils;->TAG:Ljava/lang/String;

    const-string v2, "createTimerFd failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, -0x1

    return v0
.end method

.method static setExpirationTime(IJ)Z
    .registers 3

    .line 45
    :try_start_0
    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/CommonConnectivityJni;->setTimerFdTime(IJ)V
    :try_end_3
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_3} :catch_5

    const/4 p0, 0x1

    return p0

    :catch_5
    move-exception p0

    .line 47
    sget-object p1, Landroid/net/connectivity/com/android/net/module/util/TimerFdUtils;->TAG:Ljava/lang/String;

    const-string p2, "setExpirationTime failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method
