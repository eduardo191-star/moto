.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;
.super Ljava/lang/Object;
.source "P2pUsdBasedServiceDiscoveryResultParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public peerMacAddress:[B

.field public peerSessionId:I

.field public serviceProtocolType:I

.field public serviceSpecificInfo:[B

.field public sessionId:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 33
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->sessionId:I

    .line 23
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->peerSessionId:I

    .line 28
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->serviceProtocolType:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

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

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_8e

    .line 65
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_8c

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 79
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 77
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 66
    :cond_21
    :try_start_21
    const-class v2, [B

    const/4 v4, 0x6

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->peerMacAddress:[B

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_34
    .catchall {:try_start_21 .. :try_end_34} :catchall_8c

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_3f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_3b

    goto :goto_18

    .line 77
    :cond_3b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 68
    :cond_3f
    :try_start_3f
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->sessionId:I

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_49
    .catchall {:try_start_3f .. :try_end_49} :catchall_8c

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_54

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_50

    goto :goto_18

    .line 77
    :cond_50
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 70
    :cond_54
    :try_start_54
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->peerSessionId:I

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_5e
    .catchall {:try_start_54 .. :try_end_5e} :catchall_8c

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_69

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_65

    goto :goto_18

    .line 77
    :cond_65
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 72
    :cond_69
    :try_start_69
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->serviceProtocolType:I

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_73
    .catchall {:try_start_69 .. :try_end_73} :catchall_8c

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_7a

    goto :goto_18

    .line 77
    :cond_7a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 74
    :cond_7e
    :try_start_7e
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->serviceSpecificInfo:[B
    :try_end_84
    .catchall {:try_start_7e .. :try_end_84} :catchall_8c

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_88

    goto :goto_18

    .line 77
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_8c
    move-exception p0

    goto :goto_96

    .line 64
    :cond_8e
    :try_start_8e
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_96
    .catchall {:try_start_8e .. :try_end_96} :catchall_8c

    :goto_96
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_9d

    .line 77
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_9d
    add-int/2addr v0, v1

    .line 79
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 80
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 48
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 49
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->peerMacAddress:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 50
    iget p2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->sessionId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 51
    iget p2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->peerSessionId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    iget p2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->serviceProtocolType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 53
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->serviceSpecificInfo:[B

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 55
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 56
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 57
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
