.class public Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;
.super Ljava/lang/Object;
.source "HwModeParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public enable6GhzBand:Z

.field public enable80211AC:Z

.field public enable80211AX:Z

.field public enable80211BE:Z

.field public enable80211N:Z

.field public enableEdmg:Z

.field public enableHeMultiUserBeamformer:Z

.field public enableHeSingleUserBeamformee:Z

.field public enableHeSingleUserBeamformer:Z

.field public enableHeTargetWakeTime:Z

.field public maximumChannelBandwidth:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211N:Z

    .line 13
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211AC:Z

    .line 14
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211AX:Z

    .line 15
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable6GhzBand:Z

    .line 16
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeSingleUserBeamformer:Z

    .line 17
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeSingleUserBeamformee:Z

    .line 18
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeMultiUserBeamformer:Z

    .line 19
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeTargetWakeTime:Z

    .line 20
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableEdmg:Z

    .line 21
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211BE:Z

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

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_109

    .line 63
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_107

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 89
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 87
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 64
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211N:Z

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_107

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 87
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 66
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211AC:Z

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_107

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 87
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 68
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211AX:Z

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_107

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 87
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 70
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable6GhzBand:Z

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_107

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 87
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 72
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeSingleUserBeamformer:Z

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_107

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 87
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 74
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeSingleUserBeamformee:Z

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_107

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 87
    :cond_9c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 76
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeMultiUserBeamformer:Z

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_107

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b2

    goto/16 :goto_18

    .line 87
    :cond_b2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 78
    :cond_b6
    :try_start_b6
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeTargetWakeTime:Z

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c0
    .catchall {:try_start_b6 .. :try_end_c0} :catchall_107

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_cc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_c8

    goto/16 :goto_18

    .line 87
    :cond_c8
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 80
    :cond_cc
    :try_start_cc
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableEdmg:Z

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d6
    .catchall {:try_start_cc .. :try_end_d6} :catchall_107

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_de

    goto/16 :goto_18

    .line 87
    :cond_de
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 82
    :cond_e2
    :try_start_e2
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211BE:Z

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ec
    .catchall {:try_start_e2 .. :try_end_ec} :catchall_107

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_f8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f4

    goto/16 :goto_18

    .line 87
    :cond_f4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 84
    :cond_f8
    :try_start_f8
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->maximumChannelBandwidth:I
    :try_end_fe
    .catchall {:try_start_f8 .. :try_end_fe} :catchall_107

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_103

    goto/16 :goto_18

    .line 87
    :cond_103
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_107
    move-exception p0

    goto :goto_111

    .line 62
    :cond_109
    :try_start_109
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_111
    .catchall {:try_start_109 .. :try_end_111} :catchall_107

    :goto_111
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_118

    .line 87
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_118
    add-int/2addr v0, v1

    .line 89
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 90
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 39
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 40
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 41
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211N:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 42
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211AC:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 43
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211AX:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 44
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable6GhzBand:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 45
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeSingleUserBeamformer:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 46
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeSingleUserBeamformee:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 47
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeMultiUserBeamformer:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 48
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeTargetWakeTime:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 49
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableEdmg:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 50
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211BE:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 51
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->maximumChannelBandwidth:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 53
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 54
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 55
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
