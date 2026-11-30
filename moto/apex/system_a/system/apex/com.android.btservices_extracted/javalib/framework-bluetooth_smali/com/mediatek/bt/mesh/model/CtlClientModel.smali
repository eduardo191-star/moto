.class public Lcom/mediatek/bt/mesh/model/CtlClientModel;
.super Lcom/mediatek/bt/mesh/MeshModel;
.source "CtlClientModel.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "CtlClientModel"


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 3
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 39
    const/16 v0, 0xb

    invoke-direct {p0, p1, v0}, Lcom/mediatek/bt/mesh/MeshModel;-><init>(Lcom/mediatek/bt/mesh/BluetoothMesh;I)V

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist lightCtlDefaultGet()V
    .registers 1

    .line 105
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 106
    return-void
.end method

.method public blacklist lightCtlDefaultSet(III)V
    .registers 10
    .param p1, "lightness"    # I
    .param p2, "temperature"    # I
    .param p3, "deltaUV"    # I

    .line 109
    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 110
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 111
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 112
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x2

    aput v1, v0, v4

    .line 113
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v5, 0x3

    aput v1, v0, v5

    .line 114
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    aput v1, v0, v4

    .line 115
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    aput v1, v0, v5

    .line 116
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

    const-string v2, "CtlClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 118
    return-void
.end method

.method public blacklist lightCtlDefaultSetUnacknowledged(III)V
    .registers 4
    .param p1, "lightness"    # I
    .param p2, "temperature"    # I
    .param p3, "deltaUV"    # I

    .line 121
    invoke-virtual {p0, p1, p2, p3}, Lcom/mediatek/bt/mesh/model/CtlClientModel;->lightCtlDefaultSet(III)V

    .line 122
    return-void
.end method

.method public blacklist lightCtlGet()V
    .registers 1

    .line 61
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 62
    return-void
.end method

.method public blacklist lightCtlSet(IIIIII)V
    .registers 12
    .param p1, "ctlLightness"    # I
    .param p2, "ctlTemperature"    # I
    .param p3, "ctlDeltaUV"    # I
    .param p4, "tid"    # I
    .param p5, "transitionTime"    # I
    .param p6, "delay"    # I

    .line 65
    const/16 v0, 0x9

    new-array v0, v0, [I

    .line 66
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 67
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 68
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x2

    aput v1, v0, v4

    .line 69
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v4, 0x3

    aput v1, v0, v4

    .line 70
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x4

    aput v1, v0, v2

    .line 71
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x5

    aput v1, v0, v2

    .line 72
    const/4 v1, 0x6

    aput p4, v0, v1

    .line 73
    const/4 v1, 0x7

    aput p5, v0, v1

    .line 74
    const/16 v1, 0x8

    aput p6, v0, v1

    .line 75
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

    const-string v2, "CtlClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 77
    return-void
.end method

.method public blacklist lightCtlSetUnacknowledged(IIIIII)V
    .registers 7
    .param p1, "ctlLightness"    # I
    .param p2, "ctlTemperature"    # I
    .param p3, "ctlDeltaUV"    # I
    .param p4, "tid"    # I
    .param p5, "transitionTime"    # I
    .param p6, "delay"    # I

    .line 80
    invoke-virtual/range {p0 .. p6}, Lcom/mediatek/bt/mesh/model/CtlClientModel;->lightCtlSet(IIIIII)V

    .line 81
    return-void
.end method

.method public blacklist lightCtlTemperatureGet()V
    .registers 1

    .line 84
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 85
    return-void
.end method

.method public blacklist lightCtlTemperatureRangeGet()V
    .registers 1

    .line 125
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 126
    return-void
.end method

.method public blacklist lightCtlTemperatureRangeSet(II)V
    .registers 7
    .param p1, "rangeMin"    # I
    .param p2, "rangeMax"    # I

    .line 129
    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 130
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 131
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 132
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x2

    aput v1, v0, v2

    .line 133
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x3

    aput v1, v0, v2

    .line 134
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

    const-string v2, "CtlClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 136
    return-void
.end method

.method public blacklist lightCtlTemperatureRangeSetUnacknowledged(II)V
    .registers 3
    .param p1, "rangeMin"    # I
    .param p2, "rangeMax"    # I

    .line 139
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/bt/mesh/model/CtlClientModel;->lightCtlTemperatureRangeSet(II)V

    .line 140
    return-void
.end method

.method public blacklist lightCtlTemperatureSet(IIIII)V
    .registers 10
    .param p1, "ctlTemperature"    # I
    .param p2, "ctlDeltaUV"    # I
    .param p3, "tid"    # I
    .param p4, "transitionTime"    # I
    .param p5, "delay"    # I

    .line 88
    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 89
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 90
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 91
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x2

    aput v1, v0, v2

    .line 92
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x3

    aput v1, v0, v2

    .line 93
    const/4 v1, 0x4

    aput p3, v0, v1

    .line 94
    const/4 v1, 0x5

    aput p4, v0, v1

    .line 95
    const/4 v1, 0x6

    aput p5, v0, v1

    .line 96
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

    const-string v2, "CtlClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 98
    return-void
.end method

.method public blacklist lightCtlTemperatureSetUnacknowledged(IIIII)V
    .registers 6
    .param p1, "ctlTemperature"    # I
    .param p2, "ctlDeltaUV"    # I
    .param p3, "tid"    # I
    .param p4, "transitionTime"    # I
    .param p5, "delay"    # I

    .line 101
    invoke-virtual/range {p0 .. p5}, Lcom/mediatek/bt/mesh/model/CtlClientModel;->lightCtlTemperatureSet(IIIII)V

    .line 102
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
    const-string v0, "CtlClientModel"

    const-string v1, "setTxMessageHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    invoke-super/range {p0 .. p8}, Lcom/mediatek/bt/mesh/MeshModel;->setTxMessageHeader(II[IIIIII)V

    .line 46
    return-void
.end method
