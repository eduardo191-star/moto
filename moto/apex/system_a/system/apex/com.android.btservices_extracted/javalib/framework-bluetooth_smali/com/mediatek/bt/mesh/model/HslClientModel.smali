.class public Lcom/mediatek/bt/mesh/model/HslClientModel;
.super Lcom/mediatek/bt/mesh/MeshModel;
.source "HslClientModel.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "HslClientModel"


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 3
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 39
    const/16 v0, 0xd

    invoke-direct {p0, p1, v0}, Lcom/mediatek/bt/mesh/MeshModel;-><init>(Lcom/mediatek/bt/mesh/BluetoothMesh;I)V

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist lightHslDefaultGet()V
    .registers 1

    .line 89
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 90
    return-void
.end method

.method public blacklist lightHslDefaultSet(III)V
    .registers 9
    .param p1, "lightness"    # I
    .param p2, "hue"    # I
    .param p3, "saturation"    # I

    .line 93
    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 94
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 95
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 96
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x2

    aput v1, v0, v4

    .line 97
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v4, 0x3

    aput v1, v0, v4

    .line 98
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x4

    aput v1, v0, v2

    .line 99
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x5

    aput v1, v0, v2

    .line 100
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

    const-string v2, "HslClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 102
    return-void
.end method

.method public blacklist lightHslDefaultSetUnacknowledged(III)V
    .registers 4
    .param p1, "lightness"    # I
    .param p2, "hue"    # I
    .param p3, "saturation"    # I

    .line 105
    invoke-virtual {p0, p1, p2, p3}, Lcom/mediatek/bt/mesh/model/HslClientModel;->lightHslDefaultSet(III)V

    .line 106
    return-void
.end method

.method public blacklist lightHslGet()V
    .registers 1

    .line 62
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 63
    return-void
.end method

.method public blacklist lightHslHueGet(IIII)V
    .registers 7
    .param p1, "hue"    # I
    .param p2, "tid"    # I
    .param p3, "transitionTime"    # I
    .param p4, "delay"    # I

    .line 131
    const-string v0, "HslClientModel"

    const-string v1, "lightHSLHueGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 133
    return-void
.end method

.method public blacklist lightHslHueSet(IIII)V
    .registers 8
    .param p1, "hue"    # I
    .param p2, "tid"    # I
    .param p3, "transitionTime"    # I
    .param p4, "delay"    # I

    .line 136
    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 137
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 138
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, v2

    .line 139
    const/4 v1, 0x2

    aput p2, v0, v1

    .line 140
    const/4 v1, 0x3

    aput p3, v0, v1

    .line 141
    const/4 v1, 0x4

    aput p4, v0, v1

    .line 142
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

    const-string v2, "HslClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 144
    return-void
.end method

.method public blacklist lightHslHueSetUnacknowledged(IIII)V
    .registers 5
    .param p1, "hue"    # I
    .param p2, "tid"    # I
    .param p3, "transitionTime"    # I
    .param p4, "delay"    # I

    .line 147
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mediatek/bt/mesh/model/HslClientModel;->lightHslHueSet(IIII)V

    .line 148
    return-void
.end method

.method public blacklist lightHslRangeGet()V
    .registers 1

    .line 109
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 110
    return-void
.end method

.method public blacklist lightHslRangeSet(IIII)V
    .registers 10
    .param p1, "hueRangeMin"    # I
    .param p2, "hueRangeMax"    # I
    .param p3, "saturationRangeMin"    # I
    .param p4, "saturationRangeMax"    # I

    .line 113
    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 114
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 115
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 116
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x2

    aput v1, v0, v4

    .line 117
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v4, 0x3

    aput v1, v0, v4

    .line 118
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x4

    aput v1, v0, v4

    .line 119
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v4, 0x5

    aput v1, v0, v4

    .line 120
    invoke-super {p0, p4}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x6

    aput v1, v0, v2

    .line 121
    invoke-super {p0, p4}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x7

    aput v1, v0, v2

    .line 122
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

    const-string v2, "HslClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 124
    return-void
.end method

.method public blacklist lightHslRangeSetUnacknowledged(IIII)V
    .registers 5
    .param p1, "hueRangeMin"    # I
    .param p2, "hueRangeMax"    # I
    .param p3, "saturationRangeMin"    # I
    .param p4, "saturationRangeMax"    # I

    .line 127
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mediatek/bt/mesh/model/HslClientModel;->lightHslRangeSet(IIII)V

    .line 128
    return-void
.end method

.method public blacklist lightHslSaturationGet()V
    .registers 1

    .line 151
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 152
    return-void
.end method

.method public blacklist lightHslSaturationSet(IIII)V
    .registers 8
    .param p1, "saturation"    # I
    .param p2, "tid"    # I
    .param p3, "transitionTime"    # I
    .param p4, "delay"    # I

    .line 155
    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 156
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 157
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, v2

    .line 158
    const/4 v1, 0x2

    aput p2, v0, v1

    .line 159
    const/4 v1, 0x3

    aput p3, v0, v1

    .line 160
    const/4 v1, 0x4

    aput p4, v0, v1

    .line 161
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

    const-string v2, "HslClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 163
    return-void
.end method

.method public blacklist lightHslSaturationSetUnacknowledged(IIII)V
    .registers 5
    .param p1, "saturation"    # I
    .param p2, "tid"    # I
    .param p3, "transitionTime"    # I
    .param p4, "delay"    # I

    .line 166
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mediatek/bt/mesh/model/HslClientModel;->lightHslSaturationSet(IIII)V

    .line 167
    return-void
.end method

.method public blacklist lightHslSet(IIIIII)V
    .registers 12
    .param p1, "hslLightness"    # I
    .param p2, "hslHue"    # I
    .param p3, "hslSaturation"    # I
    .param p4, "tid"    # I
    .param p5, "transitionTime"    # I
    .param p6, "delay"    # I

    .line 66
    const/16 v0, 0x9

    new-array v0, v0, [I

    .line 67
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 68
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 69
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x2

    aput v1, v0, v4

    .line 70
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v4, 0x3

    aput v1, v0, v4

    .line 71
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x4

    aput v1, v0, v2

    .line 72
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x5

    aput v1, v0, v2

    .line 73
    const/4 v1, 0x6

    aput p4, v0, v1

    .line 74
    const/4 v1, 0x7

    aput p5, v0, v1

    .line 75
    const/16 v1, 0x8

    aput p6, v0, v1

    .line 76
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

    const-string v2, "HslClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 78
    return-void
.end method

.method public blacklist lightHslSetUnacknowledged(IIIIII)V
    .registers 7
    .param p1, "hslLightness"    # I
    .param p2, "hslHue"    # I
    .param p3, "hslSaturation"    # I
    .param p4, "tid"    # I
    .param p5, "transitionTime"    # I
    .param p6, "delay"    # I

    .line 81
    invoke-virtual/range {p0 .. p6}, Lcom/mediatek/bt/mesh/model/HslClientModel;->lightHslSet(IIIIII)V

    .line 82
    return-void
.end method

.method public blacklist lightHslTargetGet()V
    .registers 1

    .line 85
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 86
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
    const-string v0, "HslClientModel"

    const-string v1, "setTxMessageHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    invoke-super/range {p0 .. p8}, Lcom/mediatek/bt/mesh/MeshModel;->setTxMessageHeader(II[IIIIII)V

    .line 46
    return-void
.end method
