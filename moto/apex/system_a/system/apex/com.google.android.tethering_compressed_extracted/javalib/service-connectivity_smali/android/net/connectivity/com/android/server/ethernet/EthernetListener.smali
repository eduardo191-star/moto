.class public Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;
.super Ljava/lang/Object;
.source "EthernetListener.java"

# interfaces
.implements Landroid/os/IInterface;


# instance fields
.field private final mFlags:I

.field private final mHasUseRestrictedNetworksPermission:Z

.field private final mListener:Landroid/net/IEthernetServiceListener;


# direct methods
.method public constructor <init>(Landroid/net/IEthernetServiceListener;ZI)V
    .registers 4

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->mListener:Landroid/net/IEthernetServiceListener;

    .line 43
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->mHasUseRestrictedNetworksPermission:Z

    .line 44
    iput p3, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->mFlags:I

    return-void
.end method

.method private isIncludingNcmCallback()Z
    .registers 2

    .line 62
    iget p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->mFlags:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method private shouldNotifyInterfaceStateListener(Ljava/util/EnumSet;)Z
    .registers 5

    .line 66
    invoke-virtual {p1}, Ljava/util/EnumSet;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 67
    const-string p0, "EthernetListener"

    const-string p1, "TrackingReason is empty in onInterfaceStateChanged. This is a bug."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 71
    :cond_f
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-virtual {p1, v0}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_19

    return v2

    .line 72
    :cond_19
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->NCM:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-virtual {p1, v0}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->isIncludingNcmCallback()Z

    move-result p0

    if-eqz p0, :cond_28

    return v2

    :cond_28
    return v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 90
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->mListener:Landroid/net/IEthernetServiceListener;

    invoke-interface {p0}, Landroid/net/IEthernetServiceListener;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public hasUseRestrictedNetworksPermission()Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->mHasUseRestrictedNetworksPermission:Z

    return p0
.end method

.method public onEthernetStateChanged(I)V
    .registers 2

    .line 55
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->mListener:Landroid/net/IEthernetServiceListener;

    invoke-interface {p0, p1}, Landroid/net/IEthernetServiceListener;->onEthernetStateChanged(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_5

    :catch_5
    return-void
.end method

.method public onInterfaceStateChanged(Ljava/lang/String;Ljava/util/EnumSet;IILandroid/net/IpConfiguration;)V
    .registers 6

    .line 79
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->shouldNotifyInterfaceStateListener(Ljava/util/EnumSet;)Z

    move-result p2

    if-nez p2, :cond_7

    goto :goto_c

    .line 82
    :cond_7
    :try_start_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->mListener:Landroid/net/IEthernetServiceListener;

    invoke-interface {p0, p1, p3, p4, p5}, Landroid/net/IEthernetServiceListener;->onInterfaceStateChanged(Ljava/lang/String;IILandroid/net/IpConfiguration;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_c

    :catch_c
    :goto_c
    return-void
.end method
