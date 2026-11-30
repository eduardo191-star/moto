.class public Lcom/mediatek/networkpolicymanager/INOSListener$Default;
.super Ljava/lang/Object;
.source "INOSListener.java"

# interfaces
.implements Lcom/mediatek/networkpolicymanager/INOSListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicymanager/INOSListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 39
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist onCfgParmChanged(ILandroid/os/Bundle;)V
    .registers 3
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 36
    return-void
.end method

.method public blacklist onLinstenerStateChanged(ZLandroid/os/Bundle;)V
    .registers 3
    .param p1, "active"    # Z
    .param p2, "b"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    return-void
.end method

.method public blacklist onMonitorFullLinkQualityAlarm(IILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "level"    # I
    .param p3, "b"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    return-void
.end method

.method public blacklist onMonitorLocalLinkQualityAlarm(IILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "level"    # I
    .param p3, "b"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public blacklist onMonitorSensitivityChanged(IILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "sensitivity"    # I
    .param p3, "b"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 18
    return-void
.end method

.method public blacklist onMonitorSignalStrengthAlarm(IILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "level"    # I
    .param p3, "b"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 27
    return-void
.end method

.method public blacklist onMonitorStateChanged(IILandroid/os/Bundle;)V
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "state"    # I
    .param p3, "b"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 15
    return-void
.end method

.method public blacklist onServiceDie()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    return-void
.end method
