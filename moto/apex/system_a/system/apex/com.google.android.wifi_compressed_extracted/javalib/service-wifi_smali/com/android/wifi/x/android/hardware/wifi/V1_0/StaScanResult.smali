.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;
.super Ljava/lang/Object;
.source "StaScanResult.java"


# instance fields
.field public beaconPeriodInMs:S

.field public bssid:[B

.field public capability:S

.field public frequency:I

.field public informationElements:Ljava/util/ArrayList;

.field public rssi:I

.field public ssid:Ljava/util/ArrayList;

.field public timeStampInUs:J


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 5
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->timeStampInUs:J

    .line 6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->ssid:Ljava/util/ArrayList;

    const/4 v0, 0x6

    .line 7
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->bssid:[B

    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->rssi:I

    .line 9
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->frequency:I

    .line 10
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->beaconPeriodInMs:S

    .line 11
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->capability:S

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->informationElements:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 22
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;

    if-eq v2, v3, :cond_11

    return v1

    .line 25
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;

    .line 26
    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->timeStampInUs:J

    iget-wide v4, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->timeStampInUs:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1c

    return v1

    .line 29
    :cond_1c
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->ssid:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->ssid:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    return v1

    .line 32
    :cond_27
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->bssid:[B

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->bssid:[B

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    return v1

    .line 35
    :cond_32
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->rssi:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->rssi:I

    if-eq v2, v3, :cond_39

    return v1

    .line 38
    :cond_39
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->frequency:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->frequency:I

    if-eq v2, v3, :cond_40

    return v1

    .line 41
    :cond_40
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->beaconPeriodInMs:S

    iget-short v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->beaconPeriodInMs:S

    if-eq v2, v3, :cond_47

    return v1

    .line 44
    :cond_47
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->capability:S

    iget-short v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->capability:S

    if-eq v2, v3, :cond_4e

    return v1

    .line 47
    :cond_4e
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->informationElements:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->informationElements:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_59

    return v1

    :cond_59
    return v0
.end method

.method public final hashCode()I
    .registers 10

    .line 55
    iget-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->timeStampInUs:J

    .line 56
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->ssid:Ljava/util/ArrayList;

    .line 57
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->bssid:[B

    .line 58
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->rssi:I

    .line 59
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->frequency:I

    .line 60
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->beaconPeriodInMs:S

    .line 61
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->capability:S

    .line 62
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->informationElements:Ljava/util/ArrayList;

    .line 63
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    .line 55
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 118
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt64(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->timeStampInUs:J

    const-wide/16 v0, 0x8

    add-long v7, p3, v0

    const-wide/16 v0, 0x10

    add-long/2addr v0, p3

    .line 120
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    int-to-long v3, v0

    .line 122
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 121
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    move-object v1, v2

    .line 125
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->ssid:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    const/4 v9, 0x0

    move v2, v9

    :goto_24
    if-ge v2, v0, :cond_37

    int-to-long v3, v2

    .line 128
    invoke-virtual {p1, v3, v4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result v3

    .line 129
    iget-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->ssid:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    :cond_37
    const-wide/16 v2, 0x18

    add-long/2addr v2, p3

    .line 134
    iget-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->bssid:[B

    const/4 v0, 0x6

    invoke-virtual {p2, v2, v3, p1, v0}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    const-wide/16 v2, 0x20

    add-long/2addr v2, p3

    .line 137
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->rssi:I

    const-wide/16 v2, 0x24

    add-long/2addr v2, p3

    .line 138
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->frequency:I

    const-wide/16 v2, 0x28

    add-long/2addr v2, p3

    .line 139
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->beaconPeriodInMs:S

    const-wide/16 v2, 0x2a

    add-long/2addr v2, p3

    .line 140
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->capability:S

    const-wide/16 v2, 0x30

    add-long v6, p3, v2

    const-wide/16 v2, 0x38

    add-long/2addr p3, v2

    .line 142
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    mul-int/lit8 p3, p1, 0x18

    int-to-long v2, p3

    .line 144
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v4

    const/4 v8, 0x1

    .line 143
    invoke-virtual/range {v1 .. v8}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p2

    .line 147
    iget-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->informationElements:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->clear()V

    :goto_80
    if-ge v9, p1, :cond_95

    .line 149
    new-instance p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;

    invoke-direct {p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;-><init>()V

    mul-int/lit8 p4, v9, 0x18

    int-to-long v2, p4

    .line 150
    invoke-virtual {p3, v1, p2, v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 151
    iget-object p4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->informationElements:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_80

    :cond_95
    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    const-wide/16 v0, 0x40

    .line 91
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 92
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.timeStampInUs = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 71
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->timeStampInUs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 72
    const-string v1, ", .ssid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->ssid:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 74
    const-string v1, ", .bssid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->bssid:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    const-string v1, ", .rssi = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->rssi:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 78
    const-string v1, ", .frequency = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->frequency:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 80
    const-string v1, ", .beaconPeriodInMs = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->beaconPeriodInMs:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 82
    const-string v1, ", .capability = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->capability:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 84
    const-string v1, ", .informationElements = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->informationElements:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 86
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
