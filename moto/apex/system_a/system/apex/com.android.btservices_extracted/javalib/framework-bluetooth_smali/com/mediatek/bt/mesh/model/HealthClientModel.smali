.class public Lcom/mediatek/bt/mesh/model/HealthClientModel;
.super Lcom/mediatek/bt/mesh/MeshModel;
.source "HealthClientModel.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "HealthClientModel"


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 3
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 39
    const/4 v0, 0x6

    invoke-direct {p0, p1, v0}, Lcom/mediatek/bt/mesh/MeshModel;-><init>(Lcom/mediatek/bt/mesh/BluetoothMesh;I)V

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist healthAttentionGet()V
    .registers 1

    .line 99
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 100
    return-void
.end method

.method public blacklist healthAttentionSet(I)V
    .registers 2
    .param p1, "attention"    # I

    .line 103
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket(I)V

    .line 104
    return-void
.end method

.method public blacklist healthAttentionSetUnacknowledged(I)V
    .registers 2
    .param p1, "attention"    # I

    .line 107
    invoke-virtual {p0, p1}, Lcom/mediatek/bt/mesh/model/HealthClientModel;->healthAttentionSet(I)V

    .line 108
    return-void
.end method

.method public blacklist healthFaultClear(I)V
    .registers 5
    .param p1, "companyId"    # I

    .line 62
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 63
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 64
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, v2

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "params:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HealthClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 67
    return-void
.end method

.method public blacklist healthFaultClearUnacknowledged(I)V
    .registers 2
    .param p1, "companyId"    # I

    .line 70
    invoke-virtual {p0, p1}, Lcom/mediatek/bt/mesh/model/HealthClientModel;->healthFaultClear(I)V

    .line 71
    return-void
.end method

.method public blacklist healthFaultGet(I)V
    .registers 5
    .param p1, "companyId"    # I

    .line 54
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 55
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 56
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, v2

    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "params:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HealthClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 59
    return-void
.end method

.method public blacklist healthFaultTest(II)V
    .registers 6
    .param p1, "testId"    # I
    .param p2, "companyId"    # I

    .line 74
    const/4 v0, 0x3

    new-array v0, v0, [I

    .line 75
    .local v0, "params":[I
    const/4 v1, 0x0

    aput p1, v0, v1

    .line 76
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v2

    aget v1, v2, v1

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 77
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x2

    aput v1, v0, v2

    .line 78
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "params:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HealthClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 80
    return-void
.end method

.method public blacklist healthFaultTestUnacknowledged(II)V
    .registers 3
    .param p1, "testId"    # I
    .param p2, "companyId"    # I

    .line 83
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/bt/mesh/model/HealthClientModel;->healthFaultTest(II)V

    .line 84
    return-void
.end method

.method public blacklist healthPeriodGet()V
    .registers 1

    .line 87
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 88
    return-void
.end method

.method public blacklist healthPeriodSet(I)V
    .registers 2
    .param p1, "fastPeriodDivisor"    # I

    .line 91
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket(I)V

    .line 92
    return-void
.end method

.method public blacklist healthPeriodSetUnacknowledged(I)V
    .registers 2
    .param p1, "fastPeriodDivisor"    # I

    .line 95
    invoke-virtual {p0, p1}, Lcom/mediatek/bt/mesh/model/HealthClientModel;->healthPeriodSet(I)V

    .line 96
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
    const-string v0, "HealthClientModel"

    const-string v1, "setTxMessageHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    invoke-super/range {p0 .. p8}, Lcom/mediatek/bt/mesh/MeshModel;->setTxMessageHeader(II[IIIIII)V

    .line 46
    return-void
.end method
