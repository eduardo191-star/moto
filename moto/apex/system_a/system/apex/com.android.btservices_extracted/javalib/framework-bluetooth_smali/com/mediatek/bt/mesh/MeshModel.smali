.class public Lcom/mediatek/bt/mesh/MeshModel;
.super Ljava/lang/Object;
.source "MeshModel.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;,
        Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/bt/mesh/MeshModel;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "BluetoothMesh_MeshModel"

.field private static final blacklist VDBG:Z = true


# instance fields
.field private blacklist mCompanyID:I

.field private blacklist mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

.field private blacklist mElementIndex:I

.field private blacklist mMesh:Lcom/mediatek/bt/mesh/BluetoothMesh;

.field private blacklist mModelHandle:I

.field private blacklist mModelID:J

.field private blacklist mModelOpcode:I

.field private blacklist mOpcodeCount:I

.field private blacklist mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

.field private blacklist mVendorMsgOpcodes:[I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 83
    new-instance v0, Lcom/mediatek/bt/mesh/MeshModel$1;

    invoke-direct {v0}, Lcom/mediatek/bt/mesh/MeshModel$1;-><init>()V

    sput-object v0, Lcom/mediatek/bt/mesh/MeshModel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelOpcode:I

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelHandle:I

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mElementIndex:I

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelID:J

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mVendorMsgOpcodes:[I

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mCompanyID:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mOpcodeCount:I

    .line 76
    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 2
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/mediatek/bt/mesh/MeshModel;->mMesh:Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 55
    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;I)V
    .registers 3
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;
    .param p2, "modelOpcode"    # I

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/mediatek/bt/mesh/MeshModel;->mMesh:Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 59
    iput p2, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelOpcode:I

    .line 60
    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;II)V
    .registers 4
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;
    .param p2, "modelOpcode"    # I
    .param p3, "index"    # I

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/mediatek/bt/mesh/MeshModel;->mMesh:Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 64
    iput p2, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelOpcode:I

    .line 65
    iput p3, p0, Lcom/mediatek/bt/mesh/MeshModel;->mElementIndex:I

    .line 66
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 79
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getCompanyId()I
    .registers 2

    .line 339
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mCompanyID:I

    return v0
.end method

.method public blacklist getElementIndex()I
    .registers 2

    .line 322
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mElementIndex:I

    return v0
.end method

.method public blacklist getModelHandle()I
    .registers 2

    .line 326
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelHandle:I

    return v0
.end method

.method public blacklist getModelId()J
    .registers 3

    .line 330
    iget-wide v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelID:J

    return-wide v0
.end method

.method public blacklist getModelOpcode()I
    .registers 2

    .line 318
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelOpcode:I

    return v0
.end method

.method public blacklist getOpcodeCount()I
    .registers 2

    .line 343
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mOpcodeCount:I

    return v0
.end method

.method public blacklist getVendorMsgOpcodes()[I
    .registers 2

    .line 335
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mVendorMsgOpcodes:[I

    return-object v0
.end method

.method public blacklist modelSendConfigMessage()V
    .registers 10

    .line 250
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    const-string v1, "BluetoothMesh_MeshModel"

    if-nez v0, :cond_c

    .line 251
    const-string v0, "TxMsg is null, should create header first"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    return-void

    .line 254
    :cond_c
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mMesh:Lcom/mediatek/bt/mesh/BluetoothMesh;

    if-nez v0, :cond_16

    .line 255
    const-string v0, "BluetoothMesh is null, cannot send"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    return-void

    .line 258
    :cond_16
    iget-object v2, p0, Lcom/mediatek/bt/mesh/MeshModel;->mMesh:Lcom/mediatek/bt/mesh/BluetoothMesh;

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fgetmDst(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;)I

    move-result v3

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fgetmSrc(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;)I

    move-result v4

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fgetmTtl(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;)I

    move-result v5

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fgetmNetKeyIndex(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;)I

    move-result v6

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/mediatek/bt/mesh/BluetoothMesh;->sendConfigMessage(IIIIILcom/mediatek/bt/mesh/ConfigMessageParams;)I

    .line 260
    return-void
.end method

.method public blacklist modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 11
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 263
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    const-string v1, "BluetoothMesh_MeshModel"

    if-nez v0, :cond_c

    .line 264
    const-string v0, "TxMsg is null, should create header first"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    return-void

    .line 267
    :cond_c
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mMesh:Lcom/mediatek/bt/mesh/BluetoothMesh;

    if-nez v0, :cond_16

    .line 268
    const-string v0, "BluetoothMesh is null, cannot send"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    return-void

    .line 271
    :cond_16
    iget-object v2, p0, Lcom/mediatek/bt/mesh/MeshModel;->mMesh:Lcom/mediatek/bt/mesh/BluetoothMesh;

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fgetmDst(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;)I

    move-result v3

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fgetmSrc(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;)I

    move-result v4

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fgetmTtl(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;)I

    move-result v5

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fgetmNetKeyIndex(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;)I

    move-result v6

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;)I

    move-result v7

    move-object v8, p1

    invoke-virtual/range {v2 .. v8}, Lcom/mediatek/bt/mesh/BluetoothMesh;->sendConfigMessage(IIIIILcom/mediatek/bt/mesh/ConfigMessageParams;)I

    .line 273
    return-void
.end method

.method public blacklist modelSendPacket()V
    .registers 2

    .line 155
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 156
    return-void
.end method

.method public blacklist modelSendPacket(I)V
    .registers 4
    .param p1, "param1"    # I

    .line 159
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 160
    .local v0, "params":[I
    const/4 v1, 0x0

    aput p1, v0, v1

    .line 161
    invoke-virtual {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 162
    return-void
.end method

.method public blacklist modelSendPacket(II)V
    .registers 5
    .param p1, "param1"    # I
    .param p2, "param2"    # I

    .line 165
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 166
    .local v0, "params":[I
    const/4 v1, 0x0

    aput p1, v0, v1

    .line 167
    const/4 v1, 0x1

    aput p2, v0, v1

    .line 168
    invoke-virtual {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 169
    return-void
.end method

.method public blacklist modelSendPacket(III)V
    .registers 6
    .param p1, "param1"    # I
    .param p2, "param2"    # I
    .param p3, "param3"    # I

    .line 172
    const/4 v0, 0x3

    new-array v0, v0, [I

    .line 173
    .local v0, "params":[I
    const/4 v1, 0x0

    aput p1, v0, v1

    .line 174
    const/4 v1, 0x1

    aput p2, v0, v1

    .line 175
    const/4 v1, 0x2

    aput p3, v0, v1

    .line 176
    invoke-virtual {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 177
    return-void
.end method

.method public blacklist modelSendPacket(IIII)V
    .registers 7
    .param p1, "param1"    # I
    .param p2, "param2"    # I
    .param p3, "param3"    # I
    .param p4, "param4"    # I

    .line 180
    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 181
    .local v0, "params":[I
    const/4 v1, 0x0

    aput p1, v0, v1

    .line 182
    const/4 v1, 0x1

    aput p2, v0, v1

    .line 183
    const/4 v1, 0x2

    aput p3, v0, v1

    .line 184
    const/4 v1, 0x3

    aput p4, v0, v1

    .line 185
    invoke-virtual {p0, v0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 186
    return-void
.end method

.method public blacklist modelSendPacket(II[I)V
    .registers 9
    .param p1, "param1"    # I
    .param p2, "param2"    # I
    .param p3, "array"    # [I

    .line 189
    const/4 v0, 0x0

    if-nez p3, :cond_5

    move v1, v0

    goto :goto_6

    :cond_5
    array-length v1, p3

    .line 190
    .local v1, "arrayLength":I
    :goto_6
    const/4 v2, 0x2

    .line 191
    .local v2, "paramsHalfLength":I
    add-int v3, v2, v1

    new-array v3, v3, [I

    .line 192
    .local v3, "params":[I
    aput p1, v3, v0

    .line 193
    const/4 v4, 0x1

    aput p2, v3, v4

    .line 194
    if-eqz p3, :cond_15

    invoke-static {p3, v0, v3, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 195
    :cond_15
    invoke-virtual {p0, v3}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendPacket([I)V

    .line 196
    return-void
.end method

.method public blacklist modelSendPacket([I)V
    .registers 13
    .param p1, "params"    # [I

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "modelSendPacket: params="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh_MeshModel"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    if-nez v0, :cond_26

    .line 201
    const-string v0, "TxMsg is null, should create header first"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    return-void

    .line 204
    :cond_26
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mMesh:Lcom/mediatek/bt/mesh/BluetoothMesh;

    if-nez v0, :cond_30

    .line 205
    const-string v0, "BluetoothMesh is null, cannot send"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    return-void

    .line 209
    :cond_30
    const/4 v0, 0x0

    if-nez p1, :cond_35

    move v2, v0

    goto :goto_36

    :cond_35
    array-length v2, p1

    .line 213
    .local v2, "paramsLength":I
    :goto_36
    iget-object v3, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v3}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v3

    const/16 v4, 0x7f

    if-ge v3, v4, :cond_6e

    .line 214
    const/4 v3, 0x1

    .line 215
    .local v3, "opcodeLength":I
    add-int v4, v3, v2

    new-array v4, v4, [I

    .line 216
    .local v4, "payload":[I
    iget-object v5, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v5}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    aput v5, v4, v0

    .line 217
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "modelSendPacket  1-octet opcode = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v6}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v1, v4

    goto/16 :goto_10b

    .line 220
    .end local v3    # "opcodeLength":I
    .end local v4    # "payload":[I
    :cond_6e
    iget-object v3, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v3}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v3

    const v5, 0xff00

    const/4 v6, 0x1

    const v7, 0xc000

    if-le v3, v4, :cond_bd

    iget-object v3, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v3}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v3

    if-ge v3, v7, :cond_bd

    .line 221
    const/4 v3, 0x2

    .line 222
    .restart local v3    # "opcodeLength":I
    add-int v4, v3, v2

    new-array v4, v4, [I

    .line 223
    .restart local v4    # "payload":[I
    iget-object v7, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v7}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v7

    and-int/2addr v5, v7

    shr-int/lit8 v5, v5, 0x8

    aput v5, v4, v0

    .line 224
    iget-object v5, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v5}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    aput v5, v4, v6

    .line 225
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "modelSendPacket  2-octet opcode = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v6}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v1, v4

    goto :goto_10b

    .line 228
    .end local v3    # "opcodeLength":I
    .end local v4    # "payload":[I
    :cond_bd
    iget-object v3, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v3}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v3

    if-lt v3, v7, :cond_103

    .line 229
    const/4 v3, 0x3

    .line 230
    .restart local v3    # "opcodeLength":I
    add-int v4, v3, v2

    new-array v4, v4, [I

    .line 231
    .restart local v4    # "payload":[I
    iget-object v7, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v7}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v7

    const/high16 v8, 0xff0000

    and-int/2addr v7, v8

    shr-int/lit8 v7, v7, 0x10

    aput v7, v4, v0

    .line 232
    iget v7, p0, Lcom/mediatek/bt/mesh/MeshModel;->mCompanyID:I

    and-int/lit16 v7, v7, 0xff

    aput v7, v4, v6

    .line 233
    iget v6, p0, Lcom/mediatek/bt/mesh/MeshModel;->mCompanyID:I

    and-int/2addr v5, v6

    shr-int/lit8 v5, v5, 0x8

    const/4 v6, 0x2

    aput v5, v4, v6

    .line 234
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "modelSendPacket  3-octet opcode = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v6}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v1, v4

    goto :goto_10b

    .line 237
    .end local v3    # "opcodeLength":I
    .end local v4    # "payload":[I
    :cond_103
    const/4 v4, 0x0

    .line 238
    .restart local v4    # "payload":[I
    const/4 v3, 0x0

    .line 239
    .restart local v3    # "opcodeLength":I
    const-string v5, "modelSendPacket  should never here!! "

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v1, v4

    .line 242
    .end local v4    # "payload":[I
    .local v1, "payload":[I
    :goto_10b
    if-eqz p1, :cond_113

    if-eqz v1, :cond_113

    .line 243
    array-length v4, p1

    invoke-static {p1, v0, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 244
    :cond_113
    iget-object v4, p0, Lcom/mediatek/bt/mesh/MeshModel;->mMesh:Lcom/mediatek/bt/mesh/BluetoothMesh;

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmDst(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v5

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmSrc(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v6

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmTtl(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v7

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmNetKeyIndex(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v8

    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fgetmAppKeyIndex(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I

    move-result v9

    move-object v10, v1

    invoke-virtual/range {v4 .. v10}, Lcom/mediatek/bt/mesh/BluetoothMesh;->sendPacket(IIIII[I)I

    .line 246
    return-void
.end method

.method public blacklist onMsgHandler(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;)V
    .registers 3
    .param p1, "modelHandle"    # I
    .param p2, "msg"    # Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;

    .line 352
    return-void
.end method

.method public blacklist onPublishTimeoutCallback(I)V
    .registers 2
    .param p1, "modelHandle"    # I

    .line 359
    return-void
.end method

.method public blacklist setCompanyId(I)V
    .registers 2
    .param p1, "companyID"    # I

    .line 310
    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel;->mCompanyID:I

    .line 311
    return-void
.end method

.method public blacklist setConfigMessageHeader(IIIII)V
    .registers 7
    .param p1, "src"    # I
    .param p2, "dst"    # I
    .param p3, "ttl"    # I
    .param p4, "netKeyIndex"    # I
    .param p5, "msgOpCode"    # I

    .line 143
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    if-nez v0, :cond_b

    .line 144
    new-instance v0, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-direct {v0, p0}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;-><init>(Lcom/mediatek/bt/mesh/MeshModel;)V

    iput-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    .line 146
    :cond_b
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0, p1}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fputmSrc(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;I)V

    .line 147
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0, p2}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fputmDst(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;I)V

    .line 148
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0, p3}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fputmTtl(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;I)V

    .line 149
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0, p4}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fputmNetKeyIndex(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;I)V

    .line 150
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mConfigMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;

    invoke-static {v0, p5}, Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;->-$$Nest$fputmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelConfigMessage;I)V

    .line 151
    return-void
.end method

.method public blacklist setElementIndex(I)V
    .registers 2
    .param p1, "index"    # I

    .line 294
    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel;->mElementIndex:I

    .line 295
    return-void
.end method

.method public blacklist setModelHandle(I)V
    .registers 2
    .param p1, "handle"    # I

    .line 298
    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelHandle:I

    .line 299
    return-void
.end method

.method public blacklist setModelId(J)V
    .registers 3
    .param p1, "modelID"    # J

    .line 302
    iput-wide p1, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelID:J

    .line 303
    return-void
.end method

.method public blacklist setModelOpcode(I)V
    .registers 2
    .param p1, "modelOpcode"    # I

    .line 290
    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelOpcode:I

    .line 291
    return-void
.end method

.method public blacklist setOpcodeCount(I)V
    .registers 2
    .param p1, "opcodeCount"    # I

    .line 314
    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel;->mOpcodeCount:I

    .line 315
    return-void
.end method

.method public blacklist setTxMessageHeader(II[IIIIII)V
    .registers 10
    .param p1, "dstAddrType"    # I
    .param p2, "dst"    # I
    .param p3, "virtualUUID"    # [I
    .param p4, "src"    # I
    .param p5, "ttl"    # I
    .param p6, "netKeyIndex"    # I
    .param p7, "appKeyIndex"    # I
    .param p8, "msgOpCode"    # I

    .line 128
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    if-nez v0, :cond_b

    .line 129
    new-instance v0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-direct {v0, p0}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;-><init>(Lcom/mediatek/bt/mesh/MeshModel;)V

    iput-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    .line 131
    :cond_b
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0, p1}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fputmDstAddrType(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V

    .line 132
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0, p2}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fputmDst(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V

    .line 133
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0, p3}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fputmVirtualUUID(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;[I)V

    .line 134
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0, p4}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fputmSrc(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V

    .line 135
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0, p5}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fputmTtl(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V

    .line 136
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0, p6}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fputmNetKeyIndex(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V

    .line 137
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0, p7}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fputmAppKeyIndex(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V

    .line 138
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mTxMsg:Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;

    invoke-static {v0, p8}, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->-$$Nest$fputmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V

    .line 139
    return-void
.end method

.method public blacklist setVendorMsgOpcodes([I)V
    .registers 2
    .param p1, "opcodes"    # [I

    .line 306
    iput-object p1, p0, Lcom/mediatek/bt/mesh/MeshModel;->mVendorMsgOpcodes:[I

    .line 307
    return-void
.end method

.method public blacklist twoOctetsToArray(I)[I
    .registers 5
    .param p1, "src"    # I

    .line 278
    const v0, 0xffff

    if-gt p1, v0, :cond_7

    if-gez p1, :cond_32

    .line 279
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Param should be 0x0000~0xFFFF. Wrong param 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", will keep the last 2 bytes 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    and-int/2addr v0, p1

    .line 280
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 279
    const-string v1, "BluetoothMesh_MeshModel"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    :cond_32
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 283
    .local v0, "dstArray":[I
    and-int/lit16 v1, p1, 0xff

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 284
    const v1, 0xff00

    and-int/2addr v1, p1

    shr-int/lit8 v1, v1, 0x8

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 285
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 95
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelOpcode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 96
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelHandle:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 97
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mElementIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    iget-wide v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mModelID:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 99
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mVendorMsgOpcodes:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 100
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mCompanyID:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 101
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshModel;->mOpcodeCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 102
    return-void
.end method
