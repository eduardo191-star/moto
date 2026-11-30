.class public Lcom/mediatek/bt/mesh/model/CtlServerModel;
.super Lcom/mediatek/bt/mesh/MeshModel;
.source "CtlServerModel.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "CtlServerModel"


# instance fields
.field private blacklist genericLevelState:I

.field private blacklist lightCTLDeltaUVDefaultState:I

.field private blacklist lightCTLDeltaUVState:I

.field private blacklist lightCTLState:I

.field private blacklist lightCTLTemperatureDefaultState:I

.field private blacklist lightCTLTemperatureRangeState:I

.field private blacklist lightCTLTemperatureState:I


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 3
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 48
    const/16 v0, 0x1f4

    invoke-direct {p0, p1, v0}, Lcom/mediatek/bt/mesh/MeshModel;-><init>(Lcom/mediatek/bt/mesh/BluetoothMesh;I)V

    .line 49
    return-void
.end method


# virtual methods
.method public blacklist getGenericLevelState()I
    .registers 2

    .line 162
    iget v0, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->genericLevelState:I

    return v0
.end method

.method public blacklist getLightCtlDeltaUvDefaultState()I
    .registers 2

    .line 146
    iget v0, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLDeltaUVDefaultState:I

    return v0
.end method

.method public blacklist getLightCtlDeltaUvState()I
    .registers 2

    .line 122
    iget v0, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLDeltaUVState:I

    return v0
.end method

.method public blacklist getLightCtlState()I
    .registers 2

    .line 114
    iget v0, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLState:I

    return v0
.end method

.method public blacklist getLightCtlTemperatureDefaultState()I
    .registers 2

    .line 138
    iget v0, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLTemperatureDefaultState:I

    return v0
.end method

.method public blacklist getLightCtlTemperatureRangeState()I
    .registers 2

    .line 130
    iget v0, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLTemperatureRangeState:I

    return v0
.end method

.method public blacklist getLightCtlTemperatureState()I
    .registers 2

    .line 154
    iget v0, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLTemperatureState:I

    return v0
.end method

.method public blacklist lightCtlDefaultStatus(III)V
    .registers 9
    .param p1, "lightness"    # I
    .param p2, "temperature"    # I
    .param p3, "deltaUV"    # I

    .line 98
    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 99
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 100
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 101
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x2

    aput v1, v0, v4

    .line 102
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v4, 0x3

    aput v1, v0, v4

    .line 103
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x4

    aput v1, v0, v2

    .line 104
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x5

    aput v1, v0, v2

    .line 105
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

    const-string v2, "CtlServerModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 107
    return-void
.end method

.method public blacklist lightCtlStatus(IIIII)V
    .registers 11
    .param p1, "presentCTLLightness"    # I
    .param p2, "presentCTLTemperature"    # I
    .param p3, "targetCTLLightness"    # I
    .param p4, "targetCTLTemperature"    # I
    .param p5, "remainingTime"    # I

    .line 72
    const/16 v0, 0x9

    new-array v0, v0, [I

    .line 73
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 74
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 75
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x2

    aput v1, v0, v4

    .line 76
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v4, 0x3

    aput v1, v0, v4

    .line 77
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x4

    aput v1, v0, v4

    .line 78
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v4, 0x5

    aput v1, v0, v4

    .line 79
    invoke-super {p0, p4}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x6

    aput v1, v0, v2

    .line 80
    invoke-super {p0, p4}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x7

    aput v1, v0, v2

    .line 81
    const/16 v1, 0x8

    aput p5, v0, v1

    .line 82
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

    const-string v2, "CtlServerModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 84
    return-void
.end method

.method public blacklist lightCtlTemperatureRangeStatus(III)V
    .registers 9
    .param p1, "statusCode"    # I
    .param p2, "RangeMin"    # I
    .param p3, "RangeMax"    # I

    .line 87
    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 88
    .local v0, "params":[I
    const/4 v1, 0x0

    aput p1, v0, v1

    .line 89
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v2

    aget v2, v2, v1

    const/4 v3, 0x1

    aput v2, v0, v3

    .line 90
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v2

    aget v2, v2, v3

    const/4 v4, 0x2

    aput v2, v0, v4

    .line 91
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v2

    aget v1, v2, v1

    const/4 v2, 0x3

    aput v1, v0, v2

    .line 92
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x4

    aput v1, v0, v2

    .line 93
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

    const-string v2, "CtlServerModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 95
    return-void
.end method

.method public blacklist setGenericLevelState(I)V
    .registers 2
    .param p1, "genericLevelState"    # I

    .line 158
    iput p1, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->genericLevelState:I

    .line 159
    return-void
.end method

.method public blacklist setLightCtlDeltaUvDefaultState(I)V
    .registers 2
    .param p1, "lightCTLDeltaUVDefaultState"    # I

    .line 142
    iput p1, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLDeltaUVDefaultState:I

    .line 143
    return-void
.end method

.method public blacklist setLightCtlDeltaUvState(I)V
    .registers 2
    .param p1, "lightCTLDeltaUVState"    # I

    .line 118
    iput p1, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLDeltaUVState:I

    .line 119
    return-void
.end method

.method public blacklist setLightCtlState(I)V
    .registers 2
    .param p1, "lightCTLState"    # I

    .line 110
    iput p1, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLState:I

    .line 111
    return-void
.end method

.method public blacklist setLightCtlTemperatureDefaultState(I)V
    .registers 2
    .param p1, "lightCTLTemperatureDefaultState"    # I

    .line 134
    iput p1, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLTemperatureDefaultState:I

    .line 135
    return-void
.end method

.method public blacklist setLightCtlTemperatureRangeState(I)V
    .registers 2
    .param p1, "lightCTLTemperatureRangeState"    # I

    .line 126
    iput p1, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLTemperatureRangeState:I

    .line 127
    return-void
.end method

.method public blacklist setLightCtlTemperatureState(I)V
    .registers 2
    .param p1, "lightCTLTemperatureState"    # I

    .line 150
    iput p1, p0, Lcom/mediatek/bt/mesh/model/CtlServerModel;->lightCTLTemperatureState:I

    .line 151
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

    .line 53
    const-string v0, "CtlServerModel"

    const-string v1, "setTxMessageHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    invoke-super/range {p0 .. p8}, Lcom/mediatek/bt/mesh/MeshModel;->setTxMessageHeader(II[IIIIII)V

    .line 55
    return-void
.end method
