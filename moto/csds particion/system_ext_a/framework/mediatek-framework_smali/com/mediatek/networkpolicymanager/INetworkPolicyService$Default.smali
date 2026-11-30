.class public Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Default;
.super Ljava/lang/Object;
.source "INetworkPolicyService.java"

# interfaces
.implements Lcom/mediatek/networkpolicymanager/INetworkPolicyService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist addFastSwitchListener(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;Landroid/os/Bundle;)V
    .registers 3
    .param p1, "listener"    # Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
    .param p2, "b"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 84
    return-void
.end method

.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 107
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z
    .registers 3
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 68
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 2
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 93
    return-void
.end method

.method public blacklist configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 3
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 103
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist versionSupported(Ljava/lang/String;)I
    .registers 3
    .param p1, "feature"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 56
    const/4 v0, 0x0

    return v0
.end method
