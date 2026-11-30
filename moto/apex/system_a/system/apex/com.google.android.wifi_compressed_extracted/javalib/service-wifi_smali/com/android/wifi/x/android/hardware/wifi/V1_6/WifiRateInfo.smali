.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;
.super Ljava/lang/Object;
.source "WifiRateInfo.java"


# instance fields
.field public bitRateInKbps:I

.field public bw:I

.field public nss:I

.field public preamble:I

.field public rateMcsIdx:B


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->preamble:I

    .line 12
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->nss:I

    .line 16
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bw:I

    .line 21
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->rateMcsIdx:B

    .line 25
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bitRateInKbps:I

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

    .line 35
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;

    if-eq v2, v3, :cond_11

    return v1

    .line 38
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;

    .line 39
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->preamble:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->preamble:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 42
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->nss:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->nss:I

    if-eq v2, v3, :cond_21

    return v1

    .line 45
    :cond_21
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bw:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bw:I

    if-eq v2, v3, :cond_28

    return v1

    .line 48
    :cond_28
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->rateMcsIdx:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->rateMcsIdx:B

    if-eq v2, v3, :cond_2f

    return v1

    .line 51
    :cond_2f
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bitRateInKbps:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bitRateInKbps:I

    if-eq p0, p1, :cond_36

    return v1

    :cond_36
    return v0
.end method

.method public final hashCode()I
    .registers 5

    .line 59
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->preamble:I

    .line 60
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->nss:I

    .line 61
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bw:I

    .line 62
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-byte v3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->rateMcsIdx:B

    .line 63
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-static {v3}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bitRateInKbps:I

    .line 64
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 59
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 113
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->preamble:I

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 114
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->nss:I

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 115
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bw:I

    const-wide/16 v0, 0xc

    add-long/2addr v0, p3

    .line 116
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt8(J)B

    move-result p1

    iput-byte p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->rateMcsIdx:B

    const-wide/16 v0, 0x10

    add-long/2addr p3, v0

    .line 117
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bitRateInKbps:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.preamble = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 72
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->preamble:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRatePreamble;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    const-string v1, ", .nss = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->nss:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiRateNss;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    const-string v1, ", .bw = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bw:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelWidthInMhz;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    const-string v1, ", .rateMcsIdx = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->rateMcsIdx:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 79
    const-string v1, ", .bitRateInKbps = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bitRateInKbps:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 81
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
