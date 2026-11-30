.class public abstract Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant$Stub;
.super Landroid/os/Binder;
.source "IMainlineSupplicant.java"

# interfaces
.implements Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 94
    :cond_4
    const-string v0, "android.system.wifi.mainline_supplicant.IMainlineSupplicant"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 95
    instance-of v1, v0, Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    if-eqz v1, :cond_13

    .line 96
    check-cast v0, Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    return-object v0

    .line 98
    :cond_13
    new-instance v0, Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
