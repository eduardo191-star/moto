.class public abstract Lcom/android/server/thread/openthread/IOtDaemonCallback$Stub;
.super Landroid/os/Binder;
.source "IOtDaemonCallback.java"

# interfaces
.implements Lcom/android/server/thread/openthread/IOtDaemonCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/openthread/IOtDaemonCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 63
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 64
    const-string v0, "com.android.server.thread.openthread.IOtDaemonCallback"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8

    .line 88
    const-string v0, "com.android.server.thread.openthread.IOtDaemonCallback"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 89
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 92
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    if-eq p1, v1, :cond_46

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3c

    const/4 v0, 0x3

    if-eq p1, v0, :cond_30

    const/4 v0, 0x4

    if-eq p1, v0, :cond_26

    .line 129
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 123
    :cond_26
    sget-object p1, Lcom/android/server/thread/openthread/OnMeshPrefixConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p1

    .line 124
    invoke-interface {p0, p1}, Lcom/android/server/thread/openthread/IOtDaemonCallback;->onPrefixChanged(Ljava/util/List;)V

    goto :goto_55

    .line 116
    :cond_30
    sget-object p1, Lcom/android/server/thread/openthread/BackboneRouterState;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/thread/openthread/BackboneRouterState;

    .line 117
    invoke-interface {p0, p1}, Lcom/android/server/thread/openthread/IOtDaemonCallback;->onBackboneRouterStateChanged(Lcom/android/server/thread/openthread/BackboneRouterState;)V

    goto :goto_55

    .line 109
    :cond_3c
    sget-object p1, Lcom/android/server/thread/openthread/Ipv6AddressInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p1

    .line 110
    invoke-interface {p0, p1}, Lcom/android/server/thread/openthread/IOtDaemonCallback;->onAddressChanged(Ljava/util/List;)V

    goto :goto_55

    .line 100
    :cond_46
    sget-object p1, Lcom/android/server/thread/openthread/OtDaemonState;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/thread/openthread/OtDaemonState;

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p2

    .line 103
    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/thread/openthread/IOtDaemonCallback;->onStateChanged(Lcom/android/server/thread/openthread/OtDaemonState;J)V

    :goto_55
    return v1
.end method
