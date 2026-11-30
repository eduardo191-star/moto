.class public Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;
.super Ljava/lang/Object;
.source "NanDataPathSecurityConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public cipherType:I

.field public enable16ReplyCountersForGtksa:Z

.field public enable16ReplyCountersForTksa:Z

.field public enableNcsBip256:Z

.field public passphrase:[B

.field public pmk:[B

.field public requiresEnhancedFrameProtection:Z

.field public scid:[B

.field public securityType:I

.field public supportBigtksa:Z

.field public supportGtkAndIgtk:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 88
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->enable16ReplyCountersForTksa:Z

    .line 59
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->enable16ReplyCountersForGtksa:Z

    .line 66
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->supportGtkAndIgtk:Z

    .line 72
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->supportBigtksa:Z

    .line 79
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->enableNcsBip256:Z

    .line 85
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->requiresEnhancedFrameProtection:Z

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

    .line 122
    const-class v0, [B

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 123
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_11b

    .line 126
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_119

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_23

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_1f

    :goto_1a
    add-int/2addr v1, v2

    .line 152
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 150
    :cond_1f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 127
    :cond_23
    :try_start_23
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    .line 128
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_2d
    .catchall {:try_start_23 .. :try_end_2d} :catchall_119

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_38

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_34

    goto :goto_1a

    .line 150
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 129
    :cond_38
    :try_start_38
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->cipherType:I

    .line 130
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_42
    .catchall {:try_start_38 .. :try_end_42} :catchall_119

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_4d

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_49

    goto :goto_1a

    .line 150
    :cond_49
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_4d
    const/16 v3, 0x20

    .line 131
    :try_start_4f
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->pmk:[B

    .line 132
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_5f
    .catchall {:try_start_4f .. :try_end_5f} :catchall_119

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_6a

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_66

    goto :goto_1a

    .line 150
    :cond_66
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 133
    :cond_6a
    :try_start_6a
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->passphrase:[B

    .line 134
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_74
    .catchall {:try_start_6a .. :try_end_74} :catchall_119

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_7f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_7b

    goto :goto_1a

    .line 150
    :cond_7b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_7f
    const/16 v3, 0x10

    .line 135
    :try_start_81
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->scid:[B

    .line 136
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_91
    .catchall {:try_start_81 .. :try_end_91} :catchall_119

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_9c

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_98

    goto :goto_1a

    .line 150
    :cond_98
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 137
    :cond_9c
    :try_start_9c
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->enable16ReplyCountersForTksa:Z

    .line 138
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_a6
    .catchall {:try_start_9c .. :try_end_a6} :catchall_119

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_b2

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_ae

    goto/16 :goto_1a

    .line 150
    :cond_ae
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 139
    :cond_b2
    :try_start_b2
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->enable16ReplyCountersForGtksa:Z

    .line 140
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_bc
    .catchall {:try_start_b2 .. :try_end_bc} :catchall_119

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_c8

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_c4

    goto/16 :goto_1a

    .line 150
    :cond_c4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 141
    :cond_c8
    :try_start_c8
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->supportGtkAndIgtk:Z

    .line 142
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_d2
    .catchall {:try_start_c8 .. :try_end_d2} :catchall_119

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_de

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_da

    goto/16 :goto_1a

    .line 150
    :cond_da
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 143
    :cond_de
    :try_start_de
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->supportBigtksa:Z

    .line 144
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_e8
    .catchall {:try_start_de .. :try_end_e8} :catchall_119

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_f4

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_f0

    goto/16 :goto_1a

    .line 150
    :cond_f0
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 145
    :cond_f4
    :try_start_f4
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->enableNcsBip256:Z

    .line 146
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_fe
    .catchall {:try_start_f4 .. :try_end_fe} :catchall_119

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_10a

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_106

    goto/16 :goto_1a

    .line 150
    :cond_106
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 147
    :cond_10a
    :try_start_10a
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->requiresEnhancedFrameProtection:Z
    :try_end_110
    .catchall {:try_start_10a .. :try_end_110} :catchall_119

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_115

    goto/16 :goto_1a

    .line 150
    :cond_115
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_119
    move-exception p0

    goto :goto_123

    .line 125
    :cond_11b
    :try_start_11b
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v0, "Parcelable too small"

    invoke-direct {p0, v0}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_123
    .catchall {:try_start_11b .. :try_end_123} :catchall_119

    :goto_123
    sub-int/2addr v4, v2

    if-le v1, v4, :cond_12a

    .line 150
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_12a
    add-int/2addr v1, v2

    .line 152
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 153
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 102
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 103
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 104
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 105
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->cipherType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 106
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->pmk:[B

    const/16 v2, 0x20

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 107
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->passphrase:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 108
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->scid:[B

    const/16 v2, 0x10

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 109
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->enable16ReplyCountersForTksa:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 110
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->enable16ReplyCountersForGtksa:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 111
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->supportGtkAndIgtk:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 112
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->supportBigtksa:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 113
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->enableNcsBip256:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 114
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->requiresEnhancedFrameProtection:Z

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 115
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 116
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 117
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 118
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
