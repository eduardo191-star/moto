.class public Lcom/mediatek/bt/mesh/model/HealthServerModel;
.super Lcom/mediatek/bt/mesh/MeshModel;
.source "HealthServerModel.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "HealthServerModel"


# instance fields
.field private blacklist attentionTimerState:I

.field private blacklist currentFaultState:I

.field private blacklist healthPeriodState:I

.field private blacklist registeredFaultState:I


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 3
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 45
    const/4 v0, 0x5

    invoke-direct {p0, p1, v0}, Lcom/mediatek/bt/mesh/MeshModel;-><init>(Lcom/mediatek/bt/mesh/BluetoothMesh;I)V

    .line 46
    return-void
.end method


# virtual methods
.method public blacklist getAttentionTimerState()I
    .registers 2

    .line 119
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HealthServerModel;->attentionTimerState:I

    return v0
.end method

.method public blacklist getCurrentFaultState()I
    .registers 2

    .line 107
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HealthServerModel;->currentFaultState:I

    return v0
.end method

.method public blacklist getHealthPeriodState()I
    .registers 2

    .line 115
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HealthServerModel;->healthPeriodState:I

    return v0
.end method

.method public blacklist getRegisteredFaultState()I
    .registers 2

    .line 111
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HealthServerModel;->registeredFaultState:I

    return v0
.end method

.method public blacklist healthAttentionStatus(I)V
    .registers 2
    .param p1, "attention"    # I

    .line 86
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket(I)V

    .line 87
    return-void
.end method

.method public blacklist healthCurrentStatus(II[I)V
    .registers 8
    .param p1, "testId"    # I
    .param p2, "companyId"    # I
    .param p3, "faultArray"    # [I

    .line 60
    array-length v0, p3

    add-int/lit8 v0, v0, 0x2

    new-array v0, v0, [I

    .line 61
    .local v0, "params":[I
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 62
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, v2

    .line 63
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_18
    array-length v2, p3

    if-ge v1, v2, :cond_24

    .line 64
    add-int/lit8 v2, v1, 0x2

    aget v3, p3, v1

    aput v3, v0, v2

    .line 63
    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 66
    .end local v1    # "i":I
    :cond_24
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

    const-string v2, "HealthServerModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 68
    return-void
.end method

.method public blacklist healthFaultStatus(II[I)V
    .registers 8
    .param p1, "testId"    # I
    .param p2, "companyId"    # I
    .param p3, "faultArray"    # [I

    .line 71
    array-length v0, p3

    add-int/lit8 v0, v0, 0x2

    new-array v0, v0, [I

    .line 72
    .local v0, "params":[I
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 73
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, v2

    .line 74
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_18
    array-length v2, p3

    if-ge v1, v2, :cond_24

    .line 75
    add-int/lit8 v2, v1, 0x2

    aget v3, p3, v1

    aput v3, v0, v2

    .line 74
    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 77
    .end local v1    # "i":I
    :cond_24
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

    const-string v2, "HealthServerModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 79
    return-void
.end method

.method public blacklist healthPeriodStatus(I)V
    .registers 2
    .param p1, "fastPeriodDevisor"    # I

    .line 82
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket(I)V

    .line 83
    return-void
.end method

.method public blacklist setAttentionTimerState(I)V
    .registers 2
    .param p1, "state"    # I

    .line 103
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HealthServerModel;->attentionTimerState:I

    .line 104
    return-void
.end method

.method public blacklist setCurrentFaultState(I)V
    .registers 2
    .param p1, "state"    # I

    .line 91
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HealthServerModel;->currentFaultState:I

    .line 92
    return-void
.end method

.method public blacklist setHealthPeriodState(I)V
    .registers 2
    .param p1, "state"    # I

    .line 99
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HealthServerModel;->healthPeriodState:I

    .line 100
    return-void
.end method

.method public blacklist setRegisteredFaultState(I)V
    .registers 2
    .param p1, "state"    # I

    .line 95
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HealthServerModel;->registeredFaultState:I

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

    .line 50
    const-string v0, "HealthServerModel"

    const-string v1, "setTxMessageHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    invoke-super/range {p0 .. p8}, Lcom/mediatek/bt/mesh/MeshModel;->setTxMessageHeader(II[IIIIII)V

    .line 52
    return-void
.end method
