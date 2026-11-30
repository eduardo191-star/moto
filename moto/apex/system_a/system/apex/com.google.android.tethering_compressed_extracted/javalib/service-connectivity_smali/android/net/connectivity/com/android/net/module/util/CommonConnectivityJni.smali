.class public Landroid/net/connectivity/com/android/net/module/util/CommonConnectivityJni;
.super Ljava/lang/Object;
.source "CommonConnectivityJni.java"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/CommonConnectivityJni;

    .line 36
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/JniUtil;->getJniLibraryName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    .line 37
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public static native createTimerFd()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation
.end method

.method public static native setTimerFdTime(IJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation
.end method

.method public static native waitForService(Ljava/lang/String;)Landroid/os/IBinder;
.end method
