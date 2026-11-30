.class public Lcom/mediatek/bt/mesh/model/HslServerModel;
.super Lcom/mediatek/bt/mesh/MeshModel;
.source "HslServerModel.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "HslServerModel"


# instance fields
.field private blacklist genericLevelState:I

.field private blacklist lightHSLHueDefaultState:I

.field private blacklist lightHSLHueRangeState:I

.field private blacklist lightHSLHueState:I

.field private blacklist lightHSLSaturationDefaultState:I

.field private blacklist lightHSLSaturationRangeState:I

.field private blacklist lightHSLSaturationState:I

.field private blacklist lightHSLState:I


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 3
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 49
    const/16 v0, 0x1f4

    invoke-direct {p0, p1, v0}, Lcom/mediatek/bt/mesh/MeshModel;-><init>(Lcom/mediatek/bt/mesh/BluetoothMesh;I)V

    .line 50
    return-void
.end method


# virtual methods
.method public blacklist getGenericLevelState()I
    .registers 2

    .line 169
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->genericLevelState:I

    return v0
.end method

.method public blacklist getLightHslHueDefaultState()I
    .registers 2

    .line 129
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLHueDefaultState:I

    return v0
.end method

.method public blacklist getLightHslHueRangeState()I
    .registers 2

    .line 121
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLHueRangeState:I

    return v0
.end method

.method public blacklist getLightHslHueState()I
    .registers 2

    .line 153
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLHueState:I

    return v0
.end method

.method public blacklist getLightHslSaturationDefaultState()I
    .registers 2

    .line 145
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLSaturationDefaultState:I

    return v0
.end method

.method public blacklist getLightHslSaturationRangeState()I
    .registers 2

    .line 137
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLSaturationRangeState:I

    return v0
.end method

.method public blacklist getLightHslSaturationState()I
    .registers 2

    .line 161
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLSaturationState:I

    return v0
.end method

.method public blacklist getLightHslState()I
    .registers 2

    .line 113
    iget v0, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLState:I

    return v0
.end method

.method public blacklist lightHslDefaultStatus(III)V
    .registers 9
    .param p1, "lightness"    # I
    .param p2, "hue"    # I
    .param p3, "saturation"    # I

    .line 97
    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 98
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 99
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 100
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x2

    aput v1, v0, v4

    .line 101
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v4, 0x3

    aput v1, v0, v4

    .line 102
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x4

    aput v1, v0, v2

    .line 103
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x5

    aput v1, v0, v2

    .line 104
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

    const-string v2, "HslServerModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 106
    return-void
.end method

.method public blacklist lightHslStatus(IIII)V
    .registers 10
    .param p1, "hslLightness"    # I
    .param p2, "hslHue"    # I
    .param p3, "hslSaturation"    # I
    .param p4, "remainingTime"    # I

    .line 71
    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 72
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 73
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 74
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x2

    aput v1, v0, v4

    .line 75
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v4, 0x3

    aput v1, v0, v4

    .line 76
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x4

    aput v1, v0, v2

    .line 77
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x5

    aput v1, v0, v2

    .line 78
    const/4 v1, 0x6

    aput p4, v0, v1

    .line 79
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

    const-string v2, "HslServerModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 81
    return-void
.end method

.method public blacklist lightHslTargetStatus(IIII)V
    .registers 10
    .param p1, "hslLightnessTarget"    # I
    .param p2, "hslHueTarget"    # I
    .param p3, "hslSaturationTarget"    # I
    .param p4, "remainingTime"    # I

    .line 84
    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 85
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 86
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 87
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v4, 0x2

    aput v1, v0, v4

    .line 88
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v4, 0x3

    aput v1, v0, v4

    .line 89
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x4

    aput v1, v0, v2

    .line 90
    invoke-super {p0, p3}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x5

    aput v1, v0, v2

    .line 91
    const/4 v1, 0x6

    aput p4, v0, v1

    .line 92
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

    const-string v2, "HslServerModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 94
    return-void
.end method

.method public blacklist setGenericLevelState(I)V
    .registers 2
    .param p1, "genericLevelState"    # I

    .line 165
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->genericLevelState:I

    .line 166
    return-void
.end method

.method public blacklist setLightHslHueDefaultState(I)V
    .registers 2
    .param p1, "lightHSLHueDefaultState"    # I

    .line 125
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLHueDefaultState:I

    .line 126
    return-void
.end method

.method public blacklist setLightHslHueRangeState(I)V
    .registers 2
    .param p1, "lightHSLHueRangeState"    # I

    .line 117
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLHueRangeState:I

    .line 118
    return-void
.end method

.method public blacklist setLightHslHueState(I)V
    .registers 2
    .param p1, "lightHSLHueState"    # I

    .line 149
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLHueState:I

    .line 150
    return-void
.end method

.method public blacklist setLightHslSaturationDefaultState(I)V
    .registers 2
    .param p1, "lightHSLSaturationDefaultState"    # I

    .line 141
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLSaturationDefaultState:I

    .line 142
    return-void
.end method

.method public blacklist setLightHslSaturationRangeState(I)V
    .registers 2
    .param p1, "lightHSLSaturationRangeState"    # I

    .line 133
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLSaturationRangeState:I

    .line 134
    return-void
.end method

.method public blacklist setLightHslSaturationState(I)V
    .registers 2
    .param p1, "lightHSLSaturationState"    # I

    .line 157
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLSaturationState:I

    .line 158
    return-void
.end method

.method public blacklist setLightHslState(I)V
    .registers 2
    .param p1, "lightHSLState"    # I

    .line 109
    iput p1, p0, Lcom/mediatek/bt/mesh/model/HslServerModel;->lightHSLState:I

    .line 110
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

    .line 54
    const-string v0, "HslServerModel"

    const-string v1, "setTxMessageHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    invoke-super/range {p0 .. p8}, Lcom/mediatek/bt/mesh/MeshModel;->setTxMessageHeader(II[IIIIII)V

    .line 56
    return-void
.end method
