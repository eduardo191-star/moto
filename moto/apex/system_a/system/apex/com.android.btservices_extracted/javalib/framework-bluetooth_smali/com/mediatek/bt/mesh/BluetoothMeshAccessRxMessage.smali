.class public final Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;
.super Ljava/lang/Object;
.source "BluetoothMeshAccessRxMessage.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist mAppKeyIndex:I

.field private static blacklist mBuffer:[I

.field private static blacklist mBufferLen:I

.field private static blacklist mCompanyId:I

.field private static blacklist mDstAddr:I

.field private static blacklist mNetKeyIndex:I

.field private static blacklist mOpCode:I

.field private static blacklist mRssi:I

.field private static blacklist mSrcAddr:I

.field private static blacklist mTtl:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 82
    new-instance v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage$1;

    invoke-direct {v0}, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage$1;-><init>()V

    sput-object v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor blacklist <init>(II[IIIIIIII)V
    .registers 11
    .param p1, "opCode"    # I
    .param p2, "companyId"    # I
    .param p3, "buffer"    # [I
    .param p4, "bufferLen"    # I
    .param p5, "srcAddr"    # I
    .param p6, "dstAddr"    # I
    .param p7, "appKeyIndex"    # I
    .param p8, "netKeyIndex"    # I
    .param p9, "rssi"    # I
    .param p10, "ttl"    # I

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    sput p1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mOpCode:I

    .line 54
    sput p2, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mCompanyId:I

    .line 55
    sput-object p3, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mBuffer:[I

    .line 56
    sput p4, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mBufferLen:I

    .line 57
    sput p5, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mSrcAddr:I

    .line 58
    sput p6, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mDstAddr:I

    .line 59
    sput p7, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mAppKeyIndex:I

    .line 60
    sput p8, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mNetKeyIndex:I

    .line 61
    sput p9, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mRssi:I

    .line 62
    sput p10, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mTtl:I

    .line 63
    return-void
.end method

.method constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mOpCode:I

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mCompanyId:I

    .line 68
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    sput-object v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mBuffer:[I

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mBufferLen:I

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mSrcAddr:I

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mDstAddr:I

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mAppKeyIndex:I

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mNetKeyIndex:I

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mRssi:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mTtl:I

    .line 76
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 79
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getAppKeyIndex()I
    .registers 2

    .line 155
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mAppKeyIndex:I

    return v0
.end method

.method public blacklist getBuffer()[I
    .registers 2

    .line 143
    sget-object v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mBuffer:[I

    return-object v0
.end method

.method public blacklist getCompanyId()I
    .registers 2

    .line 138
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mCompanyId:I

    return v0
.end method

.method public blacklist getDstAddr()I
    .registers 2

    .line 151
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mDstAddr:I

    return v0
.end method

.method public blacklist getNetKeyIndex()I
    .registers 2

    .line 159
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mNetKeyIndex:I

    return v0
.end method

.method public blacklist getOpCode()I
    .registers 2

    .line 134
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mOpCode:I

    return v0
.end method

.method public blacklist getRssi()I
    .registers 2

    .line 163
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mRssi:I

    return v0
.end method

.method public blacklist getSrcAddr()I
    .registers 2

    .line 147
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mSrcAddr:I

    return v0
.end method

.method public blacklist getTtl()I
    .registers 2

    .line 167
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mTtl:I

    return v0
.end method

.method public blacklist setAccessOpCode(II)V
    .registers 3
    .param p1, "opCode"    # I
    .param p2, "companyId"    # I

    .line 115
    sput p1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mOpCode:I

    .line 116
    sput p2, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mCompanyId:I

    .line 117
    return-void
.end method

.method public blacklist setBuffer([I)V
    .registers 3
    .param p1, "buffer"    # [I

    .line 129
    sput-object p1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mBuffer:[I

    .line 130
    array-length v0, p1

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mBufferLen:I

    .line 131
    return-void
.end method

.method public blacklist setMetaData(IIIIII)V
    .registers 7
    .param p1, "srcAddr"    # I
    .param p2, "dstAddr"    # I
    .param p3, "appKeyIndex"    # I
    .param p4, "netKeyIndex"    # I
    .param p5, "rssi"    # I
    .param p6, "ttl"    # I

    .line 120
    sput p1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mSrcAddr:I

    .line 121
    sput p2, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mDstAddr:I

    .line 122
    sput p3, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mAppKeyIndex:I

    .line 123
    sput p4, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mNetKeyIndex:I

    .line 124
    sput p5, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mRssi:I

    .line 125
    sput p6, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mTtl:I

    .line 126
    return-void
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 102
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mOpCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 103
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mCompanyId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 104
    sget-object v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mBuffer:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 105
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mBufferLen:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 106
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mSrcAddr:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 107
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mDstAddr:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 108
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mAppKeyIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 109
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mNetKeyIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 110
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mRssi:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 111
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;->mTtl:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 112
    return-void
.end method
