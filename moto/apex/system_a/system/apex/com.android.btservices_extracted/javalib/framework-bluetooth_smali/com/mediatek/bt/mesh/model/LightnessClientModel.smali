.class public Lcom/mediatek/bt/mesh/model/LightnessClientModel;
.super Lcom/mediatek/bt/mesh/MeshModel;
.source "LightnessClientModel.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "LightnessClientModel"


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 3
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 39
    const/16 v0, 0xa

    invoke-direct {p0, p1, v0}, Lcom/mediatek/bt/mesh/MeshModel;-><init>(Lcom/mediatek/bt/mesh/BluetoothMesh;I)V

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist lightLightnessDefaultGet()V
    .registers 1

    .line 98
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 99
    return-void
.end method

.method public blacklist lightLightnessDefaultSet(I)V
    .registers 5
    .param p1, "lightness"    # I

    .line 102
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 103
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 104
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x1

    aget v1, v1, v2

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

    const-string v2, "LightnessClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 107
    return-void
.end method

.method public blacklist lightLightnessDefaultSetUnacknowledged(I)V
    .registers 2
    .param p1, "lightness"    # I

    .line 110
    invoke-virtual {p0, p1}, Lcom/mediatek/bt/mesh/model/LightnessClientModel;->lightLightnessDefaultSet(I)V

    .line 111
    return-void
.end method

.method public blacklist lightLightnessGet()V
    .registers 1

    .line 56
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 57
    return-void
.end method

.method public blacklist lightLightnessLastGet()V
    .registers 1

    .line 94
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 95
    return-void
.end method

.method public blacklist lightLightnessLinearGet()V
    .registers 1

    .line 75
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 76
    return-void
.end method

.method public blacklist lightLightnessLinearSet(IIII)V
    .registers 8
    .param p1, "lightness"    # I
    .param p2, "tid"    # I
    .param p3, "transitionTime"    # I
    .param p4, "delay"    # I

    .line 79
    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 80
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 81
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, v2

    .line 82
    const/4 v1, 0x2

    aput p2, v0, v1

    .line 83
    const/4 v1, 0x3

    aput p3, v0, v1

    .line 84
    const/4 v1, 0x4

    aput p4, v0, v1

    .line 85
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

    const-string v2, "LightnessClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 87
    return-void
.end method

.method public blacklist lightLightnessLinearSetUnacknowledged(IIII)V
    .registers 5
    .param p1, "lightness"    # I
    .param p2, "tid"    # I
    .param p3, "transitionTime"    # I
    .param p4, "delay"    # I

    .line 90
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mediatek/bt/mesh/model/LightnessClientModel;->lightLightnessLinearSet(IIII)V

    .line 91
    return-void
.end method

.method public blacklist lightLightnessRangeGet()V
    .registers 1

    .line 114
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket()V

    .line 115
    return-void
.end method

.method public blacklist lightLightnessRangeSet(II)V
    .registers 7
    .param p1, "rangeMin"    # I
    .param p2, "rangeMax"    # I

    .line 118
    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 119
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 120
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v3, 0x1

    aget v1, v1, v3

    aput v1, v0, v3

    .line 121
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v2

    const/4 v2, 0x2

    aput v1, v0, v2

    .line 122
    invoke-super {p0, p2}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    aget v1, v1, v3

    const/4 v2, 0x3

    aput v1, v0, v2

    .line 123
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

    const-string v2, "LightnessClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 125
    return-void
.end method

.method public blacklist lightLightnessRangeSetUnacknowledged(II)V
    .registers 3
    .param p1, "rangeMin"    # I
    .param p2, "rangeMax"    # I

    .line 128
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/bt/mesh/model/LightnessClientModel;->lightLightnessRangeSet(II)V

    .line 129
    return-void
.end method

.method public blacklist lightLightnessSet(IIII)V
    .registers 8
    .param p1, "lightness"    # I
    .param p2, "tid"    # I
    .param p3, "transitionTime"    # I
    .param p4, "delay"    # I

    .line 60
    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 61
    .local v0, "params":[I
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 62
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->twoOctetsToArray(I)[I

    move-result-object v1

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, v2

    .line 63
    const/4 v1, 0x2

    aput p2, v0, v1

    .line 64
    const/4 v1, 0x3

    aput p3, v0, v1

    .line 65
    const/4 v1, 0x4

    aput p4, v0, v1

    .line 66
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

    const-string v2, "LightnessClientModel"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    invoke-super {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 68
    return-void
.end method

.method public blacklist lightLightnessSetUnacknowledged(IIII)V
    .registers 5
    .param p1, "lightness"    # I
    .param p2, "tid"    # I
    .param p3, "transitionTime"    # I
    .param p4, "delay"    # I

    .line 71
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mediatek/bt/mesh/model/LightnessClientModel;->lightLightnessSet(IIII)V

    .line 72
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
    const-string v0, "LightnessClientModel"

    const-string v1, "setTxMessageHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    invoke-super/range {p0 .. p8}, Lcom/mediatek/bt/mesh/MeshModel;->setTxMessageHeader(II[IIIIII)V

    .line 46
    return-void
.end method
