.class public abstract Lcom/android/server/wifi/mainline_supplicant/ServiceManagerWrapper;
.super Ljava/lang/Object;
.source "ServiceManagerWrapper.java"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 29
    const-string v0, "service-wifi-jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method private static native nativeWaitForService(Ljava/lang/String;)Landroid/os/IBinder;
.end method

.method public static waitForService(Ljava/lang/String;)Landroid/os/IBinder;
    .registers 2

    .line 42
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 45
    :cond_8
    invoke-static {p0}, Lcom/android/server/wifi/mainline_supplicant/ServiceManagerWrapper;->nativeWaitForService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method
