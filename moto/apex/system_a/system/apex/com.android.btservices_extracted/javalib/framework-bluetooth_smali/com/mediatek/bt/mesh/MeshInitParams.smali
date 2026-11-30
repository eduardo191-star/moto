.class public final Lcom/mediatek/bt/mesh/MeshInitParams;
.super Ljava/lang/Object;
.source "MeshInitParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;,
        Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;,
        Lcom/mediatek/bt/mesh/MeshInitParams$CustomizeParams;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/bt/mesh/MeshInitParams;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mCustomizeParams:[I

.field private blacklist mDefaultTtl:I

.field private blacklist mDeviceUuid:[I

.field private blacklist mFeatureMask:J

.field private blacklist mFriendInitParams:[I

.field private blacklist mOobInfo:I

.field private blacklist mProvisioneeParams:[I

.field private blacklist mRole:I

.field private blacklist mUri:[B


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 63
    new-instance v0, Lcom/mediatek/bt/mesh/MeshInitParams$1;

    invoke-direct {v0}, Lcom/mediatek/bt/mesh/MeshInitParams$1;-><init>()V

    sput-object v0, Lcom/mediatek/bt/mesh/MeshInitParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mRole:I

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mProvisioneeParams:[I

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mDeviceUuid:[I

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mOobInfo:I

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mDefaultTtl:I

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mUri:[B

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mFeatureMask:J

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mFriendInitParams:[I

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mCustomizeParams:[I

    .line 56
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 59
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getCustomizeParams()[I
    .registers 2

    .line 279
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mCustomizeParams:[I

    return-object v0
.end method

.method public blacklist getDefaultTtl()I
    .registers 2

    .line 260
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mDefaultTtl:I

    return v0
.end method

.method public blacklist getDeviceUuid()[I
    .registers 2

    .line 252
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mDeviceUuid:[I

    return-object v0
.end method

.method public blacklist getFeatureMask()J
    .registers 3

    .line 269
    iget-wide v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mFeatureMask:J

    return-wide v0
.end method

.method public blacklist getFriendInitParams()[I
    .registers 2

    .line 274
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mFriendInitParams:[I

    return-object v0
.end method

.method public blacklist getOobInfo()I
    .registers 2

    .line 256
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mOobInfo:I

    return v0
.end method

.method public blacklist getProvisioneeParams()[I
    .registers 2

    .line 245
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mProvisioneeParams:[I

    return-object v0
.end method

.method public blacklist getRole()I
    .registers 2

    .line 240
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mRole:I

    return v0
.end method

.method public blacklist getUri()[B
    .registers 2

    .line 265
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mUri:[B

    return-object v0
.end method

.method public blacklist setCustomizeParams(Lcom/mediatek/bt/mesh/MeshInitParams$CustomizeParams;)V
    .registers 5
    .param p1, "customize"    # Lcom/mediatek/bt/mesh/MeshInitParams$CustomizeParams;

    .line 232
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 233
    .local v0, "param":[I
    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$CustomizeParams;->getMaxRemoteNodeCnt()I

    move-result v2

    aput v2, v0, v1

    .line 234
    const/4 v1, 0x1

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$CustomizeParams;->getSave2flash()I

    move-result v2

    aput v2, v0, v1

    .line 235
    iput-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mCustomizeParams:[I

    .line 236
    return-void
.end method

.method public blacklist setDefaultTtl(I)V
    .registers 2
    .param p1, "defaultTtl"    # I

    .line 212
    iput p1, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mDefaultTtl:I

    .line 213
    return-void
.end method

.method public blacklist setDeviceUuid([I)V
    .registers 2
    .param p1, "deviceUuid"    # [I

    .line 204
    iput-object p1, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mDeviceUuid:[I

    .line 205
    return-void
.end method

.method public blacklist setFeatureMask(J)V
    .registers 3
    .param p1, "featureMask"    # J

    .line 220
    iput-wide p1, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mFeatureMask:J

    .line 221
    return-void
.end method

.method public blacklist setFriendInitParams(Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;)V
    .registers 5
    .param p1, "friend"    # Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;

    .line 224
    const/4 v0, 0x3

    new-array v0, v0, [I

    .line 225
    .local v0, "param":[I
    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;->getLpnNumber()I

    move-result v2

    aput v2, v0, v1

    .line 226
    const/4 v1, 0x1

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;->getQueueSize()I

    move-result v2

    aput v2, v0, v1

    .line 227
    const/4 v1, 0x2

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;->getSubscriptionListSize()I

    move-result v2

    aput v2, v0, v1

    .line 228
    iput-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mFriendInitParams:[I

    .line 229
    return-void
.end method

.method public blacklist setOobInfo(I)V
    .registers 2
    .param p1, "oobInfo"    # I

    .line 208
    iput p1, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mOobInfo:I

    .line 209
    return-void
.end method

.method public blacklist setProvisioneeParams(Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;)V
    .registers 5
    .param p1, "provisionee"    # Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;

    .line 190
    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 191
    .local v0, "param":[I
    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->getNumberOfElements()I

    move-result v2

    aput v2, v0, v1

    .line 192
    const/4 v1, 0x1

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->getAlgorithms()I

    move-result v2

    aput v2, v0, v1

    .line 193
    const/4 v1, 0x2

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->getPublicKeyType()I

    move-result v2

    aput v2, v0, v1

    .line 194
    const/4 v1, 0x3

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->getStaticOobType()I

    move-result v2

    aput v2, v0, v1

    .line 195
    const/4 v1, 0x4

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->getOutputOobSize()I

    move-result v2

    aput v2, v0, v1

    .line 196
    const/4 v1, 0x5

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->getOutputOobAction()I

    move-result v2

    aput v2, v0, v1

    .line 197
    const/4 v1, 0x6

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->getInputOobSize()I

    move-result v2

    aput v2, v0, v1

    .line 198
    const/4 v1, 0x7

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->getInputOobAction()I

    move-result v2

    aput v2, v0, v1

    .line 199
    iput-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mProvisioneeParams:[I

    .line 200
    return-void
.end method

.method public blacklist setRole(I)V
    .registers 2
    .param p1, "role"    # I

    .line 186
    iput p1, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mRole:I

    .line 187
    return-void
.end method

.method public blacklist setUri([B)V
    .registers 2
    .param p1, "uri"    # [B

    .line 216
    iput-object p1, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mUri:[B

    .line 217
    return-void
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 75
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mRole:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 76
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mProvisioneeParams:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 77
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mDeviceUuid:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 78
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mOobInfo:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 79
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mDefaultTtl:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 80
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mUri:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 81
    iget-wide v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mFeatureMask:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 82
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mFriendInitParams:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 83
    iget-object v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams;->mCustomizeParams:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 84
    return-void
.end method
