.class public Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Default;
.super Ljava/lang/Object;
.source "IMtkRadioExDataIndication.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication;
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

    .line 65
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist dedicatedBearerActivationInd(ILvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "ddcData"    # Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public blacklist dedicatedBearerDeactivationInd(II)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "cid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    return-void
.end method

.method public blacklist dedicatedBearerModificationInd(ILvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "ddcData"    # Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 27
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 61
    const-string v0, ""

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 57
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist mobileDataUsageInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "data"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    return-void
.end method

.method public blacklist networkRejectCauseInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "data"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    return-void
.end method

.method public blacklist onDsdaChangedInd(II)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    return-void
.end method

.method public blacklist onMdDataRetryCountReset(I)V
    .registers 2
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 36
    return-void
.end method

.method public blacklist onNwLimitInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "state"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 48
    return-void
.end method

.method public blacklist onPlmnDataInd(ILvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "plmnMvnoInfo"    # Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 39
    return-void
.end method

.method public blacklist pcoDataAfterAttached(ILvendor/mediatek/hardware/mtkradioex/data/PcoDataAttachedInfo;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "pcoData"    # Lvendor/mediatek/hardware/mtkradioex/data/PcoDataAttachedInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 42
    return-void
.end method

.method public blacklist postUrspRule(IILjava/lang/String;[Lvendor/mediatek/hardware/mtkradioex/data/UrspRule;)V
    .registers 5
    .param p1, "slotIndex"    # I
    .param p2, "type"    # I
    .param p3, "originalUrsp"    # Ljava/lang/String;
    .param p4, "urspRules"    # [Lvendor/mediatek/hardware/mtkradioex/data/UrspRule;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 54
    return-void
.end method

.method public blacklist qualifiedNetworkTypesChangedInd(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "data"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 51
    return-void
.end method
