.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;
.super Ljava/lang/Object;
.source "NanBandSpecificConfig.java"


# instance fields
.field public discoveryWindowIntervalVal:B

.field public dwellTimeMs:B

.field public rssiClose:B

.field public rssiCloseProximity:B

.field public rssiMiddle:B

.field public scanPeriodSec:S

.field public validDiscoveryWindowIntervalVal:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiClose:B

    .line 10
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiMiddle:B

    .line 17
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiCloseProximity:B

    .line 22
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->dwellTimeMs:B

    .line 27
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->scanPeriodSec:S

    .line 39
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    .line 40
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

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

    .line 50
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    if-eq v2, v3, :cond_11

    return v1

    .line 53
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;

    .line 54
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiClose:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiClose:B

    if-eq v2, v3, :cond_1a

    return v1

    .line 57
    :cond_1a
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiMiddle:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiMiddle:B

    if-eq v2, v3, :cond_21

    return v1

    .line 60
    :cond_21
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiCloseProximity:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiCloseProximity:B

    if-eq v2, v3, :cond_28

    return v1

    .line 63
    :cond_28
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->dwellTimeMs:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->dwellTimeMs:B

    if-eq v2, v3, :cond_2f

    return v1

    .line 66
    :cond_2f
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->scanPeriodSec:S

    iget-short v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->scanPeriodSec:S

    if-eq v2, v3, :cond_36

    return v1

    .line 69
    :cond_36
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    if-eq v2, v3, :cond_3d

    return v1

    .line 72
    :cond_3d
    iget-byte p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    iget-byte p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    if-eq p0, p1, :cond_44

    return v1

    :cond_44
    return v0
.end method

.method public final hashCode()I
    .registers 9

    .line 80
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiClose:B

    .line 81
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiMiddle:B

    .line 82
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiCloseProximity:B

    .line 83
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->dwellTimeMs:B

    .line 84
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->scanPeriodSec:S

    .line 85
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    .line 86
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-byte p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    .line 87
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 80
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.rssiClose = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiClose:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 96
    const-string v1, ", .rssiMiddle = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiMiddle:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 98
    const-string v1, ", .rssiCloseProximity = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiCloseProximity:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 100
    const-string v1, ", .dwellTimeMs = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->dwellTimeMs:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 102
    const-string v1, ", .scanPeriodSec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->scanPeriodSec:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 104
    const-string v1, ", .validDiscoveryWindowIntervalVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 106
    const-string v1, ", .discoveryWindowIntervalVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    iget-byte p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 108
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 7

    .line 174
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiClose:B

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0x1

    add-long/2addr v0, p2

    .line 175
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiMiddle:B

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0x2

    add-long/2addr v0, p2

    .line 176
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->rssiCloseProximity:B

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0x3

    add-long/2addr v0, p2

    .line 177
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->dwellTimeMs:B

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 178
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->scanPeriodSec:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0x6

    add-long/2addr v0, p2

    .line 179
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x7

    add-long/2addr p2, v0

    .line 180
    iget-byte p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putInt8(JB)V

    return-void
.end method
