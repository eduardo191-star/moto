.class public Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication$Default;
.super Ljava/lang/Object;
.source "ISmartRatSwitchRadioIndication.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/smartratswitch/ISmartRatSwitchRadioIndication;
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

    .line 44
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist codecActiveInd(IIZ)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "instanceId"    # I
    .param p3, "use"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public blacklist codecEmptyInd(IIZ)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "instanceId"    # I
    .param p3, "empty"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    return-void
.end method

.method public blacklist codecFpsInd(III)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "instanceId"    # I
    .param p3, "fps"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 27
    return-void
.end method

.method public blacklist codecResolutionInd(IIII)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "instanceId"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 40
    const-string v0, ""

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 36
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist smartRatSwitchInd(II)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "info"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    return-void
.end method
