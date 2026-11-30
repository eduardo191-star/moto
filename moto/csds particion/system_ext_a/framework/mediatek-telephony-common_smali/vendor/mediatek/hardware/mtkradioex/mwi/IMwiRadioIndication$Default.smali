.class public Lvendor/mediatek/hardware/mtkradioex/mwi/IMwiRadioIndication$Default;
.super Ljava/lang/Object;
.source "IMwiRadioIndication.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/mwi/IMwiRadioIndication;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/mwi/IMwiRadioIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 62
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 58
    const-string v0, ""

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 54
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist onLocationRequest(I[Ljava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "indStgs"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public blacklist onNattKeepAliveChanged(I[Ljava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "indStgs"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    return-void
.end method

.method public blacklist onPdnHandover(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "indStgs"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 27
    return-void
.end method

.method public blacklist onWfcPdnError(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "indStgs"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    return-void
.end method

.method public blacklist onWfcPdnStateChanged(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "indStgs"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    return-void
.end method

.method public blacklist onWifiLock(I[Ljava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "indStgs"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 36
    return-void
.end method

.method public blacklist onWifiMonitoringThreshouldChanged(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "indStgs"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 39
    return-void
.end method

.method public blacklist onWifiPdnActivate(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "indStgs"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 42
    return-void
.end method

.method public blacklist onWifiPdnOOS(I[Ljava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "indStgs"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    return-void
.end method

.method public blacklist onWifiPingRequest(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "indStgs"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 48
    return-void
.end method

.method public blacklist onWifiRoveout(I[Ljava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "indStgs"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 51
    return-void
.end method
