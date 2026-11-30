.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;
.super Ljava/lang/Object;
.source "P2pDeviceFoundEventParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public configMethods:I

.field public deviceCapabilities:B

.field public deviceName:Ljava/lang/String;

.field public dirInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;

.field public groupCapabilities:I

.field public p2pDeviceAddress:[B

.field public pairingBootstrappingMethods:I

.field public primaryDeviceType:[B

.field public srcAddress:[B

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

.field public vendorElemBytes:[B

.field public wfdDeviceInfo:[B

.field public wfdR2DeviceInfo:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 72
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->configMethods:I

    .line 34
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->deviceCapabilities:B

    .line 39
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->groupCapabilities:I

    .line 67
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->pairingBootstrappingMethods:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 154
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 156
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 157
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 161
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 162
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    return p0

    :cond_24
    return v0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 148
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 149
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->dirInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->describeContents(Ljava/lang/Object;)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method public final getStability()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 8

    .line 108
    const-class v0, [B

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 109
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_14c

    .line 112
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_14a

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_23

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_1f

    :goto_1a
    add-int/2addr v1, v2

    .line 142
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 140
    :cond_1f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_23
    const/4 v3, 0x6

    .line 113
    :try_start_24
    filled-new-array {v3}, [I

    move-result-object v5

    invoke-virtual {p1, v0, v5}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    iput-object v5, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->srcAddress:[B

    .line 114
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5
    :try_end_34
    .catchall {:try_start_24 .. :try_end_34} :catchall_14a

    sub-int/2addr v5, v1

    if-lt v5, v2, :cond_3f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_3b

    goto :goto_1a

    .line 140
    :cond_3b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 115
    :cond_3f
    :try_start_3f
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->p2pDeviceAddress:[B

    .line 116
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_4f
    .catchall {:try_start_3f .. :try_end_4f} :catchall_14a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_5a

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_56

    goto :goto_1a

    .line 140
    :cond_56
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 117
    :cond_5a
    :try_start_5a
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->primaryDeviceType:[B

    .line 118
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_64
    .catchall {:try_start_5a .. :try_end_64} :catchall_14a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_6f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_6b

    goto :goto_1a

    .line 140
    :cond_6b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 119
    :cond_6f
    :try_start_6f
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->deviceName:Ljava/lang/String;

    .line 120
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_79
    .catchall {:try_start_6f .. :try_end_79} :catchall_14a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_84

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_80

    goto :goto_1a

    .line 140
    :cond_80
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 121
    :cond_84
    :try_start_84
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->configMethods:I

    .line 122
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_8e
    .catchall {:try_start_84 .. :try_end_8e} :catchall_14a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_99

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_95

    goto :goto_1a

    .line 140
    :cond_95
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 123
    :cond_99
    :try_start_99
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->deviceCapabilities:B

    .line 124
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_a3
    .catchall {:try_start_99 .. :try_end_a3} :catchall_14a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_af

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_ab

    goto/16 :goto_1a

    .line 140
    :cond_ab
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 125
    :cond_af
    :try_start_af
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->groupCapabilities:I

    .line 126
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_b9
    .catchall {:try_start_af .. :try_end_b9} :catchall_14a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_c5

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_c1

    goto/16 :goto_1a

    .line 140
    :cond_c1
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 127
    :cond_c5
    :try_start_c5
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->wfdDeviceInfo:[B

    .line 128
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_cf
    .catchall {:try_start_c5 .. :try_end_cf} :catchall_14a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_db

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_d7

    goto/16 :goto_1a

    .line 140
    :cond_d7
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 129
    :cond_db
    :try_start_db
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->wfdR2DeviceInfo:[B

    .line 130
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_e5
    .catchall {:try_start_db .. :try_end_e5} :catchall_14a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_f1

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_ed

    goto/16 :goto_1a

    .line 140
    :cond_ed
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 131
    :cond_f1
    :try_start_f1
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->vendorElemBytes:[B

    .line 132
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_fb
    .catchall {:try_start_f1 .. :try_end_fb} :catchall_14a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_107

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_103

    goto/16 :goto_1a

    .line 140
    :cond_103
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 133
    :cond_107
    :try_start_107
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 134
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_115
    .catchall {:try_start_107 .. :try_end_115} :catchall_14a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_121

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_11d

    goto/16 :goto_1a

    .line 140
    :cond_11d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 135
    :cond_121
    :try_start_121
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->pairingBootstrappingMethods:I

    .line 136
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_12b
    .catchall {:try_start_121 .. :try_end_12b} :catchall_14a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_137

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_133

    goto/16 :goto_1a

    .line 140
    :cond_133
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 137
    :cond_137
    :try_start_137
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->dirInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;
    :try_end_141
    .catchall {:try_start_137 .. :try_end_141} :catchall_14a

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_146

    goto/16 :goto_1a

    .line 140
    :cond_146
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_14a
    move-exception p0

    goto :goto_154

    .line 111
    :cond_14c
    :try_start_14c
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v0, "Parcelable too small"

    invoke-direct {p0, v0}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_154
    .catchall {:try_start_14c .. :try_end_154} :catchall_14a

    :goto_154
    sub-int/2addr v4, v2

    if-le v1, v4, :cond_15b

    .line 140
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_15b
    add-int/2addr v1, v2

    .line 142
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 143
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 7

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 87
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 88
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->srcAddress:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v3

    invoke-virtual {p1, v1, p2, v3}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 89
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->p2pDeviceAddress:[B

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 90
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->primaryDeviceType:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 91
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->deviceName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 92
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->configMethods:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 93
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->deviceCapabilities:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 94
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->groupCapabilities:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 95
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->wfdDeviceInfo:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 96
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->wfdR2DeviceInfo:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 97
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->vendorElemBytes:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 98
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 99
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->pairingBootstrappingMethods:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 100
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->dirInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 101
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 102
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 103
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 104
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
