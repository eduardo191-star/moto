.class public Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;
.super Ljava/lang/Object;
.source "NanFollowupReceivedInd.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public addr:[B

.field public discoverySessionId:B

.field public extendedServiceSpecificInfo:[B

.field public peerId:I

.field public receivedInFaw:Z

.field public serviceSpecificInfo:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 47
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->discoverySessionId:B

    .line 23
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->peerId:I

    .line 30
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->receivedInFaw:Z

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

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_a4

    .line 80
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_a2

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 96
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 94
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 81
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->discoverySessionId:B

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_a2

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 94
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 83
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->peerId:I

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_a2

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 94
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 85
    :cond_4b
    :try_start_4b
    const-class v2, [B

    const/4 v4, 0x6

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->addr:[B

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_5e
    .catchall {:try_start_4b .. :try_end_5e} :catchall_a2

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_69

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_65

    goto :goto_18

    .line 94
    :cond_65
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 87
    :cond_69
    :try_start_69
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->receivedInFaw:Z

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_73
    .catchall {:try_start_69 .. :try_end_73} :catchall_a2

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_7a

    goto :goto_18

    .line 94
    :cond_7a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 89
    :cond_7e
    :try_start_7e
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->serviceSpecificInfo:[B

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_88
    .catchall {:try_start_7e .. :try_end_88} :catchall_a2

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_93

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_8f

    goto :goto_18

    .line 94
    :cond_8f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 91
    :cond_93
    :try_start_93
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->extendedServiceSpecificInfo:[B
    :try_end_99
    .catchall {:try_start_93 .. :try_end_99} :catchall_a2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9e

    goto/16 :goto_18

    .line 94
    :cond_9e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_a2
    move-exception p0

    goto :goto_ac

    .line 79
    :cond_a4
    :try_start_a4
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_ac
    .catchall {:try_start_a4 .. :try_end_ac} :catchall_a2

    :goto_ac
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_b3

    .line 94
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_b3
    add-int/2addr v0, v1

    .line 96
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 97
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 62
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 63
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->discoverySessionId:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 64
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->peerId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 65
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->addr:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 66
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->receivedInFaw:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 67
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->serviceSpecificInfo:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 68
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->extendedServiceSpecificInfo:[B

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 70
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 71
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 72
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
