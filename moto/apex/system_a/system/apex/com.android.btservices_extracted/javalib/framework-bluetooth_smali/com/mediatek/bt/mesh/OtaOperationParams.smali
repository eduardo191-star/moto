.class public final Lcom/mediatek/bt/mesh/OtaOperationParams;
.super Ljava/lang/Object;
.source "OtaOperationParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/bt/mesh/OtaOperationParams;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "BluetoothMesh_OtaOperationParams"


# instance fields
.field private blacklist mAppkeyIndex:I

.field private blacklist mDistributorAddr:I

.field private blacklist mFwId:J

.field private blacklist mGroupAddr:I

.field private blacklist mManualApply:Z

.field private blacklist mNodeAddr:I

.field private blacklist mObjFile:[B

.field private blacklist mObjId:[I

.field private blacklist mObjSize:I

.field private blacklist mOpcode:I

.field private blacklist mUpdaters:[I

.field private blacklist mUpdatersNum:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 72
    new-instance v0, Lcom/mediatek/bt/mesh/OtaOperationParams$1;

    invoke-direct {v0}, Lcom/mediatek/bt/mesh/OtaOperationParams$1;-><init>()V

    sput-object v0, Lcom/mediatek/bt/mesh/OtaOperationParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mOpcode:I

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mNodeAddr:I

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjFile:[B

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjSize:I

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjId:[I

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mFwId:J

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mAppkeyIndex:I

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mDistributorAddr:I

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mGroupAddr:I

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mUpdatersNum:I

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mUpdaters:[I

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_4d

    const/4 v0, 0x1

    goto :goto_4e

    :cond_4d
    const/4 v0, 0x0

    :goto_4e
    iput-boolean v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mManualApply:Z

    .line 65
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 68
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getAppkeyIndex()I
    .registers 2

    .line 161
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mAppkeyIndex:I

    return v0
.end method

.method public blacklist getDistributorAddr()I
    .registers 2

    .line 165
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mDistributorAddr:I

    return v0
.end method

.method public blacklist getFwId()J
    .registers 3

    .line 157
    iget-wide v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mFwId:J

    return-wide v0
.end method

.method public blacklist getGroupAddr()I
    .registers 2

    .line 169
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mGroupAddr:I

    return v0
.end method

.method public blacklist getManualApply()Z
    .registers 2

    .line 182
    iget-boolean v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mManualApply:Z

    return v0
.end method

.method public blacklist getNodeAddr()I
    .registers 2

    .line 139
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mNodeAddr:I

    return v0
.end method

.method public blacklist getObjFile()[B
    .registers 2

    .line 144
    iget-object v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjFile:[B

    return-object v0
.end method

.method public blacklist getObjId()[I
    .registers 2

    .line 153
    iget-object v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjId:[I

    return-object v0
.end method

.method public blacklist getObjSize()I
    .registers 2

    .line 148
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjSize:I

    return v0
.end method

.method public blacklist getOpcode()I
    .registers 2

    .line 135
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mOpcode:I

    return v0
.end method

.method public blacklist getUpdaters()[I
    .registers 2

    .line 178
    iget-object v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mUpdaters:[I

    return-object v0
.end method

.method public blacklist getUpdatersNum()I
    .registers 2

    .line 173
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mUpdatersNum:I

    return v0
.end method

.method public blacklist setOtaInitiatorApplyDistribution()V
    .registers 2

    .line 130
    const/4 v0, 0x4

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mOpcode:I

    .line 132
    return-void
.end method

.method public blacklist setOtaInitiatorFwInfoGet(I)V
    .registers 3
    .param p1, "nodeAddr"    # I

    .line 104
    const/4 v0, 0x1

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mOpcode:I

    .line 105
    iput p1, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mNodeAddr:I

    .line 106
    return-void
.end method

.method public blacklist setOtaInitiatorMsgHandler(I)V
    .registers 3
    .param p1, "appKeyIndex"    # I

    .line 99
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mOpcode:I

    .line 100
    iput p1, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mAppkeyIndex:I

    .line 101
    return-void
.end method

.method public blacklist setOtaInitiatorStartParams([BI[IJIIII[IZ)V
    .registers 13
    .param p1, "objFile"    # [B
    .param p2, "objSize"    # I
    .param p3, "objId"    # [I
    .param p4, "fwID"    # J
    .param p6, "appkeyIndex"    # I
    .param p7, "distributorAddr"    # I
    .param p8, "groupAddr"    # I
    .param p9, "updatersNum"    # I
    .param p10, "updaters"    # [I
    .param p11, "manualApply"    # Z

    .line 116
    const/4 v0, 0x2

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mOpcode:I

    .line 117
    iput-object p1, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjFile:[B

    .line 118
    iput p2, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjSize:I

    .line 119
    iput-object p3, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjId:[I

    .line 120
    iput-wide p4, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mFwId:J

    .line 121
    iput p6, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mAppkeyIndex:I

    .line 122
    iput p7, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mDistributorAddr:I

    .line 123
    iput p8, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mGroupAddr:I

    .line 124
    iput p9, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mUpdatersNum:I

    .line 125
    iput-object p10, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mUpdaters:[I

    .line 126
    iput-boolean p11, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mManualApply:Z

    .line 127
    return-void
.end method

.method public blacklist setOtaInitiatorStopParams(JI)V
    .registers 5
    .param p1, "fwID"    # J
    .param p3, "distributorAddr"    # I

    .line 109
    const/4 v0, 0x3

    iput v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mOpcode:I

    .line 110
    iput-wide p1, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mFwId:J

    .line 111
    iput p3, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mDistributorAddr:I

    .line 112
    return-void
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 84
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mOpcode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 85
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mNodeAddr:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 86
    iget-object v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjFile:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 87
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjSize:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 88
    iget-object v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mObjId:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 89
    iget-wide v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mFwId:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 90
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mAppkeyIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 91
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mDistributorAddr:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 92
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mGroupAddr:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 93
    iget v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mUpdatersNum:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 94
    iget-object v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mUpdaters:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 95
    iget-boolean v0, p0, Lcom/mediatek/bt/mesh/OtaOperationParams;->mManualApply:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 96
    return-void
.end method
