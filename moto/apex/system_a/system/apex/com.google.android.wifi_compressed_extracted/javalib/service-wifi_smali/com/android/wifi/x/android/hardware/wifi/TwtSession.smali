.class public Lcom/android/wifi/x/android/hardware/wifi/TwtSession;
.super Ljava/lang/Object;
.source "TwtSession.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public isAnnounced:Z

.field public isImplicit:Z

.field public isProtected:Z

.field public isResponderPmModeEnabled:Z

.field public isSuspendable:Z

.field public isTriggerEnabled:Z

.field public isUpdatable:Z

.field public mloLinkId:I

.field public negotiationType:B

.field public sessionId:I

.field public wakeDurationUs:I

.field public wakeIntervalUs:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 43
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/TwtSession$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->sessionId:I

    .line 16
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->mloLinkId:I

    .line 18
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->wakeDurationUs:I

    const-wide/16 v1, 0x0

    .line 20
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->wakeIntervalUs:J

    .line 24
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isTriggerEnabled:Z

    .line 26
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isAnnounced:Z

    .line 28
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isImplicit:Z

    .line 30
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isProtected:Z

    .line 32
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isUpdatable:Z

    .line 34
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isSuspendable:Z

    .line 40
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isResponderPmModeEnabled:Z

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
    .registers 8

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_11f

    .line 82
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 110
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 108
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 83
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->sessionId:I

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 108
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 85
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->mloLinkId:I

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 108
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 87
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->wakeDurationUs:I

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 108
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 89
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->wakeIntervalUs:J

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 108
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 91
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->negotiationType:B

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 108
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 93
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isTriggerEnabled:Z

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 108
    :cond_9c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 95
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isAnnounced:Z

    .line 96
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b2

    goto/16 :goto_18

    .line 108
    :cond_b2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 97
    :cond_b6
    :try_start_b6
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isImplicit:Z

    .line 98
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c0
    .catchall {:try_start_b6 .. :try_end_c0} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_cc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_c8

    goto/16 :goto_18

    .line 108
    :cond_c8
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 99
    :cond_cc
    :try_start_cc
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isProtected:Z

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d6
    .catchall {:try_start_cc .. :try_end_d6} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_de

    goto/16 :goto_18

    .line 108
    :cond_de
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 101
    :cond_e2
    :try_start_e2
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isUpdatable:Z

    .line 102
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ec
    .catchall {:try_start_e2 .. :try_end_ec} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_f8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f4

    goto/16 :goto_18

    .line 108
    :cond_f4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 103
    :cond_f8
    :try_start_f8
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isSuspendable:Z

    .line 104
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_102
    .catchall {:try_start_f8 .. :try_end_102} :catchall_11d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_10e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_10a

    goto/16 :goto_18

    .line 108
    :cond_10a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 105
    :cond_10e
    :try_start_10e
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isResponderPmModeEnabled:Z
    :try_end_114
    .catchall {:try_start_10e .. :try_end_114} :catchall_11d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_119

    goto/16 :goto_18

    .line 108
    :cond_119
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_11d
    move-exception p0

    goto :goto_127

    .line 81
    :cond_11f
    :try_start_11f
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_127
    .catchall {:try_start_11f .. :try_end_127} :catchall_11d

    :goto_127
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_12e

    .line 108
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_12e
    add-int/2addr v0, v1

    .line 110
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 111
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 58
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 59
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->sessionId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 60
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->mloLinkId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 61
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->wakeDurationUs:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 62
    iget-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->wakeIntervalUs:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 63
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->negotiationType:B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 64
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isTriggerEnabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 65
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isAnnounced:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 66
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isImplicit:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 67
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isProtected:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 68
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isUpdatable:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 69
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isSuspendable:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 70
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->isResponderPmModeEnabled:Z

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 72
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 73
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 74
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
