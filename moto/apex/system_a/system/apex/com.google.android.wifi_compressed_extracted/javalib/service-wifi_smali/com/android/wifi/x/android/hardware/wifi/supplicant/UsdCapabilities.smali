.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;
.super Ljava/lang/Object;
.source "UsdCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public isProximityRangingSupported:Z

.field public isUsdPublisherSupported:Z

.field public isUsdSubscriberSupported:Z

.field public maxLocalSsiLengthBytes:I

.field public maxMatchFilterLengthBytes:I

.field public maxNumPublishSessions:I

.field public maxNumSubscribeSessions:I

.field public maxServiceNameLengthBytes:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->isUsdPublisherSupported:Z

    .line 19
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->isUsdSubscriberSupported:Z

    .line 21
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxLocalSsiLengthBytes:I

    .line 23
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxServiceNameLengthBytes:I

    .line 25
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxMatchFilterLengthBytes:I

    .line 27
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxNumPublishSessions:I

    .line 29
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxNumSubscribeSessions:I

    .line 34
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->isProximityRangingSupported:Z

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
    .registers 6

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_c1

    .line 74
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_bf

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

    .line 75
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->isUsdPublisherSupported:Z

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 94
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 77
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->isUsdSubscriberSupported:Z

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 94
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 79
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxLocalSsiLengthBytes:I

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 94
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 81
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxServiceNameLengthBytes:I

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 94
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 83
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxMatchFilterLengthBytes:I

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 94
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 85
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxNumPublishSessions:I

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_bf

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 94
    :cond_9c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 87
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxNumSubscribeSessions:I

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_bf

    sub-int/2addr p0, v0

    if-lt p0, v1, :cond_b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b2

    goto/16 :goto_18

    .line 94
    :cond_b2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_b6
    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_bb

    goto/16 :goto_18

    :cond_bb
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_bf
    move-exception p0

    goto :goto_c9

    .line 73
    :cond_c1
    :try_start_c1
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_c9
    .catchall {:try_start_c1 .. :try_end_c9} :catchall_bf

    :goto_c9
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_d0

    .line 94
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_d0
    add-int/2addr v0, v1

    .line 96
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 97
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 52
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 53
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->isUsdPublisherSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 54
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->isUsdSubscriberSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 55
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxLocalSsiLengthBytes:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 56
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxServiceNameLengthBytes:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 57
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxMatchFilterLengthBytes:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 58
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxNumPublishSessions:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 59
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxNumSubscribeSessions:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 64
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 65
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 66
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
