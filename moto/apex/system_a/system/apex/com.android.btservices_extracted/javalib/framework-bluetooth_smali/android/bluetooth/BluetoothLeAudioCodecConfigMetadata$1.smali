.class Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata$1;
.super Ljava/lang/Object;
.source "BluetoothLeAudioCodecConfigMetadata.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;
    .registers 19
    .param p1, "in"    # Landroid/os/Parcel;

    .line 237
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v8

    .line 238
    .local v8, "audioLocation":J
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v10

    .line 240
    .local v10, "rawMetadataLen":I
    const/4 v0, -0x1

    if-eq v10, v0, :cond_14

    .line 241
    new-array v0, v10, [B

    .line 242
    .local v0, "rawMetadata":[B
    move-object/from16 v11, p1

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readByteArray([B)V

    move-object v12, v0

    goto :goto_1a

    .line 244
    .end local v0    # "rawMetadata":[B
    :cond_14
    move-object/from16 v11, p1

    const/4 v0, 0x0

    new-array v0, v0, [B

    move-object v12, v0

    .line 246
    .local v12, "rawMetadata":[B
    :goto_1a
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v13

    .line 247
    .local v13, "sampleRate":I
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v14

    .line 248
    .local v14, "frameDuration":I
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 249
    .local v15, "octetsPerFrame":I
    new-instance v16, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;

    const/4 v7, 0x0

    move-object/from16 v0, v16

    move-wide v1, v8

    move v3, v13

    move v4, v14

    move v5, v15

    move-object v6, v12

    invoke-direct/range {v0 .. v7}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;-><init>(JIII[BLandroid/bluetooth/BluetoothLeAudioCodecConfigMetadata-IA;)V

    return-object v16
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 234
    invoke-virtual {p0, p1}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata$1;->createFromParcel(Landroid/os/Parcel;)Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;
    .registers 3
    .param p1, "size"    # I

    .line 254
    new-array v0, p1, [Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;

    return-object v0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 234
    invoke-virtual {p0, p1}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata$1;->newArray(I)[Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;

    move-result-object p1

    return-object p1
.end method
