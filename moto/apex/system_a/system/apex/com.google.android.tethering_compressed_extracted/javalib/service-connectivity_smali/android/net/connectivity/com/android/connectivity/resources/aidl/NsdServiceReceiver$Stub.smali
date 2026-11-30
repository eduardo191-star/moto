.class public abstract Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver$Stub;
.super Landroid/os/Binder;
.source "NsdServiceReceiver.java"

# interfaces
.implements Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver$Stub$Proxy;
    }
.end annotation


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 48
    :cond_4
    const-string v0, "value=com.android.connectivity.resources.aidl.descriptor.NsdServiceReceiver"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 49
    instance-of v1, v0, Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;

    if-eqz v1, :cond_13

    .line 50
    check-cast v0, Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;

    return-object v0

    .line 52
    :cond_13
    new-instance v0, Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
