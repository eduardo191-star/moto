.class public Landroid/net/connectivity/com/android/net/module/util/ServiceConnectivityJni;
.super Ljava/lang/Object;
.source "ServiceConnectivityJni.java"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 27
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/ServiceConnectivityJni;

    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/JniUtil;->getJniLibraryName(Ljava/lang/Package;)Ljava/lang/String;

    move-result-object v0

    .line 28
    const-string v1, "android_net_connectivity_com_android_net_module_util_jni"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 31
    const-string v0, "service-connectivity"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void

    .line 33
    :cond_18
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public static native bringUpInterface(Ljava/lang/String;)V
.end method

.method public static native createTimerFd()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation
.end method

.method public static native createTunTap(ZZZLjava/lang/String;)I
.end method

.method public static native getDriverNameForInterface(Ljava/lang/String;)Ljava/lang/String;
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

.method public static native setTunTapCarrierEnabled(Ljava/lang/String;IZ)V
.end method
