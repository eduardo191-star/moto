.class public Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;
.super Ljava/lang/Object;
.source "NanConfigRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

.field public disableDiscoveryAddressChangeIndication:Z

.field public disableJoinedClusterIndication:Z

.field public disableStartedClusterIndication:Z

.field public includePublishServiceIdsInBeacon:Z

.field public includeSubscribeServiceIdsInBeacon:Z

.field public macAddressRandomizationIntervalSec:I

.field public masterPref:B

.field public numberOfPublishServiceIdsInBeacon:B

.field public numberOfSubscribeServiceIdsInBeacon:B

.field public rssiWindowSize:C

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 72
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->masterPref:B

    .line 22
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    .line 27
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableStartedClusterIndication:Z

    .line 32
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableJoinedClusterIndication:Z

    .line 37
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    .line 43
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    .line 48
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    .line 55
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    .line 57
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->rssiWindowSize:C

    .line 62
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 151
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 153
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 154
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 158
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 159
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

    .line 145
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 146
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->describeContents(Ljava/lang/Object;)I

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

    .line 107
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 108
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_12f

    .line 111
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 139
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 137
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 112
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->masterPref:B

    .line 113
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 137
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 114
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    .line 115
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 137
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 116
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableStartedClusterIndication:Z

    .line 117
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 137
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 118
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableJoinedClusterIndication:Z

    .line 119
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 137
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 120
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    .line 121
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 137
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 122
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    .line 123
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 137
    :cond_9c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 124
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    .line 125
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b2

    goto/16 :goto_18

    .line 137
    :cond_b2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 126
    :cond_b6
    :try_start_b6
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    .line 127
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c0
    .catchall {:try_start_b6 .. :try_end_c0} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_cc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_c8

    goto/16 :goto_18

    .line 137
    :cond_c8
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 128
    :cond_cc
    :try_start_cc
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->rssiWindowSize:C

    .line 129
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d7
    .catchall {:try_start_cc .. :try_end_d7} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e3

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_df

    goto/16 :goto_18

    .line 137
    :cond_df
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 130
    :cond_e3
    :try_start_e3
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    .line 131
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ed
    .catchall {:try_start_e3 .. :try_end_ed} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_f9

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f5

    goto/16 :goto_18

    .line 137
    :cond_f5
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 132
    :cond_f9
    :try_start_f9
    const-class v2, [Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    sget-object v4, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    const/4 v5, 0x3

    filled-new-array {v5}, [I

    move-result-object v5

    invoke-virtual {p1, v2, v4, v5}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;Landroid/os/Parcelable$Creator;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    .line 133
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_10e
    .catchall {:try_start_f9 .. :try_end_10e} :catchall_12d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_11a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_116

    goto/16 :goto_18

    .line 137
    :cond_116
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 134
    :cond_11a
    :try_start_11a
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;
    :try_end_124
    .catchall {:try_start_11a .. :try_end_124} :catchall_12d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_129

    goto/16 :goto_18

    .line 137
    :cond_129
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_12d
    move-exception p0

    goto :goto_137

    .line 110
    :cond_12f
    :try_start_12f
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_137
    .catchall {:try_start_12f .. :try_end_137} :catchall_12d

    :goto_137
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_13e

    .line 137
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_13e
    add-int/2addr v0, v1

    .line 139
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 140
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 87
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 88
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->masterPref:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 89
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 90
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableStartedClusterIndication:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 91
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableJoinedClusterIndication:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 92
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 93
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 94
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 95
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 96
    iget-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->rssiWindowSize:C

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 97
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    const/4 v2, 0x3

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 99
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 101
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 102
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 103
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
