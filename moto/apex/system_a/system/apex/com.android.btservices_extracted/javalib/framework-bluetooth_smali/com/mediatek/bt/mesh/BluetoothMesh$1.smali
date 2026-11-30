.class Lcom/mediatek/bt/mesh/BluetoothMesh$1;
.super Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;
.source "BluetoothMesh.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/bt/mesh/BluetoothMesh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/bt/mesh/BluetoothMesh;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/IBluetoothMeshCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onAdvReport(I[III[I)V
    .registers 13
    .param p1, "addrType"    # I
    .param p2, "addr"    # [I
    .param p3, "rssi"    # I
    .param p4, "reportType"    # I
    .param p5, "data"    # [I

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAdvReport addrType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", addr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rssi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", reportType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 119
    invoke-static {p2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 118
    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_5e

    .line 121
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v1

    move v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onAdvReport(I[III[I)V

    .line 123
    :cond_5e
    return-void
.end method

.method public blacklist onBearerGattStatus(JI)V
    .registers 6
    .param p1, "handle"    # J
    .param p3, "status"    # I

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onBearerGattStatus: handle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onBearerGattStatus(JI)V

    .line 216
    :cond_33
    return-void
.end method

.method public blacklist onConfigReset()V
    .registers 3

    .line 96
    const-string v0, "BluetoothMesh"

    const-string v1, "onConfigReset"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onConfigReset()V

    .line 98
    :cond_18
    return-void
.end method

.method public blacklist onEvtErrorCode(I)V
    .registers 4
    .param p1, "type"    # I

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onEvtErrorCode: type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onEvtErrorCode(I)V

    .line 222
    :cond_29
    return-void
.end method

.method public blacklist onFriendShipStatus(IIF)V
    .registers 6
    .param p1, "addr"    # I
    .param p2, "status"    # I
    .param p3, "timeCost"    # F

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFriendShipStatus addr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " , timeCost="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onFriendShipStatus(IIF)V

    .line 104
    :cond_3d
    return-void
.end method

.method public blacklist onHeartbeat(II)V
    .registers 5
    .param p1, "address"    # I
    .param p2, "active"    # I

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onHeartbeat address="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", active="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onHeartbeat(II)V

    .line 210
    :cond_33
    return-void
.end method

.method public blacklist onIvUpdate(II)V
    .registers 5
    .param p1, "ivIndex"    # I
    .param p2, "state"    # I

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onIvUpdate ivIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onIvUpdate(II)V

    .line 192
    :cond_33
    return-void
.end method

.method public blacklist onKeyRefresh(II)V
    .registers 5
    .param p1, "netKeyIndex"    # I
    .param p2, "phase"    # I

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onKeyRefresh netKeyIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", phase="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onKeyRefresh(II)V

    .line 186
    :cond_33
    return-void
.end method

.method public blacklist onMeshEnabled()V
    .registers 3

    .line 90
    const-string v0, "BluetoothMesh"

    const-string v1, "onMeshEnabled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onMeshEnabled()V

    .line 92
    :cond_18
    return-void
.end method

.method public blacklist onMsgHandler(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;)V
    .registers 5
    .param p1, "modelHandle"    # I
    .param p2, "msg"    # Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMsgHandler"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmModelMap(Lcom/mediatek/bt/mesh/BluetoothMesh;)Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/bt/mesh/MeshModel;

    .line 234
    .local v0, "mModel":Lcom/mediatek/bt/mesh/MeshModel;
    if-eqz v0, :cond_2d

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/bt/mesh/MeshModel;->onMsgHandler(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;)V

    .line 235
    :cond_2d
    return-void
.end method

.method public blacklist onOtaEvent(IIJJJIIIII[I)V
    .registers 32
    .param p1, "eventId"    # I
    .param p2, "errorCode"    # I
    .param p3, "serialNumber"    # J
    .param p5, "firmwareId"    # J
    .param p7, "timeEscaped"    # J
    .param p9, "nodesNum"    # I
    .param p10, "curr_block"    # I
    .param p11, "total_block"    # I
    .param p12, "curr_chunk"    # I
    .param p13, "chunk_mask"    # I
    .param p14, "nodesStatus"    # [I

    .line 109
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onOtaEvent eventId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v15, p1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", errorCode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v14, p2

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", nodesNum="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v13, p9

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",curr_block="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v12, p10

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",total_block="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v11, p11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",curr_chunk="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v9, p12

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",chunk_mask ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v10, p13

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BluetoothMesh"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    iget-object v1, v0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v1}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v1

    if-eqz v1, :cond_8b

    .line 112
    iget-object v1, v0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v1}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v2

    move/from16 v3, p1

    move/from16 v4, p2

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move/from16 v14, p12

    move/from16 v15, p13

    move-object/from16 v16, p14

    invoke-virtual/range {v2 .. v16}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onOtaEvent(IIJJJIIIII[I)V

    .line 114
    :cond_8b
    return-void
.end method

.method public blacklist onOtaMsgHandler(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;)V
    .registers 5
    .param p1, "modelHandle"    # I
    .param p2, "msg"    # Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onOtaMsgHandler"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onOtaMsgHandler(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;)V

    .line 228
    :cond_29
    return-void
.end method

.method public blacklist onProvCapabilities(IIIIIIII)V
    .registers 25
    .param p1, "numberOfElements"    # I
    .param p2, "algorithms"    # I
    .param p3, "publicKeyType"    # I
    .param p4, "staticOOBType"    # I
    .param p5, "outputOobSize"    # I
    .param p6, "outputOobAction"    # I
    .param p7, "inputOobSize"    # I
    .param p8, "inputOobAction"    # I

    .line 141
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProvCapabilities numberOfElements="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v11, p1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", algorithms="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v12, p2

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", publicKeyType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v13, p3

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", staticOOBType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v14, p4

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", outputOobSize="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v15, p5

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", outputOobAction="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v10, p6

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", inputOobSize="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v9, p7

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", inputOobAction="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v8, p8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BluetoothMesh"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    iget-object v1, v0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v1}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v1

    if-eqz v1, :cond_91

    iget-object v1, v0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v1}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v2

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-virtual/range {v2 .. v10}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onProvCapabilities(IIIIIIII)V

    .line 149
    :cond_91
    return-void
.end method

.method public blacklist onProvDone(I[IZZ)V
    .registers 7
    .param p1, "address"    # I
    .param p2, "deviceKey"    # [I
    .param p3, "success"    # Z
    .param p4, "gattBearer"    # Z

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onProvDone address="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", deviceKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", success="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", gattBearer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onProvDone(I[IZZ)V

    .line 180
    :cond_4b
    return-void
.end method

.method public blacklist onProvFactor(I[II)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "buf"    # [I
    .param p3, "bufLen"    # I

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onProvFactor type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", buf[0]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    aget v1, p2, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onProvFactor(I[II)V

    .line 204
    :cond_36
    return-void
.end method

.method public blacklist onProvScanComplete()V
    .registers 3

    .line 127
    const-string v0, "BluetoothMesh"

    const-string v1, "onProvScanComplete"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onProvScanComplete()V

    .line 129
    :cond_18
    return-void
.end method

.method public blacklist onProvShowOobAuthValue([I)V
    .registers 4
    .param p1, "authValue"    # [I

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onProvShowOobAuthValue authValue ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onProvShowOobAuthValue([I)V

    .line 173
    :cond_2d
    return-void
.end method

.method public blacklist onProvShowOobPublicKey([I)V
    .registers 4
    .param p1, "publicKey"    # [I

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onProvShowOobPublicKey publicKey"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onProvShowOobPublicKey([I)V

    .line 167
    :cond_2d
    return-void
.end method

.method public blacklist onPublishTimeoutCallback(I)V
    .registers 4
    .param p1, "modelHandle"    # I

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPublishTimeoutCallback"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmModelMap(Lcom/mediatek/bt/mesh/BluetoothMesh;)Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/bt/mesh/MeshModel;

    .line 241
    .local v0, "mModel":Lcom/mediatek/bt/mesh/MeshModel;
    if-eqz v0, :cond_2d

    invoke-virtual {v0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->onPublishTimeoutCallback(I)V

    .line 242
    :cond_2d
    return-void
.end method

.method public blacklist onRequestOobAuthValue(III)V
    .registers 6
    .param p1, "method"    # I
    .param p2, "action"    # I
    .param p3, "size"    # I

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRequestOobAuthValue method="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", action="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onRequestOobAuthValue(III)V

    .line 161
    :cond_3d
    return-void
.end method

.method public blacklist onRequestOobPublicKey()V
    .registers 3

    .line 153
    const-string v0, "BluetoothMesh"

    const-string v1, "onRequestOobPublicKey"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onRequestOobPublicKey()V

    .line 155
    :cond_18
    return-void
.end method

.method public blacklist onScanUnProvDevice([II[II)V
    .registers 7
    .param p1, "uuid"    # [I
    .param p2, "oobInfom"    # I
    .param p3, "uriHash"    # [I
    .param p4, "rssi"    # I

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onScanUnProvDevice uuid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", oobInfom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", uriHash="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_45

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onScanUnProvDevice([II[II)V

    .line 135
    :cond_45
    return-void
.end method

.method public blacklist onSeqChange(I)V
    .registers 4
    .param p1, "seqNumber"    # I

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSeqChange seqNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;->this$0:Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->-$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/bt/mesh/BluetoothMeshCallback;->onSeqChange(I)V

    .line 198
    :cond_29
    return-void
.end method
