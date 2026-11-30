.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;
.super Ljava/lang/Object;
.source "P2pProvisionDiscoveryCompletedEventParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public configMethods:I

.field public generatedPin:Ljava/lang/String;

.field public groupInterfaceName:Ljava/lang/String;

.field public isRequest:Z

.field public p2pDeviceAddress:[B

.field public pairingBootstrappingMethod:I

.field public password:Ljava/lang/String;

.field public status:B

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 58
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->isRequest:Z

    .line 27
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->configMethods:I

    .line 48
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->pairingBootstrappingMethod:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 127
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 129
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 130
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 134
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 135
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    return p0

    :cond_24
    return v0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 122
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final getStability()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 7

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_ea

    .line 94
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_e8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 116
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 114
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 95
    :cond_21
    :try_start_21
    const-class v2, [B

    const/4 v4, 0x6

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->p2pDeviceAddress:[B

    .line 96
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_34
    .catchall {:try_start_21 .. :try_end_34} :catchall_e8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_3f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_3b

    goto :goto_18

    .line 114
    :cond_3b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 97
    :cond_3f
    :try_start_3f
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->isRequest:Z

    .line 98
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_49
    .catchall {:try_start_3f .. :try_end_49} :catchall_e8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_54

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_50

    goto :goto_18

    .line 114
    :cond_50
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 99
    :cond_54
    :try_start_54
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->status:B

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_5e
    .catchall {:try_start_54 .. :try_end_5e} :catchall_e8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_69

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_65

    goto :goto_18

    .line 114
    :cond_65
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 101
    :cond_69
    :try_start_69
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->configMethods:I

    .line 102
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_73
    .catchall {:try_start_69 .. :try_end_73} :catchall_e8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_7a

    goto :goto_18

    .line 114
    :cond_7a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 103
    :cond_7e
    :try_start_7e
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->generatedPin:Ljava/lang/String;

    .line 104
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_88
    .catchall {:try_start_7e .. :try_end_88} :catchall_e8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_93

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_8f

    goto :goto_18

    .line 114
    :cond_8f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 105
    :cond_93
    :try_start_93
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->groupInterfaceName:Ljava/lang/String;

    .line 106
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_9d
    .catchall {:try_start_93 .. :try_end_9d} :catchall_e8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a9

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a5

    goto/16 :goto_18

    .line 114
    :cond_a5
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 107
    :cond_a9
    :try_start_a9
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 108
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_b7
    .catchall {:try_start_a9 .. :try_end_b7} :catchall_e8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_c3

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_bf

    goto/16 :goto_18

    .line 114
    :cond_bf
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 109
    :cond_c3
    :try_start_c3
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->pairingBootstrappingMethod:I

    .line 110
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_cd
    .catchall {:try_start_c3 .. :try_end_cd} :catchall_e8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_d9

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_d5

    goto/16 :goto_18

    .line 114
    :cond_d5
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 111
    :cond_d9
    :try_start_d9
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->password:Ljava/lang/String;
    :try_end_df
    .catchall {:try_start_d9 .. :try_end_df} :catchall_e8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_e4

    goto/16 :goto_18

    .line 114
    :cond_e4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_e8
    move-exception p0

    goto :goto_f2

    .line 93
    :cond_ea
    :try_start_ea
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_f2
    .catchall {:try_start_ea .. :try_end_f2} :catchall_e8

    :goto_f2
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_f9

    .line 114
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_f9
    add-int/2addr v0, v1

    .line 116
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 117
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 73
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 74
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->p2pDeviceAddress:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 75
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->isRequest:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 76
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->status:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 77
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->configMethods:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 78
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->generatedPin:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 79
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->groupInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 80
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 81
    iget p2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->pairingBootstrappingMethod:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 82
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->password:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 84
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 85
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 86
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
