.class public interface abstract Landroid/net/connectivity/android/net/INetworkMonitor;
.super Ljava/lang/Object;
.source "INetworkMonitor.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/INetworkMonitor$Stub;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 453
    const-string v2, "android$net$INetworkMonitor"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/net/INetworkMonitor;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract forceReevaluation(I)V
.end method

.method public abstract launchCaptivePortalApp()V
.end method

.method public abstract notifyCaptivePortalAppFinished(I)V
.end method

.method public abstract notifyDnsResponse(I)V
.end method

.method public abstract notifyLinkPropertiesChanged(Landroid/net/LinkProperties;)V
.end method

.method public abstract notifyNetworkCapabilitiesChanged(Landroid/net/NetworkCapabilities;)V
.end method

.method public abstract notifyNetworkConnected(Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;)V
.end method

.method public abstract notifyNetworkConnectedParcel(Landroid/net/connectivity/android/net/networkstack/aidl/NetworkMonitorParameters;)V
.end method

.method public abstract notifyNetworkDisconnected()V
.end method

.method public abstract notifyPrivateDnsChanged(Landroid/net/connectivity/android/net/PrivateDnsConfigParcel;)V
.end method

.method public abstract setAcceptPartialConnectivity()V
.end method

.method public abstract start()V
.end method
