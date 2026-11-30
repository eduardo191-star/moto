.class public Lvendor/mediatek/hardware/omadm/IOmadm$Default;
.super Ljava/lang/Object;
.source "IOmadm.java"

# interfaces
.implements Lvendor/mediatek/hardware/omadm/IOmadm;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/omadm/IOmadm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public SmsCancelSysUpdate(Ljava/lang/String;)V
    .registers 2
    .param p1, "sms_user_data"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public WapPushSysUpdate(ILjava/lang/String;)V
    .registers 3
    .param p1, "transId"    # I
    .param p2, "pdu"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 53
    const/4 v0, 0x0

    return-object v0
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 49
    const-string v0, ""

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 2

    .line 45
    const/4 v0, 0x0

    return v0
.end method

.method public omadmControllerDispachAdminNetStatus(II)V
    .registers 3
    .param p1, "status"    # I
    .param p2, "netId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 27
    return-void
.end method

.method public omadmNetManagerReply(II)V
    .registers 3
    .param p1, "net_feature"    # I
    .param p2, "enabled"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    return-void
.end method

.method public setResponseFunctions(Lvendor/mediatek/hardware/omadm/IOmadmIndication;)V
    .registers 2
    .param p1, "omadmIndication"    # Lvendor/mediatek/hardware/omadm/IOmadmIndication;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    return-void
.end method

.method public writeBytes([B)V
    .registers 2
    .param p1, "value"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 36
    return-void
.end method

.method public writeEvent(II[B)V
    .registers 4
    .param p1, "request_id"    # I
    .param p2, "length"    # I
    .param p3, "value"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 39
    return-void
.end method

.method public writeInt(I)V
    .registers 2
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 42
    return-void
.end method
