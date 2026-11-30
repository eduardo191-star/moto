.class public Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Default;
.super Ljava/lang/Object;
.source "IBluetoothMeshCallback.java"

# interfaces
.implements Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 89
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist onAdvReport(I[III[I)V
    .registers 6
    .param p1, "addr_type"    # I
    .param p2, "addr"    # [I
    .param p3, "rssi"    # I
    .param p4, "report_type"    # I
    .param p5, "data"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    return-void
.end method

.method public blacklist onBearerGattStatus(JI)V
    .registers 4
    .param p1, "handle"    # J
    .param p3, "status"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 74
    return-void
.end method

.method public blacklist onConfigReset()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public blacklist onEvtErrorCode(I)V
    .registers 2
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 77
    return-void
.end method

.method public blacklist onFriendShipStatus(IIF)V
    .registers 4
    .param p1, "addr"    # I
    .param p2, "status"    # I
    .param p3, "timeCost"    # F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    return-void
.end method

.method public blacklist onHeartbeat(II)V
    .registers 3
    .param p1, "address"    # I
    .param p2, "active"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 71
    return-void
.end method

.method public blacklist onIvUpdate(II)V
    .registers 3
    .param p1, "ivIndex"    # I
    .param p2, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 62
    return-void
.end method

.method public blacklist onKeyRefresh(II)V
    .registers 3
    .param p1, "netKeyIndex"    # I
    .param p2, "phase"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 59
    return-void
.end method

.method public blacklist onMeshEnabled()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 17
    return-void
.end method

.method public blacklist onMsgHandler(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;)V
    .registers 3
    .param p1, "modelHandle"    # I
    .param p2, "msg"    # Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 83
    return-void
.end method

.method public blacklist onOtaEvent(IIJJJIIIII[I)V
    .registers 15
    .param p1, "event_id"    # I
    .param p2, "error_code"    # I
    .param p3, "serial_number"    # J
    .param p5, "firmware_id"    # J
    .param p7, "time_escaped"    # J
    .param p9, "nodes_num"    # I
    .param p10, "curr_block"    # I
    .param p11, "total_block"    # I
    .param p12, "curr_chunk"    # I
    .param p13, "chunk_mask"    # I
    .param p14, "nodes_status"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 27
    return-void
.end method

.method public blacklist onOtaMsgHandler(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;)V
    .registers 3
    .param p1, "modelHandle"    # I
    .param p2, "msg"    # Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 80
    return-void
.end method

.method public blacklist onProvCapabilities(IIIIIIII)V
    .registers 9
    .param p1, "numberOfElements"    # I
    .param p2, "algorithms"    # I
    .param p3, "publicKeyType"    # I
    .param p4, "staticOOBType"    # I
    .param p5, "outputOobSize"    # I
    .param p6, "outputOobAction"    # I
    .param p7, "inputOobSize"    # I
    .param p8, "inputOobAction"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 39
    return-void
.end method

.method public blacklist onProvDone(I[IZZ)V
    .registers 5
    .param p1, "address"    # I
    .param p2, "deviceKey"    # [I
    .param p3, "success"    # Z
    .param p4, "gatt_bearer"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 56
    return-void
.end method

.method public blacklist onProvFactor(I[II)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "buf"    # [I
    .param p3, "bufLen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 68
    return-void
.end method

.method public blacklist onProvScanComplete()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    return-void
.end method

.method public blacklist onProvShowOobAuthValue([I)V
    .registers 2
    .param p1, "authValue"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 53
    return-void
.end method

.method public blacklist onProvShowOobPublicKey([I)V
    .registers 2
    .param p1, "publicKey"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 49
    return-void
.end method

.method public blacklist onPublishTimeoutCallback(I)V
    .registers 2
    .param p1, "modelHandle"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 86
    return-void
.end method

.method public blacklist onRequestOobAuthValue(III)V
    .registers 4
    .param p1, "method"    # I
    .param p2, "action"    # I
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 46
    return-void
.end method

.method public blacklist onRequestOobPublicKey()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 42
    return-void
.end method

.method public blacklist onScanUnProvDevice([II[II)V
    .registers 5
    .param p1, "uuid"    # [I
    .param p2, "oobInfom"    # I
    .param p3, "uriHash"    # [I
    .param p4, "rssi"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 36
    return-void
.end method

.method public blacklist onSeqChange(I)V
    .registers 2
    .param p1, "seqNumber"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 65
    return-void
.end method
