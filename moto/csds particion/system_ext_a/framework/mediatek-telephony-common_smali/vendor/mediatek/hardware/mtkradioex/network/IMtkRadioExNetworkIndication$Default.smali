.class public Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Default;
.super Ljava/lang/Object;
.source "IMtkRadioExNetworkIndication.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication;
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

    .line 86
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist currentSignalStrengthWithWcdmaEcioInd(ILvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "signalStrength"    # Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 82
    const-string v0, ""

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 78
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist iwlanRegistrationStateInd(II)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 75
    return-void
.end method

.method public blacklist networkBandInfoInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "state"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    return-void
.end method

.method public blacklist networkInfoInd(I[Ljava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "networkinfo"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 27
    return-void
.end method

.method public blacklist nrCaBandChangeInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "bands"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    return-void
.end method

.method public blacklist nrSysInfoInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "nrSysInfos"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    return-void
.end method

.method public blacklist on5GUWInfoInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "data"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 36
    return-void
.end method

.method public blacklist onMccMncChanged(ILjava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "mccmnc"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 39
    return-void
.end method

.method public blacklist onNwCfgInfoInd(IZZZ)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "mimo"    # Z
    .param p3, "qam_256"    # Z
    .param p4, "qam_ul64"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 42
    return-void
.end method

.method public blacklist onNwRrcStateInd(III)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "rat"    # I
    .param p3, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    return-void
.end method

.method public blacklist onPseudoCellInfoInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "cellInfo"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 48
    return-void
.end method

.method public blacklist responseCsNetworkStateChangeInd(I[Ljava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "state"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 51
    return-void
.end method

.method public blacklist responseFemtocellInfo(I[Ljava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "info"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 54
    return-void
.end method

.method public blacklist responseLteNetworkInfo(II)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "lteBand"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 57
    return-void
.end method

.method public blacklist responseModulationInfoInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "modulation"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 60
    return-void
.end method

.method public blacklist responseNetworkEventInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "event"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 63
    return-void
.end method

.method public blacklist responsePsNetworkStateChangeInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "state"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 66
    return-void
.end method

.method public blacklist sib16TimeInfoInd(ILjava/lang/String;J)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "sib16Time"    # Ljava/lang/String;
    .param p3, "receivedTime"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 69
    return-void
.end method

.method public blacklist toeInfoInd(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "longName"    # Ljava/lang/String;
    .param p3, "shortName"    # Ljava/lang/String;
    .param p4, "numeric"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 72
    return-void
.end method
