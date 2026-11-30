.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;
.super Ljava/lang/Object;
.source "NanConfigRequest.java"


# instance fields
.field public bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

.field public disableDiscoveryAddressChangeIndication:Z

.field public disableJoinedClusterIndication:Z

.field public disableStartedClusterIndication:Z

.field public includePublishServiceIdsInBeacon:Z

.field public includeSubscribeServiceIdsInBeacon:Z

.field public macAddressRandomizationIntervalSec:I

.field public masterPref:B

.field public numberOfPublishServiceIdsInBeacon:B

.field public numberOfSubscribeServiceIdsInBeacon:B

.field public rssiWindowSize:S


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->masterPref:B

    .line 14
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    .line 19
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableStartedClusterIndication:Z

    .line 24
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableJoinedClusterIndication:Z

    .line 29
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    .line 36
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    .line 41
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    .line 48
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    .line 52
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->rssiWindowSize:S

    .line 57
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    const/4 v0, 0x2

    .line 61
    new-array v0, v0, [Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 71
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    if-eq v2, v3, :cond_11

    return v1

    .line 74
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    .line 75
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->masterPref:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->masterPref:B

    if-eq v2, v3, :cond_1a

    return v1

    .line 78
    :cond_1a
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    if-eq v2, v3, :cond_21

    return v1

    .line 81
    :cond_21
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableStartedClusterIndication:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableStartedClusterIndication:Z

    if-eq v2, v3, :cond_28

    return v1

    .line 84
    :cond_28
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableJoinedClusterIndication:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableJoinedClusterIndication:Z

    if-eq v2, v3, :cond_2f

    return v1

    .line 87
    :cond_2f
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    if-eq v2, v3, :cond_36

    return v1

    .line 90
    :cond_36
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    if-eq v2, v3, :cond_3d

    return v1

    .line 93
    :cond_3d
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    if-eq v2, v3, :cond_44

    return v1

    .line 96
    :cond_44
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    if-eq v2, v3, :cond_4b

    return v1

    .line 99
    :cond_4b
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->rssiWindowSize:S

    iget-short v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->rssiWindowSize:S

    if-eq v2, v3, :cond_52

    return v1

    .line 102
    :cond_52
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    if-eq v2, v3, :cond_59

    return v1

    .line 105
    :cond_59
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_64

    return v1

    :cond_64
    return v0
.end method

.method public final hashCode()I
    .registers 13

    .line 113
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->masterPref:B

    .line 114
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    .line 115
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableStartedClusterIndication:Z

    .line 116
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableJoinedClusterIndication:Z

    .line 117
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    .line 118
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    .line 119
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    .line 120
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    .line 121
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->rssiWindowSize:S

    .line 122
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    .line 123
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    .line 124
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array/range {v1 .. v11}, [Ljava/lang/Object;

    move-result-object p0

    .line 113
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.masterPref = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 132
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->masterPref:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 133
    const-string v1, ", .disableDiscoveryAddressChangeIndication = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 135
    const-string v1, ", .disableStartedClusterIndication = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableStartedClusterIndication:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 137
    const-string v1, ", .disableJoinedClusterIndication = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableJoinedClusterIndication:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 139
    const-string v1, ", .includePublishServiceIdsInBeacon = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 141
    const-string v1, ", .numberOfPublishServiceIdsInBeacon = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 143
    const-string v1, ", .includeSubscribeServiceIdsInBeacon = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 145
    const-string v1, ", .numberOfSubscribeServiceIdsInBeacon = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 147
    const-string v1, ", .rssiWindowSize = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->rssiWindowSize:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 149
    const-string v1, ", .macAddressRandomizationIntervalSec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 151
    const-string v1, ", .bandSpecificConfig = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 9

    .line 230
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->masterPref:B

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0x1

    add-long/2addr v0, p2

    .line 231
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x2

    add-long/2addr v0, p2

    .line 232
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableStartedClusterIndication:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x3

    add-long/2addr v0, p2

    .line 233
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->disableJoinedClusterIndication:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 234
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x5

    add-long/2addr v0, p2

    .line 235
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0x6

    add-long/2addr v0, p2

    .line 236
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x7

    add-long/2addr v0, p2

    .line 237
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0x8

    add-long v2, p2, v0

    .line 238
    iget-short v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->rssiWindowSize:S

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v2, 0xc

    add-long/2addr v2, p2

    .line 239
    iget v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v2, 0x10

    add-long/2addr p2, v2

    const/4 v2, 0x0

    :goto_52
    const/4 v3, 0x2

    if-ge v2, v3, :cond_60

    .line 243
    iget-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    aget-object v3, v3, v2

    invoke-virtual {v3, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    add-long/2addr p2, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_52

    :cond_60
    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 206
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 207
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 208
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
