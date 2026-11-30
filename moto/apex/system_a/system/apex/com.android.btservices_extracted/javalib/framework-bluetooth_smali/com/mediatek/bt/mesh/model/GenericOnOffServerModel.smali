.class public Lcom/mediatek/bt/mesh/model/GenericOnOffServerModel;
.super Lcom/mediatek/bt/mesh/MeshModel;
.source "GenericOnOffServerModel.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "GenericOnOffServerModel"


# instance fields
.field private blacklist genericOnOffState:I


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 3
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 41
    const/4 v0, 0x7

    invoke-direct {p0, p1, v0}, Lcom/mediatek/bt/mesh/MeshModel;-><init>(Lcom/mediatek/bt/mesh/BluetoothMesh;I)V

    .line 42
    return-void
.end method


# virtual methods
.method public blacklist genericOnOffStatus(III)V
    .registers 6
    .param p1, "presentOnOff"    # I
    .param p2, "targetOnOff"    # I
    .param p3, "remainingTime"    # I

    .line 52
    const-string v0, "GenericOnOffServerModel"

    const-string v1, "genericOnOffStatus"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    invoke-super {p0, p1, p2, p3}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket(III)V

    .line 54
    return-void
.end method

.method public blacklist getGenericOnOffState()I
    .registers 3

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getGenericOnOffState state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/bt/mesh/model/GenericOnOffServerModel;->genericOnOffState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GenericOnOffServerModel"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    iget v0, p0, Lcom/mediatek/bt/mesh/model/GenericOnOffServerModel;->genericOnOffState:I

    return v0
.end method

.method public blacklist setGenericOnOffState(I)V
    .registers 4
    .param p1, "state"    # I

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setGenericOnOffState state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GenericOnOffServerModel"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    iput p1, p0, Lcom/mediatek/bt/mesh/model/GenericOnOffServerModel;->genericOnOffState:I

    .line 60
    return-void
.end method

.method public blacklist setTxMessageHeader(II[IIIIII)V
    .registers 11
    .param p1, "dstAddrType"    # I
    .param p2, "dst"    # I
    .param p3, "virtualUUID"    # [I
    .param p4, "src"    # I
    .param p5, "ttl"    # I
    .param p6, "netKeyIndex"    # I
    .param p7, "appKeyIndex"    # I
    .param p8, "msgOpCode"    # I

    .line 46
    const-string v0, "GenericOnOffServerModel"

    const-string v1, "setTxMessageHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    invoke-super/range {p0 .. p8}, Lcom/mediatek/bt/mesh/MeshModel;->setTxMessageHeader(II[IIIIII)V

    .line 48
    return-void
.end method
