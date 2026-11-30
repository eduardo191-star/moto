.class public Lcom/mediatek/bt/mesh/model/GenericPowerOnOffClientModel;
.super Lcom/mediatek/bt/mesh/MeshModel;
.source "GenericPowerOnOffClientModel.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "GenericPowerOnOffClientModel"


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 3
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 39
    const/16 v0, 0x9

    invoke-direct {p0, p1, v0}, Lcom/mediatek/bt/mesh/MeshModel;-><init>(Lcom/mediatek/bt/mesh/BluetoothMesh;I)V

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist genericOnPowerUpGet()V
    .registers 3

    .line 50
    const-string v0, "GenericPowerOnOffClientModel"

    const-string v1, "genericOnOffGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 52
    return-void
.end method

.method public blacklist genericOnPowerUpSet(I)V
    .registers 4
    .param p1, "onPowerUp"    # I

    .line 55
    const-string v0, "GenericPowerOnOffClientModel"

    const-string v1, "genericOnPowerUpSet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket(I)V

    .line 57
    return-void
.end method

.method public blacklist genericOnPowerUpSetUnacknowledged(I)V
    .registers 4
    .param p1, "onPowerUp"    # I

    .line 60
    const-string v0, "GenericPowerOnOffClientModel"

    const-string v1, "genericOnPowerUpSetUnacknowledged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket(I)V

    .line 62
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

    .line 44
    const-string v0, "GenericPowerOnOffClientModel"

    const-string v1, "setTxMessageHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    invoke-super/range {p0 .. p8}, Lcom/mediatek/bt/mesh/MeshModel;->setTxMessageHeader(II[IIIIII)V

    .line 46
    return-void
.end method
