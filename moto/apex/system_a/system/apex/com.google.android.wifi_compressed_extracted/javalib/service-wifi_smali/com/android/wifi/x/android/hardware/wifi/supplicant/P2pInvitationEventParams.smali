.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;
.super Ljava/lang/Object;
.source "P2pInvitationEventParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public bssid:[B

.field public goDeviceAddress:[B

.field public operatingFrequencyMHz:I

.field public persistentNetworkId:I

.field public srcAddress:[B

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 30
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->persistentNetworkId:I

    .line 22
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->operatingFrequencyMHz:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 90
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 92
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 93
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 97
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 98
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

    .line 85
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->describeContents(Ljava/lang/Object;)I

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
    .registers 8

    .line 59
    const-class v0, [B

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_b5

    .line 63
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_b3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_23

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_1f

    :goto_1a
    add-int/2addr v1, v2

    .line 79
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 77
    :cond_1f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_23
    const/4 v3, 0x6

    .line 64
    :try_start_24
    filled-new-array {v3}, [I

    move-result-object v5

    invoke-virtual {p1, v0, v5}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    iput-object v5, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->srcAddress:[B

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5
    :try_end_34
    .catchall {:try_start_24 .. :try_end_34} :catchall_b3

    sub-int/2addr v5, v1

    if-lt v5, v2, :cond_3f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_3b

    goto :goto_1a

    .line 77
    :cond_3b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 66
    :cond_3f
    :try_start_3f
    filled-new-array {v3}, [I

    move-result-object v5

    invoke-virtual {p1, v0, v5}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    iput-object v5, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->goDeviceAddress:[B

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5
    :try_end_4f
    .catchall {:try_start_3f .. :try_end_4f} :catchall_b3

    sub-int/2addr v5, v1

    if-lt v5, v2, :cond_5a

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_56

    goto :goto_1a

    .line 77
    :cond_56
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 68
    :cond_5a
    :try_start_5a
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->bssid:[B

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_6a
    .catchall {:try_start_5a .. :try_end_6a} :catchall_b3

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_75

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_71

    goto :goto_1a

    .line 77
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 70
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->persistentNetworkId:I

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_b3

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_8a

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_86

    goto :goto_1a

    .line 77
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 72
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->operatingFrequencyMHz:I

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_b3

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_a0

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_9c

    goto/16 :goto_1a

    .line 77
    :cond_9c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 74
    :cond_a0
    :try_start_a0
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_b3

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_af

    goto/16 :goto_1a

    .line 77
    :cond_af
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_b3
    move-exception p0

    goto :goto_bd

    .line 62
    :cond_b5
    :try_start_b5
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v0, "Parcelable too small"

    invoke-direct {p0, v0}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_bd
    .catchall {:try_start_b5 .. :try_end_bd} :catchall_b3

    :goto_bd
    sub-int/2addr v4, v2

    if-le v1, v4, :cond_c4

    .line 77
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_c4
    add-int/2addr v1, v2

    .line 79
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 80
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 7

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 45
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->srcAddress:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v3

    invoke-virtual {p1, v1, p2, v3}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 47
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->goDeviceAddress:[B

    filled-new-array {v2}, [I

    move-result-object v3

    invoke-virtual {p1, v1, p2, v3}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 48
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->bssid:[B

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 49
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->persistentNetworkId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 50
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->operatingFrequencyMHz:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 51
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 53
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 54
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 55
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
