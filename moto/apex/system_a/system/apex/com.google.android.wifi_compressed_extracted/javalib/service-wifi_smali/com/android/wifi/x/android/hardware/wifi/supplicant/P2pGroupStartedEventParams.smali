.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;
.super Ljava/lang/Object;
.source "P2pGroupStartedEventParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public frequencyMHz:I

.field public goDeviceAddress:[B

.field public goInterfaceAddress:[B

.field public groupInterfaceName:Ljava/lang/String;

.field public isGroupOwner:Z

.field public isP2pClientEapolIpAddressInfoPresent:Z

.field public isPersistent:Z

.field public keyMgmtMask:I

.field public p2pClientConnectionCapabilities:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;

.field public p2pClientIpInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;

.field public passphrase:Ljava/lang/String;

.field public psk:[B

.field public ssid:[B

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 58
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isGroupOwner:Z

    .line 20
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->frequencyMHz:I

    .line 26
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isPersistent:Z

    .line 32
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isP2pClientEapolIpAddressInfoPresent:Z

    .line 50
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->keyMgmtMask:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 148
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 150
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 151
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 155
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 156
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

    .line 141
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->p2pClientIpInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 142
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 143
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->p2pClientConnectionCapabilities:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->describeContents(Ljava/lang/Object;)I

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

    .line 97
    const-class v0, [B

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 98
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_15c

    .line 101
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_15a

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_23

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_1f

    :goto_1a
    add-int/2addr v1, v2

    .line 135
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 133
    :cond_1f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 102
    :cond_23
    :try_start_23
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->groupInterfaceName:Ljava/lang/String;

    .line 103
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_2d
    .catchall {:try_start_23 .. :try_end_2d} :catchall_15a

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_38

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_34

    goto :goto_1a

    .line 133
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 104
    :cond_38
    :try_start_38
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isGroupOwner:Z

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_42
    .catchall {:try_start_38 .. :try_end_42} :catchall_15a

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_4d

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_49

    goto :goto_1a

    .line 133
    :cond_49
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 106
    :cond_4d
    :try_start_4d
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->ssid:[B

    .line 107
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_57
    .catchall {:try_start_4d .. :try_end_57} :catchall_15a

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_62

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_5e

    goto :goto_1a

    .line 133
    :cond_5e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 108
    :cond_62
    :try_start_62
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->frequencyMHz:I

    .line 109
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_6c
    .catchall {:try_start_62 .. :try_end_6c} :catchall_15a

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_77

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_73

    goto :goto_1a

    .line 133
    :cond_73
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 110
    :cond_77
    :try_start_77
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->psk:[B

    .line 111
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_81
    .catchall {:try_start_77 .. :try_end_81} :catchall_15a

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_8c

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_88

    goto :goto_1a

    .line 133
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 112
    :cond_8c
    :try_start_8c
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->passphrase:Ljava/lang/String;

    .line 113
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_96
    .catchall {:try_start_8c .. :try_end_96} :catchall_15a

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_a2

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_9e

    goto/16 :goto_1a

    .line 133
    :cond_9e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 114
    :cond_a2
    :try_start_a2
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isPersistent:Z

    .line 115
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_ac
    .catchall {:try_start_a2 .. :try_end_ac} :catchall_15a

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_b8

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_b4

    goto/16 :goto_1a

    .line 133
    :cond_b4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_b8
    const/4 v3, 0x6

    .line 116
    :try_start_b9
    filled-new-array {v3}, [I

    move-result-object v5

    invoke-virtual {p1, v0, v5}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    iput-object v5, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->goDeviceAddress:[B

    .line 117
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5
    :try_end_c9
    .catchall {:try_start_b9 .. :try_end_c9} :catchall_15a

    sub-int/2addr v5, v1

    if-lt v5, v2, :cond_d5

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_d1

    goto/16 :goto_1a

    .line 133
    :cond_d1
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 118
    :cond_d5
    :try_start_d5
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->goInterfaceAddress:[B

    .line 119
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_e5
    .catchall {:try_start_d5 .. :try_end_e5} :catchall_15a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_f1

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_ed

    goto/16 :goto_1a

    .line 133
    :cond_ed
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 120
    :cond_f1
    :try_start_f1
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isP2pClientEapolIpAddressInfoPresent:Z

    .line 121
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_fb
    .catchall {:try_start_f1 .. :try_end_fb} :catchall_15a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_107

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_103

    goto/16 :goto_1a

    .line 133
    :cond_103
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 122
    :cond_107
    :try_start_107
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->p2pClientIpInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;

    .line 123
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_115
    .catchall {:try_start_107 .. :try_end_115} :catchall_15a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_121

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_11d

    goto/16 :goto_1a

    .line 133
    :cond_11d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 124
    :cond_121
    :try_start_121
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 125
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_12f
    .catchall {:try_start_121 .. :try_end_12f} :catchall_15a

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_13b

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_137

    goto/16 :goto_1a

    .line 133
    :cond_137
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 126
    :cond_13b
    :try_start_13b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->keyMgmtMask:I

    .line 127
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0
    :try_end_145
    .catchall {:try_start_13b .. :try_end_145} :catchall_15a

    sub-int/2addr p0, v1

    if-lt p0, v2, :cond_151

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_14d

    goto/16 :goto_1a

    .line 133
    :cond_14d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_151
    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_156

    goto/16 :goto_1a

    :cond_156
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_15a
    move-exception p0

    goto :goto_164

    .line 100
    :cond_15c
    :try_start_15c
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v0, "Parcelable too small"

    invoke-direct {p0, v0}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_164
    .catchall {:try_start_15c .. :try_end_164} :catchall_15a

    :goto_164
    sub-int/2addr v4, v2

    if-le v1, v4, :cond_16b

    .line 133
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_16b
    add-int/2addr v1, v2

    .line 135
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 136
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 7

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 73
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 74
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->groupInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 75
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isGroupOwner:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 76
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->ssid:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 77
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->frequencyMHz:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 78
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->psk:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 79
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->passphrase:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 80
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isPersistent:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 81
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->goDeviceAddress:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v3

    invoke-virtual {p1, v1, p2, v3}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 82
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->goInterfaceAddress:[B

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 83
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isP2pClientEapolIpAddressInfoPresent:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 84
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->p2pClientIpInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 85
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 86
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->keyMgmtMask:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 91
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 92
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 93
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
