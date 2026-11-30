.class public final Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;
.super Ljava/lang/Object;
.source "BluetoothMeshAccessTxMessage.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist mBuffer:[I

.field private static blacklist mBufferLen:I

.field private static blacklist mCompanyId:I

.field private static blacklist mOpCode:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 71
    new-instance v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage$1;

    invoke-direct {v0}, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage$1;-><init>()V

    sput-object v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor blacklist <init>(II[I)V
    .registers 5
    .param p1, "opCode"    # I
    .param p2, "companyId"    # I
    .param p3, "buffer"    # [I

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    sput p1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mOpCode:I

    .line 47
    sput p2, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mCompanyId:I

    .line 48
    sput-object p3, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mBuffer:[I

    .line 49
    array-length v0, p3

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mBufferLen:I

    .line 50
    return-void
.end method

.method public constructor blacklist <init>(II[II)V
    .registers 5
    .param p1, "opCode"    # I
    .param p2, "companyId"    # I
    .param p3, "buffer"    # [I
    .param p4, "bufferLen"    # I

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    sput p1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mOpCode:I

    .line 54
    sput p2, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mCompanyId:I

    .line 55
    sput-object p3, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mBuffer:[I

    .line 56
    sput p4, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mBufferLen:I

    .line 57
    return-void
.end method

.method constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mOpCode:I

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mCompanyId:I

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    sput-object v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mBuffer:[I

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    sput v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mBufferLen:I

    .line 64
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 67
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getBuffer()[I
    .registers 2

    .line 117
    sget-object v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mBuffer:[I

    return-object v0
.end method

.method public blacklist getCompanyId()I
    .registers 2

    .line 112
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mCompanyId:I

    return v0
.end method

.method public blacklist getOpCode()I
    .registers 2

    .line 108
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mOpCode:I

    return v0
.end method

.method public blacklist setAccessOpCode(II)V
    .registers 3
    .param p1, "opCode"    # I
    .param p2, "companyId"    # I

    .line 98
    sput p1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mOpCode:I

    .line 99
    sput p2, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mCompanyId:I

    .line 100
    return-void
.end method

.method public blacklist setBuffer([II)V
    .registers 3
    .param p1, "buffer"    # [I
    .param p2, "bufferLen"    # I

    .line 103
    sput-object p1, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mBuffer:[I

    .line 104
    sput p2, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mBufferLen:I

    .line 105
    return-void
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 91
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mOpCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 92
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mCompanyId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 93
    sget-object v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mBuffer:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 94
    sget v0, Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;->mBufferLen:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 95
    return-void
.end method
