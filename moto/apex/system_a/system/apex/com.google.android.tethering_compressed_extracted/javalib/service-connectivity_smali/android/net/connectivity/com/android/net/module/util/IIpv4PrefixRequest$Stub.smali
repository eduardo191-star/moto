.class public abstract Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest$Stub;
.super Landroid/os/Binder;
.source "IIpv4PrefixRequest.java"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest$Stub$Proxy;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 34
    const-string v0, "value=no.jarjar.com.android.net.module.util.IIpv4PrefixRequest"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 45
    :cond_4
    const-string v0, "value=no.jarjar.com.android.net.module.util.IIpv4PrefixRequest"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 46
    instance-of v1, v0, Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    if-eqz v1, :cond_13

    .line 47
    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    return-object v0

    .line 49
    :cond_13
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8

    .line 58
    const-string v0, "value=no.jarjar.com.android.net.module.util.IIpv4PrefixRequest"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 59
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 62
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    if-eq p1, v1, :cond_1d

    .line 77
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 70
    :cond_1d
    sget-object p1, Landroid/net/IpPrefix;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/IpPrefix;

    .line 71
    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;->onIpv4PrefixConflict(Landroid/net/IpPrefix;)V

    .line 72
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1
.end method
